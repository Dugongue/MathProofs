# Multiplication from collision-free affine launches

This chapter is independent of any long encounter construction. It concerns controlled experiments. A terminal condition can require several trials to pass, all using the same chosen knob values. Quantifying knobs changes the problem being asked.

## A distance test

Take three equal masses $4/5$ at $X,-X,0$ with velocities $V,-V,0$. Symmetry and uniqueness keep the middle body fixed. The outer vector satisfies
$$
 X''=-X/|X|^3
$$
since the force coefficients add to $(4/5)(1+1/4)=1$. Use integer parameters $a,y,z$, with $y\ge0$, and a fixed integer $M\ge4$. Put
$$
 X(0)=(1,a),\qquad V(0)=(-M(y+1),1-M(z+a)).
$$
All initial coordinates are affine. Write $s=|V(0)|$. The readout is whether at some time in $[0,1]$ the outer-to-center distance is below $2/s$. It can be written using squared rational data and a squared distance.

**Theorem.** Every trial is collision-free for all time. For $ay=z$ the minimum of $s|X(t)|$ on the window is at most one. For $ay\ne z$ it is greater than or equal to $\sqrt{(M-1)^2-2}$.

**Proof.** The conserved planar angular momentum is
$$
 L=X(0)\times V(0)=1+M(ay-z).
$$
It is never zero. Energy $E=s^2/2-1/r_0$ with $r_0=|X(0)|\ge1$ gives $L^2\le 2Er^2+2r$ at radius $r$. This bounds radius away from zero and speed from above, giving global continuation.

On failure $|L|\ge M-1$. For $r\le1$ the bound $L^2\le s^2r^2+2r$ gives the claim. For $r>1$ use $s\ge M$. On success $V(0)=-B X(0)+(0,1)$ with $B=M(y+1)\ge4$. Write $g=r^2$. Then $g'(0)<0$ and $g''=4E+2/r\ge2s^2-4$. Since $Br_0\le s+1$,
$$
 |g'(0)|\le2r_0s\le s(s+1)/2<2s^2-4 .
$$
The unique minimum occurs before time one. There velocity is tangential, so $1=L^2=s^2r^2+2r-2r^2/r_0\ge s^2r^2$. This proves the separation.

Thus $M$ improves the multiplicative margin without changing the time window or masses. For fixed $M$ even the test threshold can be implemented by directly comparing $s^2r^2$ to four. It is a closest-approach question, distinct from fixed-time endpoint prediction.

## Interaction and tensor geometry

The alternating two-site tensor $\varepsilon(u,v)=u_1v_2-u_2v_1$ pairs the position and velocity ports. Its pullback through the displayed affine maps, with the constant offset removed and divided by $M$, is $ay-z$. The mixed second difference in the two independently placed input knobs is one. This gives a sharp comparison for a whole class of trials.

Allow $a,y,z$ to be integral affine forms on natural knobs with $y$ nonnegative on the domain. Each trial tests one integer quadratic residual. Its quadratic coefficient tensor is the symmetric part of the outer product of the two linear coefficient vectors. If this tensor vanishes in every trial, all tests reduce to affine equalities. Arbitrary Boolean combinations and alternating natural quantifiers are decidable by Presburger arithmetic. Conversely, allowing arbitrary placements of the single displayed multiplication pattern together with affine equality realizes all polynomial equations over the naturals with existential auxiliary knobs. There is no assertion that every individual nonzero tensor is universal. Independent wiring, constants and reuse of outputs matter.

For clarity, to compile addition $x+y=z$ use the test with first input $x+y$, second input one and output $z$. To compile multiplication use the inputs directly. Split signed coefficients into two nonnegative polynomial sides, use a straight-line circuit with one fresh variable per gate and compare outputs. Given primary variables the gate variables are uniquely determined. The integer bilinear rows used in Manin-style arithmetic can also be handled by writing each integer as a difference of naturals and expanding the two sides. This is a direct arithmetic realization by freely placed trials.

## Exact classifications

* With binary knobs and a conjunction of tests, existential choices give NP-completeness. For a three-literal clause impose that its sum of true literals is $1+b+2c$ for fresh bits $b,c$ using affine equality. A sum of zero is impossible and all sums one through three are possible.
* For any fixed alternating prefix of $j$ blocks over bits, allow either a conjunction of passing tests or its negation. Last existential uses clause certificates as above. Last universal forbids a certificate for rejection. Standard circuit-to-clause gate witnesses enter that same last block. The classifications are $\Sigma_j^P$ and $\Pi_j^P$ by starting polarity. Unbounded finite alternation gives PSPACE-completeness. These upper bounds use exact arithmetic on the launch data via the theorem.
* Over natural knobs the same syntax gives $\Sigma_j^0$ or $\Pi_j^0$ completeness under computable many-one reductions. With a recursive terminal predicate, take the [Davis–Putnam–Robinson–Matiyasevich representation](https://doi.org/10.4249/scholarpedia.7095) of acceptance for a final existential block or rejection for a final universal block. Put the polynomial witnesses and all gate variables in that block, negating the entire rejection certificate in the latter case. Conversely each assignment has a decidable test. Arbitrary finite prefixes are many-one equivalent to true arithmetic by the same translation and direct expression of each trial equation.
* In both domains the two permissions of [the classification](Classification.md) operate directly on the control schedule. With no choices, evaluate the finite trial list. With only A, existential choices suffice. With only B, a universal challenge followed by an existential response suffices. Both allow unrestricted alternation. Over the naturals these give decidable evaluation, computably enumerable completeness, $\Pi_2^0$ completeness and true arithmetic respectively.

The Boolean classification already works with affine equality trials. The extra mixed term changes the unbounded integer case. The source of undecidability is quantified control over unbounded parameters, even though a single trial reduces to one integer comparison.
