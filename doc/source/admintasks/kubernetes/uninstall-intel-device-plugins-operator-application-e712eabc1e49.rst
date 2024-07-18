.. WARNING: Add no lines of text between the label immediately following
.. and the title.

.. _uninstall-intel-device-plugins-operator-application-e712eabc1e49:

===================================================
Uninstall Intel Device Plugins Operator Application
===================================================

Use the following steps to uninstall the Intel Device Plugins operator
application:

#. Remove the application using the following command:

   .. code-block::

      ~(keystone_admin)]$ system application-remove intel-device-plugins-operator

#. Delete application using the following command:

   .. code-block::

      ~(keystone_admin)]$ system application-delete intel-device-plugins-operator
