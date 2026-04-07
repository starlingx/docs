.. WARNING: Add no lines of text between the label immediately following
.. and the title.

.. _external-storage-backend-for-openstack-10feb033ba27:

==========================================================
Configure an External NetApp Storage Backend for OpenStack
==========================================================

.. rubric:: |context|

This section describes the end-to-end process for deploying |prod-os| with
NetApp as the storage backend, including configuring the appropriate NetApp
storage type (|FC|, |iSCSI|, or |NFS|) for |prod| installation, applying
the required overrides for |prod-os|, and verifying core OpenStack services
through storage operations in Glance, Nova, and Cinder.


.. contents::
   :local:
   :depth: 1


.. _nfs-based-baseline-procedure:

----------------------------------
Configure NetApp NFS-Based Storage 
----------------------------------

Use this procedure for deploying |prod-os| with NetApp |NFS| as the storage
backend for all OpenStack services. 

Use this procedure as a baseline when configuring other NetApp storage types.
Subsequent sections cover advanced configurations, detailed references for
individual services, alternative storage types, and multi-protocol
configurations.

.. rubric:: |prereq|

* Ensure the NetApp prerequisites are met. For more information, see :ref:`NetApp External Storage Prerequisites <netapp-external-storage-prerequisites-6c98fbe65dfd>`.

* Replace the placeholder values in this section with the values specific to
  your environment:

.. table:: Table 1. Placeholder Values for NetApp Storage Types
    :widths: auto

    +---------------------------+--------------------------------------+--------------------------------------------------------------+
    | Placeholder               | Description                          | Example value                                                |
    +===========================+======================================+==============================================================+
    | <DATA_LIF>                | NetApp NFS Data |LIF| address        | [fd00:aa:bb:dd::3] or 192.168.2.10                           |
    +---------------------------+--------------------------------------+--------------------------------------------------------------+
    | <CINDER_VOL_SHARE>        | NFS export for Cinder volumes        | [fd00:aa:bb:dd::3]:/openstack_volumes                        |
    +---------------------------+--------------------------------------+--------------------------------------------------------------+
    | <CINDER_BACKUP_SHARE>     | NFS export for Cinder backups        | [fd00:aa:bb:dd::3]:/openstack_volumes_backups                |
    +---------------------------+--------------------------------------+--------------------------------------------------------------+
    | <NOVA_NFS_SERVER> [1]_    | NFS server for Nova ephemeral        | 192.168.2.20                                                 |
    +---------------------------+--------------------------------------+--------------------------------------------------------------+
    | <NOVA_NFS_PATH>           | NFS export path for Nova             | /openstack_instances                                         |
    +---------------------------+--------------------------------------+--------------------------------------------------------------+
    
.. [1] For |NFS| backends, Nova ephemeral storage can be configured as a direct
    NFS share mount instead of a |PVC|. This configuration is not supported in
    IPv6 environments. 


.. rubric:: |proc|

#. Create Helm YAML override files. Create five YAML files , one per Helm chart
   that needs NetApp configuration.

   Each OpenStack service is configured through Helm chart user overrides.
   Create a YAML file with the desired overrides for each chart, then apply the
   overrides before deploying the |prod-os| application.

   ``mariadb.yaml``

   .. code-block:: yaml

      storage_conf:
        volume_storage_class_priority:
          - netapp-nfs

   ``rabbitmq.yaml``

   .. code-block:: yaml

      storage_conf:
        volume_storage_class_priority:
          - netapp-nfs

   ``cinder.yaml``

   .. code-block:: yaml

      storage_conf:
        volume_storage_class_priority:
          - netapp-nfs
        backup_storage_class_priority:
          - netapp-nfs
      conf:
        nfs_shares: |
          <CINDER_VOL_SHARE>
        cinder:
          DEFAULT:
            backup_share: "<CINDER_BACKUP_SHARE>"

   ``glance.yaml``

   .. code-block:: yaml

      storage_conf:
        volume_storage_class_priority:
          - cinder

   ``nova.yaml``

   .. code-block:: yaml

      storage_conf:
        volume_storage_class_priority:
          - nfs
        nfs_shares:
          server: "<NOVA_NFS_SERVER>"
          path: <NOVA_NFS_PATH>

#. Initialize the platform environment.

   .. code-block:: bash

      $ source /etc/platform/openrc

#. Apply overrides for infrastructure charts.

   .. parsed-literal::

      $ system helm-override-update --reuse-values --values mariadb.yaml |prod-abbr|-openstack mariadb openstack
      $ system helm-override-update --reuse-values --values rabbitmq.yaml |prod-abbr|-openstack rabbitmq openstack

