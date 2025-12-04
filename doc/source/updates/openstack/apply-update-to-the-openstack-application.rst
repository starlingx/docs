
.. uqi1590003050708
.. _apply-update-to-the-openstack-application:

=========================================
Apply Update to the OpenStack Application
=========================================

|prod-os| is managed using the StarlingX Application Package Manager.

.. rubric:: |context|

Use the StarlingX Application Package Manager :command:`application-update`
command to perform an update.

.. code-block:: none

    ~(keystone_admin)$ system application-update [-n | --app-name] <app_name>
    [-v | --app-version] <version> <tar_file>

where the following are optional arguments:

**<app_name>**
    The name of the application to update.

    You can look up the name of an application using the
    :command:`application-list` command:

    .. parsed-literal::

        ~(keystone_admin)$ system application-list

    .. note::

        In the output you will be able to find the version of all applications
        you have installed.

**<version>**
    The version to update the application to.

and the following is a positional argument which must come last:

**<tar_file>**
    The tar file containing the application manifest, Helm charts and
    configuration file.

.. note::

    In a |prod-dc| configuration the System Controllers should be
    upgraded before the subclouds.

.. rubric:: |proc|


.. _apply-update-to-the-openstack-application-steps-inn-llt-kmb:

#.  Retrieve the latest |prod-os| application tarball,
    |prefix|-openstack-<major>.<minor>-patch.tgz, from |dnload-loc|.

    .. note::
        The major-minor version is based on the current product release
        version. The patch version will change within the release based on
        incremental updates.

#.  Source the environment.

    .. code-block:: none

        $ source /etc/platform/openrc
        ~(keystone_admin)$

#.  Update the application.

    This will upload the software version and automatically apply it to the
    system.

    For example:

    .. parsed-literal::

        ~(keystone_admin)$ system application-update |prefix|-openstack-21.07-0.tgz

#.  Monitor the status of the application-apply operation until it has
    completed successfully.

    .. parsed-literal::

        ~(keystone_admin)$ system application-show |prefix|-openstack