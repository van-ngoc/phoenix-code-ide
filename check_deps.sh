
#!/bin/bash

echo "Vérification des dépendances pour phoenix-code-ide-21..."
# Liste des dépendances requises
DEPENDENCIES=("libwayland-dev" "libx11-dev" "libvulkan-dev" "nvidia-cuda-toolkit" "aria2")
for dep in "${DEPENDENCIES[@]}"; do
if dpkg -l | grep -q $dep; then
echo "[OK] $dep est installé."
else
echo "[!] $dep manquant. Installation en cours..."
sudo apt update && sudo apt install -y $dep
fi
done
# Vérification du compilateur phxc
if ! command -v phxc &> /dev/null; then
echo "[!] Compilateur 'phxc' introuvable. Veuillez l'installer."
exit 1
else
echo "[OK] Compilateur trouvé."
fi
echo "Environnement prêt pour la compilation."