.. WARNING: Add no lines of text between the label immediately following
.. and the title.

.. _uninstall-rook-ceph-cbb046746782:

===================
Uninstall Rook Ceph
===================

.. rubric:: |context|

To completely remove Rook Ceph, you must remove the application and clear all the
environment configurations to prevent an automatic reinstall.

.. note::

    Before removing the Rook Ceph application(s), unmount all the persistent
    volumes associated with the Rook Ceph cluster. This is achieved by removing
    all the applications dependent on StorageClasses provided by the Rook Ceph
    application. After removing the application(s), delete all |PVCs| and |PVs|
    that were previously provided to the application(s).

    If dependent application removal is not desired, then minimal cleanup is
    needed. All pods with |PVCs| must be deleted, scaled down to zero, or
    edited removing the |PVC| volume mounts. Otherwise, Rook Ceph application
    removal will fail, volumes may hang, and nodes may require a restart. In
    this case, a ``--force`` option is needed to remove the Rook Ceph
    application and tear down the Ceph cluster.

.. rubric:: |proc|

#.  Remove the application by running the script:

    .. code-block:: none

        source /etc/platform/openrc
        system application-remove rook-ceph --force
        retry_count=1
        retries=200
        while [ $retry_count -le $retries ]; do
            rookstatus=$(system application-list | grep rook-ceph | awk '{print $10}')
            echo $rookstatus
            if [[ "$rookstatus" == "uploaded" ]]; then
                system application-delete rook-ceph
                break
            fi
            echo "Retry #" $retry_count
            let retry_count++
        done

#.  Remove the environment configurations completely.

    #.  Remove |OSDs|.

        .. important::

            It is recommended to delete one |OSD| at a time to avoid issues with
            data replication and data loss.
        
        .. note::

            If after several minutes the |OSD| entry is reverted to the
            configured state, then the |OSD| removal is considered unsafe and is
            aborted to avoid data loss.

            You can proceed using system ``host-stor-delete --force <uuid>``.
            This will skip data integrity checks and will forcefully remove the
            |OSD|. However, this may cause loss of data. Thus, use this only
            when you are sure that there is enough replicas of data. Otherwise,
            before using the ``--force`` option, always attempt the standard
            deletion first.


        #.  List all |OSDs| to get the uuid of each |OSD|.

            .. code-block:: none

                ~(keystone_admin)$ system host-stor-list <hostname>

        #.  Remove each |OSD| using the uuid of all |OSDs|.

            .. code-block:: none

                ~(keystone_admin)$ system host-stor-delete <uuid>


    #.  (|AIO-DX| Only) Remove ``controllerfs``.

        #.  To remove a ``controllerfs``, the standby controller must be
            locked and the ``controllerfs`` needs to be in Ready state.

            .. code-block:: none

                ~(keystone_admin)$ system host-lock <hostname>

        #.  Remove the ``controllerfs``.

            .. code-block:: none

                ~(keystone_admin)$ system controllerfs-delete ceph-float

        #.  Unlock the standby controller.

            .. code-block:: none

                ~(keystone_admin)$ system host-unlock <hostname>

    #.  Remove the ``host-fs``.

        .. code-block:: none

            ~(keystone_admin)$ system host-fs-delete <hostname> ceph

    #.  Remove the storage backend ceph-rook.

        .. code-block:: none

            ~(keystone_admin)$ system storage-backend-delete ceph-rook-store --force