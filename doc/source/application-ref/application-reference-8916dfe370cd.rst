.. WARNING: Add no lines of text between the label immediately following
.. and the title.

.. meta::
   :remove-column-from-html-table: Images
   :remove-column-emptied-row: 1
   :docs-build-context: starlingx

|hide-empty-rows|

.. _application-reference-8916dfe370cd:

.. NOTE: Tables in this file may be modified during builds.
.. These changes and any others that have not been checked in, are reverted
.. after the build. If you make changes, you must check them in before building
.. or they will be lost.

=====================
Platform Applications
=====================

.. to be reviewed

The |prod| platform includes containerized applications that are
deployed and managed within its Kubernetes-based infrastructure. |prod|
applications are categorized into two types:

* **Mandatory applications** - installed automatically to support core system
  functions.

* **Optional applications** - can be added later to expand or customize the
  platform.

The **Application Reference** table below lists the applications supported in
|prod|. The table also indicates which applications are mandatory and which
are optional. Use the links in the table to access detailed descriptions,
along with instructions for uploading, configuring, and applying
each application.

|prod| provides a set of commands for managing the lifecycle of these
containerized Platform Applications. For more information, see :ref:`application-management-commands`.

Some applications depend on others, requiring system applications to be
uploaded and applied in a specific order. For more information on these
dependencies, refer to the individual application entries in the table below,
which include links to detailed documentation for each application.


.. only:: partner

    .. include:: /_includes/application-reference-8916dfe370cd.rest
        :start-after: note-begin
        :end-before: note-end

.. note::

    Platform Applications are automatically updated when a newer version is
    delivered through a Patch Release or Major Release upgrade. Downgrades also
    occur automatically when patches are removed. For uploaded  applications,
    manual updates require deleting the existing version before uploading a new
    one.



