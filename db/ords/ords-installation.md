# ORDS Installation and Configuration

## Overview

Installing Oracle REST Data Services (ORDS) involves downloading the software, preparing the Oracle Database, running the installation command to create/update the ORDS metadata schema, configuring database connection pools, and optionally setting up HTTPS. This guide covers self-managed ORDS installation — on-premises, OCI Compute, or in containers. For Oracle-managed ORDS on Autonomous Database, use the service documentation. Use the [customer-managed Autonomous Database procedure](#customer-managed-ords-for-autonomous-database), [multitenant procedure](#ords-installation-in-a-multitenant-database), [upgrade and migration procedure](#upgrade-and-migrate-ords), or [repair and uninstall procedure](#repair-and-uninstall-ords) when those workflows apply.

---

## Prerequisites

### Software Requirements

| Component | Minimum Version |
|---|---|
| Java (JDK/JRE) | 11 (17+ recommended for ORDS 23+) |
| Oracle Database | 11.2.0.4 (12c+ strongly recommended) |
| ORDS | 22.x or later (use latest) |
| OS | Linux x86-64, Windows, macOS (dev only) |

The table above is historical. For ORDS 26.3, use the [current system requirements](https://docs.oracle.com/en/database/oracle/oracle-rest-data-services/26.3/ordig/installing-REST-data-services.html), which list Java 17, 21, or 25 and Oracle Database releases supported under the Lifetime Support Policy.

Check Java version before proceeding:

```shell
java -version
# Expected output example:
# java version "17.0.8" 2023-07-18 LTS
# Java(TM) SE Runtime Environment (Oracle) ...
```

### Database Prerequisites

For a non-CDB or single-PDB installation, use an account granted ORDS installer privileges or connect as SYS AS SYSDBA. To grant privileges to a dedicated account, connect as SYS in the target database and run the script shipped in the ORDS distribution:

```sql
@/path/to/ords/scripts/installer/ords_installer_privileges.sql ords_installer
```

Use `ords_installer` and its password at the installer administrator prompts. CDB-wide installation has separate requirements described in [ORDS Installation in a Multitenant Database](#ords-installation-in-a-multitenant-database). Prepare:

1. A PDB (Pluggable Database) or a non-CDB to install ORDS into.
2. Credentials for the documented installer account or SYS AS SYSDBA.
3. Sufficient tablespace: ORDS_METADATA schema requires ~50MB.

```sql
-- Verify you're connecting to the correct PDB
SHOW CON_NAME;

-- Check available tablespace
SELECT tablespace_name, bytes/1024/1024 AS mb_free
FROM dba_free_space
WHERE tablespace_name = 'SYSAUX'
ORDER BY 1;
```

---

## Downloading ORDS

ORDS is available from:
- [Oracle Technology Network (OTN)](https://www.oracle.com/database/sqldeveloper/technologies/db-actions/download/)
- Oracle Maven Repository (for CI/CD pipelines)
- Oracle Container Registry (Docker image)

```shell
# After downloading ords-latest.zip, extract it
unzip ords-latest.zip -d /opt/oracle/ords
ls /opt/oracle/ords
# ords.war   ords   docs/   ...

# Add ORDS bin to PATH
export PATH=$PATH:/opt/oracle/ords/bin
echo 'export PATH=$PATH:/opt/oracle/ords/bin' >> ~/.bashrc

# Verify
ords --version
# Oracle REST Data Services 26.3.x ...
```

---

## Configuration Directory Structure

ORDS uses a configuration directory (separate from the software installation) to store all settings. This directory must persist across upgrades.

```shell
# Create config directory
mkdir -p /opt/oracle/ords/config
export ORDS_CONFIG=/opt/oracle/ords/config
```

After installation, the config directory looks like:

```
/opt/oracle/ords/config/
├── databases/
│   └── default/
│       ├── pool.xml          # Connection pool settings (managed by CLI — do not hand-edit)
│       └── wallet/           # Pool secrets such as db.password
├── global/
│   ├── settings.xml         # Global ORDS settings (managed by CLI)
│   └── wallet/              # Present if you store global secrets via --global
```

> All configuration files are managed by the ORDS CLI. Do not hand-edit XML files. Pool secrets such as `db.password` are stored in `databases/{pool_name}/wallet`, and global secrets use `global/wallet`.

---

## The `ords install` Command Walkthrough

### Interactive Installation

Run the installer interactively for the first install:

```shell
ords --config /opt/oracle/ords/config install
```

The interactive installer prompts for:

1. **Connection type**: Basic (hostname/port/service) or TNS name or custom JDBC URL
2. **Database host**: e.g., `mydb.example.com`
3. **Database port**: e.g., `1521`
4. **Database service name**: e.g., `mypdb.example.com`
5. **ORDS administrator user**: the account granted ORDS installer privileges, or `SYS AS SYSDBA`
6. **Password** for the selected installer account
7. **ORDS runtime user** (ORDS_PUBLIC_USER password): set a strong password
8. **Tablespace for ORDS metadata**: default is SYSAUX
9. **Features to enable**: Database Actions, REST Enabled SQL, etc.

After install, ORDS creates:
- `ORDS_METADATA` schema in the database
- `ORDS_PUBLIC_USER` database account
- The pool configuration file in the config directory

### Silent/Non-Interactive Installation for Automation

For CI/CD pipelines, automated provisioning, or Ansible/Terraform workflows, run `ords install` without `-i` and provide all required options on the command line. Use `--password-stdin` with either a password file or an inline stdin block. If you include `--proxy-user`, ORDS reads a second password from standard input for the runtime user (by default `ORDS_PUBLIC_USER`).

**Method 1: Use an inline stdin block for a new pool or fresh install**

```shell
ords --config /opt/oracle/ords/config install \
  --db-pool default \
  --admin-user SYS \
  --proxy-user \
  --db-hostname mydb.example.com \
  --db-port 1521 \
  --db-servicename mypdb.example.com \
  --feature-db-api true \
  --feature-rest-enabled-sql true \
  --feature-sdw true \
  --log-folder /var/log/ords \
  --password-stdin <<EOF
SysPassword123!
OrdsPublicUserPwd456!
EOF
```

The first password is for `--admin-user`. The second password is for the runtime user because `--proxy-user` is present.

**Method 2: Use a password file with input redirection**

```shell
cat > passwords.txt <<EOF
SysPassword123!
OrdsPublicUserPwd456!
EOF

ords --config /opt/oracle/ords/config install \
  --db-pool default \
  --admin-user SYS \
  --proxy-user \
  --db-hostname mydb.example.com \
  --db-port 1521 \
  --db-servicename mypdb.example.com \
  --feature-sdw true \
  --log-folder /var/log/ords \
  --password-stdin < passwords.txt
```

**Method 3: Pre-write pool configuration, then run `--db-only`**

Write the pool config first, then run the database install or upgrade phase only:

```shell
ords --config /opt/oracle/ords/config config set db.hostname mydb.example.com
ords --config /opt/oracle/ords/config config set db.port 1521
ords --config /opt/oracle/ords/config config set db.servicename mypdb.example.com
ords --config /opt/oracle/ords/config config set db.username ORDS_PUBLIC_USER
ords --config /opt/oracle/ords/config config secret db.password

# Example passwords only. Use the same runtime password entered above.
ords --config /opt/oracle/ords/config install \
  --db-pool default \
  --db-only \
  --admin-user "SYS AS SYSDBA" \
  --proxy-user \
  --password-stdin <<EOF
SysPassword123!
OrdsPublicUserPwd456!
EOF
```

For a fresh `--db-only` install, configure the runtime username and password in the pool first because this mode does not write pool configuration. The first example password is for the administrator account and the second must match the runtime password entered by `config secret`. If ORDS is already installed and you are only upgrading database objects, omit `--proxy-user`; standard input then contains only the administrator password.

---

## Pool Configuration Reference

All pool settings are managed exclusively via the `ords config set` CLI. **Pool passwords are stored in an Oracle Wallet** in the `databases/{pool_name}/wallet` directory — they never appear in any configuration file. Do not hand-edit the XML config files ORDS generates.

```shell
# Set connection parameters
ords --config /opt/oracle/ords/config config set db.hostname mydb.example.com
ords --config /opt/oracle/ords/config config set db.port 1521
ords --config /opt/oracle/ords/config config set db.servicename mypdb.example.com
ords --config /opt/oracle/ords/config config set db.username ORDS_PUBLIC_USER

# Set password — stored in Oracle Wallet, never in a config file
ords --config /opt/oracle/ords/config config secret --password-stdin db.password <<< "MySecurePassword123!"

# UCP pool sizing
ords --config /opt/oracle/ords/config config set jdbc.InitialLimit 5
ords --config /opt/oracle/ords/config config set jdbc.MinLimit 5
ords --config /opt/oracle/ords/config config set jdbc.MaxLimit 30

# Feature flags
ords --config /opt/oracle/ords/config config set feature.sdw true
```

Key parameters:

| Parameter | Description | Recommended |
|---|---|---|
| `jdbc.InitialLimit` | Connections created at startup | 5-10 |
| `jdbc.MinLimit` | Minimum pool size maintained | 5-10 |
| `jdbc.MaxLimit` | Maximum connections (hard cap) | 20-50 (tune to DB max) |
| `jdbc.statementTimeout` | Query execution timeout in seconds | 900 |
| `jdbc.InactivityTimeout` | Seconds before idle connection closed | 1800 |
| `db.connectionType` | basic / tns / customurl | basic |

---

## Customer-Managed ORDS for Autonomous Database

This procedure configures customer-managed ORDS connected to Autonomous Database. Download the wallet ZIP from the database’s OCI Console page and copy it to the ORDS host. Check that the ORDS release is within one major release of the ORDS version running in Autonomous Database. Configure APEX static resources if the deployment uses APEX.

### Interactive installation

```shell
ords --config /opt/oracle/ords/config install adb --interactive \
  --wallet /secure/path/Wallet_MYATP.zip --prompt-password
```

The interactive flow requests a pool selection or name, wallet path, TNS service alias, administrator user and password, runtime user and password, PL/SQL Gateway user and password, optional features, and standalone settings. `--prompt-password` prompts for runtime and gateway passwords. Use consistent runtime and gateway passwords when configuring multiple ORDS servers to share those accounts. The installer can change an existing account password when the supplied password differs from the database password, so confirm account names and target database before continuing.

### Non-interactive installation

Create a protected file with one password per line in this order: administrator, runtime user, PL/SQL Gateway user. Do not put password values in command arguments.

```shell
ords --config /opt/oracle/ords/config install adb \
  --wallet /secure/path/Wallet_MYATP.zip \
  --admin-user ADMIN \
  --db-pool adbpool \
  --db-user ORDS_PUBLIC_USER2 \
  --gateway-user ORDS_PLSQL_GATEWAY2 \
  --wallet-service-name MYATP_MEDIUM \
  --password-stdin < /secure/path/adb-install-passwords.txt
```

Use the user names and service alias for the deployment. Keep the wallet ZIP and protected password file readable only by the ORDS installation account, then remove the password file after installation.

Start ORDS and request a database-backed endpoint through the configured pool. Check the HTTP response and ORDS logs for a successful connection to the selected ADB service. For APEX, also verify the landing page and static resources.

---

## Configuring HTTPS/TLS

### Option A: ORDS Standalone with Self-Signed Certificate (Dev)

```shell
# Configure standalone HTTPS and let ORDS generate the self-signed certificate
ords --config /opt/oracle/ords/config config set --global \
  standalone.https.port 8443
ords --config /opt/oracle/ords/config config set --global \
  standalone.https.host myserver.example.com

# Start ORDS with HTTPS enabled
ords --config /opt/oracle/ords/config serve --secure --port 8443
```

### Option B: ORDS behind a Reverse Proxy (Recommended for Production)

Run ORDS on HTTP (port 8080) behind Nginx or Apache HTTPD which terminates TLS. ORDS receives plain HTTP internally.

```nginx
# /etc/nginx/conf.d/ords.conf
server {
    listen 443 ssl;
    server_name api.mycompany.com;

    ssl_certificate     /etc/ssl/certs/mycompany.crt;
    ssl_certificate_key /etc/ssl/private/mycompany.key;
    ssl_protocols       TLSv1.2 TLSv1.3;

    location /ords/ {
        proxy_pass         http://localhost:8080/ords/;
        proxy_set_header   Host $host;
        proxy_set_header   X-Forwarded-For $remote_addr;
        proxy_set_header   X-Forwarded-Proto https;
        proxy_read_timeout 300;
        proxy_send_timeout 300;
    }
}
```

Tell ORDS which forwarded header indicates the original client request was HTTPS:

```shell
ords --config /opt/oracle/ords/config config set --global \
  security.httpsHeaderCheck "X-Forwarded-Proto: https"
```

---

## Starting and Stopping ORDS

```shell
# Start in foreground (dev)
ords --config /opt/oracle/ords/config serve

# Start with specific port
ords --config /opt/oracle/ords/config serve --port 8080

# Run as background service (Linux systemd)
```

```ini
# /etc/systemd/system/ords.service
[Unit]
Description=Oracle REST Data Services
After=network.target

[Service]
Type=simple
User=oracle
Environment="ORDS_CONFIG=/opt/oracle/ords/config"
ExecStart=/opt/oracle/ords/bin/ords --config /opt/oracle/ords/config serve
Restart=on-failure
RestartSec=10
StandardOutput=journal
StandardError=journal

[Install]
WantedBy=multi-user.target
```

```shell
systemctl daemon-reload
systemctl enable ords
systemctl start ords
systemctl status ords
```

---

## ORDS Installation in a Multitenant Database

A non-CDB or single-PDB installation uses that database service. A CDB installation uses the CDB root service and affects the root plus the PDBs listed by the installer.

### Install in one PDB

Open the target PDB read/write and connect to its service. For a non-CDB, connect to its database service. Grant the installation account privileges with the distributed `scripts/installer/ords_installer_privileges.sql` script, or use SYS AS SYSDBA. Ensure the metadata and runtime users’ default and temporary tablespaces exist.

```shell
ords --config /opt/oracle/ords/config install --interactive
```

Choose Basic or TNS connection, enter the target PDB service, and provide the installer account and password. Confirm the selected pool and target before completing installation. Verify the current container with `SHOW CON_NAME` in a database session.

### Install ORDS in a CDB

Open intended PDBs read/write and keep `PDB$SEED` read-only. Ensure the selected default and temporary tablespaces exist in the root, target PDBs, and seed as required. If using a common PL/SQL Gateway user, ensure that user has also been created in `PDB$SEED` before installing ORDS.

Run the interactive installer using a service that connects to `CDB$ROOT`:

```shell
ords --config /opt/oracle/ords/config install
```

Provide `SYS` as administrator and authenticate as `SYS AS SYSDBA`. Enter the CDB host, port, and root service. Review the installer’s CDB and PDB installation summary and proceed only when it matches the intended target and affected containers. ORDS installs its common runtime user in root and local metadata in the seed and PDBs.

## Best Practices

- **Keep configuration persistent and separate from software directories replaced during upgrades**: Store configuration in `/opt/oracle/ords/config` and keep new ORDS product releases in separate product directories.
- **Use ORDS CLI for all config changes**: Avoid manually editing XML files. The CLI handles wallet management, schema validation, and config refresh.
- **Passwords live in an Oracle Wallet**: Pool passwords such as `db.password` are stored in `databases/{pool_name}/wallet`, while global secrets use `global/wallet`. Passwords never appear in config files. Always use `ords config secret --password-stdin db.password` to set or rotate pool credentials — never attempt to write a password directly into a config file.
- **Use TNS aliases for ADB**: Wallet-based connections via TNS aliases are more maintainable than custom JDBC URLs.
- **Verify pool connectivity** by requesting an application endpoint through the target pool and checking the HTTP response and ORDS logs. The legacy `ords validate` command is not a current pool connectivity check.
- **Set `jdbc.MaxLimit` based on DB max sessions**: Too high a limit can exhaust DB connections. Use `SELECT * FROM v$resource_limit WHERE resource_name = 'sessions'` to check limits.
- **Keep ORDS log directory on fast storage**: High-throughput ORDS servers write significant log volume. Use SSD-backed volumes for log directories.

## Upgrade and Migrate ORDS

### Upgrade a non-CDB or PDB

Back up the configuration directory and database, stop the service, and unpack the downloaded `ords_<latest>.zip` into a separate product directory. Run the new binary against the existing config and target pool. For an existing configured pool, `--db-only` updates database objects without rewriting pool configuration.

```shell
systemctl stop ords
unzip ords_<latest>.zip -d /opt/oracle/ords_new
/opt/oracle/ords_new/bin/ords --config /opt/oracle/ords/config install \
  --db-pool default \
  --db-only \
  --admin-user ords_installer \
  --password-stdin < /secure/path/installer-password.txt
```

The protected password file contains only the administrator account password. If pool configuration also needs changes, use the new binary with the interactive install and review the settings. Update the service unit `ExecStart` to `/opt/oracle/ords_new/bin/ords`, then run `systemctl daemon-reload` and check `systemctl show -p ExecStart ords` before restarting. Start ORDS and verify a database-backed GET that succeeded before upgrade. For example, set the URL to a known resource on the target pool and run the request with the same authentication as the baseline. Check the expected status and content.

```shell
systemctl start ords
systemctl status ords
/opt/oracle/ords_new/bin/ords --version
ORDS_SMOKE_TEST_URL="http://localhost:8080/ords/app/orders/"
curl --fail-with-body -i "$ORDS_SMOKE_TEST_URL"
```

### Upgrade a CDB

Stop ORDS processes, unpack the new release into its own product directory, and use that release’s binary:

```shell
/opt/oracle/ords_new/bin/ords --config /opt/oracle/ords/config install --interactive --log-folder /var/log/ords/install
```

Connect to the CDB root service and review the PDBs affected by the new release. Update service definitions to point at `/opt/oracle/ords_new/bin/ords`, start the new release, and verify a request through every affected pool.

### Migrate a legacy configuration

ORDS 21.4.x and earlier use the legacy configuration structure. Put the new configuration in a different directory from the legacy one. To migrate only the configuration:

```shell
/opt/oracle/ords_new/bin/ords --config /opt/oracle/ords/new-config migrate config /opt/oracle/ords/legacy-config
```

To migrate configuration and upgrade database objects interactively, use the new release binary and the legacy directory option:

```shell
/opt/oracle/ords_new/bin/ords --config /opt/oracle/ords/new-config install \
  --interactive \
  --legacy-config /opt/oracle/ords/legacy-config \
  --log-folder /var/log/ords/upgrade
```

Select each migrated pool to upgrade, confirm the database service, and enter administrator credentials when prompted. Verify the new pool mappings and test requests before switching traffic.

## Repair and Uninstall ORDS

### Repair

Repair requires the ORDS product version to match the version of the ORDS schema in the database. If the versions differ, upgrade the schema with the matching newer ORDS release first. For an existing configured pool, run:

```shell
ords --config /opt/oracle/ords/config install repair --interactive --log-folder /var/log/ords/repair
```

Select the pool that maps to the database to repair. If prompted for a connection, enter the intended service. Supply an account with ORDS installer privileges and its password. Check the displayed target before proceeding. After repair, start ORDS and verify a request through the selected pool.

### Uninstall from one PDB

This removes ORDS database objects from the PDB reached by the existing named pool. Confirm that the pool’s configured host and service identify the intended single PDB. Stop ORDS instances using that database and back up the database and configuration first. Create a protected file containing only the installer account password, then run:

```shell
ords --config /opt/oracle/ords/config uninstall \
  --db-pool apppdb \
  --admin-user ords_installer \
  --log-folder /var/log/ords/uninstall \
  --password-stdin < /secure/path/uninstall-password.txt
```

In silent mode, if ORDS-enabled or disabled schemas exist, the command returns an error unless `--force` is supplied. Use the interactive command to inspect the schema list and confirm the uninstall. Use `--force` only when intentionally bypassing confirmation:

```shell
ords --config /opt/oracle/ords/config uninstall --interactive
```

Review the selected pool, database connection, schemas, and confirmation prompt. Uninstall removes ORDS database objects from the selected database. It does not uninstall ORDS software from the host.

### Uninstall from a CDB

Stop ORDS instances using the CDB and back up the database and configuration. Connect to the CDB root service as SYS AS SYSDBA. The interactive command removes ORDS from the CDB and its PDBs, so review the target connection and affected container scope before confirming.

```shell
ords --config /opt/oracle/ords/config uninstall --interactive --log-folder /var/log/ords/uninstall
```

## Common Mistakes

- **Not upgrading the DB schema after upgrading ORDS software**: Running new ORDS against old schema causes errors. Always run `ords install` after upgrading the binary.
- **Setting `jdbc.MaxLimit` too low (default 10)**: The default is appropriate for development. Production needs 20-100+ depending on concurrency.
- **Pointing `db.wallet.zip.path` at an extracted wallet directory**: This setting expects the wallet ZIP archive. For TNS alias resolution, configure `db.tnsDirectory` and `db.tnsAliasName`.
- **Running ORDS as root**: Always run ORDS as a dedicated OS user (`oracle` or `ords`) with no unnecessary privileges.
- **Forgetting to open firewall ports**: ORDS standalone defaults to port 8080 (HTTP) and 8443 (HTTPS). Ensure these are allowed through OS firewall and cloud security groups.
- **Choosing a target container without checking the multitenant procedure**: Standard installation guidance covers a non-CDB or PDB. CDB-wide installations have separate prerequisites and procedures. See [ORDS Installation in a Multitenant Database](#ords-installation-in-a-multitenant-database).

---


## Security Considerations

### Secure Installation Practices

- **Never run ORDS installation as root** - always use a dedicated OS user:
  ```bash
  # Create dedicated ORDS OS user
  sudo useradd -r -s /bin/false ords

  # Install ORDS as the ords user
  sudo -u ords ords --config /opt/oracle/ords/config install
  ```

- **Restrict database credentials used during installation:**
  - For a non-CDB or single-PDB install, use the account granted privileges by the distributed `scripts/installer/ords_installer_privileges.sql` script, or connect as SYS AS SYSDBA.
  - CDB-wide installs use a separate procedure. The documented CDB-root steps require SYS AS SYSDBA.
  - After installation, remove any temporary accounts created during the process

- **Secure the installation process:**
  - Download ORDS from official Oracle sources only
  - Verify checksums/signatures of downloaded ORDS packages
  - Keep ORDS software and configuration directories backed up and secured

- **Installation environment security:**
  - Perform installation in a secure, isolated environment
  - Ensure network isolation during installation if possible
  - Monitor installation logs for suspicious activity

### Database Security During Installation

- **Secure ORDS schema creation:**
  ```sql
  -- Instead of using default tablespace (might be shared)
  CREATE TABLESPACE ords_meta_tbs
    DATAFILE '/u01/app/oracle/oradata/ORDS_METADATA01.DBF'
    SIZE 100M AUTOEXTEND ON NEXT 10M MAXSIZE UNLIMITED;
  ```

  Then specify the tablespaces during installation:

  ```shell
  # During interactive install, specify the custom tablespace when prompted
  ords --config /opt/oracle/ords/config install \
    --admin-user "SYS AS SYSDBA" \
    --proxy-user \
    --db-hostname mydb.example.com \
    --db-port 1521 \
    --db-servicename mypdb.example.com \
    --schema-tablespace ords_meta_tbs \
    --schema-temp-tablespace TEMP \
    --password-stdin < install-passwords.txt
  ```

  The protected `install-passwords.txt` file has the SYS password on the first line and the ORDS runtime user password on the second line because `--proxy-user` is present.

- **Restrict ORDS_METADATA schema privileges:**
  - The ORDS_METADATA schema only needs specific privileges to function
  - Review and minimize privileges granted to ORDS_METADATA after installation
  - Consider using Database Vault to protect the ORDS_METADATA schema

- **Secure the ORDS runtime account:** ORDS_PUBLIC_USER is granted ORDS_RUNTIME_ROLE during installation. A runtime user requires CREATE SESSION and ORDS_RUNTIME_ROLE. Do not remove required ORDS grants. See the [ORDS installation checklist](https://docs.oracle.com/en/database/oracle/oracle-rest-data-services/26.3/ordig/installing-REST-data-services.html).

### Credential Security

- **Always use the Oracle Wallet for credential storage:**
  ```bash
  # CORRECT: Passwords stored in Oracle Wallet only
  ords --config /opt/oracle/ords/config config secret --password-stdin db.password <<< "SecureDatabasePassword123!"

  # INCORRECT: Attempting to store passwords in config files (won't work)
  # DO NOT ATTEMPT TO MANUALLY EDIT pool.xml TO ADD PASSWORDS
  ```

- **Use strong, unique passwords for all ORDS-related accounts:**
  - SYS account used for installation: strong, unique password
  - ORDS_PUBLIC_USER: strong, unique password (stored in wallet)
  - Any proxy accounts: strong, unique passwords
  - Never grant excessive privileges to ORDS_PUBLIC_USER
  - Consider using password generators for high entropy passwords

- **Password rotation procedures:**
  - Establish regular password rotation schedules (e.g., every 90 days)
  - Use automated tools for password rotation where possible
  - Update all related systems when passwords change

- **Consider using cybersecurity frameworks** for password management:
  - NIST SP 800-63B for password guidelines
  - CIS Controls for privileged account management

### Network Security During Installation

- **Secure database connections during installation:**
  - Prefer TCPS/TLS connections even during installation
  - If using TCP, ensure network is trusted and monitored

- **Restrict access to installation ports:**
  - If using ORDS standalone during installation, restrict access to installation host
  - Consider installing ORDS in a DMZ or isolated network segment

- **Secure communication channels:**
  - Use SSH tunnels for remote installation processes
  - Ensure installation scripts and configuration files are transferred securely

### Configuration Security

- **Secure the ORDS configuration directory:**
  ```bash
  # Restrict access to configuration directory
  sudo chown -R ords:ords /opt/oracle/ords/config
  sudo chmod -R 750 /opt/oracle/ords/config
  sudo chmod 700 /opt/oracle/ords/config/databases/default/wallet
  ```

- **Protect backup configurations:**
  - Encrypt ORDS configuration backups
  - Store backups in secure, access-controlled locations
  - Apply same access controls to backups as live configuration

- **Secure wallet backups:**
  - Pool passwords are stored in `databases/{pool_name}/wallet`
  - Global secrets, if used, are stored in `global/wallet`
  - Back up the wallet securely and separately from other backups
  - Ensure wallet backups are encrypted and access-controlled

### HTTPS/TLS Configuration Security

- **Use the documented standalone HTTPS settings and trusted certificates.** See the HTTPS configuration example above.
- **Use certificates from trusted sources:**
  - Prefer certificates from commercial CAs or internal PKI
  - If using self-signed certificates, ensure proper certificate validation in clients
  - Consider using certificate pinning for high-security applications

- **Implement proper certificate lifecycle management:**
  - Monitor certificate expiration dates
  - Automate certificate renewal where possible
  - Test certificate changes in staging before production deployment

### Feature Security Configuration

- **Disable unnecessary features during installation:**
  ```bash
  # Only enable features that are actually needed
  ords --config /opt/oracle/ords/config config set feature.sdw false # Disable if not needed
  ords --config /opt/oracle/ords/config config set --global database.api.enabled false # Disable if not needed
  ords --config /opt/oracle/ords/config config set restEnabledSql.active false # Disable if not needed
  ```

- **Security implications of ORDS features:**
  - **Database Actions (SDW)**: Provides powerful SQL execution interface - disable if not needed
  - **REST Enabled SQL**: Allows arbitrary SQL execution - ensure properly secured if enabled
  - **AutoREST**: Automatically generates CRUD endpoints - review generated endpoints for security

- **Secure feature configuration:**
  - Review and secure each enabled feature according to its security best practices
  - Consider enabling features gradually and testing security implications

### Monitoring and Logging Security

- **Secure logging configuration:**
  ```bash
  # ORDS installation logs use --log-folder. Standalone HTTP access logs use standalone.access.log.
  ords --config /opt/oracle/ords/config config set --global standalone.access.log /var/log/ords/access

  # Restrict access to log directory
  sudo mkdir -p /var/log/ords/access
  sudo chown -R ords:ords /var/log/ords/access
  sudo chmod 750 /var/log/ords/access
  ```

- **Monitor installation and configuration changes:**
  - Audit changes to ORDS configuration
  - Monitor for failed login attempts or suspicious activity
  - Consider integrating ORDS logs with SIEM solutions

- **Enable request logging for security monitoring** (in appropriate environments):
  ```bash
  # Enable standalone HTTP access logging
  ords --config /opt/oracle/ords/config config set --global standalone.access.log /var/log/ords/access
  ords --config /opt/oracle/ords/config config set --global standalone.access.log.retainDays 30
  ```

### Deployment Environment Security

- **Separate environments securely:**
  - Use separate ORDS configurations for development, testing, and production
  - Ensure production credentials are never used in non-production environments
  - Consider using environment-specific configuration directories

- **Secure the deployment process:**
  - Use secure deployment pipelines (CI/CD) with proper access controls
  - Implement approval gates for production deployments
  - Maintain audit trails of all configuration changes

- **Container security considerations** (if using Docker):
  ```dockerfile
  # Example secure ORDS Dockerfile practices
  FROM oraclelinux:8-slim

  # Create non-root user
  RUN groupadd -r ords && useradd -r -g ords ords

  # Install ORDS as non-root user
  USER ords

  # Set secure permissions
  RUN chmod 750 /opt/oracle/ords/config

  # Exclude sensitive files from image
  # Mount credentials directory as volume at runtime
  ```

### Compliance Considerations During Installation

- **PCI-DSS**:
  - Ensure installation process doesn't expose cardholder data environments
  - Implement strong access controls for installation credentials
  - Log and monitor all installation activities

- **HIPAA**:
  - Ensure installation process protects ePHI
  - Implement access controls and audit trails for installation activities
  - Consider encryption of installation logs containing PHI references

- **SOX**:
  - Implement change control procedures for ORDS installation
  - Document and approve all installation and configuration changes
  - Maintain audit trail of installation activities

- **GDPR**:
  - Ensure installation process protects personal data
  - Implement data protection by design during installation
  - Consider data minimization in installation logging

### Post-Installation Security Validation

- **Validate installation security:**
  ```bash
  # Check that passwords are not in config files
  grep -r "password" /opt/oracle/ords/config/ --exclude-dir=wallet

  # Verify wallet directory permissions
  ls -la /opt/oracle/ords/config/databases/default/wallet/

  # Check OS user ORDS is running as
  ps -ef | grep ords

  # Validate network exposure
  # Ensure ORDS is not directly exposed to internet without reverse proxy/WAF
  ```

- **Perform security testing:**
  - Conduct vulnerability scans on installed ORDS instance
  - Perform penetration testing (in authorized environments only)
  - Validate authentication and authorization controls

- **Establish security baseline:**
  - Document secure configuration baseline
  - Implement configuration drift detection
  - Regularly validate against security baseline

## Oracle Version Notes (19c vs 26ai)

- Baseline guidance in this file is valid for Oracle Database 19c unless a newer minimum version is explicitly called out.
- Features marked as 21c, 23c, or 23ai should be treated as Oracle Database 26ai-capable features; keep 19c-compatible alternatives for mixed-version estates.
- For dual-support environments, test syntax and package behavior in both 19c and 26ai because defaults and deprecations can differ by release update.

## Sources

- [Installing and Configuring Oracle REST Data Services](https://docs.oracle.com/en/database/oracle/oracle-rest-data-services/26.3/ordig/installing-and-configuring-oracle-rest-data-services.html)
- [About the Oracle REST Data Services Configuration Files](https://docs.oracle.com/en/database/oracle/oracle-rest-data-services/26.3/ordig/about-REST-configuration-files.html)
- [Customer-Managed ORDS on Autonomous Database](https://docs.oracle.com/en/database/oracle/oracle-rest-data-services/26.3/ordig/installing-and-configuring-customer-managed-ords-autonomous-database.html)
- [Migration of Legacy Configuration](https://docs.oracle.com/en/database/oracle/oracle-rest-data-services/26.3/ordig/migration-legacy-commands.html)
- [Using the Multitenant Architecture with ORDS](https://docs.oracle.com/en/database/oracle/oracle-rest-data-services/26.3/ordig/using-multitenant-architecture-oracle-rest-data-services.html)
- [ORDS System Requirements and Installer Privileges](https://docs.oracle.com/en/database/oracle/oracle-rest-data-services/26.3/ordig/installing-REST-data-services.html)
- [Deploying and Monitoring ORDS, including HTTP access logs](https://docs.oracle.com/en/database/oracle/oracle-rest-data-services/26.3/ordig/deploying-and-monitoring-oracle-rest-data-services.html)
