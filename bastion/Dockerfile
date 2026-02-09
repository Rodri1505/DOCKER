FROM ubuntu:22.04
# Evitar preguntas interactivas
ENV DEBIAN_FRONTEND=noninteractive
# Instalar OpenSSH y sudo
RUN apt update && apt install -y openssh-server sudo \
 iputils-ping \
 iproute2 \
 net-tools \
 && mkdir -p /var/run/sshd
# Crear usuario inicial del bastion
RUN useradd -m -s /bin/bash bastion-admin && \
 echo "bastion-admin ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers
# Garantizar existencia y permisos del home (incluso si /home es volumen)
RUN mkdir -p /home/bastion-admin && \
 chown -R bastion-admin:bastion-admin /home/bastion-admin
# Activar SSH
CMD ["/usr/sbin/sshd", "-D"]