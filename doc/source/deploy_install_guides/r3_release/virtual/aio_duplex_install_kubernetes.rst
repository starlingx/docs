.. raw:: html

   <!-- source-file-name: aio_duplex_install_kubernetes.rst -->

==============================================
Install StarlingX Kubernetes on Virtual AIO-DX
==============================================

This section describes the steps to install the StarlingX Kubernetes platform
on a **StarlingX R3.0 virtual All-in-one Duplex** deployment configuration.

.. contents::
   :local:
   :depth: 1

--------------------------------
Install software on controller-0
--------------------------------

In the last step of :doc:`aio_duplex_environ`, the controller-0 virtual server
'duplex-controller-0' was started by the :command:`setup_configuration.sh`
command.

On the host, attach to the console of virtual controller-0 and select the
appropriate installer menu options to start the non-interactive install of
StarlingX software on controller-0.

.. note::

   When entering the console, it is very easy to miss the first installer menu
   selection. Use ESC to navigate to previous menus, to ensure you are at the
   first installer menu.

::

  virsh console duplex-controller-0

Make the following menu selections in the installer:

#. First menu: Select 'All-in-one Controller Configuration'.
#. Second menu: Select 'Serial Console'.

   .. figure:: ../figures/starlingx-aio-controller-configuration.png
      :alt: starlingx-controller-configuration

      *Figure 1: StarlingX Controller Configuration*


   .. figure:: ../figures/starlingx-aio-serial-console.png
      :alt: starlingx--serial-console

      *Figure 2: StarlingX Serial Console*

   Wait for the non-interactive install of software to complete and for the server
   to reboot. This can take 5-10 minutes, depending on the performance of the host
   machine.

--------------------------------
Bootstrap system on controller-0
--------------------------------

On virtual controller-0:

#. Log in using the username / password of "sysadmin" / "sysadmin".
   When logging in for the first time, you will be forced to change the password.

   ::

     Login: sysadmin
     Password:
     Changing password for sysadmin.
     (current) UNIX Password: sysadmin
     New Password:
     (repeat) New Password:

#. External connectivity is required to run the Ansible bootstrap playbook.

   ::

     export CONTROLLER0_OAM_CIDR=10.10.10.3/24
     export DEFAULT_OAM_GATEWAY=10.10.10.1
     sudo ip address add $CONTROLLER0_OAM_CIDR dev enp7s1
     sudo ip link set up dev enp7s1
     sudo ip route add default via $DEFAULT_OAM_GATEWAY dev enp7s1

   Check the configured network:

   ::

    localhost:~$ ifconfig
    enp7s1: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
    inet 10.10.10.3  netmask 255.255.255.0  broadcast 0.0.0.0
    inet6 fe80::5054:ff:feb6:10d6  prefixlen 64  scopeid 0x20<link>
    ether 52:54:00:b6:10:d6  txqueuelen 1000  (Ethernet)
    RX packets 10  bytes 1151 (1.1 KiB)
    RX errors 0  dropped 0  overruns 0  frame 0
    TX packets 94  bytes 27958 (27.3 KiB)
    TX errors 0  dropped 0 overruns 0  carrier 0  collisions 0

