.. WARNING: Add no lines of text between the label immediately following
.. and the title.

.. _enable-disk-expansion-2c4457f51802:

=====================
Enable Disk Expansion
=====================

For storage methods such as |RBD| or CephFS, Kubernetes supports expanding
storage in-use (allowVolumeExpansion feature). With the ExpandDisks feature,
KubeVirt can make additional storage available for the virtual machines. This
feature is currently disabled by default and requires enabling a feature gate.
To enable it, add the ExpandDisks feature gate in the Kubevirt object by
applying the following manifest:

.. code-block:: none

    apiVersion: kubevirt.io/v1
    kind: KubeVirt
    metadata:
      name: kubevirt
      namespace: kubevirt
    spec:
      configuration:
        developerConfiguration:
          featureGates:
            - Snapshot
            - ExpandDisks

Expand a PVC Backed Disk from VM
--------------------------------

Below is an example of how to expand a |PVC| backed disk from a |VM|:

#. Identify the |PVC| to expand (under
   ``spec.template.spec.domain.devices.disks``).

   .. code-block:: none

       kubectl get vm <vm name> -n <namespace> -o yaml

#. Edit the |PVC| to expand its size using the :command:`kubectl edit pvc <pvc name> -n <namespace>` command.

   .. code-block:: none

       spec:
         resources:
           requests:
             storage: 20Gi   # new desired size

   Confirm the change using the :command:`kubectl get pvc <pvc name> -n <namespace>` command.

#. Restart |VM|.

   .. code-block:: none

       virtctl stop  <vm name>
       virtctl start <vm name>

#. Resize the filesystem of OS in use inside |VM|.
