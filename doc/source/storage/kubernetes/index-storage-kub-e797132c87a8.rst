.. _index-storage-kub-e797132c87a8:

.. include:: /_includes/toc-title-storage-kub.rest

.. only:: partner

   .. include:: /storage/index-storage-6cd708f1ada9.rst
      :start-after: kub-begin
      :end-before: kub-end

--------
Overview
--------

.. toctree::
   :maxdepth: 1

   storage-configuration-storage-resources
   disk-naming-conventions

---------------------------------------------
Disks, Partitions, Volumes, and Volume Groups
---------------------------------------------

*************************
Work with Disk Partitions
*************************

.. toctree::
   :maxdepth: 1

   work-with-disk-partitions
   identify-space-available-for-partitions
   list-partitions
   view-details-for-a-partition
   add-a-partition
   increase-the-size-of-a-partition
   delete-a-partition

*****************************
Work with Local Volume Groups
*****************************

.. toctree::
   :maxdepth: 1

   work-with-local-volume-groups
   local-volume-groups-cli-commands
   increase-the-size-for-lvm-local-volumes-on-controller-filesystems

**************************
Work with Physical Volumes
**************************

.. toctree::
   :maxdepth: 1

   work-with-physical-volumes
   add-a-physical-volume
   list-physical-volumes
   view-details-for-a-physical-volume
   delete-a-physical-volume

----------------
Storage Backends
----------------

.. toctree::
   :maxdepth: 1

   storage-backends
   configure-the-internal-ceph-storage-backend
   configure-an-external-netapp-deployment-as-the-storage-backend
   uninstall-the-netapp-backend
   upgrade-the-netapp-trident-software-c5ec64d213d3

----------------
Controller Hosts
----------------

.. toctree::
   :maxdepth: 1

   controller-hosts-storage-on-controller-hosts
   ceph-cluster-on-a-controller-host
   increase-controller-filesystem-storage-allotments-using-horizon
   increase-controller-filesystem-storage-allotments-using-the-cli

------------
Worker Hosts
------------

.. toctree::
   :maxdepth: 1

   storage-configuration-storage-on-worker-hosts
   increase-worker-filesystem-storage-allotments-using-the-cli-da92e5d15a69

-------------
Storage Hosts
-------------

.. toctree::
   :maxdepth: 1

   storage-hosts-storage-on-storage-hosts
   replication-groups

.. _configure-ceph-osds-on-a-host:

-----------------------------
Configure Ceph OSDs on a Host
-----------------------------

.. toctree::
   :maxdepth: 1

   ceph-storage-pools
   osd-replication-factors-journal-functions-and-storage-tiers
   storage-functions-osds-and-ssd-backed-journals
   add-ssd-backed-journals-using-horizon
   add-ssd-backed-journals-using-the-cli
   add-a-storage-tier-using-the-cli
   provision-storage-on-a-controller-or-storage-host-using-horizon
   provision-storage-on-a-storage-host-using-the-cli
   optimization-with-a-large-number-of-osds-df2169096946
   replace-osds-and-journal-disks
   replace-osds-on-a-standard-system-f3b1e376304c
   replace-osds-on-an-aio-dx-system-319b0bc2f7e6
   replace-osds-on-an-aio-sx-multi-disk-system-b4ddd1c1257c
   replace-osds-on-an-aio-sx-single-disk-system-without-backup-951eefebd1f2
   replace-osds-on-an-aio-sx-single-disk-system-with-backup-770c9324f372


---------------------
Rook Ceph Application
---------------------

.. toctree::
   :maxdepth: 1

   install-rook-ceph-a7926a1f9b70
   uninstall-rook-ceph-cbb046746782
   rook-ceph-osd-management-674d728af874
   deployment-models-for-rook-ceph-b855bd0108cf
   performance-configurations-rook-ceph-9e719a652b02
   host-delete-of-a-rook-ceph-cluster-member-d4892a8f4364
   rook-ceph-tiers-and-chassis-8fa30418f919


---------------------------------
Bare-Metal to Rook Ceph Migration
---------------------------------

.. toctree::
   :maxdepth: 1

   rook-migration-prerequisites-4477c5bafa1f
   rook-migration-methods-83ce5f43f9f3
   rook-migration-using-cli-and-api-d149c398c99e
   rook-migration-playbooks-cddcbeefee49
   rook-migration-recommendations-8243a67cf12d

-------------------------
Persistent Volume Support
-------------------------

.. toctree::
   :maxdepth: 1

   about-persistent-volume-support

***************
RBD Provisioner
***************

.. toctree::
   :maxdepth: 1

   default-behavior-of-the-rbd-provisioner
   storage-configuration-create-readwriteonce-persistent-volume-claims
   storage-configuration-mount-readwriteonce-persistent-volumes-in-containers
   install-additional-rbd-provisioners
   create-rbd-volume-snapshot-class-0318eed94b92

****************************
Ceph File System Provisioner
****************************

.. toctree::
   :maxdepth: 1

   default-behavior-of-the-cephfs-provisioner
   create-readwritemany-persistent-volume-claims
   mount-readwritemany-persistent-volumes-in-containers
   create-cephfs-volume-snapshot-class-92f4ad13d166

************************************
Dell Storage File System Provisioner
************************************

.. toctree::
   :maxdepth: 1

   dell-storage-backend-28f5771e6d9b
   configure-powerstore-csi-backend-02af0aa983b0
   configure-powerflex-csi-backend-20a371e4f7d3
   configure-powermax-csi-backend-7b6e65e3a811
   configure-powerscale-csi-backend-aa6a128c0b44
   configure-unity-xt-csi-backend-c1abbbd371dc
   configure-dell-storage-csms-937563b7bb36
   dell-storage-snapshots-46916ac34bf0

----------------------------
Storage-Related CLI Commands
----------------------------

.. toctree::
   :maxdepth: 1

   storage-configuration-storage-related-cli-commands

---------------------
Storage Usage Details
---------------------

.. toctree::
   :maxdepth: 1

   storage-usage-details-storage-utilization-display
   view-storage-utilization-using-horizon
