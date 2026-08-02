Level 17 to 18
==============

Goal
----

Introduction to file comparisson with :program:`diff`.


Solution
--------

The password is in the changed line between :file:`passwords.old`
and :file:`passwords.new`.

.. code-block:: bash

                diff ./passwords.old ./passwords.new

Will output something like:

.. code-block:: bash

                Line nums to change
                < old line
                ---
                > new line

The order depends on how the files were compared, in the previous
case, :file:`passwords.old` operates as the old version.

Quick one-liner to grab the password:

.. code-block:: bash

                diff ./passwords.old ./passwords.new | grep '^>' | cut -d ' ' -f 2-
