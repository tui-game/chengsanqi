#!/usr/bin/env bash
# One-line installer for Terminal Chengsanqi (https://github.com/tui-game/chengsanqi)
# Downloads the prebuilt native binary from GitHub Releases (no Python required).
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/tui-game/chengsanqi/main/install.sh | bash
# Optional env vars:
#   CSQ_VERSION=v0.1.0           Install a specific release tag (default: latest)
#   CSQ_INSTALL_DIR=~/.local/bin Custom install directory
#   CSQ_MIRROR=https://...       Optional download mirror prefix
set -euo pipefail

REPO="tui-game/chengsanqi"
INSTALL_DIR="${CSQ_INSTALL_DIR:-${HOME}/.local/bin}"
VERSION="${CSQ_VERSION:-latest}"
MIRROR="${CSQ_MIRROR:-}"

OS="$(uname -s)"
ARCH="$(uname -m)"

case "${OS}" in
    Darwin)
        case "${ARCH}" in
            arm64|aarch64) ASSET="csq-macos-arm64.tar.gz" ;;
            x86_64|amd64)  ASSET="csq-macos-x64.tar.gz" ;;
            *)
                echo "不支持的 macOS 架构: ${ARCH}" >&2
                exit 1
                ;;
        esac
        ;;
    Linux)
        case "${ARCH}" in
            x86_64|amd64) ASSET="csq-linux-x64.tar.gz" ;;
            *)
                echo "暂未提供 Linux ${ARCH} 预编译包，请前往 Releases 查看可用版本。" >&2
                exit 1
                ;;
        esac
        ;;
    *)
        echo "不支持的系统: ${OS}（Windows 用户请使用 PowerShell 运行 install.ps1）" >&2
        exit 1
        ;;
esac

if [[ "${VERSION}" == "latest" ]]; then
    URL="https://github.com/${REPO}/releases/latest/download/${ASSET}"
else
    URL="https://github.com/${REPO}/releases/download/${VERSION}/${ASSET}"
fi

if [[ -n "${MIRROR}" ]]; then
    URL="${MIRROR%/}/${URL}"
fi

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "${TMP_DIR}"' EXIT

echo "==> 正在下载 ${ASSET}..."
if command -v curl >/dev/null 2>&1; then
    curl -fL --progress-bar "${URL}" -o "${TMP_DIR}/${ASSET}"
elif command -v wget >/dev/null 2>&1; then
    wget -q --show-progress "${URL}" -O "${TMP_DIR}/${ASSET}"
else
    echo "错误：需要 curl 或 wget 来下载安装包。" >&2
    exit 1
fi

tar -xzf "${TMP_DIR}/${ASSET}" -C "${TMP_DIR}"
mkdir -p "${INSTALL_DIR}"
mv -f "${TMP_DIR}/csq" "${INSTALL_DIR}/csq"
chmod +x "${INSTALL_DIR}/csq"

if [[ "${OS}" == "Darwin" ]]; then
    xattr -d com.apple.quarantine "${INSTALL_DIR}/csq" >/dev/null 2>&1 || true
fi

echo ""
echo "安装成功: ${INSTALL_DIR}/csq"
echo "快速开始:"
echo "  csq                         # 单机人机成三棋（默认暗黑摸鱼主题）"
echo "  csq --online --name 你的昵称 # 公网建房约战（获取 6 位房间码）"
echo "  csq --host   --name 你的昵称 # 开设局域网联机棋室"
echo "  csq --lan    --name 你的昵称 # 自动发现加入局域网棋室"

case ":${PATH}:" in
    *":${INSTALL_DIR}:"*) ;;
    *)
        SHELL_NAME="$(basename "${SHELL:-zsh}")"
        RC_FILE="~/.zshrc"
        [[ "${SHELL_NAME}" == "bash" ]] && RC_FILE="~/.bashrc"
        echo ""
        echo "提示：${INSTALL_DIR} 尚未加入 PATH，请执行以下命令后重新打开终端："
        echo "  echo 'export PATH=\"${INSTALL_DIR}:\$PATH\"' >> ${RC_FILE} && source ${RC_FILE}"
        ;;
esac
