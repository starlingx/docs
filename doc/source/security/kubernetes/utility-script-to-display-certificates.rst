

.. _utility-script-to-display-certificates:

------------------------------------------
Display Certificates Installed on a System
------------------------------------------

The system certificate-list command
-----------------------------------

The ``system certificate-list``  command can be used to list the platform
certificates present on the |prod| system with details such as expiry date,
residual time, subject, issuer and renewal behavior (manual or automatic).

The :command:`system certificate-list` command has the following options:

-   ``system certificate-list --expired`` lists the expired certificates.

-   ``system certificate-list --soon_to_expiry <N>`` lists the certificates
    expiring in given <N> days.

For example:

.. code-block:: none

    [sysadmin@controller-0 ~(keystone_admin)]$ system certificate-list
    +------------------------------------------------------------+
    admin_conf_client
    +------------------------------------------------------------+
    Residual Time : 359d
    Issue Date    : June 03 09:26:57 2024
    Expiry Date   : June 07 12:17:19 2025
    Issuer        : CN=starlingx
    Subject       : CN=kubernetes-admin,O=system:masters
    Renewal       : Automatic
    File Path     : /etc/kubernetes/admin.conf
    +------------------------------------------------------------+
    apiserver
    +------------------------------------------------------------+
    Residual Time : 359d
    Issue Date    : June 03 09:26:57 2024
    Expiry Date   : June 07 12:17:17 2025
    Issuer        : CN=starlingx
    Subject       : CN=kube-apiserver
    Renewal       : Automatic
    File Path     : /etc/kubernetes/pki/apiserver.crt
    +------------------------------------------------------------+
    ..etc

The command ``system k8s-certificate-list`` can be used to list all k8s
tls/opaque type certificates present on the |prod| system with details such as
expiry date, residual time, subject, issuer and renewal behavior (manual or
automatic).

The :command:`system k8s-certificate-list` command has the following options:

-   ``system k8s-certificate-list --expired`` lists the expired certificates.

-   ``system k8s-certificate-list --soon_to_expiry <N>`` lists the certificates
    expiring in given <N> days.

For example:

.. code-block:: none

    [sysadmin@controller-0 ~(keystone_admin)]$ system k8s-certificate-list
    +------------------------------------------------------------+
    cm-cert-manager-webhook-ca/ca.crt
    +------------------------------------------------------------+
    Residual Time : 359d
    Issue Date    : June 07 12:22:41 2024
    Expiry Date   : June 07 12:22:41 2025
    Issuer        : CN=cert-manager-webhook-ca
    Subject       : CN=cert-manager-webhook-ca
    Namespace     : cert-manager
    Secret        : cm-cert-manager-webhook-ca
    Renewal       : Automatic
    Secret Type   : Opaque
    +------------------------------------------------------------+
    cm-cert-manager-webhook-ca/tls.crt
    +------------------------------------------------------------+
    Residual Time : 359d
    Issue Date    : June 07 12:22:41 2024
    Expiry Date   : June 07 12:22:41 2025
    Issuer        : CN=cert-manager-webhook-ca
    Subject       : CN=cert-manager-webhook-ca
    Namespace     : cert-manager
    Secret        : cm-cert-manager-webhook-ca
    Renewal       : Automatic
    Secret Type   : Opaque
    +------------------------------------------------------------+

    ..etc


The command ``system certificate-show <certificate name>`` shows the full
details of the certificate, the certificate name can be picked from ``system
certificate-list`` output.

For example:

.. code-block:: none

    [sysadmin@controller-0 ~(keystone_admin)]$ system certificate-show system-restapi-gui-certificate
    Certificate:
        Residual Time: 84d
        Version: v3
        Serial Number: 0xf6de1076c4f523ae530b39730c61a769
        Issuer: CN=starlingx
        Validity:
            Not Before: June 07 12:25:25 2024
            Not After: September 05 12:25:25 2024
        Subject: CN=system-restapi-gui,O=starlingx,L=78269f12243d4b19b1bf5687e2359c5a
        Subject Public Key Info:
            key_size: (2048 bit)
        X509v3 extensions:
            X509v3 Key Usage:
                values: Digital Signature, Key Encipherment
                critical: True
            X509v3 Basic Constraints:
                CA: False
                critical: True
            X509v3 Authority Key Identifier:
                keyid: a783e3e1c720c9b5dc2537b07f90a49b0ecdf744
            X509v3 Subject Alternative Name:
                DNS: ['78269f12243d4b19b1bf5687e2359c5a.starlingx.local']
                IP Address: ['10.10.10.12']
        Signature Algorithm: sha256WithRSAEncryption
        Signature: 02ac2fe1e4[...]
        File Path: /etc/ssl/private/server-cert.pem
        Renewal: Automatic
        Namespace: deployment
        Secret: system-restapi-gui-certificate