#. Specify user configuration overrides for the Ansible bootstrap playbook.

   Ansible is used to bootstrap StarlingX on controller-0. Key files for Ansible
   configuration are:

   ``/etc/ansible/hosts``
      The default Ansible inventory file. Contains a single host: localhost.

   ``/usr/share/ansible/stx-ansible/playbooks/bootstrap.yml``
      The Ansible bootstrap playbook.

   ``/usr/share/ansible/stx-ansible/playbooks/host_vars/bootstrap/default.yml``
      The default configuration values for the bootstrap playbook.

   ``sysadmin home directory ($HOME)``
      The default location where Ansible looks for and imports user
      configuration override files for hosts. For example: ``$HOME/<hostname>.yml``.

   .. include:: ../ansible_install_time_only.txt

   Specify the user configuration override file for the Ansible bootstrap
   playbook using one of the following methods:

   * Copy the default.yml file listed above to ``$HOME/localhost.yml`` and edit
     the configurable values as desired (use the commented instructions in
     the file).

   or

   * Create the minimal user configuration override file as shown in the example
     below:

     ::

        cd ~
        cat <<EOF > localhost.yml
        system_mode: duplex

        dns_servers:
          - 8.8.8.8
          - 8.8.4.4

        external_oam_subnet: 10.10.10.0/24
        external_oam_gateway_address: 10.10.10.1
        external_oam_floating_address: 10.10.10.2
        external_oam_node_0_address: 10.10.10.3
        external_oam_node_1_address: 10.10.10.4

        admin_username: admin
        admin_password: <admin-password>
        ansible_become_pass: <sysadmin-password>

        # Add these lines to configure Docker to use a proxy server
        # docker_http_proxy: http://my.proxy.com:1080
        # docker_https_proxy: https://my.proxy.com:1443
        # docker_no_proxy:
        #   - 1.2.3.4

        EOF

   Refer to :doc:`/deploy_install_guides/r3_release/ansible_bootstrap_configs`
   for information on additional Ansible bootstrap configurations for advanced
   Ansible bootstrap scenarios, such as Docker proxies when deploying behind a
   firewall, etc. Refer to :doc:`/../../configuration/docker_proxy_config` for
   details about Docker proxy settings.

#. Run the Ansible bootstrap playbook:

   ::

    ansible-playbook /usr/share/ansible/stx-ansible/playbooks/bootstrap.yml

   Wait for Ansible bootstrap playbook to complete.
   This can take 5-10 minutes, depending on the performance of the host machine.

   The image below shows a typical successful run.

   .. figure:: ../figures/starlingx-release3-ansible-bootstrap-simplex.png
      :alt: ansible bootstrap install screen
      :width: 800

      *Figure 3: StarlingX Ansible Bootstrap*

----------------------
Configure controller-0
----------------------

On virtual controller-0:

#. Acquire admin credentials:

   ::

    source /etc/platform/openrc

#. Configure the OAM and MGMT interfaces of controller-0 and specify the
   attached networks:

   ::

      OAM_IF=enp7s1
      MGMT_IF=enp7s2
      system host-if-modify controller-0 lo -c none
      IFNET_UUIDS=$(system interface-network-list controller-0 | awk '{if ($6=="lo") print $4;}')
      for UUID in $IFNET_UUIDS; do
          system interface-network-remove ${UUID}
      done
      system host-if-modify controller-0 $OAM_IF -c platform
      system interface-network-assign controller-0 $OAM_IF oam
      system host-if-modify controller-0 $MGMT_IF -c platform
      system interface-network-assign controller-0 $MGMT_IF mgmt
      system interface-network-assign controller-0 $MGMT_IF cluster-host

#. Configure NTP Servers for network time synchronization:

   .. note::

      In a virtual environment, this can sometimes cause Ceph clock skew alarms.
      Also, the virtual instances clock is synchronized with the host clock,
      so it is not absolutely required to configure NTP in this step.

   ::

      system ntp-modify ntpservers=0.pool.ntp.org,1.pool.ntp.org

