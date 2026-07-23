## 1. Target Grid Setup

- [x] 1.1 Define target grid constants (10 columns, 6 rows)
- [x] 1.2 Define target size and spacing
- [x] 1.3 Define row colors array (red, orange, yellow, green, blue, purple)
- [x] 1.4 Create targets array to store all target objects

## 2. Target Grid Rendering

- [x] 2.1 Initialize targets array with 60 Square objects on game load
- [x] 2.2 Position each target based on row/column index
- [x] 2.3 Assign color based on row index
- [x] 2.4 Render all targets in the update loop

## 3. Collision Detection

- [x] 3.1 Add collision detection function between ball and targets
- [x] 3.2 Check ball against each active target each frame
- [x] 3.3 Remove target from array on collision
- [x] 3.4 Reverse ball Y velocity on target hit

## 4. Win Condition

- [x] 4.1 Track count of remaining targets
- [x] 4.2 Check if all targets destroyed after each collision
- [x] 4.3 Display "You Won!" text when victory achieved
- [x] 4.4 Stop ball movement on victory