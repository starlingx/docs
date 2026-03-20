.. _advanced-ptp-configuration-334a08dc50fb:

==========================
Advanced PTP Configuration
==========================

.. caution::

   Parameters are written to the ``ptp4l`` configuration file without error
   checking. Caution must be taken to ensure that parameter names and values
   are correct as errors will cause ``ptp4l`` launch failures.


Configure ITU-T G.8275.1 Grandmaster Settings Fields
----------------------------------------------------

Users can configure ``ptp4l`` instances to set the |PTP| Announce messages
fields in conformance with the ITU-T G.8275.1/Y.1369.1 |PTP| profile. This
configuration is recommended for nodes that are configured as a |T-GM| or |T-BC|
and using the G.8275.1 |PTP| profile.

.. rubric:: |prereq|

-  The system should be configured with at least one ``ptp4l`` instance. See
   :ref:`configuring-ptp-service-using-the-cli` for more information.

-  Any ``ptp4l`` instances using the G.8275.1 profile must be configured with
   the ``dataset_comparison=G.8275.x`` instance parameter. This parameter
   enables the G.8275.1 |PTP| profile for the ``ptp4l`` instance.

   .. code-block:: none

      ~(keystone_admin)]$ system ptp-instance-parameter-add <ptp4l instance> dataset_comparison=G.8275.x


.. rubric:: |context|

The following section provides additional details about the relevant Announce
message fields and how to configure their value.

.. code-block::

     507c6f.fffe.21bb24-0 seq 0 RESPONSE MANAGEMENT GRANDMASTER_SETTINGS_NP
             clockClass              6
             clockAccuracy           0x20
             offsetScaledLogVariance 0x4e5d
             currentUtcOffset        37
             leap61                  0
             leap59                  0
             currentUtcOffsetValid   1
             ptpTimescale            1
             timeTraceable           1
             frequencyTraceable      1
             timeSource              0x20


Each of the fields are explained below:

``clockClass``
   This field is dynamically set by |prod| based on the state of the Primary
   Reference Time Clock (PRTC) used by the ``ptp4l`` instance. No user
   configuration is required.


``clockAccuracy``
   Default value (not locked to |PRTC|): ``0xfe``

   Default value (locked to |PRTC|): ``0x20``

   When a ``ptp4l`` instance is locked to a |PRTC|, the value will be
   dynamically updated to 0x20.

   If the ``ptp4l`` instance is connected to an Enhanced Primary Reference Time
   Clock (ePRTC), the locked value can be changed by using a ``ptp4l`` instance
   parameter.

   .. code-block:: none

        ~(keystone_admin)]$ system ptp-instance-parameter-add <ptp4l instance> clockAccuracy=0x21


``offsetScaledLogVariance``
   Default value (not locked to |PRTC|): ``0xffff``

   Default value (locked to |PRTC|): ``0x4e5d``

   The ``offsetScaledLogVariance`` attribute characterizes the stability of the
   clock. If the ``ptp4l`` instance is connected to an |ePRTC|, the locked
   value can be changed by using a ``ptp4l`` instance parameter.

   .. code-block:: none

        ~(keystone_admin)]$ system ptp-instance-parameter-add <ptp4l instance> offsetScaledLogVariance=0x4b32


``currentUtcOffset``
   Default value: ``37``

   The current offset between TAI and UTC. This value does not need to be
   altered unless IERS introduces a new leap-second into UTC. If necessary, the
   value can be altered for testing purposes using a ``ptp4l`` instance
   parameter.

   .. code-block:: none

        ~(keystone_admin)]$ system ptp-instance-parameter-add <ptp4l instance> utc_offset=37

``leap61``
   Default value: ``0``

   This attribute is used to handle the addition of a new leap-second. |prod|
   does not currently support altering the **leap61** attribute.


``leap59``
   Default value: ``0``

   This attribute is used to handle the addition of a new leap-second. |prod|
   does not currently support altering the **leap59** attribute.


``currentUtcOffsetValid``
   Default value: ``0``

   This value should be set to 1 in order to indicate that ``currentUtcOffset``
   value is correct and suitable for use by downstream nodes. The attribute can
   be altered using a ``ptp4l`` instance parameter.

   .. code-block:: none

        ~(keystone_admin)]$ system ptp-instance-parameter-add <ptp4l instance> currentUtcOffsetValid=1


