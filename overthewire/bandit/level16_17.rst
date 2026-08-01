Level 16 to 17
==============

Goal
----

Introduction to port scanning. The password for the
current level needs to be submitted to a port that
falls into the range 31000 to 32000.


Solution
--------

Steps required:

#. Scan ports.
#. Find open ports.
#. Find port that speak SSL/TLS.
#. Submit the current password to that port.


Port scanning
^^^^^^^^^^^^^

The :program:`nmap` command is the tool for the job,
the flags are self-descriptive:

.. code-block:: bash

                nmap -p 31000-32000 --script ssl-enum-ciphers localhost

That outputs a lenghty report, in order to extract only
the port results:

.. code-block:: bash
                nmap -p 31000-32000 --script ssl-enum-ciphers localhost \
                | grep -B 1 'ssl-enum-ciphers' \
                | grep '^[0-9]' \
                | cut -d '/' -f 1

Which might result in more than one port, the problem
says that only one is relevant for this level. I came
up with a lengthy 'oneliner' to solve this in one go:

.. code-block:: bash

                nmap -p 31000-32000 --script ssl-enum-ciphers localhost \
                | grep -B 1 'ssl-enum-ciphers' \
                | grep '^[0-9]' \
                | cut -d '/' -f 1 \
                | paste -sd , - \
                | xargs -I {} nmap -p {} -sV --version-light localhost \
                | grep 'ssl'

Which outputs the services of the ssl ports, the
relevant one is the ``ssl/unknown``. In my case,
port 31790.


Command rundown
"""""""""""""""

My idea was to avoid making a service scan from the
start (as it takes time). Using the :code:`--script ssl-enum-ciphers`
option sped up the process, but it made me unable to
differentiate between the resulting ssl ports.

I manipulated the output from :code:`ssl-enum-ciphers`
to end up just with the port numbers separated by new
lines:

.. code-block:: bash

                ...
                | grep -B 1 'ssl-enum-ciphers' \
                | grep '^[0-9]' \
                | cut -d '/' -f 1 \
                ...

Which ends up with an output like this:

.. code-block:: bash

                SSLPORT1
                SSLPORT2
                SSLPORTn

Then, I format that output in order to feed it
to a new nmap run, this time with a light service
scan to speed things up even more (as now it will
be working with a reduced number of ports
rather than the full range).

.. code-block:: bash

                ...
                paste -sd , - \
                ...

Makes the ports look like:

.. code-block:: bash

                SSLPORT1,SSLPORT2,SSLPORTn

Which can be fed to the :code:`-p` flag of
nmap using :program:`xargs`, in order to run
the previously mentioned light service scan.

.. code-block:: bash

                ...
                | xargs -I {} nmap -p {} -sV --version-light localhost \
                | grep 'ssl'

Concluding with something like this:

.. code-block:: bash

                31518/tcp open  ssl/echo
                31790/tcp open  ssl/unknown # <-- right one


Password submission
^^^^^^^^^^^^^^^^^^^

Knowing that the relevant port is 31790:

.. code-block:: bash

                cat /etc/bandit_pass/$(whoami) | ncat --ssl localhost 31790

Will result in the credentials for the next level.
