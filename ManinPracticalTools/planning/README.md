# Rotary setup coverage audit

Find where a turntable, inspection fixture or another single rotary axis needs a planned handoff between motion rules. The tool reads related task positions and their intended sweep directions. It returns either a single continuous rule, a least-cost set of approved handoffs within the stated budget, or a specific loop or travel limit that prevents a plan in the model.

A fixture operator can use the result when preparing a work instruction. It identifies a permitted place to break a sweep and shows how to reach either branch from a common starting position. Rotary wrapping and separate motion limits occur in controller interfaces. [LinuxCNC rotary-axis configuration](https://www.linuxcnc.org/docs/html/config/ini-config.html)

## Try the simulated fixture

Use Python 3.10 or later. The script uses the standard library and runs offline.

~~~powershell
python rotary_audit.py fixture-sweep.json
python rotary_audit.py fixture-sweep.json --json
~~~

The four inspection sectors make a full turn. A single continuous rule would have to start and finish at the same shaft command after advancing 360 degrees. The lowest-cost candidate, North to East, puts its overlap outside the supplied travel range. The tool selects the South-to-West overlap, at 40% to 60% of that transition. Its two commands at the midpoint are +225 and −135 degrees. Both reach the same heading through different motions from home. The plan retains 36 degrees of minimum margin from the supplied raw travel limits, including the handoff overlap. The East-to-South candidate also fits and has a higher cost.

## Model your own setup

1. Record the fixed home shaft position and the usable unwrapped travel interval in turns. One turn is 360 degrees. An optional reserve shrinks both ends.
2. List station headings and each transition along which the command must vary continuously. Record the signed turn advance you intend along each transition, including its direction and any extra revolutions. For example, +270 degrees is written as "3/4".
3. Mark handoff windows your work process permits. Each window has a center and half-width as fractions of the named transition, plus a nonnegative integer cost expressing your preference.
4. Run the audit. Increase the default one-handoff budget with --max-handoffs and use --json for the exact command ranges and witnesses. A state-capped result reports an incomplete search.

[Fixture-sweep.json](fixture-sweep.json) shows the input fields. Angle values can be integers, exact decimals or fraction strings. Each edge models an interval of task settings with an affine bearing, so the audit includes every point between stations. At a goal with fraction t along a transition, take the applicable branch's reference command and add its signed turns per t times the difference from the reference t.

All routes start from the stated home. A handoff supplies two overlapping ranges of goal settings, each with a route from home. Its commands can differ by a full turn at one heading. A work instruction specifies when to finish one home-based operation and start the next. This design-review report covers the stated shaft-position interval. Collision clearance, loading, speed, controller behavior, and approval of a physical handoff belong to the process model and commissioning.

## Exact guarantees

For a given set of handoffs, the solver uses rational arithmetic to certify continuous command coverage across all stations and transitions, including both branches in every overlap, or prove that coverage is impossible in the model. It returns a minimum-cost eligible plan within the stated handoff budget when the search completes. It breaks cost ties by fewer handoffs, then sorted transition names. For each connected piece, it chooses an integral shift minimizing the maximum command distance from home. The [proof](THEORY.md) also explains how a travel reserve absorbs a bound on continuous calibration changes smaller than half a turn.

## Verification

~~~powershell
python -B -m unittest -v
python -B benchmark_rotary_audit.py
~~~

Eight tests cover exact endpoint and overlap checks, incompatible angle models, winding and travel witnesses, the state-cap outcome, and 300 seeded small jobs compared with independently enumerated shaft commands and handoff sets. On a development machine, two simulated sweeps with 10,000 stations and 10,000 transitions took a median 0.46 seconds over three runs and six candidate sets. This is a synthetic software benchmark. Timing depends on the graph, handoff candidates and search budget.