``ptpTimescale``
   Default value: ``1``

   This attribute should always be set to 1 according to the G.8275.1 |PTP|
   profile.


``timeTraceable``
   Default value: ``0``

   This attribute is dynamically set by |prod| based on the ``ptp4l``
   instance's connection to a |PRTC|. When a |PRTC| is connected to the
   ``ptp4l`` instance, **timeTraceable** will be set to 1.


``frequencyTraceable``
   Default value: ``0``

   This attribute is dynamically set by |prod| based on the ``ptp4l``
   instance's connection to a |PRTC|. When a |PRTC| with frequency information
   is connected to the ``ptp4l`` instance, **frequencyTraceable** will be set
   to 1.


``timeSource``
   Default value: ``0xa0``

   This attribute describes the type of clock used for the |PRTC|. The default
   value of ``0xa0`` indicates the use of an internal oscillator on the PTP
   |NIC|. |prod| will automatically update this value to ``0x20`` (GPS) if it
   detects that the ``ptp4l`` instance is utilizing a GPS time source.

   Users can change this attribute using a ``ptp4l`` instance parameter. For a
   comprehensive list of time source types and their respective values, consult
   the G.8275.1 standard.

   .. code-block:: none

        ~(keystone_admin)]$ system ptp-instance-parameter-add <ptp4l instance> timeSource=0x20


Apply PTP configuration
~~~~~~~~~~~~~~~~~~~~~~~

After assigning ``ptp4l`` instance parameters, apply the new |PTP|
configuration using ``system ptp-instance-apply``.

Verify Announce Message Attributes
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

The |PTP| Announce Message Attributes can be viewed using the `pmc` tool.

.. code-block:: none

     sudo pmc -u -b 0 -f /etc/linuxptp/ptpinstance/<ptp4l instance config file> 'GET GRANDMASTER_SETTINGS_NP'

     sending: GET GRANDMASTER_SETTINGS_NP
       507c6f.fffe.21bb24-0 seq 0 RESPONSE MANAGEMENT GRANDMASTER_SETTINGS_NP
               clockClass              6
               clockAccuracy           0x20
               offsetScaledLogVariance 0x4e5d
               currentUtcOffset        37
               leap61                  0
               leap59                  0
               currentUtcOffsetValid   1
               ptpTimescale            1
               timeTraceable           1
               frequencyTraceable      1
               timeSource              0x20


The log output for dynamically updated values can be found in
``/var/log/collectd.log``.

Ts2phc Offset Spike Mitigation
------------------------------

``ts2phc`` can be configured to detect and ignore intermittent offset spikes that
may result in incorrect clock adjustments. This behavior is controlled using
the global instance parameter ``max_phc_update_skip_cnt``. The
``max_phc_update_skip_cnt`` parameter is the number of consecutive offset
spikes in a row that will be ignored. For example, setting
``max_phc_update_skip_cnt`` to 120 would allow ``ts2phc`` to ignore 120 consecutive
offset spike incidents before adjusting the clock.

Offset Spike Characterization
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

The |prod| systems using the realtime kernel may experience an intermittent
offset spike behavior in ``ts2phc``. This intermittent offset spike behavior
results from |GNSS| messages that take time to arrive at the userspace ``ts2phc``
application. The delayed |GNSS| messages can cause ``ts2phc`` application to
calculate an incorrect adjustment value for the |PHCs|. This results in ``ts2phc``
making large adjustments to its |PHCs| and can cause unstable system time. An
example of this behavior can be seen in the log snippet below. If log events
similar to the given example are observed, configuring offset spike mitigation
in ``ts2phc`` can improve timing stability by detecting and ignoring these large
offset calculations.

Example:

