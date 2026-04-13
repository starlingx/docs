
.. pdk1580703255776
.. _deploy_config_overview:

==================================
Deployment Configurations Overview
==================================

.. Do we need any updates to this section for R12?

|prod| supports a variety of physical deployment options.

It can scale very small with its |AIO| server solutions combining controller,
compute, and storage functions all on a single low-power / low-cost server.
|prod| can be deployed in both a single server |AIO-SX| solution as
well as an |HA| two server |AIO-DX| solution. The standard solution consists
of a two node HA controller cluster, up to 9x node HA storage cluster and a
pool of up to 100 worker and/or compute nodes. Finally, |prod| supports a
geographically-distributed multi-cloud solution for addressing cloud
requirements from the data center to the edge, with value-add cross-cloud
orchestration capabilities. 

.. note::

    In |prod|'s |prod-dc| deployment configuration, |prod-os| is only supported on subclouds; and there is no cross-subcloud orchestration provided for |prod-os| on subclouds.

.. image:: figures/eag1565612501060.png