The command ``system k8s-certificate-show <certficate name>`` shows the full
details of the k8s certificate, the certificate name can be picked from ``system
k8s-certificate-list`` output.

For example:

.. code-block:: none

    [sysadmin@controller-0 ~(keystone_admin)]$ system k8s-certificate-show system-local-ca
    Certificate:
        Residual Time: 3640d
        Version: v3
        Serial Number: 0x3cb901b2b670bf0996d2c4f52c6d809e061d03d4
        Issuer: CN=starlingx
        Validity:
            Not Before: June 03 09:26:57 2024
            Not After: June 01 09:26:57 2034
        Subject: CN=starlingx
        Subject Public Key Info:
            key_size: (4096 bit)
        X509v3 extensions:
            X509v3 Subject Alternative Name:
                DNS: ['starlingx']
            X509v3 Key Usage:
                values: Digital Signature, Key Encipherment
            X509v3 Basic Constraints:
                CA: True
                critical: True
        Signature Algorithm: sha256WithRSAEncryption
        Signature: af88723bb8[...]
        Namespace: cert-manager
        Secret: system-local-ca
        Renewal: Manual
        Secret Type: kubernetes.io/tls


The show-certs.sh script
------------------------

.. note::
    This script is deprecated and no longer maintained.

The ``show-certs.sh`` script is an alternative way that can be used to display
a list of the specific certificates present on a |prod| system with details
such as expiry date, residual time, subject, issuer and renewal behavior
(manual or automatic).

The :command:`show-certs.sh` command has the following options:

**sudo show-certs.sh [-k] [-e <number-of-days>] [-h]**

where:

By default, :command:`show-certs.sh` command displays the platform-managed
system certificates, and (highlighted in red) certificates requiring manual
renewal, and certificates expiring within 90 days.

options:

``-k`` displays certificates found in any Kubernetes SECRETS; this may include
platform certificates and end-users' certificates.

``-e`` <number-of-days>. Changes to highlight (in red) certificates within
<number-of-days> of expiry.

``-h`` displays help

.. note::

    This command can only be run locally on the active controller, in an SSH
    shell.

For example:

.. code-block:: none

    ~(keystone_admin)]$ sudo show-certs.sh

    registry.local  CERTIFICATE:
    -----------------------------------------------------
    Renewal 	    :  Manual
    Filename	    :  /etc/ssl/private/registry-cert.crt
    Subject         :  /CN=registry.local
    Issuer          :  /CN=registry.local
    Issue Date	    :  Aug 31 01:43:09 2021 GMT
    Expiry Date	    :  Aug 31 01:43:09 2022 GMT
    Residual Time   :  341d
    -----------------------------------------------------

    local-openldap / deployment  /  system-openldap-local-certificate  CERTIFICATE:
    ------------------------------------------
    Renewal        :  Automatic [Managed by Cert-Manager]
    Namespace      :  deployment
    Secret         :  system-openldap-local-certificate
    Subject        :  CN = system-openldap
    Issuer         :  CN = starlingx
    Issue Date     :  Jul 6 16:15:30 2023 GMT
    Expiry Date    :  Oct 4 16:15:30 2023 GMT
    Residual Time  :  89d

    … etc


For scalability reasons, in a Distributed cloud system, the Subcloud ICA
certificates that are present on a SystemController are redirected to a file.
The script displays the path to the file with a note at the end of the
displayed output.

.. code-block:: none

    Subcloud ICA certificates (*-adminep-ca-certificate) are saved to
    /tmp/subcloud-icas-tls-secrets.HqZSBQoUUJ.txt in order to limit the
    size of the output.

For example,

.. code-block:: none

    ~(keystone_admin)]$ cat /tmp/subcloud-icas-tls-secrets.HqZSBQoUUJ.txt

    Renewal                              Namespace  Secret		             Residual Time
    ---------------------------------------------------------------------------------------
    Automatic [Managed by Cert-Manager]   dc-cert   subcloud1-adminep-ca-certificate   364d
    Automatic [Managed by Cert-Manager]   dc-cert   subcloud10-adminep-ca-certificate  364d
    Automatic [Managed by Cert-Manager]   dc-cert   subcloud100-adminep-ca-certificate 364d
    ---------------------------------------------------------------------------------------

