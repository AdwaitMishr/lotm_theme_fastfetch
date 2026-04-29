#!/usr/bin/env bash
# ──────────────────────────────────────────────────────────────
#  ◬ Blasphemy Card — Fastfetch Config Installer
#  Cross-platform installer for Linux, macOS, and Windows (Git Bash / MSYS2)
# ──────────────────────────────────────────────────────────────

set -euo pipefail

# ── Colors ────────────────────────────────────────────────────
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m' # No Color

# ── Helper functions ──────────────────────────────────────────
info()    { echo -e "${CYAN}[INFO]${NC}  $*"; }
success() { echo -e "${GREEN}[  OK]${NC}  $*"; }
warn()    { echo -e "${YELLOW}[WARN]${NC}  $*"; }
error()   { echo -e "${RED}[FAIL]${NC}  $*"; exit 1; }

# ── Detect OS & set fastfetch config directory ────────────────
detect_os() {
    case "$(uname -s)" in
        Linux*)   OS="linux"  ;;
        Darwin*)  OS="macos"  ;;
        MINGW*|MSYS*|CYGWIN*) OS="windows" ;;
        *)        error "Unsupported operating system: $(uname -s)" ;;
    esac
    info "Detected OS: ${BOLD}${OS}${NC}"
}

get_config_dir() {
    case "$OS" in
        linux)
            CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/fastfetch"
            ;;
        macos)
            CONFIG_DIR="${HOME}/.config/fastfetch"
            ;;
        windows)
            # Git Bash / MSYS2 on Windows
            if [ -n "${APPDATA:-}" ]; then
                CONFIG_DIR="${APPDATA}/fastfetch"
            else
                CONFIG_DIR="${HOME}/.config/fastfetch"
            fi
            ;;
    esac
    info "Config directory: ${BOLD}${CONFIG_DIR}${NC}"
}

# ── Check if fastfetch is installed ───────────────────────────
check_fastfetch() {
    if command -v fastfetch &>/dev/null; then
        local version
        version=$(fastfetch --version 2>/dev/null | head -1)
        success "fastfetch found: ${version}"
    else
        warn "fastfetch is not installed!"
        echo ""
        echo -e "  Install it first:"
        echo -e "  ${BOLD}Linux (apt):${NC}       sudo apt install fastfetch"
        echo -e "  ${BOLD}Linux (pacman):${NC}    sudo pacman -S fastfetch"
        echo -e "  ${BOLD}Linux (dnf):${NC}       sudo dnf install fastfetch"
        echo -e "  ${BOLD}macOS (Homebrew):${NC}  brew install fastfetch"
        echo -e "  ${BOLD}Windows (Scoop):${NC}   scoop install fastfetch"
        echo -e "  ${BOLD}Windows (Choco):${NC}   choco install fastfetch"
        echo ""
        read -rp "Continue installation anyway? [y/N] " answer
        case "$answer" in
            [yY]*) info "Continuing without fastfetch installed..." ;;
            *)     error "Aborting. Install fastfetch first." ;;
        esac
    fi
}

# ── Get the directory where this script lives ─────────────────
get_script_dir() {
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    info "Source directory: ${BOLD}${SCRIPT_DIR}${NC}"
}

# ── Backup existing config ────────────────────────────────────
backup_config() {
    if [ -d "$CONFIG_DIR" ] || [ -f "$CONFIG_DIR/config.jsonc" ]; then
        local backup="${CONFIG_DIR}.backup.$(date +%Y%m%d_%H%M%S)"
        warn "Existing config found — backing up to: ${backup}"
        cp -r "$CONFIG_DIR" "$backup"
        success "Backup created."
    fi
}

# ── Install config files ─────────────────────────────────────
install_config() {
    info "Installing Blasphemy Card config..."

    # Create config directory
    mkdir -p "$CONFIG_DIR"

    # Copy main config
    cp "$SCRIPT_DIR/config.jsonc" "$CONFIG_DIR/config.jsonc"
    success "Copied config.jsonc"

    # Copy pathways (themed configs)
    if [ -d "$SCRIPT_DIR/pathways" ]; then
        mkdir -p "$CONFIG_DIR/pathways"
        cp "$SCRIPT_DIR"/pathways/*.jsonc "$CONFIG_DIR/pathways/"
        local count
        count=$(ls -1 "$SCRIPT_DIR"/pathways/*.jsonc 2>/dev/null | wc -l)
        success "Copied ${count} pathway configs"
    fi

    # Copy art (images used by configs)
    if [ -d "$SCRIPT_DIR/art" ]; then
        mkdir -p "$CONFIG_DIR/art"
        cp "$SCRIPT_DIR"/art/* "$CONFIG_DIR/art/"
        local count
        count=$(ls -1 "$SCRIPT_DIR"/art/* 2>/dev/null | wc -l)
        success "Copied ${count} art files"
    fi
}

# ── Print usage instructions ─────────────────────────────────
print_usage() {
    echo ""
    echo -e "${RED}══════════════════════════════════════════════════${NC}"
    echo -e "${BOLD}  ◬ Blasphemy Card installed successfully! ◬${NC}"
    echo -e "${RED}══════════════════════════════════════════════════${NC}"
    echo ""
    echo -e "  ${BOLD}Run the default config:${NC}"
    echo -e "    fastfetch"
    echo ""
    echo -e "  ${BOLD}Run a specific pathway:${NC}"
    echo -e "    fastfetch --config ${CONFIG_DIR}/pathways/Abyss.jsonc"
    echo ""
    echo -e "  ${BOLD}Available pathways:${NC}"
    if [ -d "$CONFIG_DIR/pathways" ]; then
        for f in "$CONFIG_DIR"/pathways/*.jsonc; do
            local name
            name=$(basename "$f" .jsonc)
            echo -e "    ${RED}†${NC} ${name}"
        done
    fi
    echo ""
}

# ── Main ──────────────────────────────────────────────────────
main() {
    echo ""
    echo -e "${RED}${BOLD}  ◬ BLASPHEMY CARD — Fastfetch Config Installer ◬${NC}"
    echo -e "${RED}  ┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈┈${NC}"
    echo ""

    detect_os
    get_config_dir
    check_fastfetch
    get_script_dir
    backup_config
    install_config
    print_usage
}

main "$@"
