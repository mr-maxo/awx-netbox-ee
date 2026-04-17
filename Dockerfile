FROM quay.io/ansible/awx-ee:latest
RUN ansible-galaxy collection install "netbox.netbox>=3.12.0" -p /usr/share/ansible/collections
