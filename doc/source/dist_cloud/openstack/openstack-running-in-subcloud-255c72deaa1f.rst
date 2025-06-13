.. WARNING: Add no lines of text between the label immediately following
.. and the title.

.. _openstack-running-in-subcloud-255c72deaa1f:

============================
Deploy Openstack in Subcloud
============================

This section provides the steps to support the |prod-os| in a subcloud deployment.

.. note::
    |prod-os| is not supported on a central cloud.


.. rubric:: |proc|

#.  On the System Controller

    #.  Configure the |prod-os| user group before trying to upload stx-openstack
        to any subcloud. For example,

        .. code-block:: none

            ~(keystone_admin)]$ sudo ldapaddgroup openstack 1001

#.  On the subcloud

    #. Upload the |prefix|-openstack application. For example: 

    .. code-block:: none

        ~(keystone_admin)]$ system application-upload <helm-chart>


    #.  Apply the |prefix|-openstack application to subcloud.

        .. code-block:: none

            ~(keystone_admin)]$ system application-apply |prefix|-openstack


    #.  Confirm that the apply operation completed successfully.

        .. code-block:: none

            ~(keystone_admin)]$ system application-list
