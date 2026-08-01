Level 15 to 16
==============

Goal
----

Introduction to OpenSSL. The current password
needs to be submitted like the previous level,
only this time it needs to use SSL/TLS encryption.


Solution
--------

For this level the alternative netcat tool :program:`ncat`,
as :program:`nc` (used in the previous level) does
not have the required capabilities for the task.

.. code-block:: bash

                cat /etc/bandit_pass/$(whoami) | ncat --ssl localhost 30001
