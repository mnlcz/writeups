Level 19 to 20
==============

Goal
----

Introduction to ``setuid`` flags.


Solution
--------

The setuid flag allows the user to run an executable
with the file permissions of the executable's owner.
In this level, the provided executable has the following
properties:

.. code-block:: bash

                -rwsr-x--- 1 bandit20 bandit19 15K Jun 24 14:58 ./bandit20-do

And after running it with no arguments, it shows instructions
on its usage, it allows the user to run a command as the
setuid owner. Therefore, as ``bandit19``, running:

.. code-block:: bash

                ./bandit20-do whoami

Outputs :code:`bandit20`. To retrieve the password for the
next level:

.. code-block:: bash

                ./bandit20-do cat /etc/bandit_pass/bandit20
