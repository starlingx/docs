.. WARNING: Add no lines of text between the label immediately following
.. and the title.

.. _confirmation-support-8f0f2784db15:

=================================
CLI Confirmation Support Commands
=================================

.. begin-cli-ref-listing

When the user runs any of the following commands, a confirmation request
message is prompted if the user CLI confirmation request feature is enabled.
For details on CLI confirmation feature, see :ref:`cliconfirmationsupport`.

**System Commands**

- ca-certificate-install
- ca-certificate-uninstall
- host-lock
- host-power-off
- host-reboot
- host-reinstall
- host-reset
- host-swact
- host-disk-wipe
- host-patch-reboot
- host-downgrade
- host-upgraded
- kube-host-cordon
- kube-host-upgrade
- kube-root-ca-host-update
- registry-image-delete
- application-delete
- application-remove
- host-label-remove
- interface-network-remove
- interface-datanetwork-remove
- device-image-remove
- host-device-label-remove
- host-fs-delete
- service-parameter-delete
- helm-override-delete
- host-delete
- host-if-delete
- network-delete
- host-addr-delete
- addrpool-delete
- host-route-delete
- datanetwork-delete
- host-lvg-delete
- host-pv-delete
- host-disk-partition-delete
- ceph-mon-delete
- host-stor-delete
- storage-backend-delete
- storage-tier-delete
- load-delete
- device-image-delete
- kube-upgrade-delete

**DCManager Commands**

- dcmanager fw-update-strategy apply
- dcmanager kube-rootca-update-strategy apply
- dcmanager kube-upgrade-strategy apply
- dcmanager patch-strategy apply
- dcmanager prestage-strategy apply
- dcmanager sw-deploy-strategy apply
- dcmanager fw-update-strategy delete
- dcmanager kube-rootca-update-strategy delete
- dcmanager kube-upgrade-strategy delete
- dcmanager patch-strategy delete
- dcmanager prestage-strategy delete
- dcmanager strategy-config delete
- dcmanager patch-strategy-config delete
- dcmanager subcloud delete
- dcmanager subcloud deploy delete
- dcmanager subcloud-group delete
- dcmanager subcloud-peer-group delete
- dcmanager system-peer delete
- dcmanager subcloud unmanage
- dcmanager subcloud reconfig
- dcmanager subcloud reinstall
- dcmanager subcloud update
- dcmanager subcloud-backup restore
- dcmanager subcloud-backup delete
- dcmanager subcloud redeploy
- dcmanager subcloud deploy config

**SW-Manager Commands**

- sw-manager sw-deploy-strategy apply
- sw-manager fw-update-strategy apply
- sw-manager kube-upgrade-strategy apply
- sw-manager kube-rootca-update-strategy apply
- sw-manager system-config-update-strategy apply
- sw-manager sw-deploy-strategy abort
- sw-manager fw-update-strategy abort
- sw-manager kube-upgrade-strategy abort
- sw-manager kube-rootca-update-strategy abort
- sw-manager system-config-update-strategy abort

**Fault Management Commands**

- alarm-delete
- event-suppress
- event-unsuppress
- event-unsuppress-all

For the list of other commands such as ``dcmanager``, ``fm``, ``sw-manager``,
``system``, see `CLI Reference <https://docs.starlingx.io/cli_ref/index.html>`__.

.. end-cli-ref-listing