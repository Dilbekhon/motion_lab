# Lab 13 - Motion Lab

## Part 1 - Setup

1. The decision tree helps choose between implicit and
   explicit animation approaches. The exact first question
   should be checked in the Flutter documentation.

2. Physics, Custom and Staggered animations can use
   an AnimationController.

3. Setting timeDilation to 5.0 slows the built-in
   navigation transition between screens.

## Part 3 - Explicit, Staggered and Physics

### Question 1
If AnimationController.dispose() is removed while
the controller is repeating, Flutter reports that
the State was disposed with an active Ticker.
The error is caused by disposing the State without
first disposing its AnimationController.

### Question 2
Damping of 12 produces an oscillating spring
with overshoot. Damping of 30 produces a slower,
non-oscillating return.

Critical damping:
c = 2 * sqrt(stiffness * mass)
c = 2 * sqrt(180 * 1)
c = approximately 26.83

Critical damping prevents overshoot when released
from rest.

### Question 3
Width and border radius overlap between 0.5 and 0.6.
Border radius and colour overlap between 0.75 and 0.8.

Non-overlapping intervals:
Opacity: 0.00 - 0.25
Width:   0.25 - 0.50
Radius:  0.50 - 0.75
Colour:  0.75 - 1.00

### Question 4
AnimatedBuilder rebuilds only the widget subtree
that depends on the animation. Calling setState
inside a controller listener rebuilds the State's
widget subtree every frame.

### T8 - AnimationController
The slider directly controls the animation value.
The status listener reports the animation status.

### T9 - Staggered entrance
Five list items use different intervals on one
AnimationController to create a sequential entrance.

### T10 - Physics
SpringSimulation creates spring motion, while
GravitySimulation models acceleration due to gravity.
All controllers are disposed when the screen closes.

## Part 4 - Hero, Material Motion and Animated Lists

### Question 1
Two Heroes with the same tag on one route cause
a duplicate Hero tag assertion during navigation.
Each Hero tag must be unique within its route.

### Question 2
AnimatedList.removeItem needs a builder because
the removed item must remain visible while its
exit animation plays, even though it has already
been removed from the data list.

### Question 3
SharedAxisTransition communicates a spatial or
sequential relationship between screens.
FadeThroughTransition is used for unrelated content.

### Question 4
FadeThroughTransition is used between Inbox and
Starred tabs. SharedAxisTransition is used between
the three sequential onboarding screens.

### T12 - Hero
Matching Hero tags connect widgets across routes.
ClipRRect preserves rounded corners. A transparent
Material preserves the label's material text context.

### T13 - Material Motion
OpenContainer animates a message into its detail page.
FadeScaleTransitionConfiguration animates a dialog.
SharedAxisTransition animates onboarding steps.

### T14 - AnimatedGrid
AnimatedGrid uses AnimatedGridState instead of
AnimatedListState and requires a gridDelegate.
The two-column layout uses
SliverGridDelegateWithFixedCrossAxisCount.
The insertItem and removeItem logic remains similar.

Clear all removes items sequentially with an
80 millisecond delay between removals.