#. Configure data interfaces for controller-0.

   .. important::

      **This step is required only if the StarlingX OpenStack application
      (stx-openstack) will be installed.**

      1G Huge Pages are not supported in the virtual environment and there is no
      virtual NIC supporting SRIOV. For that reason, data interfaces are not
      applicable in the virtual environment for the Kubernetes-only scenario.

   For OpenStack only:

   ::

      DATA0IF=eth1000
      DATA1IF=eth1001
      export NODE=controller-0
      PHYSNET0='physnet0'
      PHYSNET1='physnet1'
      SPL=/tmp/tmp-system-port-list
      SPIL=/tmp/tmp-system-host-if-list
      system host-port-list ${NODE} --nowrap > ${SPL}
      system host-if-list -a ${NODE} --nowrap > ${SPIL}
      DATA0PCIADDR=$(cat $SPL | grep $DATA0IF |awk '{print $8}')
      DATA1PCIADDR=$(cat $SPL | grep $DATA1IF |awk '{print $8}')
      DATA0PORTUUID=$(cat $SPL | grep ${DATA0PCIADDR} | awk '{print $2}')
      DATA1PORTUUID=$(cat $SPL | grep ${DATA1PCIADDR} | awk '{print $2}')
      DATA0PORTNAME=$(cat $SPL | grep ${DATA0PCIADDR} | awk '{print $4}')
      DATA1PORTNAME=$(cat  $SPL | grep ${DATA1PCIADDR} | awk '{print $4}')
      DATA0IFUUID=$(cat $SPIL | awk -v DATA0PORTNAME=$DATA0PORTNAME '($12 ~ DATA0PORTNAME) {print $2}')
      DATA1IFUUID=$(cat $SPIL | awk -v DATA1PORTNAME=$DATA1PORTNAME '($12 ~ DATA1PORTNAME) {print $2}')

      system datanetwork-add ${PHYSNET0} vlan
      system datanetwork-add ${PHYSNET1} vlan

      system host-if-modify -m 1500 -n data0 -c data ${NODE} ${DATA0IFUUID}
      system host-if-modify -m 1500 -n data1 -c data ${NODE} ${DATA1IFUUID}
      system interface-datanetwork-assign ${NODE} ${DATA0IFUUID} ${PHYSNET0}
      system interface-datanetwork-assign ${NODE} ${DATA1IFUUID} ${PHYSNET1}

#. Add an OSD on controller-0 for Ceph:

   ::

      system host-disk-list controller-0
      system host-disk-list controller-0 | awk '/\/dev\/sdb/{print $2}' | xargs -i system host-stor-add controller-0 {}
      system host-stor-list controller-0

#. If required, and not already done as part of bootstrap, configure Docker to
   use a proxy server.

   #. List Docker proxy parameters:

      ::

       system service-parameter-list platform docker

   #. Refer to :doc:`/../../configuration/docker_proxy_config` for
      details about Docker proxy settings.


*************************************
OpenStack-specific host configuration
*************************************

.. include:: aio_simplex_install_kubernetes.rst
   :start-after: incl-config-controller-0-openstack-specific-aio-simplex-start:
   :end-before: incl-config-controller-0-openstack-specific-aio-simplex-end:

-------------------
Unlock controller-0
-------------------

.. include:: aio_simplex_install_kubernetes.rst
   :start-after: incl-unlock-controller-0-virt-aio-simplex-start:
   :end-before: incl-unlock-controller-0-virt-aio-simplex-end:

-------------------------------------
Install software on controller-1 node
-------------------------------------

#. On the host, power on the controller-1 virtual server, 'duplex-controller-1'. It will
   automatically attempt to network boot over the management network:

   ::

      virsh start duplex-controller-1

#. Attach to the console of virtual controller-1:

   ::

      virsh console duplex-controller-1

   As controller-1 VM boots, a message appears on its console instructing you to
   configure the personality of the node.

#. On the console of virtual controller-0, list hosts to see the newly discovered
   controller-1 host (hostname=None):

   ::

    system host-list
    +----+--------------+-------------+----------------+-------------+--------------+
    | id | hostname     | personality | administrative | operational | availability |
    +----+--------------+-------------+----------------+-------------+--------------+
    | 1  | controller-0 | controller  | unlocked       | enabled     | available    |
    | 2  | None         | None        | locked         | disabled    | offline      |
    +----+--------------+-------------+----------------+-------------+--------------+

#. On virtual controller-0, using the host id, set the personality of this host
   to 'controller':

   ::

      system host-update 2 personality=controller

#. Wait for the software installation on controller-1 to complete, controller-1 to
   reboot, and controller-1 to show as locked/disabled/online in 'system host-list'.
   This can take 5-10 minutes, depending on the performance of the host machine.

   ::

    system host-list
    +----+--------------+-------------+----------------+-------------+--------------+
    | id | hostname     | personality | administrative | operational | availability |
    +----+--------------+-------------+----------------+-------------+--------------+
    | 1  | controller-0 | controller  | unlocked       | enabled     | available    |
    | 2  | controller-1 | controller  | locked         | disabled    | online       |
    +----+--------------+-------------+----------------+-------------+--------------+

