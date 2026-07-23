## Why

The current game only has a bouncing ball and paddle. Adding targets creates the core Breakout/Arkanoid gameplay loop where players destroy targets to win.

## What Changes

- Add a 10x6 grid of targets (60 total) at the top of the screen
- Each row has a different color (6 colors)
- Implement collision detection between the ball and targets
- Destroy targets on collision
- Display "You Won!" message when all targets are destroyed

## Capabilities

### New Capabilities
- `breakout-targets`: Grid of 60 destructible targets with multi-color support
- `target-collision`: Ball-to-target collision detection and target destruction
- `win-condition`: Victory detection when all targets are destroyed

### Modified Capabilities
- (none)

## Impact

- Modified: `main.rb` - Add target grid rendering, collision logic, and win state