#!/bin/bash

# -------------------------------
# Routine Git quotidienne pour Don
# -------------------------------

echo "📦 Synchronisation du dépôt principal..."

# S'assurer d'être sur main
git checkout main

# Récupérer les changements distants
git fetch origin

# Rebase pour mettre ton main à jour
git pull origin main --rebase

# Demander le nom de la branche feature du jour
read -p "Nom de la branche sur laquelle tu travailles aujourd'hui : " BRANCH

# Créer ou switcher vers cette branche
git checkout -B $BRANCH

echo "🛠 Branche $BRANCH prête pour le travail !"

# Ajouter tous les changements
git add .

# Commit rapide
read -p "Message du commit : " MESSAGE
git commit -m "$MESSAGE"

echo "📤 Poussage de la branche vers GitHub..."
git push -u origin $BRANCH

echo "✅ Tout est à jour et synchronisé !"
