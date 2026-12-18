#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: $(basename "$0") <app-directory> [--app-id <id>] [--workspace <name>] [--install-supporting-objects] [--files <relative-file> ...]" >&2
  exit 2
}
[[ $# -ge 1 ]] || usage
app_directory=$1
shift
app_id= workspace= install_support=false
files=()
while (( $# )); do
  case "$1" in
    --app-id) [[ $# -ge 2 && "$2" =~ ^[0-9]+$ ]] || usage; app_id=$2; shift 2 ;;
    --workspace) [[ $# -ge 2 && "$2" =~ ^[A-Za-z0-9_\$\#]+$ ]] || usage; workspace=$2; shift 2 ;;
    --install-supporting-objects) install_support=true; shift ;;
    --files) shift; (( $# )) || usage; files=("$@"); break ;;
    *) usage ;;
  esac
done
[[ -d "$app_directory" ]] || { echo "Application directory does not exist: $app_directory" >&2; exit 2; }
app_directory=$(cd "$app_directory" && pwd -P)
if [[ "$app_directory" == *'"'* || "$app_directory" == *'\'* || "$app_directory" == *$'\n'* || "$app_directory" == *$'\r'* ]]; then
  echo "Application directory contains unsupported SQLcl command characters." >&2; exit 2
fi
if (( ${#files[@]} )) && [[ -z "$app_id" || "$install_support" == true ]]; then
  echo "Selected-file imports require --app-id and cannot install supporting objects." >&2; exit 2
fi
sqlcl=${SQLCL_BIN:-$(command -v sql || true)}
[[ -n "$sqlcl" && -x "$sqlcl" ]] || { echo "Set SQLCL_BIN to an executable SQLcl, or add sql to PATH." >&2; exit 2; }
if [[ -n "${SQLCL_CONNECTION_NAME:-}" && -n "${SQLCL_CONNECTION_STRING:-}" ]]; then
  echo "Set only one of SQLCL_CONNECTION_NAME or SQLCL_CONNECTION_STRING." >&2; exit 2
elif [[ -n "${SQLCL_CONNECTION_NAME:-}" ]]; then
  connection=(-name "$SQLCL_CONNECTION_NAME")
elif [[ -n "${SQLCL_CONNECTION_STRING:-}" ]]; then
  connection=("$SQLCL_CONNECTION_STRING")
else
  echo "Set SQLCL_CONNECTION_NAME or SQLCL_CONNECTION_STRING." >&2; exit 2
fi

command="apex import -input \"$app_directory\""
[[ -z "$app_id" ]] || command+=" -id $app_id"
[[ -z "$workspace" ]] || command+=" -workspace $workspace"
if (( ${#files[@]} )); then
  command+=" -files"
  for file in "${files[@]}"; do
    [[ "$file" != /* && "$file" != *'"'* && "$file" != *'\'* && "$file" != *$'\n'* && "$file" != *$'\r'* ]] || { echo "Invalid selected file: $file" >&2; exit 2; }
    resolved=$(realpath -e "$app_directory/$file") || { echo "Selected file does not exist: $file" >&2; exit 2; }
    [[ -f "$resolved" && "$resolved" == "$app_directory/"* ]] || { echo "Selected file must be inside the application: $file" >&2; exit 2; }
    [[ "$resolved" != *'"'* && "$resolved" != *'\'* && "$resolved" != *$'\n'* && "$resolved" != *$'\r'* ]] || { echo "Selected file contains unsupported SQLcl command characters." >&2; exit 2; }
    command+=" \"$resolved\""
  done
fi

preflight=""
if (( ${#files[@]} )); then
  preflight="declare v varchar2(100); begin select version_no into v from apex_release; if to_number(regexp_substr(v, '^[0-9]+')) * 100 + to_number(regexp_substr(v, '[0-9]+', 1, 2)) < 2602 then raise_application_error(-20001, 'Selected-file import requires APEX 26.2 or later'); end if; end;\n/"
else
  preflight="begin apex_application_install.set_auto_install_sup_obj(p_auto_install_sup_obj => $install_support); end;\n/"
fi
if output=$(printf 'whenever sqlerror exit failure\n%b\n%s\nexit\n' "$preflight" "$command" | "$sqlcl" "${connection[@]}" 2>&1); then status=0; else status=$?; fi
printf '%s\n' "$output"
if (( status != 0 )) || ! grep -Fxq 'Import successful.' <<< "$output"; then
  echo "APEXLang import failed or success could not be confirmed." >&2
  exit 1
fi
