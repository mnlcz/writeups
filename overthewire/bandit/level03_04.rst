Level 3 to 4
============

Goal
----

Introduction to hidden files.


Solution
--------

Use the correct ``ls`` flag to show hidden elements in the directory
called ``inhere``, then read the password from the hidden file:

.. code-block:: bash

	ls -la inhere/
	cat inhere/.hiden-file