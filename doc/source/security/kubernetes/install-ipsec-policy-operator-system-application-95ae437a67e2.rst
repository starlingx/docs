.. WARNING: Add no lines of text between the label immediately following
.. and the title.

.. _install-ipsec-policy-operator-system-application-95ae437a67e2:

================================================
Install IPsec Policy Operator System Application
================================================

The ipsec-policy-operator system application is managed by the system
application framework and will be automatically uploaded after the system is
deployed. It can be installed by applying the system application and running
the following command:

.. code:: none

    ~(keystone_admin)$ system application-apply ipsec-policy-operator

Once the system application is installed, ``ipsecpolicies.starlingx.io`` |CRD|
will be created.
