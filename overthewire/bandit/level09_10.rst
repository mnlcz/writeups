Level 9 to 10
=============

Goal
----

Work with non-human readable content. This time the
non-human readable content can't be avoided, as the
password is stored in the same file.


Solution
--------

In order to retrieve the printable text, the command
:program:`strings` can be used. The hint says that
the password is stored in a line starting with '=',
therefore:

.. code-block:: bash

	strings data.txt | grep "^="

The input has multiple lines that start with '=', but
given that the passwords have a distinctive look, it
can be recognized right away.

Not needed, but the irrelevant outputs from the previous
command can be filtered like this:

.. code-block:: bash

	strings data.txt | grep -E "^=*\s.{32}" | cut -d ' ' -f 2

Which outputs just the password. It uses the known length
of the passwords and the fact that there is a space separating
it from the '=' characters.