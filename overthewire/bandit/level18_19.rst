Level 18 to 19
==============

Goal
----

Make SSH ignore :file:`.bashrc`.


Solution
--------

The idea is to avoid the :file:`.bashrc` by  changing the shell
to :program:`sh` like this:

.. code-block:: bash

                ssh -p 2220 bandit18@bandit.labs.overthewire.org -t '/bin/sh'

The ``-t`` flag forces 'pseudo-terminal allocation'.
Without it, :program:`/bin/sh` won't start.

