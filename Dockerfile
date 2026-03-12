# Usar la imagen oficial de Ubuntu como base
FROM ubuntu:latest

# Actualizar repositorios e instalar SSH Server y Sudo
RUN apt-get update && apt-get install -y openssh-server sudo

# Configurar el directorio necesario para que corra el demonio SSH
RUN mkdir /var/run/sshd

# Crear el usuario 'ansible' sin forzar el UID 1000
RUN useradd -rm -d /home/ansible -s /bin/bash -g root -G sudo ansible

# Asignar la contraseña 'ansible' al usuario 'ansible'
RUN echo 'ansible:ansible' | chpasswd

# Dar privilegios sudo sin requerir contraseña al usuario 'ansible'
RUN echo "ansible ALL=(ALL) NOPASSWD: ALL" >> /etc/sudoers

# Exponer el puerto 22 para conexiones SSH
EXPOSE 22

# Iniciar el servidor SSH
CMD ["/usr/sbin/sshd", "-D"]