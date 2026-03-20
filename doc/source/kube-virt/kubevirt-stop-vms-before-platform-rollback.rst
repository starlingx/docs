.. _kubevirt-stop-vms-before-platform-rollback:

=================================
Stop VMs Before Platform Rollback
=================================

.. rubric:: |context|

If the KubeVirt application is installed and |VMs| are running, you must stop
all the |VMs| before performing a platform rollback (:command:`software deploy
activate-rollback`). Otherwise, the KubeVirt virt-handler will not be able to
manage the running |VMs|, causing live migration failures and |VM| management
errors.

During a platform rollback, the kubevirt-app Helm chart is downgraded to the
version shipped with the target release. KubeVirt does not support downgrades
while |VMs| are running. The older virt-handler binary cannot manage |VMs| that
were started by a newer version. This results in virt-handler entering a
requeue loop, preventing it from orchestrating live migrations or managing any
|VM| on affected nodes.


.. rubric:: |proc|

#. List all the running |VMs|.

   .. code-block:: none

       $ kubectl get vmi --all-namespaces

#. Stop each running |VM|.

   .. code-block:: none

       $ virtctl stop <vm-name> -n <namespace>

   Repeat for every |VM| shown in the previous step.

#. Confirm that there is no more active |VM| instances.

   .. code-block:: none

       $ kubectl get vmi --all-namespaces

   The command should return no resources. Only |VMs| should be in the
   ``Succeeded`` or ``Failed`` phase.

#. Proceed with the platform rollback.

   .. code-block:: none

       $ software deploy activate-rollback

#. After the activate-rollback completes, restart |VMs|.

   .. code-block:: none

       $ virtctl start <vm-name> -n <namespace>

   .. note::

       |VMs| configured with ``runStrategy: Always`` will restart automatically
       after the rollback completes. You only need to manually restart |VMs|
       that use ``runStrategy: Manual`` or ``runStrategy: RerunOnFailure``.

#. Initiate host rollbacks. Ensure that active |VMs| are live-migrated away
   from the target host prior to the rollback to avoid further downtime.

.. rubric:: |result|

The platform rollback completes successfully and |VMs| can be restarted on
the rolled-back release without live migration or management failures.
