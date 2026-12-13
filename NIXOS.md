# 在 NixOS 上构建并运行 Grub Designer

本分支 (`dev-nix`) 提供了在 NixOS 上打包运行 Grub Designer 所需的全部 Nix 配置。

## 背景

上游仓库 `grub-designer-hub` 只存放发布元数据（README、截图、校验和、发布脚本），
软件本体是**闭源免费软件**，仅以 AppImage / deb / exe / zip 形式发布，仓库内没有源代码。
因此这里不是"从源码编译"，而是用 Nix 把官方 Linux AppImage 重新打包成 Nix 派生，
使其能在 NixOS 上通过 FHS 沙盒（`appimageTools.wrapType2`）正常运行——
这是在 NixOS 上运行该二进制发行版的正规做法。

## 前置条件

- NixOS，且已开启 flakes 实验特性（`experimental-features = nix-command flakes`）。
- 可访问 GitHub Releases 以下载 AppImage（约 121 MiB）；或本地已有已校验的 AppImage。

## 使用

```bash
# 进入本仓库
cd grub-designer-hub

# 构建（会下载官方 AppImage 并解包包装）
nix build .#grub-designer

# 运行
nix run .#grub-designer

# 或者进入临时开发环境
nix develop
```

由于该软件是闭源（unfree），构建时需要显式允许：

```bash
NIXPKGS_ALLOW_UNFREE=1 nix build .#grub-designer --impure
```

### 使用本地已有的 AppImage

若网络受限、本地已有校验通过的 AppImage，可用环境变量指向它，避免重新下载：

```bash
export GRUB_DESIGNER_APPIMAGE=/绝对路径/Grub.Designer-0.1.2.AppImage
NIXPKGS_ALLOW_UNFREE=1 nix build .#grub-designer --impure
```

若 `flake:nixpkgs`（registry 默认指向 nixpkgs-unstable tarball）下载失败，
可用本地 nixpkgs checkout 覆盖输入：

```bash
NIXPKGS_ALLOW_UNFREE=1 nix build .#grub-designer --impure \
  --override-input nixpkgs path:/你的/本地/nixpkgs
```

## flake 提供的内容

- `packages.grub-designer` / `packages.default`：包装后的可执行程序，入口为 `bin/grub-designer`。
- `packages.appimage`：原始的、经过校验的 AppImage 文件。
- `apps.default`：`nix run` 的默认入口。
- `devShells.default`：含 `appimage-run`、`patchelf` 等工具的临时环境。

## 校验

AppImage 的 SHA256 固定写在 `flake.nix` 中，来源为
`releases/v0.1.2/SHA256SUMS.txt`：

```
474aae09762cd03990cf396b01b5728e8ef60d5def4d5eff5c8e9a9386a950ce  Grub Designer-0.1.2.AppImage
```

因此任何人构建得到的都是同一份经过校验的官方二进制。

## 图形会话启动方式（重要）

v0.1.2 的启动器 `grub-designer` 脚本在检测到 `$DISPLAY` 时会自动加上
`--ozone-platform=x11`。在纯 Wayland 会话、或 X11 socket 不可用的无头/沙盒环境中，
强制 x11 会导致窗口无法映射。此时请显式指定 Wayland 后端并清空 `DISPLAY`：

```bash
env -u DISPLAY XDG_RUNTIME_DIR=/run/user/$(id -u) \
  ./result/bin/grub-designer --ozone-platform=wayland
```

在普通 X11 桌面上直接 `./result/bin/grub-designer` 即可（自动走 x11）。

## 快速启动（推荐）

本分支提供了一个一键启动脚本 `run-grub-designer.sh`，会自动判断当前是 X11 还是
Wayland 会话并选用正确的后端。构建完成后，下次启动只需：

```bash
cd grub-designer-hub
./run-grub-designer.sh
```

脚本会自动检测 `$DISPLAY` 对应的 X11 socket 是否可用，不可用时自动切到 Wayland
后端，因此无需记忆那串参数。构建产物本身也可直接运行：

```bash
./result/bin/grub-designer          # X11 桌面
./result/bin/grub-designer --ozone-platform=wayland   # 纯 Wayland 桌面
```

> 注意：`nix build` 生成的 `result` 软链接指向 Nix store，重启后依然有效，
> 无需重新构建。只有当你切换了 flake.nix 或清理了 store 时才需要重新 build。

## 备注

- 构建产物位于 `result/bin/grub-designer`（`nix build` 后生成的软链接）。
- 该软件为闭源免费软件，`flake.nix` 中 `meta.license = unfree`。
- 运行时出现的 Chromium 缓存/dconf 只读警告来自 FHS 沙盒，不影响窗口显示与使用；
  如需消除，可传入 `--user-data-dir` 指向可写目录。
