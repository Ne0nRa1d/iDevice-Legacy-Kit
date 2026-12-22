#!/bin/bash

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$BASE_DIR" || exit 1

GH="https://github.com"

echo "============================================================"
echo "   Ra1ding and Injecting iDevice Legacy Kit into FileSystem "
echo "============================================================"

if ! command -v git &> /dev/null; then
    echo "Git is not installed. Installing Xcode Command Line Tools..."
    xcode-select --install
    echo "Please complete the Xcode tools installation and re-run setup.sh."
    exit 1
fi

echo "[1/4] Cloning LukeZGD Legacy iOS Kit..."
[ ! -d "Legacy-IOS-ToolKit-Classic" ] && git clone "$GH/LukeZGD/Legacy-iOS-Kit.git" Legacy-IOS-ToolKit-Classic

echo "[2/4] Cloning Olsro Legacy iOS Kit..."
[ ! -d "Legacy-iOS-ToolKit-Pro" ] && git clone "$GH/Olsro/Legacy-iOS-Kit.git" Legacy-IOS-ToolKit-Pro

echo "[3/4] Cloning Skeuse Manager..."
[ ! -d "SkeuseManager" ] && git clone "$GH/KiwiOnGit/SkeuseManager.git" SkeuseManager

echo "[4/4] Cloning Semaphorin..."
[ ! -d "Semaphorin" ] && git clone "$GH/LukeZGD/Semaphorin.git" Semaphorin

mkdir -p "$BASE_DIR/shared_ipsw"
chmod +x "$BASE_DIR/launcher.sh" 2>/dev/null
chmod +x "$BASE_DIR/setup-experimental.sh" 2>/dev/null
chmod +x "$BASE_DIR/Legacy-IOS-ToolKit-Classic/restore.sh" 2>/dev/null
chmod +x "$BASE_DIR/Legacy-iOS-ToolKit-Pro/restore.sh" 2>/dev/null
chmod +x "$BASE_DIR/SkeuseManager/launch.sh" 2>/dev/null
chmod +x "$BASE_DIR/Semaphorin/semaphorin.sh" 2>/dev/null

echo ""
echo "===================================================="
echo "              FileSystem Ra1d Complete!             "
echo "===================================================="
echo "NOTE: Download turdus merula manually from https://sep.lol"
echo "and place the 'turdus_merula' folder in: $BASE_DIR/turdus_merula"
echo ""
echo "Run ./launcher.sh to start the toolkit."

