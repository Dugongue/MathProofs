# Multiplication in a scalene three-body scattering experiment

Use the plane as the complex line, so multiplication by a fixed complex number is a real linear map. Fix $p_1=0,p_2=1,p_3=2i$. Take **any** positive masses of total $m\le1/1000$, for instance distinct masses in the ratio $1:2:3$. Launch at positions $p_i X$ and velocities $p_i V$, where $X,V$ are planar vectors. Let $D(t)$ be the separation of the first two bodies on $[0,1]$. The instrument uses just the product
$$
 Z=\min_{[0,1]}D(t)\ \max_{[0,1]}D(t).
$$
No speed measurement or adaptively chosen threshold is required.

**Theorem.** For natural parameters $a,y,z$ set
$$
 X=(1,a),\qquad V=(-12(y+1),1-12(z+a)).
$$
Every such launch is collision-free through time one. If $ay=z$, then $Z<1.2$. Otherwise $Z>5$. Thus a fixed threshold of two tests multiplication using only affine launch coordinates and a single separation curve. This construction uses neither a central configuration nor equal masses.

### Perturbation estimate

Write $s=|V|$, $L=X\times V$ and $R(t)=|X+tV|$. For arbitrary $X,V$ with $s,|L|\ge1$, free pair distances are at least $R$, with equality for the observed pair. Completing the square gives
$$
 R(t)^2=s^2(t-t_*)^2+L^2/s^2,\qquad t_*=-X\cdot V/s^2.
$$
Consequently $sR(t)\ge|L|$, $\int_0^1 R^{-2}\le\pi/|L|$ by integration on the whole line, and $\int_0^1R^{-1}\le\sqrt{\pi/|L|}$ by Cauchy–Schwarz.

While the actual pair distances are at least $R/2$, acceleration is bounded by $4m/R^2$. Integrate twice and use $s|t-u|\le R(t)+R(u)$. Displacement from the free line divided by $R(t)$ is bounded by
$$
 4m\left(\frac{\pi}{s|L|}+
 \frac{\sqrt{\pi}}{sR(t)\sqrt{|L|}}\right)<20m .
$$
Pair displacement is at most $40m R(t)$. This closes the bootstrap by continuity and gives existence over the full interval since the free minimum is positive for each launch. In particular $0.96R\le D\le1.04R$ everywhere. The estimate is uniform even as the impact parameter tends to zero.

### Arithmetic gap

The alternating tensor on the position and velocity ports gives
$$
 L=1+12(ay-z).
$$
If the equation is false, $|L|\ge11$. Since $\max R\ge s/2$ by the endpoint triangle inequality, $Z\ge0.96^2 |L|/2>5$. On equality, $V=-12(y+1)X+(0,1)$, so $s\ge11|X|$ and $0<t_*<1$. Then $\min R=1/s$ and $\max R\le s+|X|$. This gives $Z\le1.04^2(1+1/11)<1.2$.

### Quantified control and the arithmetic boundary

A system of trials may share parameters. A terminal predicate requires all trials to pass or negates the whole conjunction. Each trial implements one product equation. Addition $b+c=d$ is obtained using $a=b+c,y=1,z=d$. Hence nonnegative polynomial circuits compile with one fresh natural variable per gate. Equalize two nonnegative sides for signed coefficients. Signed integer bilinear systems of the type studied in Manin-style decidability questions can also be compiled by replacing each integer by a difference of naturals.

For $j$ alternating natural blocks the decision languages are $\Sigma^0_j$-complete or $\Pi^0_j$-complete by starting polarity. Indeed the terminal test is decidable, and the [Davis–Putnam–Robinson–Matiyasevich theorem](https://doi.org/10.4249/scholarpedia.7095) supplies existential polynomial certificates for a recursive predicate or its complement. Put the witnesses and gate variables into the last block. For a universal last block forbid a complete rejection certificate. Arbitrary finite prefixes are equivalent under computable many-one maps to true arithmetic by the same two translations.

For an affine port library with $a,y,z$ nonnegative integer affine expressions, the homogeneous quadratic tensor of $ay-z$ is the symmetrized product of the two linear parts. If it vanishes in every permitted trial, all of these tests are affine and every finite alternating sentence is decidable by Presburger arithmetic. Independent placement of the displayed product plus affine equalities suffices for full arithmetic. An arbitrary nonzero quadratic tensor with restricted wiring need not supply those operations. The result concerns families of trials with quantified controls. No single trajectory here is undecidable to classify.
