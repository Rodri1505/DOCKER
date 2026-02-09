FROM pschiffe/pcs
# Paquetes mínimos (curl + python) para el servicio HTTP funcional.
# Esto intenta dnf, luego yum, luego apt-get, para soportar variaciones del base.
RUN (command -v dnf && dnf -y install python3 curl && dnf clean all) || \
(command -v yum && yum -y install python3 curl && yum clean all) || \
(command -v apt-get && apt-get update && apt-get -y install python3 curl && rm -rf /var/lib/apt/lists/*) || true
# Password de laboratorio para pcsd (usuario: hacluster). SOLO LAB.
RUN echo "hacluster:hacluster" | chpasswd
# Servidor HTTP simple con endpoints /login y /health
COPY login_server.py /opt/login_server.py
COPY login-http.service /etc/systemd/system/login-http.service
# Asegura que systemd vea el unit
RUN systemctl daemon-reload || true
CMD ["/sbin/init"]
