.. WARNING: Add no lines of text between the label immediately following
.. and the title.

.. _manual-rollback-host-software-deployment-9295ce1e6e29:

========================================
Manual Rollback Host Software Deployment
========================================

For a major release software deployment, you can roll back the
:ref:`manual-host-software-deployment-ee17ec6f71a4` procedure at any time
between :command:`software deploy start` and :command:`software deploy activate`.
After the software deploy deletion step, aborting and rolling back of the major
release deployment is not possible.

.. note::
   This section also covers the abort and rollback of a new patched major
   release deployment.

.. note::

    Currently, software deployments cannot be rolled back after the :command:`software
    deploy activate` step.

.. rubric:: |prereq|

You are in the middle of the
:ref:`manual-host-software-deployment-ee17ec6f71a4` procedure for a major
release between :command:`software deploy start` and :command:`software deploy
delete`.

.. rubric:: |proc|

#. Abort the current in-progress major release software deployment.

   .. code-block::

       ~(keystone_admin)]$ software deploy abort
       Deployment has been aborted

#. Perform the following commands for all hosts, in the following host order:

   - When rolling back a patch: controller-1, controller-0, all storage nodes,
     and all worker nodes

   - When rolling back a major release: all worker nodes, all storage nodes,
     controller-0, and controller-1

   .. code-block:: none

       [sysadmin@controller-0 ~(keystone_admin)]$ system host-lock <host>
       [sysadmin@controller-0 ~(keystone_admin)]$ software deploy host-rollback <host>
       [sysadmin@controller-0 ~(keystone_admin)]$ system host-unlock <host>

   .. note::

       For controllers, a :command:`system host-swact controller-#` will be
       required to lock and roll back the active controller.

#. Delete the software deployment to complete the rollback.

   .. _manual-rollback-host-software-deployment-9295ce1e6e29-deletestep:

   .. code-block::

       ~(keystone_admin)]$ software deploy delete
       Deployment has been deleted

   .. code-block::

       ~(keystone_admin)]$ software deploy show
       No deploy in progress

#. Confirm that the previous software release is now deployed.

   .. code-block::

       ~(keystone_admin)]$ software list
       +--------------------------+-------+-----------+
       | Release                  | RR    |   State   |
       +--------------------------+-------+-----------+
       | starlingx-10.0.0         | True  | deployed  |
       | <new-maj-rel-id>         | True  | available |
       +--------------------------+-------+-----------+
