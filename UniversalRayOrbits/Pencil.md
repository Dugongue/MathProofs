# Uniform approximation without rescaling

Use the notation and the two lemmas of [Moving the Fourier multipliers](Deformation.md). Write $a_m=\alpha_m/b_1$ and $\mathcal O(x)(g)=g(x)$. We fix the coefficients once for the embedded field. They never depend on a target or on the moduli.

* For a real embedding put $x=2a_{m_1}-a_{m_2}$.
* For a nonreal embedding choose any $\lambda\in K\setminus\mathbf R$ and put
$$
 x=\frac{a_{m_1}+\lambda a_{m_2}-(1/16+\lambda/4)a_{m_3}}
 {15/16+3\lambda/4}.
$$

The levels are nested as in Lemma 1 there. Denote the last field by $L$.

## Theorem 1. Uniform closure

Even if $x$ is required to be a normal generator of $L/K$, the uniform closure of these orbit functions on $G$ is exactly the set of continuous functions $f$ of mean one subject to the following single additional condition for a real embedding,

$$
f(cg)=\overline{f(g)}
$$

where $c$ is complex conjugation. The starting level can be prescribed as a divisor. Each approximation can be carried out above all previous levels, giving a cofinal divisibility chain. For $1\le p<\infty$ the $L^p$ closure has the identical description among $L^p$ functions with symmetry interpreted almost everywhere.

**Proof.** Necessity follows from normalized trace and from conjugation. Sufficiency reduces to functions on finite quotients $H=G_m$ by averaging over the kernels of $G\to G_{(j!)}$. These averages converge uniformly for continuous functions and in $L^p$ for finite $p$ by continuous approximation and contractivity. A finite target can be inflated to any larger level. In the real case take a level where $c$ is nontrivial, possible since the abelian closure contains the roots of unity.

For a target on $H$ put $B_\chi=C_\chi(m)/b_1$ and $w_\chi=\widehat f(\chi)/B_\chi$, where the hat uses the normalized Fourier transform. We have $w_1=1$. For a real embedding both $f$ and $A_m$ have the conjugation symmetry, so their Fourier coefficients at inverse characters satisfy $\widehat f(\chi^{-1})=\chi(c)\overline{\widehat f(\chi)}$ and the analogous identity for $B$. Thus $w$ has conjugate symmetry.

Write $P_i=\prod_{j\le i}D_j$ for the cumulative multipliers in the deformation lemma. In the real case prescribe for $\chi\ne1$

$$
P_1(\chi)=M,\qquad P_2(\chi)=2M-w_\chi
$$

with $M$ large and real. Set every trivial entry to one. Then $P_1$ is feasible and $P_2/P_1$ tends to the feasible interior point two off the identity. The combination $2P_1-P_2$ is precisely $w$.

In the nonreal case put $d=15/16+3\lambda/4$. For $\chi\ne1$ write

$$
d w_\chi=u_\chi+\lambda v_\chi
$$

with both arrays $u,v$ conjugate symmetric. This is always possible. Solve this equation together with $\bar d\,\overline{w_{\chi^{-1}}}=u_\chi+\bar\lambda v_\chi$. The determinant is nonzero, uniqueness imposes the required symmetry, and self-inverse characters give real solutions. Prescribe off the identity

$$
P_1=M/16+u,\qquad P_2=M/4+v,\qquad P_3=M.
$$

Again every trivial entry is one. For $M$ large the first array is feasible, since it is a large constant increment times an array approaching one. Explicitly divide off the constant $M/32$ off the trivial character and apply Lemma 2 near two, then add the logarithmic parameters. Both subsequent ratios approach four. The fixed combination of the three cumulative multipliers is $w$ exactly. Lemma 1 proves uniform approximation in either case.

**Ensuring normality at the actual top level.** Fix one such approximation, leaving room in the error tolerance. Write $x=y+\gamma a_n$, where $n$ is the last modulus, $y$ belongs to the penultimate field, and $\gamma\in K^\times$ is fixed. A top character not descending to the penultimate field has a nonzero coefficient automatically. The trivial coefficient is one. Among the remaining finitely many nontrivial characters, repair any zero coefficient by appending one sufficiently large prime to $n$ whose class has nontrivial evaluation under that character. Indeed the coefficient contributed by $y$ stays fixed, while the nonzero contribution from the final mark is multiplied by a factor different from one. The entire change tends uniformly to zero with the norm of the prime by the tail estimate in Lemma 1. Avoid losing any previously nonzero old coefficient and spend less than a geometrically shrinking part of the available error. Newly introduced characters again see only the last mark. Finitely many steps therefore suffice. The Fourier criterion proves normality.

At successive stages include the preceding top level and $(j!)$ among the initial divisors. This proves all assertions. $\square$
