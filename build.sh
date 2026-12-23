#!/bin/bash
# A lancer sous Linux ou WSL2 :
#                       ./build.sh         (compilation incrementale)
#                       ./build.sh linux   (recompile le noyau apres un changement de sa config)
#                       ./build.sh clean   (repart de zero ; les telechargements sont conserves)
set -e
# WSL ajoute le PATH Windows (avec espaces) : Buildroot le refuse
export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
EXT="$(cd "$(dirname "$0")" && pwd)"
BR="$HOME/buildroot"
OUT="$HOME/m8s-output"
M="$HOME/.m8s"; mkdir -p "$M"; chmod 700 "$M"
# Mot de passe root : demande une seule fois, seul son empreinte (SHA-512) est gardee
if [ ! -s "$M/root.hash" ]; then
	while :; do
		read -r -s -p "Nouveau mot de passe root de la box : " P1; echo
		read -r -s -p "Confirmation : " P2; echo
		[ -n "$P1" ] && [ "$P1" = "$P2" ] && break; echo "Vide ou different, recommence."
	done
	printf '%s' "$P1" | openssl passwd -6 -stdin > "$M/root.hash"; unset P1 P2
	chmod 600 "$M/root.hash"
fi
# Cle SSH du PC (connexion sans mot de passe)
[ -f "$HOME/.ssh/id_ed25519" ] || { mkdir -p "$HOME/.ssh"; ssh-keygen -q -t ed25519 -N "" -f "$HOME/.ssh/id_ed25519"; }
cp "$HOME/.ssh/id_ed25519.pub" "$M/authorized_keys"
# Raccourci "ssh m8s", seulement si l'adresse de la box est donnee : BOX_IP=192.168.x.y ./build.sh
# (le systeme tourne en RAM : la cle d'hote change a chaque demarrage, d'ou l'absence de verification)
if [ -n "$BOX_IP" ] && ! grep -q '^Host m8s$' "$HOME/.ssh/config" 2>/dev/null; then
	cat >> "$HOME/.ssh/config" <<CFG

Host m8s
  HostName $BOX_IP
  User root
  StrictHostKeyChecking no
  UserKnownHostsFile /dev/null
  LogLevel ERROR
CFG
	chmod 600 "$HOME/.ssh/config"
fi
[ -d "$BR" ] || git clone --depth 1 --branch 2026.08.2 https://gitlab.com/buildroot.org/buildroot.git "$BR"
[ "$1" = clean ] && rm -rf "$OUT"
make -C "$BR" O="$OUT" BR2_EXTERNAL="$EXT" m8s_defconfig
[ "$1" = linux ] && make -C "$OUT" linux-reconfigure
make -C "$OUT" -j"$(nproc)"
echo; echo "Copie le contenu de $OUT/images/sd/ a la racine de la SD."
