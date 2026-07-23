## ADDED Requirements

### Requirement: Target grid displays at game start
The system SHALL display a grid of 60 targets (10 columns x 6 rows) at the top of the screen when the game starts.

#### Scenario: Grid renders on game start
- **WHEN** the game loads
- **THEN** 60 targets are visible in a 10x6 grid at the top of the window

### Requirement: Each row has a unique color
The system SHALL assign a different color to each of the 6 rows.

#### Scenario: Row colors are distinct
- **WHEN** the grid is displayed
- **THEN** row 0 is red, row 1 is orange, row 2 is yellow, row 3 is green, row 4 is blue, row 5 is purple