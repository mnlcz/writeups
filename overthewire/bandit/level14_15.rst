Level 14 to 15
==============

Goal
----

Introduction to Internet communication: IP addresses,
ports, networking. The password for the next level can
be retrieved by submitting the current password to the
specified port on localhost.


Solution
--------

The command for the task is :program:`nc` (netcat). It's
used for reading/writing data over network connections.

Since the level requires sending the password for the
current user, I'll retrieve it manually rather than
hardcoding it:

.. code-block:: bash

                cat /etc/bandit_pass/$(whoami) | nc localhost 30000
