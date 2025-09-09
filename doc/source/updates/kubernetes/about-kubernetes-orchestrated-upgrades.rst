
.. xkr1590157116928
.. _about-kubernetes-orchestrated-upgrades:

.. Kindly highlight the updates needed for 25.09 in this section.

============================================
About Kubernetes Upgrade Cloud Orchestration
============================================

Kubernetes upgrade cloud orchestration allows the Kubernetes version on
all hosts of an entire |prod-long| cloud to be updated with a single operation.

You can configure and run Kubernetes version upgrade cloud orchestration using
the CLI, or the stx-nfv VIM REST API.

.. note::
    The ability to abort and rollback during a Kubernetes multi-version upgrade is only supported for |AIO-SX| configuration. For multi-node clusters, while multi-version Kubernetes upgrades are now supported (as of |v_master|), abort and rollback are not available.


.. _xkr1590157116928-section-phk-xls-tlb:

---------------------------------------------------
Kubernetes Upgrade Cloud Orchestration Requirements
---------------------------------------------------

Kubernetes upgrade orchestration can only be done on a system that
meets the following conditions:


.. _xkr1590157116928-ul-frz-yls-tlb:

-   The system is clear of alarms (with the exception of alarms for locked
    hosts, stopped instances, and Kubernetes version upgrade cloud
    orchestration in progress).

    .. note::
        When configuring Kubernetes version upgrade cloud orchestration, you
        have the option to ignore alarms that are not management-affecting
        severity. For more information, see :ref:`Kubernetes Version Upgrade
        Cloud Orchestration <configuring-kubernetes-update-orchestration>`.

-   There are unlocked-enabled worker function hosts in the system that
    requires Kubernetes Version Upgrade Cloud Orchestration. The *Kubernetes
    Upgrade Orchestration Strategy* creation step will fail if there are no
    qualified hosts detected.

    A Kubernetes version upgrade requires replacing kubelet on each node, which
    requires the applications on each node to be disrupted. In the multi-node
    clusters, a Kubernetes version upgrade also requires a host lock/unlock.
    Therefore, in the multi-node systems that have the |prefix|-openstack application
    applied with running instances, if the migrate option is selected, there
    must be spare openstack-compute (worker) capacity to move instances off the
    openstack-compute (worker) host(s) being upgraded.

-   If you are using NetApp Trident in |prod| |prod-ver| and have upgraded from
    the |prod| previous version, ensure that your NetApp backend version is
    compatible with Trident 25.02.1 and follow the steps in :ref:`Upgrade the
    NetApp Trident Software <upgrade-the-netapp-trident-software-c5ec64d213d3>`
    to upgrade the Trident drivers to 25.02.1 before upgrading Kubernetes to
    version |kube-ver|.

    .. note::
        Avoid administrative controller ``swact`` operations during Kubernetes 
        version upgrade orchestration.



