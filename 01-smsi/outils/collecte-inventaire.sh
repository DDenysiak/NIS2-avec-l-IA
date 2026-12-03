#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
# collecte-inventaire.sh — relevé des produits et versions sur un hôte Proxmox VE
# Projet SMSI / NIS2 — CIM3V — support de SMSI-07 § 4 (ReCyF obj. 5.A)
#
# Usage (sur l'hôte Proxmox, en root) :  bash collecte-inventaire.sh > inventaire-AAAAMMJJ.md
#
# Le script NE COLLECTE PAS d'adresses IP, d'adresses MAC, de numéros de série
# ni d'identifiants. Il est en lecture seule : il ne modifie rien.
# Relire le fichier produit avant de le partager, avec une IA ou avec quiconque.

set -u

echo "# Relevé d'inventaire — $(hostname -s 2>/dev/null || echo hote) — $(date +%Y-%m-%d)"
echo

echo "## Hyperviseur"
if command -v pveversion >/dev/null 2>&1; then
  echo '```'
  pveversion
  echo '```'
else
  echo "pveversion introuvable : cet hôte n'est pas un Proxmox VE."
fi
echo "- Noyau : $(uname -r)"
[ -r /etc/os-release ] && echo "- Système : $(. /etc/os-release; echo "$PRETTY_NAME")"
echo

echo "## Machines virtuelles (QEMU)"
if command -v qm >/dev/null 2>&1; then
  echo "| VMID | Nom | État | Système invité déclaré |"
  echo "|---|---|---|---|"
  qm list 2>/dev/null | awk 'NR>1 {print $1, $2, $3}' | while read -r id name status; do
    ostype=$(qm config "$id" 2>/dev/null | awk -F': ' '/^ostype/ {print $2}')
    echo "| $id | $name | $status | ${ostype:-?} |"
  done
fi
echo

echo "## Conteneurs LXC"
if command -v pct >/dev/null 2>&1; then
  echo "| CTID | Nom | État | Système déclaré |"
  echo "|---|---|---|---|"
  pct list 2>/dev/null | awk 'NR>1 {print $1, $2, $NF}' | while read -r id status name; do
    ostype=$(pct config "$id" 2>/dev/null | awk -F': ' '/^ostype/ {print $2}')
    echo "| $id | $name | $status | ${ostype:-?} |"
  done
fi
echo

echo "## Conteneurs Docker sur l'hôte"
if command -v docker >/dev/null 2>&1; then
  echo "| Conteneur | Image:version | État |"
  echo "|---|---|---|"
  docker ps -a --format '| {{.Names}} | {{.Image}} | {{.Status}} |'
else
  echo "Docker absent de l'hôte."
fi
echo

# Détail de chaque conteneur LXC en fonctionnement : système, Docker et
# applications connues. Lecture seule (pct exec ne lance que des commandes
# d'affichage). Les VM QEMU ne sont pas inspectées : relever leurs versions
# depuis la VM elle-même.
echo "## Détail des conteneurs LXC en fonctionnement"
if command -v pct >/dev/null 2>&1; then
  # pct exec n'inclut pas toujours /usr/local/bin (Pi-hole, Gitea) : on force le PATH.
  P="PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
  pct list 2>/dev/null | awk 'NR>1 && $2=="running" {print $1, $NF}' | while read -r id name; do
    echo "### LXC $id — $name"
    os=$(pct exec "$id" -- sh -c '. /etc/os-release 2>/dev/null && echo "$PRETTY_NAME"' 2>/dev/null)
    echo "- Système : ${os:-?}"
    if pct exec "$id" -- env "$P" sh -c 'command -v docker' >/dev/null 2>&1; then
      dv=$(pct exec "$id" -- env "$P" docker version --format '{{.Server.Version}}' 2>/dev/null)
      echo "- Docker Engine : ${dv:-?}"
      echo
      echo "| Conteneur | Image:version | État |"
      echo "|---|---|---|"
      pct exec "$id" -- env "$P" docker ps -a --format '| {{.Names}} | {{.Image}} | {{.Status}} |' 2>/dev/null
    fi
    if pct exec "$id" -- env "$P" sh -c 'command -v pihole' >/dev/null 2>&1; then
      echo "- Pi-hole : $(pct exec "$id" -- env "$P" pihole -v 2>/dev/null | tr '\n' ' ')"
    fi
    if pct exec "$id" -- env "$P" sh -c 'command -v gitea' >/dev/null 2>&1; then
      echo "- Gitea : $(pct exec "$id" -- env "$P" gitea --version 2>/dev/null)"
    fi
    n=$(pct exec "$id" -- sh -c 'apt list --upgradable 2>/dev/null | grep -c upgradable' 2>/dev/null)
    echo "- Paquets pouvant être mis à jour : ${n:-?}"
    echo
  done
fi
echo

echo "## Mises à jour en attente (hôte)"
if command -v apt >/dev/null 2>&1; then
  n=$(apt list --upgradable 2>/dev/null | grep -c upgradable)
  echo "- Paquets pouvant être mis à jour : $n"
fi
