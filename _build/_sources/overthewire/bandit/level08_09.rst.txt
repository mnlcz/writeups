Level 8 to 9
============

Goal
----

Working with repeating content. The password is the only
line of text that's unique.


Solution
--------

The level can be solve using the :program:`uniq` command.
The catch is that :program:`uniq` requires its contents
to be sorted in order to work, therefore:

.. code-block:: bash

	sort ./data.txt | uniq --unique
