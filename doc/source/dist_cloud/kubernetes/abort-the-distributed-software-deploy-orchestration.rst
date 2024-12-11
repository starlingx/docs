
.. hil1593180554641
.. _abort-the-distributed-software-deploy-orchestration:

===================================================
Abort the Distributed Software Deploy Orchestration
===================================================

To abort the current software deploy orchestration operation, use the
:command:`sw-deploy-strategy abort` command.

.. note::

    The :command:`dcmanager sw-deploy-strategy abort` command completes the
    current sw-deploy stage before aborting, to prevent hosts from being left
    in a locked state requiring manual intervention.

.. code-block:: none

    ~(keystone_admin)]$ dcmanager sw-deploy-strategy abort

