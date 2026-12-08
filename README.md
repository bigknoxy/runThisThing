# runThisThing

Alpine container running an OpenSSH server as an unprivileged user (`app`, no root, no sudo).

## Quick start

```sh
docker build -t runthisthing .
docker run -d -p 2222:2222 -e "AUTHORIZED_KEYS=$(cat ~/.ssh/id_ed25519.pub)" runthisthing
ssh -p 2222 app@localhost
```

Notes:

- sshd listens on unprivileged port **2222** (not 22) and the container never runs as root.
- Authentication is public-key only: a non-root sshd cannot read `/etc/shadow`, so password and root login are disabled. Supply keys via the `AUTHORIZED_KEYS` environment variable or mount a file at `/home/app/.ssh/authorized_keys`.
- A fresh host key is generated on each container start; mount a volume at `/home/app/sshd` to persist it.
