.. WARNING: Add no lines of text between the label immediately following
.. and the title.

.. _kubernetes-authentication-and-authorization-5083f8977b9c:

=========================================
Kubernetes Authentication & Authorization
=========================================

.. contents:: |minitoc|
   :local:
   :depth: 2

Kubernetes API User Authentication to use OIDC DEX
==================================================

.. include:: overview-of-ldap-servers.rest

.. include:: centralized-vs-distributed-oidc-auth-setup.rest

.. include:: configure-kubernetes-for-oidc-token-validation-while-bootstrapping-the-system.rest

.. include:: configure-kubernetes-for-oidc-token-validation-after-bootstrapping-the-system.rest

.. include:: configure-kubernetes-client-access.rest

.. _kubernetes-api-user-authentication:

Kubernetes API User Authorization
=================================

.. include:: configure-users-groups-and-authorization.rest

.. include:: private-namespace-and-restricted-rbac.rest

.. include:: resource-management.rest

.. include:: pod-security-admission-controller-8e9e6994100f.rest

.. include:: deprovision-ldap-server-authentication.rest

Kubernetes API User Access
==========================

.. include:: accessing-kubernetes-cli-locally-from-ssh-local-console-sessio-f35946359562.rest

.. include:: accessing-kubernetes-clis-and-gui-remotely-cf4c13cf3089.rest

.. include:: accessing-kubernetes-rest-apis-6b314af7873d.rest

.. include:: configure-kubconfig-for-oidc-login.rest
