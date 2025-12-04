==============
Uninstall SNMP
==============

Use the following procedure to uninstall |SNMP|:

.. rubric:: |proc|

#.  Run the following command to check if the SNMP application is installed
    (status "applied").

    .. only:: starlingx

        .. code-block:: none

            ~(keystone)admin)$ system application-list

    .. only:: partner

        .. include:: /_includes/system-application-list.rest
           :start-after: system-application-list-begin
           :end-before: system-application-list-end

#.  Uninstall |SNMP|.

    .. code-block:: none

       ~(keystone_admin)]$ system application-remove snmp

    The |SNMP| application is removed, but still shows as "Uploaded".

    .. only:: starlingx

        .. code-block:: none

            ~(keystone)admin)$ system application-list

    .. only:: partner

        .. include:: /_includes/system-application-list.rest
           :start-after: system-application-list-begin
           :end-before: system-application-list-end

#.  Delete the uninstalled |SNMP| application definitions from the system.

    .. code-block:: none

       ~(keystone_admin)]$ system application-delete snmp

    The following message is displayed when the |SNMP| application is deleted
    "Application SNMP deleted".

#.  Run the following command to check if the |SNMP| application is deleted.

    .. only:: starlingx

        .. code-block:: none

            ~(keystone)admin)$ system application-list

    .. only:: partner

        .. include:: /_includes/system-application-list.rest
           :start-after: system-application-list-begin
           :end-before: system-application-list-end
