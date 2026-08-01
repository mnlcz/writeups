Level 12 to 13
==============

Goal
----

Introduction to hexdumps and potentially working with
:file:`/tmp`.
The password is in a file that has been repeatedly compressed.


Solution
--------

Start by creating a working temporary directory:

.. code-block:: bash

                mktemp -d
                cd TEMPDIRNAME
                cp ~/data.txt .

Using the :program:`xxd` command, the original hexdump
can be converted into a binary. The idea is to find out
the conversion type used:

.. code-block:: bash

                xxd -r data.txt data.bin
                file data.bin

Which indicates that the compression type is ``gzip``.
For educational purposes:

.. code-block:: bash

                mv data.bin data.gz

The :program:`gunzip` command can be used to decompress
the file:

.. code-block:: bash

                gunzip data.gz

Which extracts the file, keeping the name but without
extension. It also deletes the compressed file.

After inspecting the generated file, it says its compression
type is ``bzip2``.

.. code-block:: bash

                mv data data.bz2
                bzip2 --decompress data.bz2

Which results in another gzip compressed file. Repeating
the same process now generates a ``tar archive``.

.. code-block:: bash

                mv data data.tar
                tar xf data.tar
                rm data.tar

Results in another tar archive. Repeating the process
generates anoter bzip2 compressed file.

Eventually, the resulting file will have a type of
``ASCII text``, which ends up being the password.
