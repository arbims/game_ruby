## ADDED Requirements

### Requirement: Victory message displays when all targets destroyed
The system SHALL display a "You Won!" message when all 60 targets have been destroyed.

#### Scenario: Player wins the game
- **WHEN** the last target is destroyed
- **THEN** a "You Won!" message is displayed on the screen

### Requirement: Game stops after victory
The system SHALL stop the ball movement after the victory message is displayed.

#### Scenario: Game stops on win
- **WHEN** all targets are destroyed
- **THEN** the ball stops moving