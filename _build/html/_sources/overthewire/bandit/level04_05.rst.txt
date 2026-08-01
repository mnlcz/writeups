Level 4 to 5
============

Goal
----

Introduction to files with unreadable content and how to
fix the terminal.


Solution
--------

This time the :file:`inhere` directory contains various files
with unreadable content, the password is in the only readable file.

Inspect each file with :program:`cat` until the password appears,
fixing the terminal with :program:`reset` or :kbd:`Control-l` when needed.

An alternative way of solving this level without 'breaking' the
terminal is by using the :program:`file` command first in order to
avoid the incorrect files:

.. code-block:: bash

	cd inhere
	file ./*

Which might output something like:

.. code-block:: bash

	./-file00: data
	./-file01: data
	./-file02: OpenPGP Secret Key
	./-file03: data
	./-file04: data
	./-file05: data
	./-file06: Non-ISO extended-ASCII text, with NEL line terminators
	./-file07: ASCII text
	./-file08: data
	./-file09: data

The relevant one is the :code:`ASCII text` one.