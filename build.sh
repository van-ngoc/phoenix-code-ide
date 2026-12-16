
#!/bin/bash
# Script de build pour phoenix-code-ide-21
echo "Début de la compilation en mode Production..."
# Nettoyage des builds précédents
rm -rf ./bin/
mkdir -p ./bin/
# Compilation avec le compilateur phxc
# Cible : x86_64, Optimisation O3, Static Linking
phxc main.phx --target x86_64-linux --output ./bin/phoenix-code-ide-21 \
--config config.phx \
--optimize O3 \
--static \
--gpu-backend nvidia-cuda-12
echo "Build terminé. Installation dans /usr/local/bin..."
sudo cp ./bin/phoenix-code-ide-21 /usr/local/bin/
sudo chmod +x /usr/local/bin/phoenix-code-ide-21
echo "Installation des assets UI et icônes..."
sudo cp ./assets/phoenix-ide.png /usr/share/icons/
sudo cp ./phoenix-code-ide-21.desktop /usr/share/applications/
echo "Succès : phoenix-code-ide-21 est installé et prêt à l'emploi."