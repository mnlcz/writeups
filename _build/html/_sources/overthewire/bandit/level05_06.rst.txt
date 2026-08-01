Level 5 to 6
============

Goal
----

Introduction to file properties. Find the password in a file
that has the following properties:

#. Human readable
#. 1033 bytes in size
#. Not executable

Solution
--------

Use :program:`find` with the correct flags in order to match
the file properties specified earlier and pass the result to
:program:`cat`:

.. code-block:: bash

	find . -type f -size 1033c ! -executable | xargs cat

