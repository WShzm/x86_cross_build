set(CMAKE_SYSTEM_NAME Linux)
set(CMAKE_SYSTEM_PROCESSOR aarch64)
set(CMAKE_C_COMPILER aarch64-linux-gnu-gcc)
set(CMAKE_CXX_COMPILER aarch64-linux-gnu-g++)

set(CMAKE_SYSROOT "${CMAKE_CURRENT_LIST_DIR}/sysroot")
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE ONLY)

# DRDDS and other vendor libraries are installed under /usr/local.
set(CMAKE_EXE_LINKER_FLAGS_INIT
    "-L\"${CMAKE_SYSROOT}/usr/local/lib\" -Wl,-rpath-link,\"${CMAKE_SYSROOT}/usr/local/lib\"")
set(CMAKE_SHARED_LINKER_FLAGS_INIT "${CMAKE_EXE_LINKER_FLAGS_INIT}")

# Find target HDF5 from its package configuration or libraries.
set(HDF5_C_COMPILER_EXECUTABLE FALSE CACHE FILEPATH "Disable host HDF5 wrapper")
set(HDF5_CXX_COMPILER_EXECUTABLE FALSE CACHE FILEPATH "Disable host HDF5 wrapper")

# Match orin_dev's OpenCV selection from /root/.bashrc.
set(OpenCV_DIR "${CMAKE_SYSROOT}/opt/opencv4.5.4/lib/cmake/opencv4"
    CACHE PATH "OpenCV package directory for orin_dev")