.. code-block:: none

    2024-03-07T15:39:57.821 controller-1 ts2phc: debug [212517.301] ts11 nmea sentence: GNRMC
    2024-03-07T15:39:58.001 controller-1 ts2phc: debug [212517.480] ts11 nmea delay: 820982637 ns
    ### Large nmea delay value above ^^ indicates an offset spike has occurred

    2024-03-07T15:39:58.001 controller-1 ts2phc: debug [212517.480] ts11 enp81s0f1 extts index 0 at 1709826035.000000000 corr 0 src 1709826034.179042651 diff 1000000000 servo state 2
    2024-03-07T15:39:58.001 controller-1 ts2phc: debug [212517.480] ts11 enp81s0f1 master offset1000000000 s2 freq +900000000
    ### Ts2phc makes large adjustment ^^ to clock, resulting in degraded timing accuracy

    2024-03-07T15:39:58.058 controller-1 ts2phc: debug [212517.538] ts11 nmea sentence: GNRMC
    2024-03-07T15:39:58.935 controller-1 ts2phc: debug [212518.413] ts11 nmea delay: 58600490 ns
    2024-03-07T15:39:58.935 controller-1 ts2phc: debug [212518.413] ts11 enp81s0f1 extts index 0 at 1709826035.100878397 corr 0 src 1709826036.874841070 diff -899121603 servo state 2
    2024-03-07T15:39:58.935 controller-1 ts2phc: debug [212518.413] ts11 enp81s0f1 master offset -899121603 s2 freq -899121603
    ### Subsequent cycles show wide swings ^^ in clock adjustments as ts2phc stabilizes

    2024-03-07T15:39:58.999 controller-1 ts2phc: debug [212518.479] ts11 nmea sentence: GNRMC
    2024-03-07T15:39:59.834 controller-1 ts2phc: debug [212519.313] ts11 nmea delay: -449462 ns
    2024-03-07T15:39:59.834 controller-1 ts2phc: debug [212519.313] ts11 enp81s0f1 extts index 0 at 1709826036.996688203 corr 0 src 1709826037.833824291 diff -3311797 servo state 2
    2024-03-07T15:39:59.834 controller-1 ts2phc: debug [212519.313] ts11 enp81s0f1 master offset -3311797 s2 freq -273048278
    2024-03-07T15:40:04.178 controller-1 ts2phc: debug [212523.658] ts11 nmea sentence: GNRMC [… omitted lines]
    2024-03-07T15:40:32.054 controller-1 ts2phc: debug [212551.534] ts11 nmea sentence: GNRMC
    2024-03-07T15:40:33.000 controller-1 ts2phc: debug [212552.480] ts11 nmea delay: 54715299 ns
    2024-03-07T15:40:33.000 controller-1 ts2phc: debug [212552.480] ts11 enp81s0f1 extts index 0 at 1709826070.000000003 corr 0 src 1709826070.945357401 diff 3 servo state 2
    2024-03-07T15:40:33.000 controller-1 ts2phc: debug [212552.480] ts11 enp81s0f1 master offset          3 s2 freq      +2
    2024-03-07T15:40:33.054 controller-1 ts2phc: debug [212552.534] ts11 nmea sentence: GNRMC
    2024-03-07T15:40:34.002 controller-1 ts2phc: debug [212553.480] ts11 nmea delay: 54504252 ns
    2024-03-07T15:40:34.002 controller-1 ts2phc: debug [212553.480] ts11 enp81s0f1 extts index 0 at 1709826071.000000001 corr 0 src 1709826071.945587288 diff 1 servo state 2
    2024-03-07T15:40:34.002 controller-1 ts2phc: debug [212553.480] ts11 enp81s0f1 master offset          1 s2 freq      +0
    ### After a period of 25-30 seconds, ts2phc has stabilized and is back to small adjustments

Configure Offset Spike Mitigation
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

The offset spike mitigation behavior is enabled in ``ts2phc`` by default with a
value of ``max_phc_update_skip_cnt`` = 120.

To configure the number of consecutive offset spikes that will be ignored by ``ts2phc``, use the
following |PTP| instance parameter:

.. code-block:: none

    system ptp-instance-parameter-add <ts2phc instance name> max_phc_update_skip_cnt=120

    # Apply the configuration. This will restart all PTP services.
    system ptp-instance-apply

The value 120 will allow ``ts2phc`` to ignore up to 120 consecutive offset spikes.
This value may need to be adjusted based on testing and observation in your environment.
Consecutive occurrences are not observed often, with subsequent updates
arriving in a timely manner.

Disable Offset Spike Mitigation
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

The offset spike mitigation can be disabled by setting ``max_phc_update_skip_cnt=0``.

**Offset mitigation log example:**

