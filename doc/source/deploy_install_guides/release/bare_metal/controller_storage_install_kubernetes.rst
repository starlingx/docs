|hideable|

.. Greg updates required for -High Security Vulnerability Document Updates

.. _controller_storage_install_kubernetes_r7:

===============================================================
Install Kubernetes Platform on Standard with Controller Storage
===============================================================

.. contents:: |minitoc|
   :local:
   :depth: 1

.. only:: partner

   .. include:: /_includes/install-kubernetes-null-labels.rest

--------
Overview
--------

.. _std-installation-prereqs:

.. include:: /shared/_includes/desc_controller_storage.txt

.. include:: /deploy_install_guides/release/bare_metal/automated-install-note--09dff208a9c6.rst 

.. _installation-prereqs-std:

-----------------------------
Minimum hardware requirements
-----------------------------

.. only:: starlingx

   .. tabs::

      .. group-tab:: Bare Metal

         .. include:: /shared/_includes/prepare-servers-for-installation-91baad307173.rest
            :start-after: begin-min-hw-reqs-std
            :end-before: end-min-hw-reqs-std

      .. group-tab:: Virtual

         .. include:: /shared/_includes/physical_host_req.txt

.. only:: partner

   .. include:: /shared/_includes/prepare-servers-for-installation-91baad307173.rest
      :start-after: begin-min-hw-reqs-std
      :end-before: end-min-hw-reqs-std

..   .. figure:: /shared/figures/deploy_install_guides/starlingx-deployment-options-controller-storage.png
..      :width: 800

..      Controller storage deployment configuration

.. _installation-prereqs-standard:

--------------------------
Installation Prerequisites
--------------------------

.. only:: starlingx

   .. tabs::

      .. group-tab:: Bare Metal

         .. include:: /shared/_includes/installation-prereqs.rest
            :start-after: begin-install-prereqs
            :end-before: end-install-prereqs

      .. group-tab:: Virtual

         Several pre-requisites must be completed prior to starting the |prod|
         installation.

         Before attempting to install |prod|, ensure that you have the the
         |prod| host installer ISO image file.

         Get the latest |prod| ISO from the `StarlingX mirror
         <https://mirror.starlingx.cengn.ca/mirror/starlingx/release/latest_release/debian/monolithic/outputs/iso/>`__.
         Alternately, you can get an older release ISO from `here <https://mirror.starlingx.cengn.ca/mirror/starlingx/release/>`__.

.. only:: partner

   .. include:: /shared/_includes/installation-prereqs.rest
      :start-after: begin-install-prereqs
      :end-before: end-install-prereqs

.. _std-storage-prep-servers:

--------------------------------
Prepare Servers for Installation
--------------------------------

.. only:: starlingx

   .. tabs::

      .. group-tab:: Bare Metal

         .. include:: /shared/_includes/prepare-servers-for-installation-91baad307173.rest
            :start-after: start-prepare-servers-common
            :end-before: end-prepare-servers-common

      .. group-tab:: Virtual

         .. note::

             The following commands for host, virtual environment setup, and
             host power-on use KVM / virsh for virtual machine and |VM|
             management technology. For an alternative virtualization
             environment, see: :ref:`Install StarlingX in VirtualBox
             <install_virtualbox>`.

         #. Prepare virtual environment.

            Set up virtual platform networks for virtual deployment:

            ::

              bash setup_network.sh

         #. Prepare virtual servers.

            Create the XML definitions for the virtual servers required by this
            configuration option. This will create the XML virtual server
            definition for:

            * controllerstorage-controller-0
            * controllerstorage-controller-1
            * controllerstorage-worker-0
            * controllerstorage-worker-1

            The following command will start/virtually power on:

            * The 'controllerstorage-controller-0' virtual server
            * The X-based graphical virt-manager application

            ::

              bash setup_configuration.sh -c controllerstorage -i ./bootimage.iso

            If there is no X-server present errors will occur and the X-based
            GUI for the virt-manager application will not start. The
            virt-manager GUI is not absolutely required and you can safely
            ignore errors and continue.

.. only:: partner

   .. include:: /shared/_includes/prepare-servers-for-installation-91baad307173.rest
      :start-after: start-prepare-servers-common
      :end-before: end-prepare-servers-common


