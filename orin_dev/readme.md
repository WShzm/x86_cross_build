# orin_dev 交叉编译目录

本目录用于从阿里云 `orin_ros2:r36.4.0` ARM64 镜像创建的 `orin_dev` 容器。交叉编译脚本按容器名选择此目录的工具链，默认使用 OpenCV 4.5.4。

在 x86 宿主机的 `x86_cross_build` 目录运行以下命令。登录账号需有仓库拉取权限。

```bash
registry=crpi-ml765kz7mswitt8v.cn-hangzhou.personal.cr.aliyuncs.com
image="${registry}/orin_wsh/orin_ros2:r36.4.0"

docker login "${registry}"
docker pull --platform linux/arm64 "${image}"
docker create --platform linux/arm64 --name orin_dev "${image}"
./cross-build --refresh orin_dev
```

已有对应的 `orin_dev` 容器时，只需运行最后一条命令提取或更新 `orin_dev/sysroot/`。容器可保持停止状态。

编译方法见上一级的 [readme.md](../readme.md)。