.. code-block:: none

    2024-03-07T15:41:04.639 controller-1 ts2phc: debug [212584.120] ts11 nmea sentence: GNRMC
    2024-03-07T15:41:05.013 controller-1 ts2phc: debug [212584.493] ts11 nmea delay: 639834481 ns
    ### Large nmea delay above ^^ indicating an offset spike has occurred

    2024-03-07T15:41:05.013 controller-1 ts2phc: debug [212584.493] ts11 enp81s0f1 extts index 0 at 1709826102.000000000 corr 0 src 1709826101.373785045 diff 1000000000 servo state 2
    2024-03-07T15:41:05.013 controller-1 ts2phc: debug [212584.493] ts11 Offset spike detected. Skip current PHC update enp81s0f1 offset 1000000000 s2 freq      +0
    ### Mitigation catches this and skips adjusting the clock ^^

    2024-03-07T15:41:05.013 controller-1 ts2phc: debug [212584.493] ts11 Current skip count: 1
    ### “Current skip count” ^^ indicates the number of consecutive spikes detected
    ### Because the next update to arrive does not have an offset spike, the current skip count will be reset to 0 and will begin incrementing again when another spike occurs

    2024-03-07T15:41:05.063 controller-1 ts2phc: debug [212584.543] ts11 nmea sentence: GNRMC
    2024-03-07T15:41:06.001 controller-1 ts2phc: debug [212585.480] ts11 nmea delay: 63592544 ns
    2024-03-07T15:41:06.001 controller-1 ts2phc: debug [212585.480] ts11 enp81s0f1 extts index 0 at 1709826103.000000000 corr 0 src 1709826103.936434314 diff 0 servo state 2
    2024-03-07T15:41:06.001 controller-1 ts2phc: debug [212585.480] ts11 enp81s0f1 master offset          0 s2 freq      +0
    ### Subsequent ts2phc adjustments are small because the clock remained tightly synced

    2024-03-07T15:41:06.067 controller-1 ts2phc: debug [212585.533] ts11 nmea sentence: GNRMC
    2024-03-07T15:41:07.000 controller-1 ts2phc: debug [212586.480] ts11 nmea delay: 53524772 ns
    2024-03-07T15:41:07.000 controller-1 ts2phc: debug [212586.480] ts11 enp81s0f1 extts index 0 at 1709826104.000000000 corr 0 src 1709826104.946499286 diff 0 servo state 2
    2024-03-07T15:41:07.000 controller-1 ts2phc: debug [212586.480] ts11 enp81s0f1 master offset          0 s2 freq      +0
    2024-03-07T15:41:07.050 controller-1 ts2phc: debug [212586.530] ts11 nmea sentence: GNRMC
    2024-03-07T15:41:08.000 controller-1 ts2phc: debug [212587.480] ts11 nmea delay: 50802510 ns
    2024-03-07T15:41:08.000 controller-1 ts2phc: debug [212587.480] ts11 enp81s0f1 extts index 0 at 1709826104.999999999 corr 0 src 1709826105.949221716 diff -1 servo state 2
    2024-03-07T15:41:08.000 controller-1 ts2phc: debug [212587.480] ts11 enp81s0f1 master offset         -1 s2 freq      -1

**Ts2phc config file example:**

.. code-block::

    [global]
    ##
    ## Default Data Set
    ##
    leapfile /usr/share/zoneinfo/leap-seconds.list
    message_tag ts11
    ts2phc.nmea_serialport /dev/gnss0
    ts2phc.pulsewidth 100000000
    logging_level 7
    max_phc_update_skip_cnt 120

    [enp81s0f1]
    ##
    ## Associated interface: enp81s0f1
    ##
    ts2phc.extts_polarity rising

Adjust ts2phc Holdover Interval
-------------------------------

In a |PTP| |T-GM| deployment, the system typically receives
|ToD| information and 1 |PPS| signal from a |GNSS| receiver to maintain
accurate time synchronization.

The ``ts2phc`` utility synchronizes the |NIC| |PHC| with the |GNSS| timing
information. The |ToD| information is acquired through |NMEA| serial messages from
the configured |GNSS| serial port, while the 1 |PPS| signal is received from the
|GNSS| receiver via the |DPLL|.

