Level 20 to 21
==============

Goal
----

Introduction to job control and continuing with setuid binaries.
This time, the provided binary does the following:

#. Makes a connection to :file:`localhost` on the specified
   port taken as argument.
#. Reads a line of text from the connection and compares it
   to the password in the previous level.
#. If the password is correct, the new password gets transmited.


Solution
--------

The idea is to set up a listener on a particular port, then to
instruct the setuid binary to transmit the new password to that
specific port.

Listener
^^^^^^^^

The previously used :program:`nc` command is the tool for the job,
to set up the listener:

.. code-block:: bash

                cat /etc/bandit_pass/$(whoami) | nc -lvp 35000 &

Using setuid binary
^^^^^^^^^^^^^^^^^^^

Lastly, to get the next credential:

.. code-block:: bash

                ./suconnect 35000

The binary also terminates the netcat job previously sent to the
background, so no cleanup process is needed.
