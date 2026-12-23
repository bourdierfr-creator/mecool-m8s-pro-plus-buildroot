#!/bin/sh
# Applique les secrets locaux (jamais stockes dans l'arbre) : ~/.m8s/root.hash et ~/.m8s/authorized_keys
T="$1"; M="$HOME/.m8s"
if [ -s "$M/root.hash" ]; then
	H="$(cat "$M/root.hash")"
	sed -i "s|^root:[^:]*:|root:${H}:|" "$T/etc/shadow"
	echo ">>> mot de passe root personnalise applique"
fi
if [ -s "$M/authorized_keys" ]; then
	install -d -m 700 "$T/root/.ssh"
	install -m 600 "$M/authorized_keys" "$T/root/.ssh/authorized_keys"
	echo ">>> cle SSH autorisee installee"
fi