#. Apply overrides for OpenStack service charts.

   .. parsed-literal::

      $ system helm-override-update --reuse-values --values cinder.yaml |prod-abbr|-openstack cinder openstack
      $ system helm-override-update --reuse-values --values glance.yaml |prod-abbr|-openstack glance openstack
      $ system helm-override-update --reuse-values --values nova.yaml |prod-abbr|-openstack nova openstack

   Use the ``--reuse-values`` option whenever you update chart overrides to
   preserve any previously configured values.

#. Verify each chart has the expected overrides.

   .. parsed-literal::

      $ system helm-override-show |prod-abbr|-openstack mariadb openstack
      $ system helm-override-show |prod-abbr|-openstack rabbitmq openstack
      $ system helm-override-show |prod-abbr|-openstack cinder openstack
      $ system helm-override-show |prod-abbr|-openstack glance openstack
      $ system helm-override-show |prod-abbr|-openstack nova openstack

#. Apply the |prod-os| application.

   .. parsed-literal::

      $ system application-apply |prod-abbr|-openstack

#. Verify application status.
   
   .. parsed-literal::

      $ system application-show |prod-abbr|-openstack

   Confirm that the application status is ``applied``.

----------------------------------------
Configure Other NetApp Storage Protocols
----------------------------------------

Use the NFS-based baseline procedure in :ref:`Configure NetApp NFS-Based Storage
<nfs-based-baseline-procedure>` as a template when configuring NetApp |iSCSI| or
|FC| storage.

When using the procedure for iSCSI or FC, apply the following changes:

* Replace ``netapp-nfs`` with ``netapp-iscsi`` or ``netapp-fc`` in
  ``volume_storage_class_priority`` lists.

* For Cinder configurations using iSCSI or FC:

  * Remove the ``nfs_shares`` configuration field.
  * Keep `netapp-nfs` selected at ``backup_storage_class_priority``. Selecting
    ``netapp-fc|netapp-iscsi`` for Cinder backups will result in backups being
    stored into ``netapp-fc|netapp-iscsi`` PVC, which is supported but not
    recommended.

.. code-block:: yaml

   storage_conf:
     volume_storage_class_priority:
       - <netapp-iscsi|netapp-fc>
     backup_storage_class_priority:
       - netapp-nfs
   conf:
     cinder:
       DEFAULT:
         backup_share: "<CINDER_BACKUP_SHARE>"

* Review the :ref:`Supported Storage Combinations
  <supported-storage-combination-acf3266d0851>` table to confirm supported
  storage combinations.

For protocol-specific override examples and service-level details, refer to the
individual configuration sections for Cinder, Glance, and Nova.


.. _post-apply-verification:

-----------------------------------
Verify NetApp Storage Configuration
-----------------------------------

After deploying |prod-os| with NetApp NFS, verify that OpenStack services use
NetApp as their storage backend.

.. rubric:: |proc|

#. Verify infrastructure PVCs (MariaDB/RabbitMQ).

   .. code-block:: bash

      $ kubectl -n openstack get pvc | grep -E "mariadb|rabbitmq"

   If any |PVC| remains in the PENDING state, see :ref:`PVC Stuck in Pending State<pvc_pending_state>` to troubleshoot the issue.

#. Verify Cinder backends.
   
   .. code-block:: bash

      $ openstack volume type list
      $ openstack volume service list

   Confirm that the NetApp backends (for example, netapp-nfs, netapp-iscsi, and
   netapp-fc) appear in the output and that all listed services are ``UP``. If
   any of the services are ``DOWN``, see :ref:`Cinder Volume or Backup Pod
   Errors<cinder_volume_errors>` to troubleshoot the issue.

#. Test volume creation.

   .. code-block:: bash

      $ openstack volume create --size 1 --type netapp-nfs test-nfs-vol
      $ openstack volume show test-nfs-vol
   
   Verify that the volume status is ``available``.

#. Test Cinder volume backup.

   .. code-block:: bash

      $ openstack volume backup create --name test-backup test-nfs-vol
      $ openstack volume backup show test-backup
   
   Verify the status is displayed as "available".

#. Test Glance.

   .. code-block:: bash

      $ openstack image create --disk-format qcow2 --container-format bare \
        --file <IMAGE_FILE> test-image
      openstack image show test-image

   Verify the status is displayed as "active".

#. Test Nova instance launch.

   .. code-block:: bash

      $ openstack server create --flavor <FLAVOR> --image test-image \
        --network <NETWORK> test-vm
      openstack server show test-vm
   
   Verify the status is displayed as "ACTIVE".

