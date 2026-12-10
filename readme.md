# ARM64 交叉编译

在 x86 宿主机运行。同一容器的 `sysroot` 和 `toolchain.cmake` 可供多个 CMake 工程复用。

```bash
# 进入 ARM64 构建目录，产物在当前目录
cd build_x86
~/Containers/aarch64/x86_cross_build/cross-build orin_dev ..

# ROS 2 工程按容器内实际发行版传入，例如 Humble
~/Containers/aarch64/x86_cross_build/cross-build --ros2 humble orin_dev ..
# 其他容器将 humble 和 orin_dev 换成对应的发行版和容器名

# 首次提取或更新依赖，按需替换容器名
~/Containers/aarch64/x86_cross_build/cross-build --refresh orin_dev
```

构建目录和源码路径默认都是当前目录。可用 `CROSS_BUILD_DIR` 指定构建目录。已有其他工具链缓存时，请另选目录。

`--ros2 DISTRO` 需要宿主机的 Python 3，并加载所选容器 sysroot 中的 `/opt/ros/DISTRO`。例如 `--ros2 humble orin_dev`。无需先 `source`。

Orin 工具链会自动提供 CUDA 12.6 和 TensorRT 的查找路径。含 `find_package(CUDA)` 的工程直接运行普通交叉编译命令即可，无需 ROS 2 选项。当前配置支持 C++ 工程链接 CUDA / TensorRT 库，不负责编译 `.cu` 文件。其他容器可在各自工具链中配置对应 CUDA 版本。

`.lock` 供 `flock` 使用，让同一容器的编译和刷新排队，避免编译时替换 sysroot。锁随进程结束自动释放，空文件可以保留。
