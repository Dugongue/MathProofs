# A single compact set and the exact probability spectrum

The Newtonian input is the uniform volume estimate of [OpenAI, *Universal computation and algorithmic randomness in Newtonian gravity*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf), abbreviated IV, Lemma 16.3. Mere existence of orbits with specified exponents would be insufficient.

In the plane or in space take equal positive masses of total mass one, gravitational constant one, and independent standard Gaussian initial positions and velocities. Write $D(t)$ for diameter and $T$ for forward lifetime. Ignore null collision exceptions.

| Bodies | Domain | Lower power $u$ |
|---|---|---|
| $N\ge5$ | $T=\infty$ | $\liminf_{t\to\infty}\log D(t)/\log t$ |
| $N\ge6$ | $T<\infty$ | $\liminf_{t\uparrow T}\log D(t)/\log(1/(T-t))$ |

## Extracting an atomless probability

**Theorem.** For either experiment there is a compact set $K$ of powers of Hausdorff dimension zero. The event $G$ of belonging to the stated domain with $u\in K$ has positive probability. The conditional law of $u$ on $G$ has no atoms. One continuous nondecreasing function $F$ of the power gives a uniform number on $[0,1]$ under this conditional law. The compact set, its probability and the function are computable in a fixed finite Turing jump. None depends on any subsequent well-order or test.

For explosions take $[l,r]=[4,5]$. For complete motion fix a dyadic interval strictly below $9/8$ inside the local interval for $v_*=9/8$ in IV, Lemma 16.3 and Section 17.4. This finite choice need not be uniform in the experiment. Use the increasing embedding of binary tapes

$$
g(y)=l+(r-l)\sum_{i\ge1}y_i2^{-i^3}.
$$

The $2^n$ cylinders of length $n$ have diameters at most $2(r-l)2^{-(n+1)^3}$, giving dimension zero. The inverse on the image is computable by the positive gaps. Write $\nu$ for the subprobability on tapes obtained by requiring the domain and $u=g(y)$. IV, Lemma 16.3 applied to $g$ gives $\nu(A)\ge c\,\ell(A)$ for every Borel $A$ with **one** $c>0$, where $\ell$ is fair coin measure. Indeed use the nondyadic inputs with expansions in $A$. The prescribed upper power only restricts the launches used for the lower bound.

Cylinder masses are uniformly computable in some finite jump. Cylinder images are effectively closed, their pullbacks including the domain have uniformly bounded finite ranks modulo null sets by IV, Section 17.1 and Lemma 17.2, and IV, Lemma 9.1 computes their measures with finite jumps.

For $m\ge1$ consider

$$
H_m=\{y\mid \forall n,\ \nu([y\upharpoonright n])\ge2^{-m}\}.
$$

These are the atoms of mass at least $2^{-m}$ by continuity from above. Exclude each cylinder of length $2m+3$ meeting $H_m$, for every $m$. The removed fair mass is at most $\sum_{m\ge1}2^m2^{-2m-3}=1/8$. One additional jump decides the mass comparisons and another decides whether the binary tree above a prefix has nodes at every depth, equivalently an infinite path by finite branching.

Let $C$ be the remaining closed set and $K=g(C)$. Then $\nu(C)\ge7c/8$. Its restricted cylinder masses are decreasing limits from clopen truncations, computable with one further jump. A further jump decides which cylinders meet $C$. For the conditional law $\rho$ of $u$ on $G$ put $F(t)=\rho((-\infty,t])$. This function is continuous by absence of atoms. For $0<v<1$ the last point of $[l,r]$ with $F(t)\le v$ has value $v$, proving uniformity. To approximate $F$ uniformly, find a depth where each normalized cylinder mass is strictly below the tolerance. Such depths exist by finite branching and absence of atoms. Interpolate cumulative sums across cylinder intervals and keep the function constant on the gaps.


See [the probability spectrum](Spectrum.md) for the classification of tests on this space.
