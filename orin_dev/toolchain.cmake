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

# cross-build passes the ROS distribution and relocated package root at runtime.
if(CROSS_BUILD_ROS_DISTRO AND CROSS_BUILD_ROS_ROOT)
    list(INSERT CMAKE_FIND_ROOT_PATH 0 "${CROSS_BUILD_ROS_ROOT}")
    list(INSERT CMAKE_PREFIX_PATH 0 "${CROSS_BUILD_ROS_ROOT}/opt/ros/${CROSS_BUILD_ROS_DISTRO}")
    list(REMOVE_DUPLICATES CMAKE_FIND_ROOT_PATH)
    list(REMOVE_DUPLICATES CMAKE_PREFIX_PATH)
endif()

# Make Orin CUDA and TensorRT discoverable to projects that call find_package.
# FindCUDA needs explicit target paths because the ARM64 nvcc cannot run on x86.
set(cuda_root "${CMAKE_SYSROOT}/usr/local/cuda-12.6")
set(cuda_target "${cuda_root}/targets/aarch64-linux")
set(target_lib "${CMAKE_SYSROOT}/usr/lib/aarch64-linux-gnu")
set(CUDA_TOOLKIT_ROOT_DIR "${cuda_root}" CACHE PATH "Target CUDA toolkit")
set(CUDA_TOOLKIT_TARGET_DIR "${cuda_target}" CACHE PATH "CUDA ARM64 files")
set(CUDA_TOOLKIT_ROOT_DIR_INTERNAL "${CUDA_TOOLKIT_ROOT_DIR}" CACHE INTERNAL "")
set(CUDA_TOOLKIT_TARGET_DIR_INTERNAL "${CUDA_TOOLKIT_TARGET_DIR}" CACHE INTERNAL "")
set(CUDA_NVCC_EXECUTABLE "${CUDA_TOOLKIT_ROOT_DIR}/bin/nvcc" CACHE FILEPATH "Target nvcc")
set(CUDA_VERSION "12.6" CACHE STRING "Target CUDA version")
set(CUDA_TOOLKIT_INCLUDE "${CUDA_TOOLKIT_TARGET_DIR}/include" CACHE PATH "CUDA headers")
set(CUDA_CUDART_LIBRARY "${CUDA_TOOLKIT_TARGET_DIR}/lib/libcudart.so" CACHE FILEPATH "CUDA runtime")
set(CUDA_USE_STATIC_CUDA_RUNTIME OFF CACHE BOOL "Link the shared CUDA runtime")
set(TENSORRT_INCLUDE_DIRS "${CMAKE_SYSROOT}/usr/include/aarch64-linux-gnu"
    CACHE PATH "Target TensorRT headers")
string(APPEND CMAKE_EXE_LINKER_FLAGS_INIT
    " -Wl,-rpath-link,\"${cuda_root}/compat:${target_lib}/blas:${target_lib}/lapack\"")
