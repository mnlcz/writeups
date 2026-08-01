Level 11 to 12
==============

Goal
----

Continue working with encoding content. This time the
password is stored in a file affected by the `ROT13`_ cypher.

.. _ROT13: https://en.wikipedia.org/wiki/ROT13


Solution
--------

The link shown in the goal section contains an implementation
with the :program:`tr` command, that can be used to get the
password:

.. code-block:: bash
                
                tr 'A-Za-z' 'N-ZA-Mn-za-m' < data.txt
