FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    openssh-server \
    openssh-client \
    python3 \
    sudo \
    curl \
    && mkdir -p /run/sshd \
    && useradd -m -s /bin/bash ansible \
    && echo 'ansible ALL=(ALL) NOPASSWD:ALL' \
    > /etc/sudoers.d/ansible \
    && chmod 440 /etc/sudoers.d/ansible \
    && passwd -d ansible

EXPOSE 22 80

CMD ["/usr/sbin/sshd", "-D"]