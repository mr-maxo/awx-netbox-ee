FROM quay.io/ansible/awx-ee:latest
USER root
RUN HOME=/root ansible-galaxy collection install "netbox.netbox>=3.12.0" -p /usr/share/ansible/collections
USER 1000