----------------------
Configure controller-1
----------------------

On virtual controller-0:

#. Configure the OAM and MGMT interfaces of controller-1 and specify the
   attached networks. Note that the MGMT interface is partially set up
   automatically by the network install procedure.

   ::

      OAM_IF=enp7s1
      system host-if-modify controller-1 $OAM_IF -c platform
      system interface-network-assign controller-1 $OAM_IF oam
      system interface-network-assign controller-1 mgmt0 cluster-host

#. Configure data interfaces for controller-1.

   .. important::

      **This step is required only if the StarlingX OpenStack application
      (stx-openstack) will be installed.**

      1G Huge Pages are not supported in the virtual environment and there is no
      virtual NIC supporting SRIOV. For that reason, data interfaces are not
      applicable in the virtual environment for the Kubernetes-only scenario.

   For OpenStack only:

   ::

      DATA0IF=eth1000
      DATA1IF=eth1001
      export NODE=controller-1
      PHYSNET0='physnet0'
      PHYSNET1='physnet1'
      SPL=/tmp/tmp-system-port-list
      SPIL=/tmp/tmp-system-host-if-list
      system host-port-list ${NODE} --nowrap > ${SPL}
      system host-if-list -a ${NODE} --nowrap > ${SPIL}
      DATA0PCIADDR=$(cat $SPL | grep $DATA0IF |awk '{print $8}')
      DATA1PCIADDR=$(cat $SPL | grep $DATA1IF |awk '{print $8}')
      DATA0PORTUUID=$(cat $SPL | grep ${DATA0PCIADDR} | awk '{print $2}')
      DATA1PORTUUID=$(cat $SPL | grep ${DATA1PCIADDR} | awk '{print $2}')
      DATA0PORTNAME=$(cat $SPL | grep ${DATA0PCIADDR} | awk '{print $4}')
      DATA1PORTNAME=$(cat  $SPL | grep ${DATA1PCIADDR} | awk '{print $4}')
      DATA0IFUUID=$(cat $SPIL | awk -v DATA0PORTNAME=$DATA0PORTNAME '($12 ~ DATA0PORTNAME) {print $2}')
      DATA1IFUUID=$(cat $SPIL | awk -v DATA1PORTNAME=$DATA1PORTNAME '($12 ~ DATA1PORTNAME) {print $2}')

      system datanetwork-add ${PHYSNET0} vlan
      system datanetwork-add ${PHYSNET1} vlan

      system host-if-modify -m 1500 -n data0 -c data ${NODE} ${DATA0IFUUID}
      system host-if-modify -m 1500 -n data1 -c data ${NODE} ${DATA1IFUUID}
      system interface-datanetwork-assign ${NODE} ${DATA0IFUUID} ${PHYSNET0}
      system interface-datanetwork-assign ${NODE} ${DATA1IFUUID} ${PHYSNET1}

#. Add an OSD on controller-1 for Ceph:

   ::

    echo ">>> Add OSDs to primary tier"
    system host-disk-list controller-1
    system host-disk-list controller-1 | awk '/\/dev\/sdb/{print $2}' | xargs -i system host-stor-add controller-1 {}
    system host-stor-list controller-1

*************************************
OpenStack-specific host configuration
*************************************

.. important::

   **This step is required only if the StarlingX OpenStack application
   (stx-openstack) will be installed.**

#. **For OpenStack only:** Assign OpenStack host labels to controller-1 in
   support of installing the stx-openstack manifest/helm-charts later:

   ::

    system host-label-assign controller-1 openstack-control-plane=enabled
    system host-label-assign controller-1 openstack-compute-node=enabled
    system host-label-assign controller-1 openvswitch=enabled
    system host-label-assign controller-1 sriov=enabled

