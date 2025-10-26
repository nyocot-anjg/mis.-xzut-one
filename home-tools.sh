cat > ~/home-tools <<'EOF'
#!/usr/bin/env bash
# ⚡ UNIFIED XZUT TOOLS (merged) — glitch + banners + menu + prompt (⌲ Enter➜_)
# Requires (optional): figlet, toilet, lolcat

_has(){ command -v "$1" >/dev/null 2>&1; }

# ---- colors ----
r="\e[1;31m"
g="\e[1;32m"
c="\e[1;36m"
m="\e[1;35m"
y="\e[1;33m"
w="\e[0m"

# clear screen
clear

# typing helper
_t(){
  text="$1"
  for ((i=0;i<${#text};i++)); do
    printf "%s" "${text:$i:1}"
    sleep 0.004
  done
  printf "\n"
}

# loading bar
printf "\n%b\n" "${c}Waiting To Open Tools -X${w}"
for i in $(seq 1 28); do
  printf "%b" "${g}#${w}"
  sleep 0.03
done
printf "%b\n\n" " ${y}OK${w}"
sleep 0.18

# lightweight glitch animation
glitch_xzut() {
  for i in {1..8}; do
    echo -e "\e[1;3$((RANDOM%7+1))mXZUT LAPER"
    sleep 0.045
    clear
  done
}

# compact header animation
_header_main(){
  s="=== XZUT CYBER TOOLS X ==="
  for ((k=0;k<6;k++)); do
    o=""
    for ((j=0;j<${#s};j++)); do
      if (( RANDOM%4==0 )); then
        ch=$(printf "\\$(printf '%03o' $(( (RANDOM%15)+33 )) )")
      else
        ch="${s:j:1}"
      fi
      o+="$ch"
    done
    printf '\r%b' "${g}${o}${w}"
    sleep 0.05
  done
  printf '\r%b\n' "${g}${s}${w}"
}

# banner: CYBER-XZUT (compact)
banner_cyber(){
  if _has figlet && _has lolcat; then
    figlet -f slant "CYBER-XZUT" | lolcat
  else
    printf '%b\n' "${m}CYBER-XZUT${w}"
  fi
}

# small tools-x banner
banner_toolsx(){
  if _has figlet && _has lolcat; then
    figlet -f slant "TOOLS-X" | lolcat
  else
    printf '%b\n' "${m}TOOLS-X${w}"
  fi
}

# menu table
menu_table(){
  printf '%b\n' "${r}┌────────────────────────────────────────────────────────┐${w}"
  printf '%b\n' "${c}│  ${m}⚡  XZUT CYBER COMMAND TERMINAL ⚡${c}                       │${w}"
  printf '%b\n' "${r}├────────────────────────────────────────────────────────┤${w}"
  printf '%b\n' "${g}│  .ddos <link>        ${w}- ${y}Simulasi serangan visual (dummy)     ${w}"
  printf '%b\n' "${g}│  .ost  <no wa>       ${w}- ${y}Simulasi tampilan kontak & info     ${w}"
  printf '%b\n' "${g}│  .forclose <no wa>   ${w}- ${y}Simulasi menutup sesi (visual only)  ${w}"
  printf '%b\n' "${g}│  .info <ip/wa>       ${w}- ${y}Simulasi pengambilan info (dummy)    ${w}"
  printf '%b\n' "${g}│  .imail <ip>         ${w}- ${y}Simulasi tampilan mail (visual)      ${w}"
  printf '%b\n' "${g}│  .key <ip>           ${w}- ${y}Simulasi kunci layar (visual)        ${w}"
  printf '%b\n' "${r}└────────────────────────────────────────────────────────┘${w}"
  echo
}

# run sequence
_header_main
sleep 0.09
glitch_xzut
banner_cyber
_t "[ SECURITY ] : Bản chất là bất hợp pháp.. đừng lạm dụng nó!."
_t "[ SECURITY ] : Querying runtime environment..."
_t "[ SECURITY ] : Verifying session tokens..."
sleep 0.12
menu_table
banner_toolsx
_t "Chạy bằng Terminal Termux !!.."
sleep 0.35
echo
_t "Đừng để những kẻ lừa đảo hoành hành trên thế giới ini!!..."
echo

# ===============================
# PROMPT setup (detect shell)
# ===============================
# desired prompt string parts
PS_PROMPT_COLOR="\[\033[1;35m\]⌲ Enter➜_ \[\033[1;36m\]\w\[\033[0m\] "
ZSH_PROMPT="%F{magenta}⌲%F{cyan}➜ %F{cyan}%~%f "

# apply for current session (bash)
if [ -n "$BASH_VERSION" ]; then
  export PS1="$PS_PROMPT_COLOR"
fi

# apply for zsh interactive sessions
if [ -n "$ZSH_VERSION" ]; then
  # set PROMPT for current zsh session
  PROMPT="$ZSH_PROMPT"
fi

# persist to rc files but avoid duplicabash
# BASH: remove old export PS1 lines then append
if [ -f ~/.bashrc ]; then
  # remove previous PS1 lines we may have added earlier
  sed -i '/# XZUT_PROMPT_BEGIN/,/# XZUT_PROMPT_END/d' ~/.bashrc 2>/dev/null || true
  cat >> ~/.bashrc <<'BASH_END'
# XZUT_PROMPT_BEGIN
export PS1="\[\033[1;35m\]⌲ Enter➜_ \[\033[1;36m\]\w\[\033[0m\] "
# XZUT_PROMPT_END
BASH_END
fi

# ZSH: update ~/.zshrc
if [ -f ~/.zshrc ]; then
  sed -i '/# XZUT_PROMPT_BEGIN/,/# XZUT_PROMPT_END/d' ~/.zshrc 2>/dev/null || true
  cat >> ~/.zshrc <<'ZSH_END'
# XZUT_PROMPT_BEGIN
PROMPT="%F{magenta}⌲%F{cyan}➜ %F{cyan}%~%f "
# XZUT_PROMPT_END
ZSH_END
fi

# fish support (optional)
if [ -d ~/.config/fish ]; then
  mkdir -p ~/.config/fish
  FISH_CONF=~/.config/fish/config.fish
  # remove old block if exists
  if [ -f "$FISH_CONF" ]; then
    awk 'BEGIN{p=1} /# XZUT_PROMPT_BEGIN/{p=0} /# XZUT_PROMPT_END/{p=1; next} p{print}' "$FISH_CONF" > "${FISH_CONF}.new" && mv "${FISH_CONF}.new" "$FISH_CONF"
  fi
  cat >> "$FISH_CONF" <<'FISH_END'
# XZUT_PROMPT_BEGIN
function fish_prompt
    set_color magenta; printf "⌲"; set_color cyan; printf "➜ "; set_color normal; printf "%s" (pwd); printf " "
end
# XZUT_PROMPT_END
FISH_END
fi

EOF

# make executable and add alias (only if not already present)
chmod +x ~/home-tools
if ! grep -qxF "alias cyber='bash ~/home-tools" ~/.bashrc 2>/dev/null; then
  echo "alias cyber='bash ~/home-tools'" >> ~/.bashrc
fi

# Source the proper rc for current shell so changes take effect immediately
if [ -n "$BASH_VERSION" ] && [ -f ~/.bashrc ]; then
  source ~/.bashrc 2>/dev/null || true
fi
if [ -n "$ZSH_VERSION" ] && [ -f ~/.zshrc ]; then
  source ~/.zshrc 2>/dev/null || true
fi

echo "⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠋⠁⠀⠀⠈⠉⠙⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿\n⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿\n⣿⣿⣿⣿⣿⣿⣿⣿⡟⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢻⣿⣿⣿⣿⣿⣿⣿\n⣿⣿⣿⣿⣿⣿⣿⡟⠀⠀⠀⠀⠀⢀⣠⣤⣤⣤⣤⣄⠀⠀⠀⠹⣿⣿⣿⣿⣿⣿\n⣿⣿⣿⣿⣿⣿⣿⠁⠀⠀⠀⠀⠾⣿⣿⣿⣿⠿⠛⠉⠀⠀⠀⠀⠘⣿⣿⣿⣿⣿\n⣿⣿⣿⣿⣿⣿⡏⠀⠀⠀⣤⣶⣤⣉⣿⣿⡯⣀⣴⣿⡗⠀⠀⠀⠀⣿⣿⣿⣿⣿\n⣿⣿⣿⣿⣿⣿⡇⠀⠀⠀⡈⠀⠀⠉⣿⣿⣶⡉⠀⠀⣀⡀⠀⠀⠀⢻⣿⣿⣿⣿\n⣿⣿⣿⣿⣿⣿⡇⠀⠀⠸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⠇⠀⠀⠀⢸⣿⣿⣿⣿\n⣿⣿⣿⣿⣿⣿⣿⠀⠀⠀⠉⢉⣽⣿⠿⣿⡿⢻⣯⡍⢁⠄⠀⠀⠀⣸⣿⣿⣿⣿\n⣿⣿⣿⣿⣿⣿⣿⡄⠀⠀⠐⡀⢉⠉⠀⠠⠀⢉⣉⠀⡜⠀⠀⠀⠀⣿⣿⣿⣿⣿\n⣿⣿⣿⣿⣿⣿⠿⠁⠀⠀⠀⠘⣤⣭⣟⠛⠛⣉⣁⡜⠀⠀⠀⠀⠀⠛⠿⣿⣿⣿\n⡿⠟⠛⠉⠉⠀⠀⠀⠀⠀⠀⠀⠈⢻⣿⡀⠀⣿⠏⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠉

echo "ສະບາຍດີ ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈ...............ວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam................ ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແ...............ລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່...............ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແ...............ຕ່...ສະບາຍດີ ຂ້ອ...............ຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກ...............ບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້...............ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້...............ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່...ສະບາຍດີ ຂ້ອຍເປັນຜູ້ໃຊ້ Whats...............App ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອຍເປັນຜູ້ໃຊ້ ...............WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂ...............ອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍ...............ລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່...ສະບາຍດີ ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂ...............ໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່...ສະບາຍດີ ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽ...............ງແຕ່... ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່...ສະບາຍດີ ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອຍເປັນ...............ຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອ...............ຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່...ສະບາຍດີ ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ...............ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່..................ສະບາຍດີ ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົ...............ດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່...ສະບາຍດີ ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງ...............ື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປ...............ັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່...ສະບາຍດີ ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່...ສະບາຍດ...............ີ ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam................ ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອ...............ກຍ້ອນ spa...............m. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່...ສະບາຍດີ ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່...ສະບາຍດີ ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອ...............ຍເປັນຜູ້ໃຊ້ W...............hatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້...............ອຍພຽງແຕ່...ສະບາຍດີ ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລ...............ັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່...ສະບາຍດີ ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ sp...............am. ຂ້ອຍບໍ່ເຄີຍລ...............ະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເ...............ມີດຂໍ້ກໍານົດແ...............ລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່...ສະບາຍດີ ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລ...............ະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp............... ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່...ສະບາຍດີ ຂ້ອຍເປັນຜູ້ໃຊ້ ...............WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເ...............ມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອຍ...............ເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່...ສະບາຍດີ ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂ...............ົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດ...............ຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່...ສະບາຍດີ ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອ...............ຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມ...............ີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່...ສະບາຍດີ ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອຍເປ..............................ັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່...ສະບາຍດີ ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ...............້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານ...............ົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ...............່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່...ສະບາຍດີ ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ ...............spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່...ສະບາຍດີ ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເ...............ຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອ...............ຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່...ສະບາຍດີ ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spa...............m. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່...ສ...............ະບາຍດີ ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ...............້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າ...............ເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່...ສະບາຍດີ ຂ້ອຍເປັນ...............ຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລ...............ັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່... ຂ້ອຍເປັນຜູ້ໃຊ້ WhatsApp ແລະຂ້ອຍບໍ່ເຂົ້າໃຈວ່າເປັນຫຍັງບັນຊີ WhatsApp ຂອງຂ້ອຍຖືກບລັອກຍ້ອນ spam. ຂ້ອຍບໍ່ເຄີຍລະເມີດຂໍ້ກໍານົດແລະເງື່ອນໄຂໃດໆຂອງ WhatsApp. ຂ້ອຍພຽງແຕ່............... "
