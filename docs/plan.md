# Plan pour finir le jeu Breakout

## État actuel
- Balle rebondissante ✓
- Raquette contrôlable ✓

## À faire

### 1. Grille de cibles (60 cibles)
- [ ] Créer une grille 10x6 de cibles en haut de l'écran
- [ ] Chaque ligne a une couleur différente (rouge, orange, jaune, vert, bleu, violet)

### 2. Collision balle-cible
- [ ] Détecter quand la balle touche une cible
- [ ] Détruire la cible touchée
- [ ] Faire rebondir la balle

### 3. Condition de victoire
- [ ] Compter les cibles restantes
- [ ] Afficher "Vous avez gagné !" quand toutes les cibles sont détruites
- [ ] Arrêter le jeu après la victoire

## Étapes détaillées

```
1. Configuration de la grille
   ├── Définir les constantes (10 colonnes, 6 lignes)
   ├── Définir la taille des cibles
   ├── Définir les couleurs par ligne
   └── Créer le tableau des cibles

2. Affichage des cibles
   ├── Initialiser les 60 cibles au démarrage
   ├── Positionner chaque cible (x, y)
   ├── Appliquer la couleur selon la ligne
   └── Afficher dans la boucle de rendu

3. Détection de collision
   ├── Créer une fonction de collision AABB
   ├── Vérifier la balle contre chaque cible active
   ├── Supprimer la cible en cas de collision
   └── Inverser la vitesse Y de la balle

4. Victoire
   ├── Compter les cibles après chaque destruction
   ├── Si count == 0, afficher le message
   └── Arrêter le mouvement de la balle
```

## Fichiers à modifier
- `main.rb` - Ajouter la logique des cibles