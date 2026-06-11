FROM quay.io/ansible/awx-ee:latest
USER root
RUN HOME=/root ansible-galaxy collection install \
      "netbox.netbox>=3.12.0" \
      "community.general>=9.0.0" \
      "community.hashi_vault>=6.0.0" \
      "ansible.posix>=1.5.0" \
      -p /usr/share/ansible/collections
USER 1000
