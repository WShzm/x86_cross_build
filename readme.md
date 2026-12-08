# ARM64 交叉编译

在 x86 宿主机运行。同一容器的 `sysroot` 和 `toolchain.cmake` 可供多个 CMake 工程复用。

```bash
# 进入 ARM64 构建目录，产物在当前目录
cd build_x86
~/Containers/aarch64/x86_cross_build/cross-build orin_dev ..

# 首次提取或更新依赖，按需替换容器名
~/Containers/aarch64/x86_cross_build/cross-build --refresh orin_dev
```

构建目录和源码路径默认都是当前目录。可用 `CROSS_BUILD_DIR` 指定构建目录。已有其他工具链缓存时，请另选目录。

`.lock` 供 `flock` 使用，让同一容器的编译和刷新排队，避免编译时替换 sysroot。锁随进程结束自动释放，空文件可以保留。
