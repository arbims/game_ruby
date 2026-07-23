## Context

The game currently has a bouncing ball (rect) and a paddle (bar). The player moves the paddle to bounce the ball. The goal is to add a grid of targets at the top of the screen that the ball can destroy.

## Goals / Non-Goals

**Goals:**
- Display a 10x6 grid of targets at the top of the screen
- Each row has a different color (6 colors total)
- Ball destroys targets on collision
- Display victory message when all targets are destroyed

**Non-Goals:**
- Scoring system
- Multiple levels
- Power-ups
- Sound effects

## Decisions

1. **Target grid layout**: 10 columns x 6 rows, positioned at the top of the screen
   - Alternative: Random positioning - rejected for predictable gameplay
   
2. **Color assignment**: Each row has a unique color
   - Row 0: Red
   - Row 1: Orange
   - Row 2: Yellow
   - Row 3: Green
   - Row 4: Blue
   - Row 5: Purple

3. **Collision handling**: Simple AABB (Axis-Aligned Bounding Box) collision
   - Check ball against each active target each frame
   - Remove target from array on collision
   - Reverse ball Y velocity on hit

4. **Win detection**: Count active targets after each destruction
   - When count reaches 0, display victory message and stop game

## Risks / Trade-offs

- [Risk] Ball might get stuck bouncing between targets → Mitigation: Simple Y reversal should work for basic gameplay
- [Risk] Performance with 60 targets checked every frame → Mitigation: 60 checks is trivial for Ruby2D