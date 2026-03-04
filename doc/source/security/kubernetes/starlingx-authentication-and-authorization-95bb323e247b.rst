.. WARNING: Add no lines of text between the label immediately following
.. and the title.

.. _starlingx-authentication-and-authorization-95bb323e247b:

=======================================
|prod| Authentication and Authorization
=======================================

.. rubric:: |context|

|prod| REST API, CLI and Horizon/GUI authentication is, by default,
automatically configured to use Keystone user and password for authentication.
See :ref:`keystone-accounts` for details. |prod| REST API , CLI and Horizon/GUI authorization is automatically configured
to use Keystone roles for authorization.  See :ref:`keystone-account-roles-64098d1abdc1`
for details to assign Keystone roles to Keystones users and details on supported Keystone roles.

|prod| CLIs, REST APIs, and Horizon also support |OIDC| authentication. See :ref:`enablingoidcforapi` for details.

.. contents:: |minitoc|
   :local:
   :depth: 2

--------------------------------
|prod| Horizon/GUI Configuration
--------------------------------

.. include:: configure-http-and-https-ports-for-horizon-using-the-cli.rest

.. include:: configure-horizon-user-lockout-on-failed-logins.rest

--------------------------------------------------------
Access |prod| CLI locally from SSH/Local Console Session
--------------------------------------------------------

You can access the system via a local CLI from the active controller
node's local console or by SSH-ing to the OAM floating IP Address.

It is highly recommended that only 'sysadmin' and a small number of admin
level user accounts be allowed to SSH to the system.

For sysadmin Account
--------------------

Acquire Keystone Admin credentials by running the following command:

.. code-block:: none

    $ source /etc/platform/openrc
    [sysadmin@controller-0 ~(keystone_admin)]$

    # ssh sysadmin@<oamFloatingIpAddress>

You can now access all |prod| CLI commands.

**system commands**

|prod| system and host management commands are executed with the
:command:`system` command.

For example:

.. code-block:: none

    ~(keystone_admin)]$ system host-list
    +----+--------------+-------------+----------------+-------------+--------------+
    | id | hostname     | personality | administrative | operational | availability |
    +----+--------------+-------------+----------------+-------------+--------------+
    | 1  | controller-0 | controller  | unlocked       | enabled     | available    |
    +----+--------------+-------------+----------------+-------------+--------------+

Use :command:`system help` for a full list of :command:`system` subcommands.

**fm commands**

|prod| fault management commands are executed with the :command:`fm` command.

For example:

.. code-block:: none

    ~(keystone_admin)]$ fm alarm-list

    +-------+---------------+---------------------+----------+---------------+
    | Alarm | Reason Text   | Entity ID           | Severity | Time Stamp    |
    | ID    |               |                     |          |               |
    +-------+---------------+---------------------+----------+---------------+
    | 750.  | Application   | k8s_application=    | major    | 2019-08-08T20 |
    | 002   | Apply Failure | platform-integ-apps |          | :17:58.223926 |
    |       |               |                     |          |               |
    +-------+---------------+---------------------+----------+---------------+

Use :command:`fm help` for a full list of :command:`fm` subcommands.

For General Keystone Account
----------------------------

Use ``local_starlingxrc`` to setup |prod| environment variables
and to setup your keystone user's authentication credentials.

.. code-block::

    $ source local_starlingxrc
    Enter the password to be used with Keystone user joefulladmin:
    Created file /home/joefulladmin/joefulladmin-openrc


Test keystone commands  (admin and non-admin).

