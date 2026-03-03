.. WARNING: Add no lines of text between the label immediately following
.. and the title.

.. _local-oidc-idp-proxy-dex-a60ef1273c4f:

========================
Local OIDC IdP Proxy Dex
========================

``oidc-auth-apps`` is a system-level application that serves as an |OIDC| |IdP|
for authenticating users accessing the Kubernetes API and optionally the |prod|
API.

``oidc-auth-apps`` uses the open-source Dex (dexidp.io) for |OIDC|
authentication. Dex acts as an intermediary (or proxy) to other |IdPs| through
connectors, allowing it to delegate |OIDC| authentication requests to external
|IdPs| using other authentication protocols, such as |LDAP| (for local OpenLDAP
and |WAD|) and |OIDC|.

The procedure below shows examples for configuring ``oidc-auth-apps`` (Dex) to proxy
requests to |prod|'s local |LDAP| |IdP|, a remote |WAD| |IdP|, and/or a remote
|OIDC| |IdP|.

At install time, the ``oidc-auth-apps`` application is deployed and configured
by default to use the local |LDAP| server. The only exception is the |DC|
environments, where this |LDAP| server runs only on the System Controller's
controllers. It is not present in the subcloud's controllers.

Use this section to re-configure ``oidc-auth-apps``, for example, to change to
use an external |IdP| (example: |WAD| or |OIDC|) rather than or in addition to
the local |LDAP| server.

.. rubric:: |prereq|

.. _configure-oidc-auth-applications-ul-gpz-x51-llb:

Ensure that ``kube‑apiserver`` uses **oidc-auth-apps** for |OIDC| token
validation (this is the default). If the default configuration has been
modified, update the ``kube‑apiserver`` |OIDC| parameters before proceeding. For
more information on configuring the Kubernetes ``kube-apiserver``, see
:ref:`configure-kubernetes-for-oidc-token-validation-while-bootstrapping-the-system`
or
:ref:`configure-kubernetes-for-oidc-token-validation-after-bootstrapping-the-system`.


.. contents:: |minitoc|
   :local:
   :depth: 2

.. include:: configure-frontend-dex-oidc-00bf4ed7c37c.rest

.. include:: configure-local-ldap-backend-6c46562bbd95.rest

.. include:: configure-remote-wad-backend-0fd3a3d66470.rest

.. include:: configure-remote-oidc-backend-bb091ccb1c32.rest

.. include:: configure-multiple-backends-4acff3eac953.rest

.. include:: default-helm-overrides-for-oidc-auth-apps-application-781e2fc9528e.rest



