# awx-netbox-ee

Custom AWX Execution Environment based on `quay.io/ansible/awx-ee:latest` with the `netbox.netbox` collection pre-installed.

## Purpose

The default AWX EE does not include the `netbox.netbox` collection, which is required to use NetBox as a dynamic inventory source via `netbox.netbox.nb_inventory`. This image adds the collection so AWX inventory syncs work without vendoring the collection into your Ansible project.

## Image

```
ghcr.io/mr-maxo/awx-netbox-ee:latest
```

## Usage

In AWX, create an Execution Environment pointing to the image above and assign it to your NetBox inventory source.

## Rebuild

The image is rebuilt automatically every Monday via a scheduled GitHub Actions workflow to pick up collection updates.