--------------------------------
Install Software on Controller-0
--------------------------------

.. only:: starlingx

   .. tabs::

      .. group-tab:: Bare Metal

         .. include:: /shared/_includes/inc-install-software-on-controller.rest
            :start-after: incl-install-software-controller-0-standard-start
            :end-before: incl-install-software-controller-0-standard-end

      .. group-tab:: Virtual

         In the last step of :ref:`std-storage-prep-servers`, the
         controller-0 virtual server 'controllerstorage-controller-0' was
         started by the :command:`setup_configuration.sh` command.

         On the host, attach to the console of virtual controller-0 and select
         the appropriate installer menu options to start the non-interactive
         install of StarlingX software on controller-0.

         .. note::

            When entering the console, it is very easy to miss the first
            installer menu selection. Use ESC to navigate to previous menus, to
            ensure you are at the first installer menu.

         ::

           virsh console controllerstorage-controller-0

         Make the following menu selections in the installer:

         #. First menu: Select 'Standard Controller Configuration'
         #. Second menu: Select 'Serial Console'

         Wait for the non-interactive install of software to complete and for
         the server to reboot. This can take 5-10 minutes depending on the
         performance of the host machine.

.. only:: partner

   .. include:: /shared/_includes/inc-install-software-on-controller.rest
      :start-after: incl-install-software-controller-0-standard-start
      :end-before: incl-install-software-controller-0-standard-end

--------------------------------
Bootstrap system on controller-0
--------------------------------

.. only:: starlingx

   .. tabs::

      .. group-tab:: Bare Metal

         .. include:: /shared/_includes/incl-bootstrap-sys-controller-0-standard.rest
            :start-after: incl-bootstrap-sys-controller-0-standard-start
            :end-before: incl-bootstrap-sys-controller-0-standard-end

      .. group-tab:: Virtual

         .. include:: /shared/_includes/incl-bootstrap-controller-0-virt-controller-storage-start.rest
            :start-after: incl-bootstrap-controller-0-virt-controller-storage-start:
            :end-before: incl-bootstrap-controller-0-virt-controller-storage-end:

.. only:: partner

   .. include:: /shared/_includes/incl-bootstrap-sys-controller-0-standard.rest
      :start-after: incl-bootstrap-sys-controller-0-standard-start
      :end-before: incl-bootstrap-sys-controller-0-standard-end


----------------------
Configure controller-0
----------------------

.. only:: starlingx

   .. tabs::

      .. group-tab:: Bare Metal

         .. include:: /shared/_includes/incl-config-controller-0-storage.rest
            :start-after: incl-config-controller-0-storage-start
            :end-before: incl-config-controller-0-storage-end

      .. group-tab:: Virtual

         .. include:: /shared/_includes/incl-config-controller-0-virt-controller-storage.rest
            :start-after: incl-config-controller-0-virt-controller-storage-start:
            :end-before: incl-config-controller-0-virt-controller-storage-end:

.. only:: partner

   .. include:: /shared/_includes/incl-config-controller-0-storage.rest
      :start-after: incl-config-controller-0-storage-start
      :end-before: incl-config-controller-0-storage-end


.. only:: openstack

   *************************************
   OpenStack-specific host configuration
   *************************************

   .. important::

      These steps are required only if the |prod-os| application
      (|prefix|-openstack) will be installed.

   .. only:: starlingx

      .. tabs::

         .. group-tab:: Bare Metal

            .. include:: /shared/_includes/controller_storage_install_kubernetes.rest
               :start-after: begin-openstack-specific-host-configs-bare-metal
               :end-before: end-openstack-specific-host-configs-bare-metal

         .. group-tab:: Virtual

            .. important::

               This step is required only if the StarlingX OpenStack application
               (|prefix|-openstack) will be installed.

            #. **For OpenStack only:** Assign OpenStack host labels to
               controller-0 in support of installing the |prefix|-openstack
               manifest/helm-charts later:

               ::

                system host-label-assign controller-0 openstack-control-plane=enabled

            #. **For OpenStack only:** A vSwitch is required.

               The default vSwitch is containerized OVS that is packaged with
               the |prefix|-openstack manifest/helm-charts. StarlingX provides
               the option to use OVS-DPDK on the host, however, in the virtual
               environment OVS-DPDK is NOT supported, only OVS is supported.
               Therefore, simply use the default OVS