.. code-block:: none

    # Making changes to the system requires 'admin' role
    $ system modify -l Ottawa

    +----------------------+--------------------------------------+
    | Property             | Value                                |
    +----------------------+--------------------------------------+
    | contact              | None                                 |
    | created_at           | 2024-07-12T10:52:40.609006+00:00     |
    | description          | None                                 |
    | https_enabled        | True                                 |
    | latitude             | None                                 |
    | location             | Ottawa                               |
    | longitude            | None                                 |
    ...

    # Any member of 'admin' project  can display system parameters
    $ system host-if-list controller-0

    +--------------------------------------+--------+----------+----------+---------+------------+----------+-------------+------------+
    | uuid                                 | name   | class    | type     | vlan id | ports      | uses i/f | used by i/f | attributes |
    +--------------------------------------+--------+----------+----------+---------+------------+----------+-------------+------------+
    | 287eca5a-8721-4422-b73a-bf24805eac4c | enp0s3 | platform | ethernet | None    | ['enp0s3'] | []       | []          |  MTU=1500  |
    | 325c32b9-fe40-4900-a0ff-59062190ce80 | lo     | platform | virtual  | None    | []         | []       | []           | MTU=1500  |
    +--------------------------------------+--------+----------+----------+---------+------------+----------+-------------+------------+

.. _cliconfirmationsupport:

CLI Confirmation Support
------------------------

A user confirmation request can optionally be used to safeguard critical
operations performed via the CLI. When the user CLI Confirmation capability is
enabled, CLI users are prompted to explicitly confirm any potentially critical or
destructive CLI command, before proceeding with the execution of the CLI
command.

This interactive safeguard helps prevent unintentional or irreversible changes
made to the system.

The user CLI Confirmation capability is disabled by default and you must
explicitly enable it. When this feature is enabled, a CLI user when executing a
potentially critical of destructive CLI command will see a confirmation request
message such as the following:

.. code-block::

    ~(keystone_admin)$ system ca-certificate-install cert-file

    WARNING: This is a high-risk operation that may cause a service interruption or remove critical resources
    Do you want to continue? (yes/No):

This prompt has a timeout of 10 seconds before timing out and not executing the
CLI command. Therefore, you must provide the input within this time limit to
proceed with the operation.

You can also skip the confirmation message using the ``--yes`` parameter as
shown below:

.. code-block::

    ~(keystone_admin)$ system ca-certificate-install cert-file --yes

For the list of CLI commands that will ask for confirmation when the CLI
Confirmation capability is enabled, see :ref:`confirmation-support-8f0f2784db15`.

Enable CLI Confirmation
***********************

.. rubric:: |proc|

