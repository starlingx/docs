.. WARNING: Add no lines of text between the label immediately following
.. and the title.

.. _intel-driver-version-c6e3fa384ff7:

=====================
Intel Driver Versions
=====================

.. contents:: |minitoc|
   :local:
   :depth: 2

------------
Introduction
------------

In |prod-long| Release |this-ver| only the out-of-tree versions of the Intel ``ice``
``i40e``, and ``iavf`` drivers are supported. Switching between in-tree and
out-of-tree driver versions are not supported.

The out_of_tree_drivers service parameter and the out-of-tree-drivers boot
parameter are deprecated and should not be modified to switch to in-tree driver
versions. The values will be ignored, and the system will always use the
out-of-tree versions of the Intel ``ice``, ``i40e``, and ``iavf`` drivers.

