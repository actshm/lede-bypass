# LEDE 旁路由定制工程（ESXi x86_64）

基于 [coolsnowwolf/lede](https://github.com/coolsnowwolf/lede) 定制，专为 **ESXi 旁路由网关** 精简构建。

## 预设特性
- **默认后台地址**：`192.168.1.252`（子网掩码 `255.255.255.0`）
- **默认网关**：`192.168.1.253`（主路由）
- **DHCP**：已关闭（`ignore=1`，含 IPv6 DHCP/RA 关闭）
- **LAN 动态伪装**：已关闭（`firewall.@zone[0].masq='0'`）
- **包含插件**：
  - `SmartDNS`（`luci-app-smartdns`）
  - `PassWall`（`luci-app-passwall`）
  - `Argon` 主题与配置（`luci-theme-argon`、`luci-app-argon-config`）
  - `ttyd` 网页终端（`luci-app-ttyd`）
- **ESXi 驱动**：内置 `vmxnet3`、`e1000`、`e1000e`、`igb` 网卡驱动，直接输出 `.vmdk` 与 `.img.gz` 镜像。

## 使用方式

### 方式一：GitHub Actions 云编译（推荐，无需本地 Linux）
1. 在 GitHub 新建一个仓库（建议设为 Private 或 Public 均可）。
2. 将本目录 `d:\hm\lede-bypass-router\` 下所有文件（含 `.github/`、`.config`、`diy-part1.sh`、`diy-part2.sh`、`files/`）推送到仓库。
3. 打开仓库的 **Actions** 页面，选择 **Build LEDE Bypass Router (ESXi x86_64)**，点击 **Run workflow**。
4. 编译完成后（约 15~30 分钟），在 Actions 构建结果页面的 **Artifacts** 中下载 `lede-bypass-x86_64-esxi`。

### 方式二：在 ESXi 上开一台 Ubuntu 虚拟机本地编译
1. 在 Ubuntu 22.04/24.04 中安装 OpenWrt 编译依赖后，将本目录复制到 Ubuntu。
2. 执行：
   ```bash
   chmod +x build-local.sh
   ./build-local.sh
   ```
3. 编译好的 `.vmdk` 和 `.img.gz` 位于 `openwrt/bin/targets/x86/64/`。

## ESXi 导入说明
1. 下载解压出 `*-combined.vmdk`（或 `*-combined-efi.vmdk`，取决于你的虚拟机固件选 BIOS 还是 EFI）。
2. 在 ESXi 挂载该 VMDK 作为新虚拟机硬盘，网卡建议选择 **VMXNET 3**。
3. 开机后直接浏览器访问 `http://192.168.1.252`（LEDE 默认密码通常为 `password`）。
