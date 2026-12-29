# Secrets: full use
path "secret/data/*"      { capabilities = ["create","read","update","delete"] }
path "secret/metadata/*"  { capabilities = ["create","read","update","delete","list"] }
# AD accounts: rotate, check out, force a check-in
path "ldap/static-role/*" { capabilities = ["read","list"] }
path "ldap/static-cred/*" { capabilities = ["read"] }
path "ldap/rotate-role/*" { capabilities = ["update"] }
path "ldap/library/*"     { capabilities = ["read","update","list"] }
# SSH: admin certificate only
path "ssh/sign/linux-admin" { capabilities = ["create","update"] }
path "ssh/roles/*"        { capabilities = ["read","list"] }
# AppRole: deliver the backup job's SecretID
path "auth/approle/role/backup-job/role-id"   { capabilities = ["read"] }
path "auth/approle/role/backup-job/secret-id" { capabilities = ["create","update"] }
# Cut a session
path "auth/token/lookup-accessor" { capabilities = ["update"] }
path "auth/token/revoke-accessor" { capabilities = ["update"] }
# Read the setup, never change it
path "sys/mounts"         { capabilities = ["read"] }
path "sys/policies/acl/*" { capabilities = ["read","list"] }
# Separation of duties: no control over the audit
path "sys/audit"          { capabilities = ["deny"] }
path "sys/audit/*"        { capabilities = ["deny"] }
