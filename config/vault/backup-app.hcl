# The backup job reads its own AD account, nothing else
path "ldap/static-cred/svc-backup" { capabilities = ["read"] }
