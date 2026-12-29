macOS development
=================

Navit builds a native AppKit application with ``graphics/cocoa`` and
``gui/internal`` for macOS 11 or later. The default Universal 2 build
includes both Intel (``x86_64``) and Apple silicon (``arm64``) code.
For iPhone and iPad, see :doc:`ios_development`.

Build tools
-----------

Select an Xcode installation with the macOS SDK. Install CMake 3.18 or
newer, Ninja, an XSLT processor, ``rsvg-convert`` and ImageMagick's
``convert``. GNU gettext supplies the tools for translations. Run one
of the following sets of commands in the same shell as the build.

.. code-block:: bash

   brew install cmake ninja libxslt librsvg imagemagick gettext
   export PATH="$(brew --prefix libxslt)/bin:$(brew --prefix gettext)/bin:$PATH"

.. code-block:: bash

   sudo port install cmake ninja libxslt librsvg ImageMagick7 gettext
   export PATH="/opt/local/lib/ImageMagick7/bin:/opt/local/bin:$PATH"

Build and run
-------------

From the source root, build both architectures and check the executable.

.. code-block:: bash

   scripts/build_macos.sh
   lipo -archs build/macos-universal/navit/navit.app/Contents/MacOS/navit
   open build/macos-universal/navit/navit.app

The script uses CMake and Ninja. Choose a single architecture to shorten
the build. Each target has its own build directory.

.. code-block:: bash

   scripts/build_macos.sh x86_64
   scripts/build_macos.sh arm64

The resulting bundles are ``build/macos-x86_64/navit/navit.app`` and
``build/macos-arm64/navit/navit.app``. Pass additional CMake options after
the architecture, for example ``scripts/build_macos.sh universal
-DCMAKE_BUILD_TYPE=Debug``.

The macOS bundle links the Navit modules statically and uses the macOS
SDK and bundled support libraries. The build tools only need to run on
the build host. CMake generates ``navit.xml`` with
``navit/xslt/macos.xslt`` and places the configuration, layouts, images,
maps and translations in ``Contents/Resources/share``.

Maps and controls
-----------------

The default build downloads the Berlin map and starts with the Demo
vehicle. To reuse a local Navit map, pass
``-DSAMPLE_MAP_FILE=/absolute/path/to/map.bin``. To omit the bundled map,
use ``-DSAMPLE_MAP=OFF``. A custom map may require changing the initial
center in ``navit.xml``.

Navit stores its data in ``~/Library/Application Support/Navit``. Copy
additional Navit ``.bin`` maps to this directory and restart the app.
A ``navit.xml`` in this directory takes precedence over the bundled
configuration.

Click the map or press Return to open the menu. Drag the map or use
the arrow keys to pan. Use the scroll wheel to zoom. Closing the window
saves the current map position.
