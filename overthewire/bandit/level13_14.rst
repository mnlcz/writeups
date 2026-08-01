Level 13 to 14
==============

Goal
----

Introduction to SSH keys. This time the level doesn't
result in a password, instead it gives an SSH key that
can be used to log into the next level.


Solution
--------

The home directory of **bandit13** has a private key
that can be used like this:

.. code-block:: bash

                ssh -i sshkey.private bandit14@localhost -p 2220

The problem is that if done from within the current
ssh connection (to bandit13) results in permission
errors.

To solve this, the private key has to be copied to
the host machine using :program:`scp` (secure copy):

.. code-block:: bash

                scp -P 2220 bandit13@bandit.labs.overthewire.org:/home/bandit13/sshkey.private ./bandit14.sshkey

To use that key to log as bandit14, it's important that
the key has only read-write permissions for the user:

.. code-block:: bash

                chmod 300 bandit14.sshkey
                ssh -i bandit14.sshkey bandit14@bandit.labs.overthewire.org -p 2220

Then, as bandit14, the password can be retrieved by
reading :file:`/etc/bandit_pass/bandit14`.
