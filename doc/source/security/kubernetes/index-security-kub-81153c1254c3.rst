.. _index-security-kub-81153c1254c3:

.. include:: /_includes/toc-title-security-kub.rest

.. only:: partner

   .. include:: /security/index-security-84d0d8aa401b.rst
      :start-after: kub-begin
      :end-before: kub-end

****************
UEFI Secure Boot
****************

.. toctree::
   :maxdepth: 1

   overview-of-uefi-secure-boot
   use-uefi-secure-boot

*******************
Firewall Management
*******************

.. toctree::
   :maxdepth: 1

   security-default-firewall-rules
   security-firewall-options

**********************
Certificate Management
**********************

.. toctree::
   :maxdepth: 2

   https-access-overview
   utility-script-to-display-certificates
   etcd-certificates-c1fc943e4a9c
   kubernetes-certificates-f4196d7cae9c
   system-local-ca-issuer-9196c5794834
   local-ldap-certificates-4e1df1e39341
   configure-rest-api-apps-and-web-admin-server-certs-after-inst-6816457ab95f
   configure-docker-registry-certificate-after-installation-c519edbfe90a
   oidc-client-dex-server-certificates-dc174462d51a
   migrate-platform-certificates-to-use-cert-manager-c0b1727e4e5d
   portieris-server-certificate-a0c7054844bd
   vault-server-certificate-8573125eeea6
   dc-admin-endpoint-certificates-8fe7adf3f932
   add-a-trusted-ca
   alarm-expiring-soon-and-expired-certificates-baf5b8f73009

************
Cert Manager
************

.. toctree::
   :maxdepth: 1

   security-cert-manager
   the-cert-manager-bootstrap-process
   cert-manager-post-installation-setup

***************
User Management
***************

.. toctree::
   :maxdepth: 5

   introduction-to-user-management-6c0b13c6d325
   index-example-common-tasks-97773f3a82f0
   index-reference-material-4e1c59258fa8

********
Auditing
********
.. toctree::
   :maxdepth: 1

   auditd-support-339a51d8ce16
   operator-login-authentication-logging
   operator-command-logging
   kubernetes-operator-command-logging-663fce5d74e7


.. _portieris-admission-controller-security-index:

************************************************
Container Image Integrity (Signature Validation)
************************************************

.. toctree::
   :maxdepth: 1

   portieris-overview
   install-portieris
   portieris-clusterimagepolicy-and-imagepolicy-configuration
   remove-portieris


**************************
Container AppArmor Profile
**************************
.. toctree::
   :maxdepth: 1

   about-apparmor-ebdab8f1ed87
   enable-disable-apparmor-on-a-host-63a7a184d310
   enable-disable-apparmor-on-a-host-using-horizon-a318ab726396
   install-security-profiles-operator-1b2f9a0f0108
   profile-management-a8df19c86a5d
   apply-a-profile-to-a-pod-c2fa4d958dec
   enable-apparmor-log-bb600560d794
   author-apparmor-profiles-b02de0a22771

***********************
Encrypting Data at Rest
***********************
.. toctree::
   :maxdepth: 1

   partial-disk-transparent-encryption-support-via-software-enc-27a570f3142c
   encrypt-kubernetes-secret-data-at-rest
   index-vault-secret-and-data-management-050a998960d0

***************************
Software Delivery Integrity
***************************
.. toctree::
   :maxdepth: 1

   authentication-of-software-delivery

***************************
IPsec on Management Network
***************************

.. toctree::
   :maxdepth: 1

   ipsec-overview-680c2dcfbf3b
   ipsec-configuration-and-enabling-f70964bc49d1
   ipsec-certificates-2c0655a2a888
   ipsec-clis-5f38181d077f


***************
CVE Maintenance
***************

.. toctree::
   :maxdepth: 1

   cve-maintenance-723cd9dd54b3


*******************************************************
Security Feature Configuration for Spectre and Meltdown
*******************************************************

.. toctree::
   :maxdepth: 1

   security-feature-configuration-for-spectre-and-meltdown

************************
Deprecated Functionality
************************

.. toctree::
   :maxdepth: 1

   starlingx-rest-api-applications-and-the-web-administration-server-deprecated


***************************************
Appendix: Locally creating certificates
***************************************

.. toctree::
   :maxdepth: 1

   create-certificates-locally-using-openssl
   create-certificates-locally-using-cert-manager-on-the-controller
