{
  description = "Grub Designer - Nix packaging (dev-nix branch)";

  inputs = {
    # 走 Nix registry 中的 nixpkgs，NixOS 默认均有，他人可直接复用；
    # 也可用 --override-input nixpkgs github:NixOS/nixpkgs/nixos-26.11 指定版本。
    nixpkgs.url = "flake:nixpkgs";
  };

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" ];

      # 按 system 生成属性集：{ <system> = <value>; ... }
      eachSystem = f:
        nixpkgs.lib.listToAttrs (map (s: { name = s; value = f s; }) systems);

      # 某个 system 下要产出的所有内容
      forSystem = system:
        let
          pkgs = import nixpkgs { inherit system; };

          pname = "grub-designer";
          version = "0.1.2";

          # 官方 GitHub Release 中的 Linux AppImage，SHA256 来自仓库内
          # releases/v0.1.2/SHA256SUMS.txt
          appimageFetched = pkgs.fetchurl {
            url = "https://github.com/maochoa31415/grub-designer-hub/releases/download/v0.1.2/Grub.Designer-0.1.2.AppImage";
            sha256 = "sha256-R0quCXYs0DmQzzlrAbVyjo72DV3vTV7/XI6ak4apUM4=";
          };

          # 若设置环境变量 GRUB_DESIGNER_APPIMAGE 指向本地已校验的 AppImage，
          # 则直接用它构建（避免重复下载）；否则回退到上面的 fetchurl，保证他人可复用。
          localAppImageEnv = builtins.getEnv "GRUB_DESIGNER_APPIMAGE";
          appimage =
            if localAppImageEnv != "" && builtins.pathExists (/. + localAppImageEnv)
            then (/. + localAppImageEnv)
            else appimageFetched;

          # 用 appimageTools 把 AppImage 解包并包进 FHS 沙盒，
          # 生成 bin/grub-designer 启动器（这是在 NixOS 上"构建"该二进制发行版的方式）
          grub-designer = pkgs.appimageTools.wrapType2 {
            inherit pname version;
            src = appimage;
            extraPkgs = pkgs: with pkgs; [
              libGL
              libxkbcommon
              at-spi2-atk
              cups
              gtk3
              nss
              nspr
              alsa-lib
              libdrm
              xorg.libX11
              xorg.libXcomposite
              xorg.libXdamage
              xorg.libXext
              xorg.libXfixes
              xorg.libXrandr
              xorg.libxcb
              xorg.libXrender
              xorg.libXtst
            ];
            meta = with pkgs.lib; {
              description = "Free visual desktop studio for designing GNU GRUB 2 bootloader themes";
              homepage = "https://grubdesigner.dev";
              license = licenses.unfree;
              platforms = [ "x86_64-linux" ];
              mainProgram = "grub-designer";
            };
          };
        in
        {
          packages = {
            default = grub-designer;
            inherit grub-designer;
            appimage = appimage;
          };
          apps.default = {
            type = "app";
            program = "${grub-designer}/bin/grub-designer";
          };
          devShells.default = pkgs.mkShell {
            packages = with pkgs; [
              appimage-run
              patchelf
              file
              coreutils
            ];
            shellHook = ''
              echo "Grub Designer Nix 开发环境已就绪"
              echo "构建: nix build .#grub-designer"
              echo "运行: nix run .#grub-designer"
            '';
          };
        };
    in
    {
      # 顶层必须是 packages/apps/devShells，其内部再按 system 索引。
      packages = eachSystem (s: (forSystem s).packages);
      apps = eachSystem (s: (forSystem s).apps);
      devShells = eachSystem (s: (forSystem s).devShells);
    };
}
