#!/bin/sh
set -e
KEY=/home/app/sshd/ssh_host_ed25519_key
# Per-container host key
[ -f "$KEY" ] || ssh-keygen -q -t ed25519 -N "" -f "$KEY"
# Authorize keys from $AUTHORIZED_KEYS (or a mounted authorized_keys file)
if [ -n "$AUTHORIZED_KEYS" ]; then
  printf '%s\n' "$AUTHORIZED_KEYS" > /home/app/.ssh/authorized_keys
  chmod 600 /home/app/.ssh/authorized_keys
fi
exec /usr/sbin/sshd -D -e -f /home/app/sshd/sshd_config