#. **For OpenStack only:** Set up disk partition for nova-local volume group,
   which is needed for stx-openstack nova ephemeral disks:

   ::

      export NODE=controller-1

      echo ">>> Getting root disk info"
      ROOT_DISK=$(system host-show ${NODE} | grep rootfs | awk '{print $4}')
      ROOT_DISK_UUID=$(system host-disk-list ${NODE} --nowrap | grep ${ROOT_DISK} | awk '{print $2}')
      echo "Root disk: $ROOT_DISK, UUID: $ROOT_DISK_UUID"

      echo ">>>> Configuring nova-local"
      NOVA_SIZE=34
      NOVA_PARTITION=$(system host-disk-partition-add -t lvm_phys_vol ${NODE} ${ROOT_DISK_UUID} ${NOVA_SIZE})
      NOVA_PARTITION_UUID=$(echo ${NOVA_PARTITION} | grep -ow "| uuid | [a-z0-9\-]* |" | awk '{print $4}')
      system host-lvg-add ${NODE} nova-local
      system host-pv-add ${NODE} nova-local ${NOVA_PARTITION_UUID}

-------------------
Unlock controller-1
-------------------

Unlock virtual controller-1 in order to bring it into service:

::

  system host-unlock controller-1

Controller-1 will reboot in order to apply configuration changes and come into
service. This can take 5-10 minutes, depending on the performance of the host machine.

::

 [sysadmin@controller-0 ~(keystone_admin)]$ system host-list
 +----+--------------+-------------+----------------+-------------+--------------+
 | id | hostname     | personality | administrative | operational | availability |
 +----+--------------+-------------+----------------+-------------+--------------+
 | 1  | controller-0 | controller  | unlocked       | enabled     | available    |
 | 2  | controller-1 | controller  | unlocked       | enabled     | available    |
 +----+--------------+-------------+----------------+-------------+--------------+
 [sysadmin@controller-0 ~(keystone_admin)]$
 [sysadmin@controller-0 ~(keystone_admin)]$
 [sysadmin@controller-0 ~(keystone_admin)]$ system host-show controller-1
 +-----------------------+-----------------------------------------------------------------------+
 | Property              | Value                                                                 |
 +-----------------------+-----------------------------------------------------------------------+
 | action                | none                                                                  |
 | administrative        | unlocked                                                              |
 | availability          | available                                                             |
 | bm_ip                 | None                                                                  |
 | bm_type               | none                                                                  |
 | bm_username           | None                                                                  |
 | boot_device           | /dev/sda                                                              |
 | capabilities          | {u'stor_function': u'monitor', u'Personality': u'Controller-Standby'} |
 | clock_synchronization | ntp                                                                   |
 | config_applied        | c9884f2e-cc35-4fe1-bce2-9f2398073832                                  |
 | config_status         | None                                                                  |
 | config_target         | c9884f2e-cc35-4fe1-bce2-9f2398073832                                  |
 | console               | ttyS0,115200                                                          |
 | created_at            | 2020-04-22T10:21:15.029427+00:00                                      |
 | hostname              | controller-1                                                          |
 | id                    | 2                                                                     |
 | install_output        | text                                                                  |
 | install_state         | completed                                                             |
 | install_state_info    | None                                                                  |
 | inv_state             | inventoried                                                           |
 | invprovision          | provisioned                                                           |
 | location              | {}                                                                    |
 | mgmt_ip               | 192.168.204.12                                                        |
 | mgmt_mac              | 52:54:00:b4:fe:50                                                     |
 | operational           | enabled                                                               |
 | personality           | controller                                                            |
 | reserved              | False                                                                 |
 | rootfs_device         | /dev/sda                                                              |
 | serialid              | None                                                                  |
 | software_load         | 20.01                                                                 |
 | subfunction_avail     | available                                                             |
 | subfunction_oper      | enabled                                                               |
 | subfunctions          | controller,worker                                                     |
 | task                  |                                                                       |
 | tboot                 | false                                                                 |
 | ttys_dcd              | None                                                                  |
 | updated_at            | 2020-04-22T18:31:50.184695+00:00                                      |
 | uptime                | 28258                                                                 |
 | uuid                  | 52f357a9-09fb-4c6d-9e1d-9d36f5deb8b9                                  |
 | vim_progress_status   | services-enabled                                                      |
 +-----------------------+-----------------------------------------------------------------------+

----------
Next steps
----------

.. include:: ../kubernetes_install_next.txt
