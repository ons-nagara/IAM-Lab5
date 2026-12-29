# Only the operations secrets, read only
path "secret/data/ops/*"     { capabilities = ["read"] }
path "secret/metadata/"      { capabilities = ["list"] }
path "secret/metadata/ops/*" { capabilities = ["read","list"] }
# Limited SSH certificate
path "ssh/sign/linux-operator" { capabilities = ["create","update"] }
