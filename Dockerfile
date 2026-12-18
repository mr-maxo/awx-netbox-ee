FROM quay.io/ansible/awx-ee:latest
USER root
RUN HOME=/root ansible-galaxy collection install \
      "netbox.netbox>=3.12.0" \
      "community.general>=9.0.0" \
      "community.crypto>=2.0.0" \
      "community.hashi_vault>=6.0.0" \
      "ansible.posix>=1.5.0" \
      -p /usr/share/ansible/collections
ENV ANSIBLE_COLLECTIONS_PATH=/usr/share/ansible/collections
ENV ANSIBLE_TRANSFORM_INVALID_GROUP_CHARS=ignore
ENV ANSIBLE_RESERVED_VARIABLE_NAMES=[]
USER 1000
