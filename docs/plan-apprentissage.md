# Plan d'apprentissage : Ajouter les cibles au jeu

## Objectif
Ajouter une grille de 60 cibles (10x6) que la balle peut détruire.

---

## Étape 1 : Définir les constantes

Ajoute ces lignes après `BAR_SPEED = 10` :

```ruby
GRID_COLS = 10
GRID_ROWS = 6
TARGET_SIZE = 50
TARGET_SPACING = 10
TARGET_OFFSET_X = 75
TARGET_OFFSET_Y = 50
ROW_COLORS = ['red', 'orange', 'yellow', 'green', 'blue', 'purple']
```

**Pourquoi ?** Ces constantes définissent la grille sans avoir de "nombres magiques" dans le code.

---

## Étape 2 : Créer le tableau des cibles

Ajoute après `BAR_SPEED = 10` :

```ruby
targets = []
game_over = false
```

---

## Étape 3 : Créer les cibles

Ajoute AVANT `update do` :

```ruby
GRID_COLS.times do |col|
  GRID_ROWS.times do |row|
    x = TARGET_OFFSET_X + col * (TARGET_SIZE + TARGET_SPACING)
    y = TARGET_OFFSET_Y + row * (TARGET_SIZE + TARGET_SPACING)
    target = Square.new(x: x, y: y, size: TARGET_SIZE, color: ROW_COLORS[row])
    targets << target
  end
end
```

**Exercice :** Change les couleurs dans `ROW_COLORS` pour voir ce qui se passe.

---

## Étape 4 : Ajouter le texte de victoire

Ajoute après la création des cibles :

```ruby
win_text = Text.new(
  'You Won!',
  x: Window.width / 2 - 60,
  y: Window.height / 2,
  size: 50,
  color: 'white',
  opacity: 0
)
```

---

## Étape 5 : Modifier la boucle update

Remplace le contenu de `update do` par :

```ruby
update do
    # Si le jeu est terminé, ne rien faire
    if game_over then
        return
    end

    # Déplacer la balle
    rect.x += rectX
    rect.y += rectY

    # Rebondir sur les murs
    if rect.x > (Window.width - RECT_SIZE) or rect.x < 0 then
        rectX = -rectX
    end
    if rect.y > (Window.height - RECT_SIZE) or rect.y < 0 then
        rectY = -rectY
    end

    # Rebondir sur la raquette
    if rect.y + RECT_SIZE >= bar.y and rect.x + RECT_SIZE > bar.x and rect.x < bar.x + bar.width and rectY > 0 then
        rectY = -rectY
        rect.y = bar.y - RECT_SIZE
    end

    # Vérifier collision avec les cibles
    targets.each do |target|
        if rect.x < target.x + TARGET_SIZE &&
           rect.x + RECT_SIZE > target.x &&
           rect.y < target.y + TARGET_SIZE &&
           rect.y + RECT_SIZE > target.y then
            target.remove
            targets.delete(target)
            rectY = -rectY
            break
        end
    end

    # Vérifier si toutes les cibles sont détruites
    if targets.empty? then
        game_over = true
        win_text.opacity = 1
    end
end
```

---

## Étape 6 : Tester

Lance le jeu :
```bash
ruby main.rb
```

**Questions à se poser :**
- Que se passe-t-il quand la balle touche une cible ?
- Que se passe-t-il quand toutes les cibles sont détruites ?
- Pourquoi `break` après `targets.delete(target)` ?

---

## Défis bonus

1. **Changer la vitesse** : Augmente `FRAME` pour une balle plus rapide
2. **Ajouter un score** : Crée une variable `score` et affiche-la
3. **Game Over** : Ajoute un message quand la balle tombe en bas
4. **Nouvelle partie** : Ajoute une touche pour redémarrer

---

## Structure finale du fichier

```
main.rb
├── Constantes (lignes 1-14)
├── Variables globales (lignes 16-17)
├── Création des objets (lignes 19-42)
│   ├── rect (balle)
│   ├── bar (raquette)
│   ├── targets (60 cibles)
│   └── win_text (message)
├── update do (lignes 44-80)
│   ├── mouvement
│   ├── collision murs
│   ├── collision raquette
│   ├── collision cibles
│   └── victoire
├── on :key_held (contrôles)
└── show
```