.. list-table::
   :header-rows: 1

   * - Application name
     - Charts
     - Mandatory / Optional
     - Underlying Opensource Project version
     - Link to more detailed application section
     - Images
   * - intel-device-plugins-operator
     - intel-device-plugins-operator-0.34-1

       intel-device-plugins-qat-0.34-1

       intel-device-plugins-gpu-0.34-1

       intel-device-plugins-dsa-0.34-1

       secret-observer-0.3-1
     - Optional
     - v.0.34-1
     - :ref:`intel-device-plugins-operator-application-overview-c5de2a6212ae`
     - docker.io/intel/intel-deviceplugin-operator:0.34.1

       docker.io/intel/intel-gpu-plugin:0.34.1

       docker.io/intel/intel-gpu-initcontainer:0.34.1

       docker.io/intel/intel-qat-plugin:0.34.1

       docker.io/intel/intel-dsa-plugin:0.34.1

       docker.io/intel/intel-idxd-config-initcontainer:0.34.1
   * - kubevirt-app
     - kubevirt-app-1.5.1
     - Optional
     - v1.5.1
     - :ref:`introduction-bb3a04279bf5`
     - docker.io/starlingx/stx-kubevirt-app:stx.12.0-v1.5.1

       quay.io/kubevirt/cdi-apiserver:v1.63.0

       quay.io/kubevirt/cdi-cloner:v1.63.0

       quay.io/kubevirt/cdi-controller:v1.63.0

       quay.io/kubevirt/cdi-importer:v1.63.0

       quay.io/kubevirt/cdi-operator:v1.63.0

       quay.io/kubevirt/cdi-uploadproxy:v1.63.0

       quay.io/kubevirt/cdi-uploadserver:v1.63.0

       quay.io/kubevirt/virt-api:v1.5.1

       quay.io/kubevirt/virt-controller:v1.5.1

       quay.io/kubevirt/virt-handler:v1.5.1

       quay.io/kubevirt/virt-launcher:v1.5.1

       quay.io/kubevirt/virt-operator:v1.5.1
   * - power-metrics
     - cadvisor-v0.53.0

       telegraf-v1.36.4
     - Optional
     - cadvisor: v0.53.0

       telegraf: v1.36.4
     - :ref:`install-power-metrics-application-a12de3db7478`
     - docker.io/starlingx/telegraf:stx.12.0-v1.36.4

       ghcr.io/google/cadvisor:v0.53.0
   * - dell-storage
     - csi-isilon-2.15.0

       csi-powermax-2.15.0

       csi-powerstore-2.15.0

       csi-unity-2.15.0

       csi-vxflexos-2.15.0

       csm-replication-1.13.0

       karavi-observability-1.13.0
     - Optional
     - v2.15.0
     - :ref:`dell-storage-backend-28f5771e6d9b`
     - docker.io/nginxinc/nginx-unprivileged:1.29.3

       docker.io/otel/opentelemetry-collector:0.135.0

       quay.io/dell/container-storage-modules/csi-isilon:v2.15.0

       quay.io/dell/container-storage-modules/csi-powermax:v2.15.0

       quay.io/dell/container-storage-modules/csi-powerstore:v2.15.0

       quay.io/dell/container-storage-modules/csi-unity:v2.15.0

       quay.io/dell/container-storage-modules/csi-volumegroup-snapshotter:v1.8.1

       quay.io/dell/container-storage-modules/csi-vxflexos:v2.15.0

       quay.io/dell/container-storage-modules/csipowermax-reverseproxy:v2.14.0

       quay.io/dell/container-storage-modules/csm-authorization-sidecar:v2.3.0

       quay.io/dell/container-storage-modules/csm-metrics-powerflex:v1.13.0

       quay.io/dell/container-storage-modules/csm-metrics-powermax:v1.8.0

       quay.io/dell/container-storage-modules/csm-metrics-powerscale:v1.10.0

       quay.io/dell/container-storage-modules/csm-metrics-powerstore:v1.12.0

       quay.io/dell/container-storage-modules/csm-topology:v1.11.0

       quay.io/dell/container-storage-modules/dell-csi-migrator:v1.9.0

       quay.io/dell/container-storage-modules/dell-csi-node-rescanner:v1.8.0

       quay.io/dell/container-storage-modules/dell-csi-replicator:v1.13.0

       quay.io/dell/container-storage-modules/dell-replication-controller:v1.13.0

       quay.io/dell/container-storage-modules/podmon:v1.14.0

       quay.io/dell/storage/powerflex/sdc:4.5.4

       registry.k8s.io/sig-storage/csi-attacher:v4.9.0

       registry.k8s.io/sig-storage/csi-external-health-monitor-controller:v0.15.0

       registry.k8s.io/sig-storage/csi-node-driver-registrar:v2.14.0

       registry.k8s.io/sig-storage/csi-provisioner:v5.3.0

       registry.k8s.io/sig-storage/csi-resizer:v1.14.0

       registry.k8s.io/sig-storage/csi-snapshotter:v8.3.0
   * - security-profiles-operator
     - security-profiles-operator-0.8.7
     - Optional
     - v0.8.3
     - :ref:`install-security-profiles-operator-1b2f9a0f0108`
     - docker.io/starlingx/security-profiles-operator: stx.12.0-v0.8.3-1

       gcr.io/kubebuilder/kube-rbac-proxy:v0.15.0
   * - ptp-notification
     - ptp-notification-2.0.75
     - Optional
     - N/A
     - :ref:`install-ptp-notifications`
     - docker.io/rabbitmq:4.1.2

       docker.io/starlingx/locationservice-base:stx.11.0-v2.2.6

       docker.io/starlingx/notificationclient-base:stx.11.0-v2.3.3

       docker.io/starlingx/notificationservice-base-v2:stx.11.0-v2.4.5

       docker.io/starlingx/notificationservice-base:stx.11.0-v2.2.8
   * - snmp
     - snmp-1.1-0
     - Optional
     - v1.1-0
     - :ref:`snmp-overview`
     - docker.io/starlingx/stx-snmp:stx.10.0-v1.0.2

       docker.io/starlingx/stx-fm-subagent:stx.11.0-v1.0.2

       docker.io/starlingx/stx-fm-trap-subagent:stx.9.0-v1.0.2
   * - auditd
     - auditd-1.0.4
     - Optional
     - N/A
     - :ref:`auditd-support-339a51d8ce16`
     - docker.io/starlingx/stx-audit:stx.12.0-v1.0.0
   * - oidc-auth-apps
     - dex-0.24.0

       secret-observer-0.1.9

       oidc-client-0.1.25
     - Mandatory
     - dex v2.44.0

       dex helm chart 0.24.0
     - :ref:`local-oidc-idp-proxy-dex-a60ef1273c4f`
     - ghcr.io/dexidp/dex:v2.44.0

       docker.io/curlimages/curl:8.17.0

       docker.io/starlingx/stx-oidc-client:stx.12.0-v1.0.10
   * - node-interface-metrics-exporter
     - node-interface-metrics-exporter-0.1.8
     - Optional
     - N/A
     - :ref:`node-interface-metrics-exporter-application-d98b2707c7e9`
     - registry.k8s.io/starlingx/metrics-exporter-api:stx.12.0-v3.0.0
   * - nginx-ingress-controller

     - ingress-nginx-4.14.3
     - Mandatory
     - v4.14.3
     - :ref:`the-cert-manager-bootstrap-process`
     - registry.k8s.io/defaultbackend-amd64:1.5

       registry.k8s.io/ingress-nginx/controller:v1.14.3

       registry.k8s.io/ingress-nginx/kube-webhook-certgen:v1.6.7
   * - metrics-server
     - metrics-server-3.13.0
     - Optional
     - v3.13.0
     - :ref:`kubernetes-admin-tutorials-metrics-server`
     - docker.io/starlingx/stx-metrics-server-sample-app:stx.7.0-v1.0.0

       registry.k8s.io/metrics-server/metrics-server:v0.8.0

       registry.k8s.io/autoscaling/addon-resizer:1.8.23
   * - harbor
     - harbor-1.12.4
     - Optional
     - v2.8.0
     - :ref:`harbor-as-system-app-1d1e3ec59823`
     - docker.io/goharbor/harbor-core:v2.8.0

       docker.io/goharbor/harbor-db:v2.8.0

       docker.io/goharbor/harbor-exporter:v2.8.0

       docker.io/goharbor/harbor-jobservice:v2.8.0

       docker.io/goharbor/nginx-photon:v2.8.0

       docker.io/goharbor/notary-server-photon:v2.8.0

       docker.io/goharbor/notary-signer-photon:v2.8.0

       docker.io/goharbor/harbor-portal:v2.8.0

       docker.io/goharbor/redis-photon:v2.8.0

       docker.io/goharbor/harbor-registryctl:v2.8.0

       docker.io/goharbor/registry-photon:v2.8.0

       docker.io/goharbor/trivy-adapter-photon:v2.8.0
   * - vault
     - vault-0.25.0

       vault-manager-1.0.1
     - Optional
     - Hashicorp Vault 1.14.0,

       Hashicorp vault-helm chart 0.25.0
     - :ref:`security-vault-overview`
     - docker.io/hashicorp/vault:1.14.0

       docker.io/hashicorp/vault-csi-provider:1.4.0

       docker.io/hashicorp/vault-k8s:1.2.1

       docker.io/starlingx/stx-vault-manager:stx.12.0-v1.34.3
   * - oran-o2
     - oran-o2-v2.2.1
     - Optional
     - v2.2.1
     - :ref:`oran-o2-application-b50a0c899e66`
     - docker.io/library/postgres:9.6

       docker.io/library/redis:7.0.5-alpine3.16

       docker.io/oranscinf/pti-o2imsdms:2.0.0

       docker.io/oranscinf/pti-o2imsdms:2.0.3

       docker.io/oranscinf/pti-o2imsdms:2.0.4

       docker.io/oranscinf/pti-o2imsdms:2.2.1
   * - portieris
     - Portieris Helm-0.13.35-1
     - Optional
     - v0.13.35
     - :ref:`install-portieris`
     - icr.io/portieris/portieris:v0.13.35

       registry.local:9001/icr.io/portieris
   * - sts-silicom
     - sts-silicom-v0.0.15
     - Optional
     - 727b7ca0afee06c1b93fec8ad518c6b43095e49d
     - :ref:`configure-silicom-sts-ptp-application-1bc4a8d07aad`
     - quay.io/silicom/gpsd:3.23.1

       quay.io/silicom/grpc-tsyncd:2.1.2.18

       quay.io/silicom/phc2sys:3.1-00193-g6bac465

       quay.io/silicom/tsyncd:2.1.3.6
   * - cert-manager
     - cert-manager-v1.18.5
     - Mandatory
     - v1.18.5
     - :ref:`the-cert-manager-bootstrap-process`
     - quay.io/jetstack/cert-manager-controller:v1.18.5

       quay.io/jetstack/cert-manager-webhook:v1.18.5

       quay.io/jetstack/cert-manager-cainjector:v1.18.5

       quay.io/jetstack/cert-manager-acmesolver:v1.18.5

       quay.io/jetstack/cert-manager-startupapicheck:v1.18.5
   * - platform-integ-apps
     - ceph-csi-rbd-3.15.0

       ceph-csi-cephfs-3.15.0

       ceph-pools-audit-1.1.0
     - Optional
     - v3.15.0
     - :ref:`default-behavior-of-the-cephfs-provisioner`
     - registry.k8s.io/sig-storage/csi-provisioner:v5.3.0

       registry.k8s.io/sig-storage/csi-resizer:v1.14.0

       registry.k8s.io/sig-storage/csi-snapshotter:v8.3.0

       registry.k8s.io/sig-storage/csi-attacher:v4.10.0

       registry.k8s.io/sig-storage/csi-node-driver-registrar:v2.15.0

       quay.io/cephcsi/cephcsi:v3.15.0

       docker.io/openstackhelm/ceph-config-helper:ubuntu_jammy_18.2.2-1-20241210
   * - node-feature-discovery
     - node-feature-discovery-v0.18.3
     - Optional
     - v0.18.3
     - :ref:`install-node-feature-discovery-nfd-starlingx-application-70f6f940bb4a`
     - registry.k8s.io/nfd/node-feature-discovery:v0.18.3
   * - sriov-fec-operator
     - sriov-fec-operator-1.0.8
     - Optional
     - v2.12.0
     - :ref:`configure-sriov-fec-operator-to-enable-hw-accelerators-for-hosted-vran-containarized-workloads`
     - docker.io/starlingx/sriov-fec-daemon:stx.12.0-v2.12.0

       docker.io/starlingx/sriov-fec-labeler:stx.12.0-v2.12.0

       docker.io/starlingx/sriov-fec-operator:stx.12.0-v2.12.0

       ghcr.io/k8snetworkplumbingwg/sriov-network-device-plugin:v3.7.0

       registry.k8s.io/kubebuilder/kube-rbac-proxy:v0.15.0
   * - istio
     - base-1.28.3

       cni-1.28.3

       istiod-1.28.3

       istio-ingress-1.28.3

       istio-egress-1.28.3

       kiali-server-2.18.0
     - Optional
     - Istio - 1.28.3

       Kiali - v2.18.0
     - :ref:`istio-service-mesh-application-eee5ebb3d3c4`
     - docker.io/istio/install-cni:1.28.3

       docker.io/istio/pilot:1.28.3

       docker.io/istio/proxyv2:1.28.3

       quay.io/kiali/kiali:v2.18.0
   * - kubernetes-power-manager
     - kubernetes-power-manager-v2.5.1
     - Optional
     - v2.5.1
     - :ref:`configurable-power-manager-04c24b536696`
     - docker.io/intel/power-node-agent:v2.5.0

       docker.io/intel/power-operator:v2.5.0
   * - app-netapp-storage
     - N/A
     - Optional
     - v25.10.0
     - :ref:`configure-an-external-netapp-deployment-as-the-storage-backend`
     - docker.io/netapp/trident:25.10.0

       registry.k8s.io/sig-storage/csi-attacher:v4.10.0

       registry.k8s.io/sig-storage/csi-node-driver-registrar:v2.15.0

       registry.k8s.io/sig-storage/csi-provisioner:v5.3.0

       registry.k8s.io/sig-storage/csi-resizer:v1.14.0

       registry.k8s.io/sig-storage/csi-snapshotter:v8.3.0

       docker.io/library/busybox:1.37.0
   * - rook-ceph
     - rook-ceph-1.17.8

       rook-ceph-cluster-1.17.8

       rook-ceph-provisioner-2.2.0

       rook-ceph-floating-monitor-2.2.0
     - Optional
     - v1.17.8
     - :ref:`install-rook-ceph-a7926a1f9b70`
     - quay.io/ceph/ceph:v18.2.7

       quay.io/cephcsi/cephcsi:v3.14.2

       registry.k8s.io/sig-storage/csi-provisioner:v5.2.0

       registry.k8s.io/sig-storage/csi-node-driver-registrar:v2.13.0

       registry.k8s.io/sig-storage/csi-resizer:v1.13.2

       registry.k8s.io/sig-storage/csi-snapshotter:v8.2.1

       docker.io/openstackhelm/ceph-config-helper:ubuntu_jammy_18.2.2-1-20241210

       docker.io/rook/ceph:v1.17.8

       registry.k8s.io/sig-storage/csi-attacher:v4.8.1

       docker.io/bitnamilegacy/kubectl:1.33.4

       docker.io/starlingx/stx-ceph-manager:stx.12.0-v18.2.2-0
   * - stx-openstack
     - `starlingx/openstack-armada-app <https://opendev.org/starlingx/openstack-armada-app/src/branch/master/stx-openstack-helm-fluxcd/stx-openstack-helm-fluxcd>`__
     - Optional
     - OpenStack 2024.1 Caracal
     - |_os-install-guide|
     - N/A
   * - .. only:: starlingx

          intel-ethernet-operator
     - .. only:: starlingx

          sriov-network-operator

          intel-ethernet-operator-1.0.0
     - .. only:: starlingx

          Optional
     - .. only:: starlingx

          v1.0.0
     - .. only:: starlingx

          :ref:`configure-intel-e810-nics-using-intel-ethernet-operator`
     - .. only:: starlingx

          N/A
   * - ipsec-policy-operator
     - ipsec-policy-agent-1.0.0

       ipsec-policy-manager-1.0.0
     - Optional
     - N/A
     - :ref:`configure-ipsec-for-selected-inter-host-pod-to-pod-traffic-usi-8cb9b4342b5d`
     - docker.io/starlingx/stx-ipsec-policy-manager-operator:stx.12.0-v1.0.0

       docker.io/starlingx/stx-ipsec-policy-agent-operator:stx.12.0-v1.0.0

   * - kernel-module-management
     - kernel-module-management-1.0.0
     - Optional
     - v2.3.0
     - :ref:`kernel-module-management-application-b5e83f99936a`
     - docker.io/starlingx/kmm-operator:stx.12.0-v2.3.0-g732308d

       docker.io/starlingx/kmm-webhook:stx.12.0-v2.3.0-g732308d

       docker.io/starlingx/kmm-signimage:stx.12.0-v2.3.0-g732308d

       docker.io/starlingx/kmm-worker:stx.12.0-v2.3.0-g732308d

       gcr.io/kaniko-project/executor:236ba5690eda9170d0157aa8137ebbeb09d38685

   * - .. only:: partner

          deployment-manager
     - .. only:: partner

          .. include:: /_includes/application-reference-8916dfe370cd.rest
            :start-after: deployment-manager-chart2-begin
            :end-before: deployment-manager-chart2-end
     - .. only:: partner

          .. include:: /_includes/application-reference-8916dfe370cd.rest
            :start-after: deployment-manager-optional2-begin
            :end-before: deployment-manager-optional2-end
     - .. only:: partner

          .. include:: /_includes/application-reference-8916dfe370cd.rest
            :start-after: deployment-manager-version2-begin
            :end-before: deployment-manager-version2-end
     - .. only:: partner

          .. include:: /_includes/application-reference-8916dfe370cd.rest
            :start-after: deployment-manager-ref2-begin
            :end-before: deployment-manager-ref2-end
     - .. only:: partner

          .. include:: /_includes/application-reference-8916dfe370cd.rest
            :start-after: deployment-manager-image2-begin
            :end-before: deployment-manager-image2-end