.. only:: openstack

   .. only:: partner

      .. include:: /shared/_includes/controller_storage_install_kubernetes.rest
         :start-after: begin-openstack-specific-host-configs-bare-metal
         :end-before: end-openstack-specific-host-configs-bare-metal

-------------------
Unlock controller-0
-------------------

Unlock controller-0 in order to bring it into service:

::

  system host-unlock controller-0

Controller-0 will reboot in order to apply configuration changes and come into
service. This can take 5-10 minutes, depending on the performance of the host
machine.

.. only:: openstack

   * **For OpenStack only:** Due to the additional openstack services'
     containers running on the controller host, the size of the docker
     filesystem needs to be increased from the default size of 30G to 60G.

     .. code-block:: bash

          # check existing size of docker fs
          system host-fs-list controller-0
          # check available space (Avail Size (GiB)) in cgts-vg LVG where docker fs is located
          system host-lvg-list controller-0
          # if existing docker fs size + cgts-vg available space is less than
          # 60G, you will need to add a new disk to cgts-vg.

             # Get device path of BOOT DISK
             system host-show controller-0 | fgrep rootfs

             # Get UUID of ROOT DISK by listing disks
             system host-disk-list controller-0

             # Add new disk to 'cgts-vg' local volume group
             system host-pv-add controller-0 cgts-vg <DISK_UUID>
             sleep 10    # wait for disk to be added

             # Confirm the available space and increased number of physical
             # volumes added to the cgts-vg colume group
             system host-lvg-list controller-0

          # Increase docker filesystem to 60G
          system host-fs-modify controller-0 docker=60

-------------------------------------------------
Install software on controller-1 and worker nodes
-------------------------------------------------

.. only:: starlingx

   .. tabs::

      .. group-tab:: Bare Metal

         .. include:: /shared/_includes/controller_storage_install_kubernetes.rest
            :start-after: start-install-sw-on-controller-0-and-workers-standard-with-storage
            :end-before: end-install-sw-on-controller-0-and-workers-standard-with-storage

      .. group-tab:: Virtual

         #. On the host, power on the controller-1 virtual server,
            'controllerstorage-controller-1'. It will automatically attempt to
            network boot over the management network:

            ::

               virsh start controllerstorage-controller-1

         #. Attach to the console of virtual controller-1:

            ::

               virsh console controllerstorage-controller-1

            As the controller-1 |VM| boots, a message appears on its console
            instructing you to configure the personality of the node.

         #. On console of virtual controller-0, list hosts to see the newly
            discovered controller-1 host (hostname=None):

            ::

               system host-list
               +----+--------------+-------------+----------------+-------------+--------------+
               | id | hostname     | personality | administrative | operational | availability |
               +----+--------------+-------------+----------------+-------------+--------------+
               | 1  | controller-0 | controller  | unlocked       | enabled     | available    |
               | 2  | None         | None        | locked         | disabled    | offline      |
               +----+--------------+-------------+----------------+-------------+--------------+

         #. On virtual controller-0, using the host id, set the personality of
            this host to 'controller':

            ::

               system host-update 2 personality=controller

            This initiates the install of software on controller-1. This can take
            5-10 minutes, depending on the performance of the host machine.

         #. While waiting on the previous step to complete, start up and set the
            personality for 'controllerstorage-worker-0' and
            'controllerstorage-worker-1'. Set the personality to 'worker' and
            assign a unique hostname for each.

            For example, start 'controllerstorage-worker-0' from the host:

            ::

               virsh start controllerstorage-worker-0

            Wait for new host (hostname=None) to be discovered by checking
            ``system host-list`` on virtual controller-0:

            ::

               system host-update 3 personality=worker hostname=worker-0

            Repeat for 'controllerstorage-worker-1'. On the host:

            ::

               virsh start controllerstorage-worker-1

            And wait for new host (hostname=None) to be discovered by checking
            ``system host-list`` on virtual controller-0:

            ::

               system host-update 4 personality=worker hostname=worker-1

            .. only:: starlingx

              .. Note::

                 A node with Edgeworker personality is also available. See
                 :ref:`deploy-edgeworker-nodes` for details.

         #. Wait for the software installation on controller-1, worker-0, and
            worker-1 to complete, for all virtual servers to reboot, and for all
            to show as locked/disabled/online in 'system host-list'.

            ::

               system host-list
               +----+--------------+-------------+----------------+-------------+--------------+
               | id | hostname     | personality | administrative | operational | availability |
               +----+--------------+-------------+----------------+-------------+--------------+
               | 1  | controller-0 | controller  | unlocked       | enabled     | available    |
               | 2  | controller-1 | controller  | locked         | disabled    | online       |
               | 3  | worker-0     | worker      | locked         | disabled    | online       |
               | 4  | worker-1     | worker      | locked         | disabled    | online       |
               +----+--------------+-------------+----------------+-------------+--------------+

