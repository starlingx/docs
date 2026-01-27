.. WARNING: Add no lines of text between the label immediately following
.. and the title.

.. _rook-migration-methods-83ce5f43f9f3:

======================
Rook Migration Methods
======================

.. content here

--------
Overview
--------

|prod| offers multiple migration options for moving from Bare Metal Ceph to
Rook Ceph. Every migration method introduces an application outage, as the
process involves removing Bare Metal Ceph and deploying Rook Ceph, which cannot
be done without a service interruption. 

.. note::
    
    Before the migration starts, |PVCs| must not be attached to any running pods and users must scale down their applications and wait until the migration is complete before scaling them back up. For other prerequisites, see :ref:`Rook Migration Prerequisites <rook-migration-prerequisites-4477c5bafa1f>`.

|AIO-SX|, |AIO-DX|, |AIO-DX| with Worker nodes, and Standard Systems with Controller Storage
support the following migration methods.

.. note::

   Standard Systems with Dedicated Storage Nodes support only **Cluster Redeploy** because the storage resides on dedicated nodes. This method wipes all storage devices and rebuilds the Ceph environment using Rook Ceph. No user data is preserved.

--------------------
In-Service Migration
--------------------

Preserves user data while converting |OSDs| from Filestore to Bluestore and
transitioning storage to Rook Ceph with controlled downtime. For AIO-SX systems:
    
- Requires at least two |OSDs| to proceed with migration.

- When operating with replica 1, AIO-SX systems must have sufficient free space
  to take an OSD out of service (mark it out/down).

- For AIO-DX and Standard Systems:

  Since these configurations always operate with at least replica 2, an entire
  host can be wiped and migrated in a single step.


.. rubric:: |proc| 

#. Migrate all disks from Filestore to Bluestore while the system is still
   running on Bare Metal Ceph.

#. Remove Bare Metal Ceph and back up the cluster configuration data.

#. Deploy a Rook Ceph Pacific (v16) cluster and rebuild the keyrings and mon
   database (monstore) using the old Bare Metal Ceph data.

#. Rebuild the filesystem in the Pacific-based Rook Ceph cluster.

#. Remove the Pacific Rook Ceph deployment while retaining the cluster configuration.

#. Install the Rook Ceph application running Reef (v18) and rebuild the
   keyrings and mon database (monstore) using the Pacific data.

#. Rebuild the filesystem in the Reef-based Rook Ceph cluster.

#. Recreate the persistent volumes.


-----------------------
Export/Import Migration
-----------------------
  
Preserves user data by exporting all Ceph data, redeploying Rook Ceph, then
restoring the data. This method provides a clean storage redeployment while
still maintaining data continuity.

.. rubric:: |proc| 

#. Export the |RBD| and CephFS data while running on Bare Metal Ceph,
   compressing the data as part of the process.

#. Remove Bare Metal Ceph, save the configuration details used by the
   deployment (monitors, OSD layout, and so on).

#. Install the Rook Ceph application running Reef (version 18), using the same
   configuration parameters previously used by Bare Metal Ceph.

#. Recreate the persistent volumes.

#. Import the compressed RBD and CephFS backups in the toolbox pod,
   decompressing the data during the import process.
    

--------------------------
Cluster Redeploy Migration
--------------------------

Performs a fast and clean transition to Rook Ceph without preserving user data.
All storage devices are wiped, and the user must redeploy applications that
interact with PVs/|PVCs|.

.. rubric:: |proc| 

#. Remove the existing Bare Metal Ceph environment. Since this migration does
   not preserve data, no configuration backup is necessary.

#. Deploy the Rook Ceph application running Reef (v18).

#. Recreate all |PVC| that will be used by applications.

#. For Standard Systems with Dedicated Storage Nodes, after the migration,
   existing storage nodes are reinstalled as worker nodes. These new workers
   are configured with resource reservations that allocate as much capacity as
   possible to the platform. 
   
   Details about the resource reservation of these new workers:

   - Processor 0:
     - Reserve two-thirds of the platform memory
     - Reserve all cores except one for the platform
   - Processor 1 (if present):
     - Reserve 1 GB of platform memory
     - Reserve 1 core for the platform

-------------------------------------------------
Advantages and Disadvantages of Migration Methods
-------------------------------------------------

+------------------------+-------------------------------------------------------------+------------------------------------------------------------------------------------------------------------------------------------+
| Migration Method       | Advantages                                                  | Disadvantages                                                                                                                      |
+========================+=============================================================+====================================================================================================================================+
| In-Service Migration   | • Keeps user data                                           | • AIO-SX requires at least 2 OSDs for migration.                                                                                   |
|                        | • Uses Ceph's very fast internal recovery mechanism to      | • Migration duration can be long because multiple steps require                                                                    |
|                        |   move data efficiently, especially with replica size ≥ 2   |   the cluster to settle; this is especially slow on replica size 1 (AIO-SX).                                                       |
|                        |                                                             | • Requires multiple Rook Ceph versions, since migration cannot go directly                                                         |
|                        |                                                             |   from Bare Metal Ceph (Nautilus) to Rook Ceph Reef; a temporary Rook Ceph Pacific                                                 |
|                        |                                                             |   deployment is needed.                                                                                                            |
+------------------------+-------------------------------------------------------------+------------------------------------------------------------------------------------------------------------------------------------+
| Export/Import          | • Upgrades directly to the latest Rook Ceph version         | • Compression and decompression times can significantly affect migration speed,                                                    |
|                        | • Suitable for smaller clusters                             |   depending on cluster data size.                                                                                                  |
|                        | • Preserves user data through backup                        | • Requires additional free space on the active controller's root disk to store the backup. The required space depends on the total |
|                        |                                                             |   data in the cluster; if compression cannot be achieved, the root disk must have enough free space to accommodate entire cluster  | 
|                        |                                                             |   data.                                                                                                                            | 
|                        |                                                             | • No parallelism in Ceph data export/import, making the method slower on large clusters.                                           |
+------------------------+-------------------------------------------------------------+------------------------------------------------------------------------------------------------------------------------------------+
| Cluster Redeploy       | • Uses the latest Rook Ceph version directly                | • User data is discarded.                                                                                                          |
|                        | • Fastest migration option                                  | • User must redeploy all workloads.                                                                                                |
+------------------------+-------------------------------------------------------------+------------------------------------------------------------------------------------------------------------------------------------+
  