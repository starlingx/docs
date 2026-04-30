.. raw:: html

   <!-- source-file-name: 400-series-alarm-messages.rst -->


.. ots1579702138430
.. _400-series-alarm-messages:

=========================
400 Series Alarm Messages
=========================

The system inventory and maintenance service reports system changes with
different degrees of severity. Use the reported alarms to monitor the overall
health of the system.

.. include:: /_includes/x00-series-alarm-messages.rest

.. _400-series-alarm-messages-table-zrd-tg5-v5:

.. list-table::
   :widths: 6 25
   :header-rows: 0

   * - **Alarm ID: 400.001**
     - Service group failure; <list of affected services>. 
                                                    
       or                                                  
                                                           
       Service group degraded; <list of affected services>.
                                                           
       or                                                  
                                                           
       Service group warning; <list of affected services>. 
   * - Entity Instance:
     - service_domain=<domain_name>.service_group=<group_name>.host=<hostname>
   * - Degrade Affecting Severity:
     - None
   * - Severity:
     - C/M/m\*
   * - Proposed Repair Action
     - Contact next level of support.

-----

.. list-table::
   :widths: 6 25
   :header-rows: 0

   * - **Alarm ID: 400.002**
     - Service group loss of redundancy; expected <num> standby member<s> but
       only <num> standby member<s> available.
                                                                                                              
       or                                                                                                            
                                                                                                                     
       Service group loss of redundancy; expected <num> active member<s> but no
       active members available.            
                                                                                                                     
       or                                                                                                            
                                                                                                                     
       Service group loss of redundancy; expected <num> active member<s> but
       only <num> active member<s> available.  
   * - Entity Instance:
     - service_domain=<domain_name>.service_group=<group_name>
   * - Degrade Affecting Severity:
     - None
   * - Severity:
     - M\*
   * - Proposed Repair Action
     - Bring a controller node back in to service, otherwise contact next level
       of support.

-----

.. list-table::
   :widths: 6 25
   :header-rows: 0

   * - **Alarm ID: 400.003**
     - License key is not installed; a valid license key is required for
       operation.

       or

       License key has expired or is invalid; a valid license key is required
       for operation.

       or

       Evaluation license key will expire on <date>; there are <num\_days> days
       remaining in this evaluation.

       or

       Evaluation license key will expire on <date>; there is only 1 day
       remaining in this evaluation.
   * - Entity Instance:
     - host=<hostname>
   * - Degrade Affecting Severity:
     - None
   * - Severity:
     - C\*
   * - Proposed Repair Action
     - Contact next level of support to obtain a new license key.

-----

.. list-table::
   :widths: 6 25
   :header-rows: 0

   * - **Alarm ID: 400.005**
     - Communication failure detected with peer over port <linux-ifname>.

       or

       Communication failure detected with peer over port <linux-ifname>
       within the last 30 seconds.
   * - Entity Instance:
     - host=<hostname>.network=<mgmt \| oam \| cluster-host>
   * - Degrade Affecting Severity:
     - None
   * - Severity:
     - M\*
   * - Proposed Repair Action
     - Check cabling and far-end port configuration and status on adjacent
       equipment.