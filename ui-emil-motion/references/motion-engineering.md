# Motion engineering reference

## Timing and easing

- Use short, decisive feedback for small controls; longer durations belong to larger spatial transitions.
- Ease-out communicates an entrance or response that settles into place.
- Ease-in communicates an exit that accelerates away.
- Use asymmetric timing when entering and leaving: the user should see an arrival clearly, while dismissal should feel quick.
- Use springs when physical response, drag momentum, or interruption is part of the interaction.
- Avoid easing choices that delay the action the user is watching.

## Properties and frame budget

At 60Hz the nominal frame budget is 16.7ms; at 120Hz it is about 8.3ms. These are budgets, not guarantees.

| Rendering work | Typical properties | Cost |
|---|---|---|
| Composite | transform, opacity | Usually cheapest |
| Paint + composite | color, border-radius, box-shadow | More expensive |
| Layout + paint + composite | width, height, padding, margin, top, left | Often most expensive |

Prefer transform/opacity when they produce the same visual. Use browser profiling and real-device recordings for jank investigations.

## Driver selection

- CSS transition/keyframes: simple, predictable motion and animations that should continue while JavaScript is busy.
- WAAPI: programmatic control with browser-managed animation.
- Motion/animation libraries: springs, gesture response, shared layout and coordinated exits; verify the actual version and driver behavior.
- requestAnimationFrame: custom loops only when necessary; avoid forcing a React render for every frame.

## Review checklist

- Does the animation explain a state change or provide useful feedback?
- Does it start from a plausible origin and preserve spatial continuity?
- Can it be interrupted or reversed?
- Are only intended properties animated?
- Is the duration appropriate to distance, importance and frequency?
- Does reduced-motion preference provide an equivalent non-motion state?
- Is hover motion disabled for touch-only pointers?
- Does it remain smooth during navigation, loading and on mid-range devices?

## Required review output

| Before | After | Why |
|---|---|---|
| Current code/value | Proposed exact code/value | Concrete user or performance consequence |

Then group remaining commentary by feel, unnecessary motion, performance, interruptibility/timing, origin/cohesion, and accessibility. State Approve or Block with evidence.

Do not claim exact curves, spring constants, or durations came from Emil's upstream standards unless the relevant source standard was read. Treat the values above as principles, not fabricated prescriptions.
