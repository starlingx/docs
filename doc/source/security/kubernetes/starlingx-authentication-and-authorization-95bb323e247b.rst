.. WARNING: Add no lines of text between the label immediately following
.. and the title.

.. _starlingx-authentication-and-authorization-95bb323e247b:

==========================================
StarlingX Authentication and Authorization
==========================================

.. rubric:: |context|

|prod| REST API, CLI and Horizon/GUI authentication is automatically configured
to use Keystone user and password for authentication.  See :ref:`keystone-accounts`
for details. 

|prod| REST API , CLI and Horizon/GUI authorization is automatically configured
to use Keystone roles for authorization.  See :ref:`keystone-account-roles-64098d1abdc1`
for details to assign Keystone roles to Keystones users and details on supported Keystone roles. 

.. contents:: |minitoc|
   :local:
   :depth: 2

-----------------------------------
StarlingX Horizon/GUI Configuration 
-----------------------------------
 
.. include:: configure-http-and-https-ports-for-horizon-using-the-cli.rest

.. include:: configure-horizon-user-lockout-on-failed-logins.rest

-----------------------------------------------------------
Access StarlingX CLI locally from SSH/Local Console Session 
-----------------------------------------------------------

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

StarlingX system and host management commands are executed with the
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

StarlingX fault management commands are executed with the :command:`fm` command.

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
Confirmation capability is enabled, see
:ref:`confirmation-support-8f0f2784db15`.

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

--------------------------------------
Access StarlingX CLIs and GUI Remotely  
--------------------------------------

For details on how to setup and use remote access to |prod| CLIs and GUI, see
:ref:`remote-access-2209661be417`. 

--------------------------
Access StarlingX REST APIs  
--------------------------

.. _security-rest-api-access:

The REST APIs provide programmatic access to the |prod|.

The StarlingX Platform related public REST API Endpoints can be listed by
running the following command:

.. code-block:: none

    $ openstack endpoint list | grep public

Use these URLs as the prefix for the URL target of StarlingX Platform
services REST API messages documented here:


.. _security-rest-api-access-d18e40:

-   Starlingx – `https://docs.starlingx.io/api-ref/index.html
    <https://docs.starlingx.io/api-ref/index.html>`__

-   Keystone – `https://docs.openstack.org/api-ref/identity/v3/
    <https://docs.openstack.org/api-ref/identity/v3/>`__

-   Barbican – `https://docs.openstack.org/barbican/stein/api/
    <https://docs.openstack.org/barbican/stein/api/>`__
