# Use a specific Alpine version for reproducibility
FROM alpine:3.25.0

# Install OpenSSH server and apply security patches
RUN apk update && apk upgrade --no-cache && apk add --no-cache openssh

# Unprivileged login user. The password field is "*" (unlocked, no password):
# a non-root sshd cannot read /etc/shadow, so authentication is public-key only.
RUN adduser -D -s /bin/sh app \
    && sed -i 's/^app:!/app:*/' /etc/shadow \
    && mkdir -p /home/app/.ssh /home/app/sshd \
    && printf '%s\n' \
        'Port 2222' \
        'HostKey /home/app/sshd/ssh_host_ed25519_key' \
        'PidFile /home/app/sshd/sshd.pid' \
        'AuthorizedKeysFile /home/app/.ssh/authorized_keys' \
        'PasswordAuthentication no' \
        'KbdInteractiveAuthentication no' \
        'PubkeyAuthentication yes' \
        'PermitRootLogin no' \
        > /home/app/sshd/sshd_config \
    && chmod 700 /home/app/.ssh \
    && chown -R app:app /home/app

USER app
WORKDIR /home/app

# Unprivileged SSH port
EXPOSE 2222

COPY --chown=app:app --chmod=755 entrypoint.sh /home/app/entrypoint.sh

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s CMD nc -z 127.0.0.1 2222 || exit 1

CMD ["/home/app/entrypoint.sh"]
