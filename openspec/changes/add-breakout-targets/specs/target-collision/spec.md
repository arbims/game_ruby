## ADDED Requirements

### Requirement: Ball destroys target on collision
The system SHALL destroy a target when the ball collides with it.

#### Scenario: Ball hits target
- **WHEN** the ball's bounding box overlaps with a target's bounding box
- **THEN** the target is removed from the screen

### Requirement: Ball bounces off destroyed target
The system SHALL reverse the ball's vertical direction when it destroys a target.

#### Scenario: Ball bounces after destroying target
- **WHEN** the ball destroys a target
- **THEN** the ball's Y velocity is reversed