.. only:: partner

   .. include:: /shared/_includes/controller_storage_install_kubernetes.rest
      :start-after: start-install-sw-on-controller-0-and-workers-standard-with-storage
      :end-before: end-install-sw-on-controller-0-and-workers-standard-with-storage



----------------------
Configure controller-1
----------------------

.. only:: starlingx

   .. tabs::

      .. group-tab:: Bare Metal

         .. include:: /shared/_includes/incl-config-controller-1.rest
            :start-after: incl-config-controller-1-start:
            :end-before: incl-config-controller-1-end:


      .. group-tab:: Virtual

         .. include:: /shared/_includes/incl-config-controller-1-virt-controller-storage.rest
            :start-after: incl-config-controller-1-virt-controller-storage-start
            :end-before: incl-config-controller-1-virt-controller-storage-end

.. only:: partner

   .. include:: /shared/_includes/incl-config-controller-1.rest
      :start-after: incl-config-controller-1-start:
      :end-before: incl-config-controller-1-end:

-------------------
Unlock controller-1
-------------------

.. incl-unlock-controller-1-start:
.. incl-unlock-controller-1-virt-controller-storage-start:

Unlock controller-1 in order to bring it into service:

::

  system host-unlock controller-1

Controller-1 will reboot in order to apply configuration changes and come into
service. This can take 5-10 minutes, depending on the performance of the host
machine.

.. only:: openstack

   * **For OpenStack only:** Due to the additional openstack services’ containers
     running on the controller host, the size of the docker filesystem needs to be
     increased from the default size of 30G to 60G.

     .. code-block:: bash

          # check existing size of docker fs
          system host-fs-list controller-1
          # check available space (Avail Size (GiB)) in cgts-vg LVG where docker fs is located
          system host-lvg-list controller-1
          # if existing docker fs size + cgts-vg available space is less than
          # 80G, you will need to add a new disk to cgts-vg.

             # Get device path of BOOT DISK
             system host-show controller-1 | fgrep rootfs

             # Get UUID of ROOT DISK by listing disks
             system host-disk-list controller-1

             # Add new disk to 'cgts-vg' local volume group
             system host-pv-add controller-1 cgts-vg <DISK_UUID>
             sleep 10    # wait for disk to be added

             # Confirm the available space and increased number of physical
             # volumes added to the cgts-vg colume group
             system host-lvg-list controller-1

          # Increase docker filesystem to 60G
          system host-fs-modify controller-1 docker=60

.. incl-unlock-controller-1-end:
.. incl-unlock-controller-1-virt-controller-storage-end:

.. include:: /_includes/bootstrapping-and-deploying-starlingx.rest

----------------------
Configure worker nodes
----------------------

