# Template directives

Directives control conditional, repeated, or composed template output. Use them only in attributes that support client-side or server-side directives; Page Designer Help identifies supported attributes. See Oracle's [template directive reference](https://docs.oracle.com/en/database/oracle/apex/26.2/htmdb/using-template-directives.html).

## Conditions

```text
{if ITEM/}...{elseif OTHER/}...{else/}...{endif/}
{case STATUS/}{when OPEN/}...{otherwise/}...{endcase/}
```

The default `if` treats null, `F`, `N`, and `0` as false. Prefix `?` to test only whether a value is non-empty; prefix `!` to negate. Case comparisons are case-sensitive. Use the full reference for the less common `=` and `%assigned` forms.

## Loops

```text
{loop "," TAGS/}<span>&APEX$I. &APEX$ITEM.</span>{endloop/}
```

`loop` repeats for each delimited value. The default separator is `:`. Inside a loop, `APEX$ITEM` is the current value and `APEX$I` is its one-based index. `APEX$DOM_ID` creates a unique ID for a directive evaluation.

## Template Components

`with` assigns values to a Template Component's formal attributes; `apply` renders that component:

```text
{with/}
TYPE:=IMAGE
IMAGE:=&IMAGE_URL.
ALT:=&ALT_TEXT!ATTR.
{apply THEME$AVATAR/}
```

{% raw %}
Template Components use server-side rendering. A directive can be escaped as `{{/}` when a literal `{` would otherwise be parsed as a directive. Comments use `{!comment text/}` and emit no output.
{% endraw %}