When the |GNSS| signal becomes unavailable, the |ToD| information stream
halts. As a result, ``ts2phc`` no longer adjusts |PHC|. Although the
|NIC|'s |PHC| continues being adjusted using the |DPLL|'s internal oscillator as
a reference, ``ts2phc`` stops adjusting it by default. This causes the |PHC|
values to diverge from the accurate time reference, eventually triggering
out-of-tolerance alarms.

To maintain |PHC| synchronization during temporary |GNSS| outages, ``ts2phc``
supports a holdover mode configured through the ``ts2phc.holdover`` parameter.
This parameter specifies the holdover interval (in seconds) during which
``ts2phc`` continues synchronizing the |PHC| after the |ToD| information
becomes unavailable.

During holdover, ``ts2phc`` continues to adjust the |PHC| using the |DPLL|'s 1
|PPS| signal as a frequency reference to maintain timing accuracy.

However, the holdover mode only operates when the servo is stable
(SERVO_LOCKED_STABLE state). To enable this state, configure the
``servo_offset_threshold`` parameter to define the maximum offset value (in
nanoseconds) that indicates stable synchronization. The servo is considered
stable when the number of offset samples specified by
``servo_num_offset_values`` remain below the ``servo_offset_threshold`` value.

.. note::

    Holdover is not supported when using the ``-a`` option or when ``ts2phc.extts_polarity``
    is set to ``both``.

To configure the holdover mode on a ``ts2phc`` instance, use the :command:`system ptp-instance-parameter-add`
command to set the holdover parameters. The following example configures
a 4 hours holdover period (14400 seconds) with stability criteria of 5 offset samples below 10 nanoseconds.

.. code-block:: none

    ~(keystone_admin)]$ system ptp-instance-parameter-add <ts2phc instance> ts2phc.holdover=14400 servo_num_offset_values=5 servo_offset_threshold=10



|T-BC| Clock Class Compliance
-----------------------------

|prod| manages the ``clockClass`` field in |PTP| Announce messages to comply
with the ITU-T G.8275 specification for Telecom Boundary Clock (T-BC) nodes.
The ``collectd |PTP|`` plugin dynamically sets the ``clockClass`` value based
on the timing chain's state.

The following ``clockClass`` values are used:

.. list-table::
   :header-rows: 1
   :widths: 15 85

   * - clockClass
     - Condition
   * - 6
     - Locked to a |GNSS| source via ``ts2phc`` (T-GM).
   * - 7
     - In holdover, within the configured ``holdover_seconds`` threshold.
   * - 135
     - T-BC in holdover after losing its upstream grandmaster.
   * - 140
     - Holdover has expired (``holdover_seconds`` exceeded for the timing
       source). Indicates degraded accuracy.
   * - 165
     - Freerun after holdover expiry. The node is no longer traceable.
   * - 248
     - Freerun with no prior lock (default unlocked state).

When a T-BC is locked to an upstream grandmaster, ``collectd`` reads the
``clockClass`` directly from the grandmaster and does not override it. When
the grandmaster connection is lost, the T-BC transitions through holdover
(135) and, once the holdover timer expires, to freerun (165).

.. note::

   The holdover duration is controlled by the ``holdover_seconds`` monitoring
   parameter. See :ref:`ptp-instance-monitoring-parameters` for configuration
   details.


phc2sys Out-of-Tolerance Monitoring
-----------------------------------

|prod| raises out-of-tolerance alarms for ``phc2sys`` instances when the
measured time offset exceeds the configured thresholds. This monitoring applies
to both standard and HA ``phc2sys`` configurations.

The alarm entity ID format is:

.. code-block:: none

   host=<hostname>.instance=<phc2sys-instance-name>.ptp=out-of-tolerance

For HA ``phc2sys`` configurations, the offset of the currently active source
is used for the threshold comparison.

The offset thresholds are configured using the ``monitoring`` section
parameters ``offset_threshold_minor_nsec`` and ``offset_threshold_major_nsec``.
See :ref:`ptp-instance-monitoring-parameters` for configuration details.

To verify that ``phc2sys`` monitoring is active, check the ``collectd`` log
after applying the configuration.

.. code-block:: none

   ~(keystone_admin)]$ grep "phc2sys" /var/log/collectd.log