.. only:: starlingx

   .. tabs::

      .. group-tab:: Bare Metal

         .. include:: /shared/_includes/controller_storage_install_kubernetes.rest
            :start-after: start-config-worker-nodes-std-with-storage-bare-metal
            :end-before: end-config-worker-nodes-std-with-storage-bare-metal

      .. group-tab:: Virtual

         On virtual controller-0:

         #. Add the third Ceph monitor to a worker node:

            (The first two Ceph monitors are automatically assigned to
            controller-0 and controller-1.)

            ::

              system ceph-mon-add worker-0

         #. Wait for the worker node monitor to complete configuration:

            ::

              system ceph-mon-list
              +--------------------------------------+-------+--------------+------------+------+
              | uuid                                 | ceph_ | hostname     | state      | task |
              |                                      | mon_g |              |            |      |
              |                                      | ib    |              |            |      |
              +--------------------------------------+-------+--------------+------------+------+
              | 64176b6c-e284-4485-bb2a-115dee215279 | 20    | controller-1 | configured | None |
              | a9ca151b-7f2c-4551-8167-035d49e2df8c | 20    | controller-0 | configured | None |
              | f76bc385-190c-4d9a-aa0f-107346a9907b | 20    | worker-0     | configured | None |
              +--------------------------------------+-------+--------------+------------+------+

         #. Assign the cluster-host network to the MGMT interface for the worker
            nodes:

            (Note that the MGMT interfaces are partially set up automatically by
            the network install procedure.)

            .. code-block:: bash

              for NODE in worker-0 worker-1; do
                 system interface-network-assign $NODE mgmt0 cluster-host
              done


         #. Configure data interfaces for worker nodes.

            .. important::

               This step is required only if the StarlingX OpenStack application
               (|prefix|-openstack) will be installed.

               1G Huge Pages are not supported in the virtual environment and there is no
               virtual NIC supporting SRIOV. For that reason, data interfaces are not
               applicable in the virtual environment for the Kubernetes-only scenario.

            For OpenStack only:

            ::

               DATA0IF=eth1000
               DATA1IF=eth1001
               PHYSNET0='physnet0'
               PHYSNET1='physnet1'
               SPL=/tmp/tmp-system-port-list
               SPIL=/tmp/tmp-system-host-if-list

               # configure the datanetworks in sysinv, prior to referencing it
               # in the ``system host-if-modify`` command'.
               system datanetwork-add ${PHYSNET0} vlan
               system datanetwork-add ${PHYSNET1} vlan

               for NODE in worker-0 worker-1; do
                 echo "Configuring interface for: $NODE"
                 set -ex
                 system host-port-list ${NODE} --nowrap > ${SPL}
                 system host-if-list -a ${NODE} --nowrap > ${SPIL}
                 DATA0PCIADDR=$(cat $SPL | grep $DATA0IF |awk '{print $8}')
                 DATA1PCIADDR=$(cat $SPL | grep $DATA1IF |awk '{print $8}')
                 DATA0PORTUUID=$(cat $SPL | grep ${DATA0PCIADDR} | awk '{print $2}')
                 DATA1PORTUUID=$(cat $SPL | grep ${DATA1PCIADDR} | awk '{print $2}')
                 DATA0PORTNAME=$(cat $SPL | grep ${DATA0PCIADDR} | awk '{print $4}')
                 DATA1PORTNAME=$(cat $SPL | grep ${DATA1PCIADDR} | awk '{print $4}')
                 DATA0IFUUID=$(cat $SPIL | awk -v DATA0PORTNAME=$DATA0PORTNAME '($12 ~ DATA0PORTNAME) {print $2}')
                 DATA1IFUUID=$(cat $SPIL | awk -v DATA1PORTNAME=$DATA1PORTNAME '($12 ~ DATA1PORTNAME) {print $2}')
                 system host-if-modify -m 1500 -n data0 -c data ${NODE} ${DATA0IFUUID}
                 system host-if-modify -m 1500 -n data1 -c data ${NODE} ${DATA1IFUUID}
                 system interface-datanetwork-assign ${NODE} ${DATA0IFUUID} ${PHYSNET0}
                 system interface-datanetwork-assign ${NODE} ${DATA1IFUUID} ${PHYSNET1}
                 set +ex
               done


         .. rubric:: OpenStack-specific host configuration

         .. important::

            This step is required only if the StarlingX OpenStack application
            (|prefix|-openstack) will be installed.

         #. **For OpenStack only:** Assign OpenStack host labels to the worker nodes in
            support of installing the |prefix|-openstack manifest/helm-charts later:

            ::

                for NODE in worker-0 worker-1; do
                  system host-label-assign $NODE  openstack-compute-node=enabled
                  kubectl taint nodes $NODE openstack-compute-node:NoSchedule
                  system host-label-assign $NODE  openvswitch=enabled
                done

            .. note::

               If you have a |NIC| that supports |SRIOV|, then you can enable it by
               using the following:

               .. code-block:: none

                  system host-label-assign controller-0 sriov=enabled

         #. **For OpenStack only:** Set up a 'instances' filesystem,
            which is needed for |prefix|-openstack nova ephemeral disks.

            ::

               for NODE in worker-0 worker-1; do
                 echo "Configuring 'instances' for Nova ephemeral storage: $NODE"
                 system host-fs-add ${NODE} instances=10
               done


