# Copyright (c) 2018-2019, Stanford University
#
# Permission to use, copy, modify, and/or distribute this software for any
# purpose with or without fee is hereby granted, provided that the above
# copyright notice and this permission notice appear in all copies.
#
# THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES
# WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF
# MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR
# ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES
# WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN
# ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF
# OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.

# FindDpdk
# --------
#
# Finds the DPDK library (dpdk.org) using pkg-config
#
# Provides the imported target:
#   Dpdk::Dpdk
#
# Usage:
#   find_package(Dpdk REQUIRED)
#   target_link_libraries(my_target PRIVATE Dpdk::Dpdk)

find_package(PkgConfig REQUIRED)
pkg_check_modules(DPDK REQUIRED libdpdk)

# Create an imported INTERFACE target if it doesn't already exist
if(NOT TARGET Dpdk::Dpdk)
    add_library(Dpdk::Dpdk INTERFACE IMPORTED)

    set_target_properties(Dpdk::Dpdk PROPERTIES
        INTERFACE_COMPILE_OPTIONS     "${DPDK_CFLAGS_OTHER}"
        INTERFACE_INCLUDE_DIRECTORIES "${DPDK_INCLUDE_DIRS}"
        INTERFACE_LINK_LIBRARIES      "${DPDK_LIBRARIES}"
    )
endif()

# Report results back to CMake
include(FindPackageHandleStandardArgs)
find_package_handle_standard_args(Dpdk
    REQUIRED_VARS DPDK_INCLUDE_DIRS DPDK_LIBRARIES
    VERSION_VAR   DPDK_VERSION
)
