# Sees who owns what, never the values
path "secret/metadata/*"  { capabilities = ["read","list"] }
path "ldap/static-role/*" { capabilities = ["read","list"] }
path "ldap/library/*"     { capabilities = ["read","list"] }
path "ssh/roles/*"        { capabilities = ["read","list"] }
# Controls the setup and the audit devices
path "sys/audit"          { capabilities = ["read","sudo"] }
path "sys/audit-hash/*"   { capabilities = ["create","update"] }
path "sys/mounts"         { capabilities = ["read"] }
path "sys/auth"           { capabilities = ["read"] }
path "sys/policies/acl"   { capabilities = ["list"] }
path "sys/policies/acl/*" { capabilities = ["read","list"] }
path "auth/oidc/role/*"   { capabilities = ["read","list"] }
path "auth/approle/role/*" { capabilities = ["read","list"] }
path "identity/group/*"   { capabilities = ["read","list"] }
