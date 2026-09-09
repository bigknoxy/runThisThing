# Use a specific Alpine version for reproducibility
FROM alpine:3.24.2

# Install OpenSSH server and apply security patches
RUN apk update && apk upgrade --no-cache && apk add --no-cache openssh

# Set root password (change 'rootpassword' to a strong password)
RUN echo 'root:bob' | chpasswd

# Allow root login via SSH
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

# Expose SSH port
EXPOSE 22

# Start SSH service
CMD ["/usr/sbin/sshd", "-D"]