.. only:: partner

   .. include:: /shared/_includes/controller_storage_install_kubernetes.rest
      :start-after: start-config-worker-nodes-std-with-storage-bare-metal
      :end-before: end-config-worker-nodes-std-with-storage-bare-metal

*****************************************
Optionally Configure PCI-SRIOV Interfaces
*****************************************

.. only:: starlingx

   .. tabs::

      .. group-tab:: Bare Metal

         .. include:: /shared/_includes/controller_storage_install_kubernetes.rest
            :start-after: start-config-pci-sriov-interfaces-standard-storage
            :end-before: end-config-pci-sriov-interfaces-standard-storage

      .. group-tab:: Virtual

         Not applicable

.. only:: partner

   .. include:: /shared/_includes/controller_storage_install_kubernetes.rest
      :start-after: start-config-pci-sriov-interfaces-standard-storage
      :end-before: end-config-pci-sriov-interfaces-standard-storage

--------------------
Unlock worker nodes
--------------------

Unlock worker nodes in order to bring them into service:

.. incl-unlock-compute-nodes-virt-controller-storage-start:

.. code-block:: bash

  for NODE in worker-0 worker-1; do
     system host-unlock $NODE
  done

The worker nodes will reboot in order to apply configuration changes and come
into service. This can take 5-10 minutes, depending on the performance of the
host machine.

.. incl-unlock-compute-nodes-virt-controller-storage-end:

-----------------------------------------------------------------
If configuring Ceph Storage Backend, Add Ceph OSDs to controllers
-----------------------------------------------------------------

.. only:: starlingx

   .. tabs::

      .. group-tab:: Bare Metal

         .. include:: /shared/_includes/controller_storage_install_kubernetes.rest
            :start-after: start-add-ceph-osds-to-controllers-std-storage
            :end-before: end-add-ceph-osds-to-controllers-std-storage

      .. group-tab:: Virtual

         On virtual controller-0:

         #. Add |OSDs| to controller-0:

            .. important::

               This step requires a configured Ceph storage backend

            ::

               HOST=controller-0
               DISKS=$(system host-disk-list ${HOST})
               TIERS=$(system storage-tier-list ceph_cluster)
               OSDs="/dev/sdb"
               for OSD in $OSDs; do
                  system host-stor-add ${HOST} $(echo "$DISKS" | grep "$OSD" | awk '{print $2}') --tier-uuid $(echo "$TIERS" | grep storage | awk '{print $2}')
                  while true; do system host-stor-list ${HOST} | grep ${OSD} | grep configuring; if [ $? -ne 0 ]; then break; fi; sleep 1; done
               done

               system host-stor-list $HOST

         #. Add |OSDs| to controller-1:

            .. important::

               This step requires a configured Ceph storage backend

            ::

               HOST=controller-1
               DISKS=$(system host-disk-list ${HOST})
               TIERS=$(system storage-tier-list ceph_cluster)
               OSDs="/dev/sdb"
               for OSD in $OSDs; do
                   system host-stor-add ${HOST} $(echo "$DISKS" | grep "$OSD" | awk '{print $2}') --tier-uuid $(echo "$TIERS" | grep storage | awk '{print $2}')
                   while true; do system host-stor-list ${HOST} | grep ${OSD} | grep configuring; if [ $? -ne 0 ]; then break; fi; sleep 1; done
               done

               system host-stor-list $HOST


.. only:: partner

   .. include:: /shared/_includes/controller_storage_install_kubernetes.rest
      :start-after: start-add-ceph-osds-to-controllers-std-storage
      :end-before: end-add-ceph-osds-to-controllers-std-storage

.. only:: starlingx

   ----------
   Next steps
   ----------

   .. include:: /_includes/kubernetes_install_next.txt


.. only:: partner

   .. include:: /_includes/72hr-to-license.rest


Complete system configuration by reviewing procedures in:

- :ref:`index-security-kub-81153c1254c3`
- :ref:`index-sysconf-kub-78f0e1e9ca5a`
- :ref:`index-admintasks-kub-ebc55fefc368`
