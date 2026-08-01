Level 0
=======

Goal
----

The goal for this level is to log into the game using SSH.
The website provides the credentials and gives instructions
on how to get to the next level.


Solution
--------

Connect via SSH to the host on the port specified:

.. code-block:: bash

	ssh bandit0@bandit.labs.overthewire.org -p 2220
	# Prompt password