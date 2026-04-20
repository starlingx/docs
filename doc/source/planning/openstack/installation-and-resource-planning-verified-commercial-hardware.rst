.. include:: /_stx-related-links/installation-and-resource-planning-verified-commercial-hardware.rln

.. ikn1516739312384
.. _installation-and-resource-planning-verified-commercial-hardware:

======================================
OpenStack Verified Commercial Hardware
======================================

Verified and approved hardware components for use with |prod-os| are listed
here.

.. only:: partner

    .. include:: /_includes/installation-and-resource-planning-verified-commercial-hardware.rest
        :start-after: certified-hardware-begin
        :end-before: certified-hardware-end

.. _installation-and-resource-planning-verified-commercial-hardware-verified-components:


.. list-table::
    :widths: 6 25
    :header-rows: 1

    * - **Component**
      - **Approved Hardware**
    * - Hardware Platforms
      - Hewlett Packard Enterprise

        - HPE ProLiant DL360 Gen10 Server

        - HPE ProLiant DL380p Gen8 Server

        - HPE ProLiant DL380 Gen11

        - HPE ProLiant DL360 Gen10 Plus

        - Supermicro SYS‑111C‑NR

        Dell

        - Dell PowerEdge R720

        - Dell PowerEdge R760

        - Dell PowerEdge XR8620t

        - Dell PowerEdge R550

        - Dell PowerEdge R750
    * - Disk Controllers
      - - Broadcom / LSI MegaRAID 12G SAS / PCIe Secure SAS39xx
        - Hewlett‑Packard Company Device 193f (rev 02)
        - Intel Sapphire Rapids SATA AHCI Controller (rev 11)
        - Intel C620 Series Chipset SATA Controller – AHCI mode (rev 0a)
        - Intel C620 Series Chipset SATA Controller – RAID mode (rev 0a)
        - Intel C620 Series Chipset SSATA Controller – AHCI mode (rev 0a)
        - Intel C620 Series Chipset SSATA Controller – RAID mode (rev 0a)
        - Micron 7450 PRO NVMe SSD (rev 01)
        - SK hynix PE9010 Series NVMe SSD
    * - Supported Reference Platforms
      - - Intel Iron Pass
        - Intel Wildcat Pass
    * - NICs Verified for PXE Boot, Management, and OAM Networks
      - - Intel I350 (Powerville) 1G
        - Intel 82599 (Niantic) 10G
        - Intel X540 10G
        - Intel X710/XL710 (Fortville) 10G
        - Intel Ethernet Controller E810‑C for SFP [1593]
        - Intel Ethernet Controller X710 for 10GBASE‑T [15ff]
        - Intel Ethernet Controller E810‑XXV for SFP [159b]
        - Intel Ethernet Controller XXV710 for 25GbE SFP28 [158b]
        - Mellanox ConnectX‑6 Lx (MT2894) [101f]
        - Mellanox ConnectX‑5 (MT27800) [1017]
        - Broadcom BCM5719 1G
        - Broadcom BCM5720 1G
        - Broadcom BCM57810 10G
        - BCM57414 NetXtreme‑E 10Gb/25Gb RDMA Ethernet Controller [16d7]
        - Broadcom NetXtreme BCM5720 Gigabit Ethernet [165f]
    * - NICs Verified for Data Interfaces
      - The following NICs are supported:

        - Intel 82599 (Niantic) 10G

        - Intel X710/XL710 (Fortville) 10 G

        - Intel Ethernet Controller E810‑C for SFP [1593]

        - Intel Ethernet Controller X710 for 10GBASE‑T [15ff]

        - Intel Ethernet Controller XXV710 for 25GbE SFP28 [158b]

        - Mellanox Technologies

          - MT27710 Family (ConnectX-4) 10G/25G

          - MT27700 Family (ConnectX-4) 40G

          - Mellanox ConnectX‑6 Lx (MT2894) [101f]

          - Mellanox ConnectX‑5 (MT27800) [1017]

    * - PCI passthrough or PCI SR-IOV NICs
      - - Intel 82599 (Niantic) 10 G
        - Intel X710/XL710 (Fortville) 10G
        - Intel Ethernet Controller E810‑C for SFP [1593]
        - Intel Ethernet Controller X710 for 10GBASE‑T [15ff]
        - Intel Ethernet Controller XXV710 for 25GbE SFP28 [158b]
        - Mellanox ConnectX‑6 Lx (MT2894) [101f]
        - Mellanox ConnectX‑5 (MT27800) [1017]

        .. note::
            The maximum number of VFs per hosted application instance, across all PCI devices, is 32.

            For example, a hardware encryption hosted application can be
            launched with virtio interfaces and 32 QAT VFs. However, a hardware
            encryption hosted application with an SR-IOV network interface
            (with 1 VF) can only be launched with 31 VFs.

        .. note::
            Dual-use configuration (PCI passthrough or PCI SR-IOV on the same
            interface) is supported for Fortville NICs only.
    * - Hardware Accelerators
      - - Intel 401xx Series QAT (rev 40)
        - Intel 401xx Series QAT Virtual Function (rev 40)
        - Intel Device 2710
    * - GPUs/Graphics
      - - ASPEED Graphics Family (rev 52)
        - Matrox G200eW3 Integrated Graphics Controller (rev 04)
        - Matrox MGA G200eH3 (rev 03)
    * - Board Management Controllers
      - - HPE Integrated Lights‑Out (iLO) Management Processor (rev 08)
        - HPE iLO5 Virtual USB Controller (rev 01)
        - Intel C620 Series Chipset Power Management Controller (rev 0a)

    * - .. only:: partner

            .. include:: /_includes/installation-and-resource-planning-verified-commercial-hardware.rest
                :start-after: vgpu-content-1-begin
                :end-before: vgpu-content-1-end
      - .. only:: partner

            .. include:: /_includes/installation-and-resource-planning-verified-commercial-hardware.rest
                :start-after: vgpu-content-2-begin
                :end-before: vgpu-content-2-end

    * - .. only:: partner

            .. include:: /_includes/installation-and-resource-planning-verified-commercial-hardware.rest
                :start-after: vgpu-content-3-begin
                :end-before: vgpu-content-3-end

      - .. only:: partner

            .. include:: /_includes/installation-and-resource-planning-verified-commercial-hardware.rest
                :start-after: vgpu-content-4-begin
                :end-before: vgpu-content-4-end


