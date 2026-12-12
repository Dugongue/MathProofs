# Lyapunov stability at the second level of the arithmetical hierarchy

**Written proof.** We adapt Milan Korda's [restart construction](https://arxiv.org/html/2609.22058v2), §§2–5. The [Formal Papers authors' formalization](https://github.com/google-deepmind/formal-papers-2026/tree/704d409a167f1834d9c4b31e8c03bba27373ed83/arxiv/2609.22058) concerns Korda's work. The strengthened results here have no claimed Lean verification.

1. For some fixed dimension and fixed odd degree, Lyapunov stability at zero of an integer homogeneous polynomial vector field is $\Sigma^0_2$-complete under computable many-one reductions. Hardness holds on a polynomial family in one integer parameter.
2. There is **one** homogeneous integer polynomial vector field preserving the Euclidean norm and an explicit sequence of rational equilibria on its unit sphere such that the indices of the stable equilibria in the sequence form a $\Sigma^0_2$-complete set. This holds in the ambient space and on the sphere. Every trajectory exists for all real time.

Stability means that for each $\epsilon>0$ some $\eta>0$ keeps every trajectory starting within $\eta$ of the equilibrium within $\epsilon$ for all forward time, including existence. The second assertion classifies the indicated sequence only.

As in [fixed-object universality](../FixedObjectUniversalityForDecisionProblems/), we ask how much information can be put in the query alone. Korda varies the equation to test halting. Our machine asks for progressively more distinct enumeration events. Uniform boundedness of restarts detects finiteness. Uniformity over a neighborhood of each input will let us move the input inside the state space.

## Counting events

For a standard enumeration of computably enumerable sets, $\mathrm{FIN}=\{n:|W_n|<\infty\}$ is $\Sigma^0_2$-complete. Finiteness is boundedness of the observed counts. Given $\exists j\,\forall k\,R(n,j,k)$ with decidable $R$, at stage $s$ enumerate the least $j\le s$ passing all tests $k\le s$, or $s+1$ if none passes. The outputs eventually stabilize if a witness exists and tend to infinity otherwise. This gives the reduction effectively.

Use a fixed register program running forever, visiting a special instruction EVENT once for each new member of $W_n$. Implement dovetailing and duplicate suppression by ordinary increment and conditional decrement instructions using register machine universality. EVENT has a fixed successor. Input is in register one, with the rest zero.

Add a restart label $0$, budget $h$ and counter $c$. For a real parameter $p$, restart loads

$$
(h,c,r,q)\longmapsto
([h]_++1,[h]_++1,(p,0,\ldots,0),1)
$$

where $q$ is the label and $[h]_+=\max(h,0)$. Ordinary instructions leave $h,c$ unchanged. EVENT leaves $h,r$ fixed, subtracts one from $c$ and jumps to restart if the **old** $c$ is at most one, otherwise to its successor. Thus on exact input $n$, starting with label and budget zero, successive attempts wait for $1,2,3,\ldots$ events from the beginning.

Use Korda's real extension (3.2), including its default inert label, bump $\chi(t)=\operatorname{sat}(2-8|t|)$ and zero test $Z(t)=\operatorname{sat}(3/2-2t)$, where saturation clips to $[0,1]$. Use $Z(c-1)$ as the weight of the restart label in the EVENT branch, interpolating linearly between the two labels. Remove the budget test entirely in ordinary instructions. The resulting continuous map $H_p$ uses only rational constants, addition, multiplication and absolute values.

* Everywhere the budget never decreases. For $|q|\le1/8$ the map is exactly the restart map, nonexpansive in the sup norm for fixed $p$.
* For $|p-n|\le1/16$ an honest computation started at $(p,0,\ldots,0)$ follows the integer one with constant offset $p-n$ in register one. In a sup ball of radius $1/8$ around each reference state the register tests remain exact since $1/16+1/8<1/4$.
* At integer labels with these registers and with $c\le1$ or $c\ge2$ whenever an EVENT occurs, the map on that ball agrees with a nonexpansive map. Each branch is a translation with label reset, or the restart map.

## Uniformity of the simulation

Use the two-copy clock and output in Korda (4.1)–(4.2) with $H_p$ in place of $H$. Explicitly $\theta'=1$, $u'=-v$, $v'=u$, and

$$
b'=2^{20}(1+\theta^2)^2[u]_+(H_p(a)-b)^3+\varphi_b,\qquad
a'=2^{20}(1+\theta^2)^2[-u]_+(b-a)^3+\varphi_a
$$

with coordinatewise cubes. The output is
$o=[1-2|u^2+v^2-1|]_+[u]_+\chi(4a_q)$.
Write $\delta=2^{-8}$ and $\Delta=11/1024$.

Here is how [Korda's Lemmas 4.1–4.4 and 4.7](https://arxiv.org/html/2609.22058v2#S4) apply. On a segment with continuous forcing of mass $\int\|\varphi\|_\infty\le\delta$ and nonzero output, the oscillator radius lies between $\sqrt{1/2}$ and $\sqrt{3/2}$. Split at starts of positive half-turns. On complete turns the error allowances $\varepsilon_j$ sum to at most $\Delta$ by (4.4). The cubic relaxation estimate needs only the lower bound on the target budget, or a nonexpansive branch throughout the positive half-turn. The former bounds the next budget below by $h_j-\varepsilon_j$. On a turn with positive output, $|a_q|<1/16$ at some time in that half-turn and $a$ moves there by at most $\delta$, so the whole branch is restart. The next state of copy $a$ differs from the exact restart of $a_j$ by at most $\varepsilon_j$. On regular reference orbits the errors add by nonexpansiveness, keeping the compute copy within $\Delta+\delta<1/32$ during each positive half-turn. Any initial error is included in the $\Delta$ budget. Finite-time boundedness under integrable forcing follows as in Lemma 4.7 since each half-turn has one copy moving only by the forcing.

Suppose $|W_n|=m<\infty$ and $|p-n|\le1/16$. After $j$ productive complete turns the budget at every later boundary is at least $j-\Delta$, by the restart lower bound and total error estimate. At the $(m+2)$-nd productive turn, if reached, the exact restart therefore loads a countdown at least $m+2-\Delta$. At each of the at most $m$ subsequent EVENT instructions the exact pre-decrement count is at least $3-\Delta>2$. This honest reference orbit never returns to restart. The error of the restart itself plus all future turn errors is at most $\Delta$, so tracking precludes any later productive turn. This allows arbitrary real states and arbitrary earlier behavior in the transition zone.

Each turn pays at most $2\sqrt{3/2}<3$, with at most two partial turns. Subdivide into intervals of forcing mass at most $\delta$ to obtain, for $A=3(m+4)$,

$$
\int o\le A+(A/\delta)\int\|\varphi\|_\infty.
$$

If $W_n$ is infinite, start with $(\theta,u,v)=(0,0,-1)$ and both copies at the same zero-budget restart state. All EVENT counts before decrement are positive integers, so tracking applies forever for forcing of total mass at most $\delta$. Every reference restart pays exactly $2$. Hence the output integral is unbounded. This too works throughout $|p-n|\le1/16$.

## One polynomial family

Treat $p$ as another coordinate with zero derivative during [Korda's §5 algebraization](https://arxiv.org/html/2609.22058v2#S5). Form majorants for it by the coordinate rule $1+p^2$ in Lemma 5.1. Thus smoothing with the common polynomial scale $L$ there changes the field and output by at most $\sigma=2^{-10}/(1+\theta^2)$ each. The clock and $p$ equations are unchanged, so $\int\sigma<\delta$ on every time interval.

Use (5.2)–(5.4) to adjoin the radical variables $w_j$ with quartic defects $R_j=w_j^4-\mathcal D_j$. Each $\mathcal D_j\ge1$. The ratios $w_j^4/\mathcal D_j$ are first integrals, and on the zero-defect set this implements exactly the smoothed system. Off that set both errors relative to the unsmoothed monitor are at most $\sigma+W|R|$ for a single polynomial majorant $W$ in all coordinates, including $p$, by Lemma 5.3. Subtract $(1+\theta^2)W^2|R|^2$ from the implemented output. For finite enumeration, completing the square bounds its integral on every segment by

$$
A+C\pi 2^{-10}+\pi C^2/4,\qquad C=1+A/\delta.
$$

This bound is independent of initial state and of $p$ in the specified interval. For infinite enumeration take exact radical data. The smoothing errors have integrable mass below $\delta$, so the trajectory exists on every finite interval by the preceding half-turn argument and the triangular radical identities. Its output is unbounded in integral. Multiplying the rational field and output by the same positive common denominator preserves all finite-segment integrals by time change (Lemma 5.5).

We now have polynomials $(P_p,b_p)$ with rational coefficients jointly in state and parameter, with the frozen coordinate omitted from the state. Apply [Korda's projective lift (2.4)](https://arxiv.org/html/2609.22058v2#S2) in the state variables only, choosing a common odd exponent larger than $\deg P_p$ and $1+\deg b_p$. The resulting field $F_p(Y)$ is homogeneous of fixed odd degree $D$ in $Y$ and polynomial in $p$. By Lemma 2.2 and Proposition 2.4 the supremum of log radial amplification equals the output supremum. Thus in the finite case all solutions satisfy $|Y(t)|\le C_n|Y(0)|$ globally with one constant throughout the parameter interval. In the infinite case the origin is unstable. Clearing constant denominators by positive time rescaling gives the integer family at integer parameters.

## Upper bound and compact realization

For any homogeneous polynomial field of positive degree, stability at zero is equivalent by scaling to a uniform finite bound on trajectories starting on the unit sphere. A bound on all finite segments implies continuation. Violation of a proposed integer bound is computably enumerable. A strict excess persists under perturbing direction and time, so dovetail over normalized nonzero rational vectors and positive rational times. On each bounded ball, coefficients give explicit upper bounds on speed and Lipschitz constants. Euler approximations with the usual Lipschitz error estimate certify a strict excess on a finite segment staying inside that ball. Dovetail also over ball sizes and mesh refinements, requiring the error tubes to stay inside the ball. Every finite witnessing segment has slack in some larger ball and eventually passes. Existence of an integer bound is therefore $\Sigma^0_2$, proving the first classification.

For the second assertion take frozen coordinates $a,b,c$ and a block $X=(Y,s)$. Choose even $M>\deg_p F_p$ and put

$$
G=(b^M F_{a/b}(Y),0),\qquad
\dot X=|X|^2G-\langle X,G\rangle X,\qquad
\dot a=\dot b=\dot c=0 .
$$

Expand before evaluating at $b=0$. This is homogeneous in all coordinates, with integer coefficients after a common positive scaling, and preserves $|X|^2$. In particular the flow is complete. For $s>0,b>0$ the chart $y=Y/s$ obeys $\dot y=|X|^2 b^M s^{D-1} F_{a/b}(y)$ up to the constant scaling. All finite chart segments correspond by positive time change since $s=|X|/\sqrt{1+|y|^2}$.

Take $Y=0$ and

$$
(a,b,c,s)=\frac{(2n,2,n^2+1,2)}{n^2+3}.
$$

These are rational unit equilibria. Nearby, the frozen variables and $|X|$ stay close to their equilibrium values and $|a/b-n|<1/16$. If $W_n$ is finite, the uniform chart bound keeps small $y$ small and hence keeps $X$ close to its equilibrium. If $W_n$ is infinite, fix the frozen coordinates and $|X|$ exactly. Arbitrarily small chart data reach some fixed positive chart radius in finite time, giving instability even on the unit sphere. This proves the second assertion.

### Discrete check

The following auxiliary statement expresses boundedness of attainable restart depths in terms of the observed event counts. Its Lean proof was checked separately. The analytic and computability arguments above are written mathematics.

~~~lean
import Init

def ReachDepth (events : Nat → Nat) (k : Nat) : Prop :=
  ∀ j : Nat, j < k → ∃ t : Nat, j < events t

theorem restart_depth_bounded (events : Nat → Nat) :
    (∃ B, ∀ k, ReachDepth events k → k ≤ B) ↔
    (∃ B, ∀ t, events t ≤ B) := by
  constructor
  · rintro ⟨B, h⟩
    exact ⟨B, fun t => h (events t) (fun j hj => ⟨t, hj⟩)⟩
  · rintro ⟨B, h⟩
    refine ⟨B, ?_⟩
    intro k hk
    apply Nat.le_of_not_lt
    intro hb
    obtain ⟨t, ht⟩ := hk B hb
    exact Nat.not_lt_of_ge (h t) ht
~~~