You can enable the CLI Confirmation capability, for all the local CLI users
(users SSH'd or logged into the local console of the active controller) by
using one of the following methods:

- Before installation, specify the ``cli_confirmations`` service parameter to
  ``enabled`` in the deployment configuration file.

  .. code-block::

      serviceParameters:
        - service: platform
          section: client
          paramname:cli_confirmations
          paramvalue: ``enabled``

-  After installation, modify the ``cli_confirmations`` service parameter using
   the following commands:

   .. code-block::

       ~(keystone_admin)$ system service-parameter-modify platform client cli_confirmations=enabled
       ~(keystone_admin)$ system service-parameter-apply platform
       ~(keystone_admin)$ source /etc/profile.d/cli_env.sh

.. only:: partner

    .. include:: /_includes/confirmation-support.rest
       :start-after: confirmationmethod-begin
       :end-before: confirmationmethod-end

Disable CLI Confirmation
************************

To disable CLI Confirmation capability, run the following commands:

.. code-block::

    ~(keystone_admin)$ system service-parameter-modify platform client cli_confirmations=disabled
    ~(keystone_admin)$ system service-parameter-apply platform
    ~(keystone_admin)$ source /etc/profile.d/cli_env.sh

-----------------------------------
Access |prod| CLIs and GUI Remotely
-----------------------------------

For details on how to setup and use remote access to |prod| CLIs and GUI, see
:ref:`remote-access-2209661be417`.


.. _enablingoidcforapi:

------------------------------------------------------------
Using OIDC Authentication and Authorization with |prod| CLIs
------------------------------------------------------------

|prod| CLIs use Keystone for authentication and authorization by default,
but can alternatively be configured to use |OIDC|. This section describes how
to configure and use OIDC-based authentication and authorization with |prod|
CLIs.

.. rubric:: |prereq|

Before using OIDC with the |prod| CLIs, ensure that a system administrator completes the following configuration steps:

- Configure and apply the |prod| oidc-auth-apps system application. For more information, see :ref:`local-oidc-idp-proxy-dex-a60ef1273c4f`.

-   Configure the kube-apiserver OIDC issuer variables (also used by |prod| API Servers). For more information, see :ref:`configure-kubernetes-for-oidc-token-validation-after-bootstrapping-the-system`.

-   Create one or more users and groups in the Identity Provider backend (e.g. |prod| Local LDAP, Remote |WAD| or Remote |OIDC|) of the oidc-auth-apps system application.

-   Configure |prod| OIDC authorization policies and establish role bindings between:

    -   |OIDC| Identity Provider (dex) backend usernames and/or group names, and

    -   |prod| static roles (for example, admin, configurator, operator, reader)
  
        .. note::

            When assigning higher-level roles, make sure to also explicitly
            include the corresponding lower-level roles.

            Example:

            When creating role bindings for ``admin``, also add the ``reader``
            role binding. This ensures complete coverage of permissions.
    
        -   Use the following syntax to add the role bindings:

            .. code-block::

                system service-parameter-add identity stx role-bindings=rolebinding1\;\rolebinding2\;\...

            where each role binding is of the form:

            .. code-block::

                %<OIDC-GROUP> or <OIDC-USER>:domain,project,role

            Where ``domain`` and ``project`` are optional. If not specified,
            ``domain`` defaults to **Default** and ``project`` defaults to **admin**.
            Currently, the only supported domain value is **Default**, and the
            only supported project value is **admin**.

            Example:

            .. code-block::

                $ system service-parameter-add identity stx role-bindings=%Level1SystemAdmin:Default,admin,admin\;\%Reader:reader

        -   Apply the configuration with the following command:

            .. code-block::

                $ system service-parameter-apply identity --section stx


.. rubric:: |context|

To use |OIDC| authentication with the |prod| CLI, within an SSH session connected to the active controller, complete the following steps:

.. rubric:: |proc|

#.  Run the following commands to set up your kubeconfig file (~/.kube/config). This setup only needs to be done once.

    .. code-block::

        $ kubeconfig-setup
        $ source ~/.profile

#.  Run the oidc-auth command to request a new or refreshed OIDC token. The
    oidc-auth command prompts you for your OIDC/LDAP password and updates your
    kubeconfig file (for example, ~/.kube/config).

    .. code-block::

        $ oidc-auth

    .. note::

        OIDC tokens expire. You must rerun oidc-auth periodically to refresh the token.

#.  Set up |prod| environment variables and specify that OIDC Authentication will
    be used by adding the ``oidc`` argument. This sets the ``STX_AUTH_TYPE``
    environment variable to ``oidc``.

    .. code-block::

        $ source local_starlingxrc oidc

    .. note::

        - If STX_AUTH_TYPE is set to 'oidc', |prod| CLIs use OIDC Authentication and the OIDC token from the user's kubeconfig file (e.g. ~/.kube/config).
        - If STX_AUTH_TYPE is not set, Keystone authentication is used by default.
        - The --stx-auth-type=oidc flag can also be added to the command if the environment variable is not set.

.. note::

    During a Kubernetes upgrade, clients may encounter temporary OIDC authentication
    failures. To avoid issues, please do not use OIDC authentication with clients
    (i.e., avoid the ``--stx-auth-type oidc`` CLI option or setting the ``STX_AUTH_TYPE``
    environment variable to ``oidc``) while the upgrade is in progress.

    If client access is required during the upgrade, use Keystone authentication instead.


--------------------------
Access |prod| REST APIs
--------------------------

.. _security-rest-api-access:

The REST APIs provide programmatic access to the |prod|.

The |prod| related public REST API Endpoints can be listed by
running the following command:

.. code-block:: none

    $ openstack endpoint list | grep public

Use these URLs as the prefix for the URL target of |prod| services REST API
messages documented here:


.. _security-rest-api-access-d18e40:

-   Starlingx – `https://docs.starlingx.io/api-ref/index.html
    <https://docs.starlingx.io/api-ref/index.html>`__

-   Keystone – `https://docs.openstack.org/api-ref/identity/v3/
    <https://docs.openstack.org/api-ref/identity/v3/>`__

-   Barbican – `https://docs.openstack.org/barbican/stein/api/
    <https://docs.openstack.org/barbican/stein/api/>`__
