#!/bin/bash

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

pause_and_return() {
echo ""
read -p "Press [Enter] to return to the main menu..."
}

check_menu_updates() {
if [ -d "$BASE_DIR/.git" ]; then
echo "Checking for toolkit menu updates..."
git -C "$BASE_DIR" fetch -q 2>/dev/null
LOCAL=$(git -C "$BASE_DIR" rev-parse @ 2>/dev/null)
REMOTE=$(git -C "$BASE_DIR" rev-parse @{u} 2>/dev/null)

if [ -n "$REMOTE" ] && [ "$LOCAL" != "$REMOTE" ]; then
echo ""
echo "A new version of the toolkit launcher is available!"
read -p "Would you like to update and reload now? [Y/n]: " up_choice
if [[ ! "$up_choice" =~ ^[Nn]$ ]]; then
git -C "$BASE_DIR" pull --ff-only
chmod +x "$BASE_DIR"/*.sh 2>/dev/null
echo "Reloading launcher..."
sleep 1
exec bash "$BASE_DIR/launcher.sh"
fi
fi
fi
}

update_all_tools() {
clear
echo "=========================================="
echo "     Unified Tool Updater      "
echo "=========================================="

if [ -d "$BASE_DIR/.git" ]; then
echo "[0/4] Updating Main Toolkit Launcher..."
git -C "$BASE_DIR" pull --ff-only
chmod +x "$BASE_DIR"/*.sh 2>/dev/null
echo ""
fi

TOOLS=(
"Legacy-IOS-ToolKit-Classic:LukeZGD Legacy iOS Kit"
"Legacy-iOS-ToolKit-Pro:Olsro Legacy iOS Kit"
"SkeuseManager:Skeuse Manager"
"Semaphorin:Semaphorin"
)

i=1
for entry in "${TOOLS[@]}"; do
FOLDER="${entry%%:*}"
NAME="${entry#*:}"
echo "[$i/4] Checking $NAME..."
if [ -d "$BASE_DIR/$FOLDER/.git" ]; then
git -C "$BASE_DIR/$FOLDER" pull --ff-only
else
echo "   Not installed (skipping)."
fi
echo ""
((i++))
done

chmod +x "$BASE_DIR/Legacy-IOS-ToolKit-Classic/restore.sh" 2>/dev/null
chmod +x "$BASE_DIR/Legacy-iOS-ToolKit-Pro/restore.sh" 2>/dev/null
chmod +x "$BASE_DIR/SkeuseManager/launch.sh" 2>/dev/null
chmod +x "$BASE_DIR/Semaphorin/semaphorin.sh" 2>/dev/null

echo "=========================================="
echo "      All Updates Checked!     "
echo "=========================================="
echo "Note: turdus merula and LeetDown must be updated manually if needed."
pause_and_return
}

turdus_menu() {
if [ ! -d "$BASE_DIR/turdus_merula" ]; then
echo "turdus_merula folder not found! Download it from https://sep.lol and place it in $BASE_DIR"
pause_and_return
return
fi

while true; do
clear
echo "=========================================="
echo "     turdus merula (A9 - A10X)    "
echo "=========================================="
echo "1) Tethered Boot (Blobless / Signed)"
echo "2) Enter Pwned DFU (turdus_ra1n)"
echo "3) Open turdus_merula Folder in Terminal"
echo "4) Back to Main Menu"
echo "=========================================="
read -p "Select an option [1-4]: " t_choice

case $t_choice in
1)
cd "$BASE_DIR/turdus_merula" && ./bin/turdusra1n -t
pause_and_return
;;
2)
cd "$BASE_DIR/turdus_merula" && ./bin/turdusra1n -E
pause_and_return
;;
3)
cd "$BASE_DIR/turdus_merula"
echo "Dropped into $BASE_DIR/turdus_merula. Type 'exit' to return."
$SHELL
;;
4)
break
;;
*)
echo "Invalid option."
sleep 1
;;
esac
done
}

semaphorin_menu() {
while true; do
clear
echo "=========================================="
echo "     Semaphorin (A7 - A11)      "
echo "=========================================="
echo "1) Boot Tethered Device (--boot)"
echo "2) Run Interactive Setup / Downgrade"
echo "3) Open Semaphorin Folder in Terminal"
echo "4) Back to Main Menu"
echo "=========================================="
read -p "Select an option [1-4]: " s_choice

case $s_choice in
1)
cd "$BASE_DIR/Semaphorin" && sudo ./semaphorin.sh --boot
pause_and_return
;;
2)
cd "$BASE_DIR/Semaphorin" && sudo ./semaphorin.sh
pause_and_return
;;
3)
cd "$BASE_DIR/Semaphorin"
echo "Dropped into $BASE_DIR/Semaphorin. Type 'exit' to return."
$SHELL
;;
4)
break
;;
*)
echo "Invalid option."
sleep 1
;;
esac
done
}

experimental_menu() {
while true; do
clear
echo "=========================================="
echo "      Experimental Tools      "
echo "=========================================="
echo "NOTE: These features are experimental, may"
echo "be broken, and are not guaranteed to work."
echo "=========================================="
echo "1) LeetDown (A6 / A7 GUI OTA Downgrader)"
echo "2) Back to Main Menu"
echo "=========================================="
read -p "Select an option [1-2]: " e_choice

case $e_choice in
1)
if [ -d "$BASE_DIR/LeetDown.app" ]; then
open "$BASE_DIR/LeetDown.app"
echo "Launching LeetDown..."
pause_and_return
else
echo ""
echo "LeetDown is not installed yet."
read -p "Would you like to run setup-experimental.sh to fetch it now? [y/N]: " run_exp
if [[ "$run_exp" =~ ^[Yy]$ ]]; then
chmod +x "$BASE_DIR/setup-experimental.sh" 2>/dev/null
bash "$BASE_DIR/setup-experimental.sh"
if [ -d "$BASE_DIR/LeetDown.app" ]; then
open "$BASE_DIR/LeetDown.app"
echo "Launching LeetDown..."
fi
else
echo "Cancelled."
fi
pause_and_return
fi
;;
2)
break
;;
*)
echo "Invalid option."
sleep 1
;;
esac
done
}

# Run startup auto-update check before showing menu
check_menu_updates

while true; do
clear
echo "=========================================="
echo "   iDevice Legacy kit    "
echo "=========================================="
echo "1) LukeZGD Legacy iOS Kit (Classic)"
echo "2) Olsro Legacy iOS Kit (Pro)"
echo "3) Skeuse Manager (iPhone SE iOS 6 Hybrid)"
echo "4) turdus merula (A9 - A10X SEP Exploit)"
echo "5) Semaphorin (A7 - A11 Tethered Downgrade)"
echo "6) Experimental Tools (Use at Own Risk)"
echo "7) Update Menu & All Tools"
echo "8) Exit"
echo "=========================================="
read -p "Select a tool [1-8]: " choice

case $choice in
1)
cd "$BASE_DIR/Legacy-IOS-ToolKit-Classic" && bash ./restore.sh
pause_and_return
;;
2)
cd "$BASE_DIR/Legacy-iOS-ToolKit-Pro" && bash ./restore.sh
pause_and_return
;;
3)
cd "$BASE_DIR/SkeuseManager" && bash ./launch.sh
pause_and_return
;;
4)
turdus_menu
;;
5)
semaphorin_menu
;;
6)
experimental_menu
;;
7)
update_all_tools
;;
8)
echo "Exiting..."
exit 0
;;
*)
echo "Invalid option. Press Enter to try again."
read
;;
esac
done
