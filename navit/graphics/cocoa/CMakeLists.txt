# Both Apple backends use Core Text for UTF-8 map labels.
if (USE_UIKIT)
	set(graphics_cocoa_LIBS "-framework Foundation" "-framework UIKit" "-framework CoreGraphics" "-framework CoreText")
else()
	set(graphics_cocoa_LIBS "-framework Cocoa" "-framework CoreGraphics" "-framework CoreText")
endif()
module_add_library(graphics_cocoa graphics_cocoa.m)
