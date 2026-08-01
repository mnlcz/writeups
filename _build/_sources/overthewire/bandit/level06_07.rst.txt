Level 6 to 7
============

Goal
----

Search for a file with specific properties on the server.
The properties are:

#. Owned by user ``bandit7``
#. Owned by group ``bandit6``
#. 33 bytes in size


Solution
--------

Use the relevant help tools to find information about the
:program:`find` command. I used :program:`info` and ended
up with the following:

.. code-block:: bash

	find / -type f -size 33c -user bandit7 -group bandit6 2>/dev/null | xargs cat

.. tip::

	The :code:`stderr` redirection to :file:`/dev/null` is required to filter the
	:code:`Permission denied` messages that will clutter the terminal.