.. WARNING: Add no lines of text between the label immediately following
.. and the title.

.. _openstack-running-in-subcloud-255c72deaa1f:

==============================
Deploy OpenStack in a Subcloud
==============================

|prod-os| is supported in Distributed Cloud environments. You can currently
deploy it only on subclouds, not on the Central Cloud (System Controller).
However, you will need to complete a few setup tasks in the Central Cloud before
installing |prod-os| in any subcloud.


.. rubric:: |proc|

#.  **Prepare the Central Cloud**. 

    #. Create |prod-os| Group in |LDAP|. Before uploading the |prefix|-openstack
       application to any subcloud, ensure the OpenStack user group is
       configured in |LDAP| on the System Controller. This involves creating the
       OpenStack group with a fixed Group ID.

       .. code-block:: none
            
           ~(keystone_admin)]$ sudo ldapaddgroup openstack 1001
            
       This step ensures that OpenStack-related files and processes have
       consistent group ownership across clouds. 

    #. Upload |prod-os| application with images. Use the --images
       option to upload the application tarball and fetch the container
       images up front.

       .. code-block:: none

           ~(keystone_admin)]$ system application-upload --images <openstack-application-tarball>

       This step extracts the deployment tarball, downloads all
       referenced container images, and pushes them to the local registry on
       the Central Cloud. This ensures that subclouds can access the required
       images during deployment. 

#.  **Prepare the Subcloud**.
    
    Once the Central Cloud is configured, |prod-os| images will be in the
    Central Cloud registry. After you have |prod| installed in the subcloud,
    you now can proceed with |prod-os| installation in the subcloud.

    #. Upload the |prod-os| application tarball to the subcloud (if not already
       present).

       .. code-block:: none

           ~(keystone_admin)]$ system application-upload <application-tarball>

    #. Apply the |prod-os| application to subcloud using the following
       command.

       .. parsed-literal::

           ~(keystone_admin)]$ system application-apply |prefix|-openstack

       .. note::
        
           This step may take several minutes to complete.

    #. Confirm that the apply operation completed successfully.

       .. parsed-literal::

           ~(keystone_admin)]$ system application-show |prefix|-openstack
