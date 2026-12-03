#!/bin/sh
set -e
cp -a /src/. /ansible/
chmod -R go-w /ansible
chmod 600 /ansible/.vault_pass /ansible/.ssh/id_cesta 2>/dev/null || true
exec "$@"
