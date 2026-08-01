Level 7 to 8
============

Goal
----

Find specific words in files. The password for the next
level is stored in a file, next to the word **millionth**.


Solution
--------

The level can be solved with the :program:`grep` command.
Like this:

.. code-block:: bash

	grep 'millionth' data.txt

Which will output something like:

.. code-block:: bash

	millionth	PASSWORD

Not needed, but to retrieve only the password, the following
additions can be made to the previous suggested command:

.. code-block:: bash

	grep 'millionth' data.txt | tr '\t' '\n' | tail -n 1

.. note:: The same can also be achieved with :program:`cut`.