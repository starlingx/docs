.. raw:: html

   <!-- source-file-name: openstack-fault-management-overview.rst -->


.. ekn1458933172232
.. _openstack-fault-management-overview:

===================================
OpenStack Fault Management Overview
===================================

|prod-os| is a containerized application running on top of |prod|.

.. xreflink See :ref:`Fault Management Overview <platform-fault-management-overview>` for details on these interfaces.

This section provides the list of OpenStack related Alarms and Customer Logs
that are monitored and reported for the |prod-os| application through the
|prod| fault management interfaces.

All fault management related interfaces for displaying alarms and logs,
suppressing/unsuppressing events, and enabling :abbr:`SNMP (Simple Network
Management Protocol)` are available on the |prod| REST APIs, :abbr:`CLIs
(Command Line Interfaces)` and/or GUIs.

.. only:: partner

    .. include:: /_includes/openstack-fault-management-overview.rest
