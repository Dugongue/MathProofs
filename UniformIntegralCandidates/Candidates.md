# One algebraic set for all depths and good primes on punctured lines

## 1. A uniform bound and a density statement

Let $F_1,\ldots,F_r\in\mathbf Z[T]$ be monic of positive degrees $d_1,\ldots,d_r$, with squarefree product over $\mathbf Q$. Let $\mathcal X$ be the complement of their zero divisor in $\mathbf P^1_{\mathbf Z}$, with base point $b=\infty$. The factors need not be irreducible. Conversely, for a punctured projective line with a chosen integral section as base point, an integral change of coordinates takes the section to infinity. Each horizontal component of the boundary is then given by a monic polynomial since it misses that section.

We use $L_{n,p}$ in [ProofAtlas 187](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json), with the actual integral local images at finite primes away from $p$ and crystallinity at $p$. The [counterexamples for colliding punctures](../IntegralKummerImages/Counterexample.md) show that unrestricted equality with the integral points fails. We give positive results for the same model convention.

**Theorem 1.** Suppose $r\ge3$. Put
$$
M=\frac{d_1d_2d_3}{\gcd(d_1,d_2,d_3)} .
$$
There exists a nonzero integral binary form of degree at most $2M$ whose zero set $Z$ contains $L_{n,p}$ for every $n\ge1$ and every good odd prime $p$. Here containment means containment in $Z(\mathbf Q_p)$ for the same form at all primes. Every real zero in the set of candidates specified in Section 2 has multiplicity at least two. In particular $Z$ has at most $2M-1$ distinct geometric points, and there are at most $M$ rational points in the union of these loci. One can use any three factors.

**Theorem 2.** Fix the degrees and suppose $r\ge3$. Among the ordered tuples of such polynomials with all coefficients bounded in absolute value by $B\ge2$, all but
$$
 O_{d_1,\ldots,d_r}\big(B^{d_1+\cdots+d_r-r+2}\big)
$$
satisfy
$$
L_{n,p}=\mathcal X(\mathbf Z)=\{\infty\}
$$
simultaneously for every $n\ge1$ and every good odd prime $p$. Thus the exceptional proportion is $O(B^{2-r})$.

We also give an exact result for two rational punctures and a further totally real orbit in Section 5.

The method is related to the use of power maps and conjugation in [Beukers and Smyth, *Cyclotomic points on curves*](https://webhomes.maths.ed.ac.uk/~chris/preprints/beukers_smyth.pdf). Here the three groups of punctures prevent invariance under inversion. We can therefore use complex conjugation alone. A graded dimension argument controls the degree on the parameter line, including at singular points of its image.

## 2. The simultaneous unit condition

For an integral unit $u$ on $\mathcal X$ with $u(b)=1$, every $x\in L_{n,p}$ satisfies
$$
u(x)\in\mu_{p-1}.
\tag{1}
$$
We recall the [depth-one argument](../IntegralKummerImages/Counterexample.md). The pointed map to $\mathbf G_m$ projects each unipotent path class to a Kummer class in $\mathbf Q_p(1)$. Concretely on the covers $z^{p^a}=u$, follow the root $1$ along a path to a root $z_x$. The action on the path gives the ratios $\sigma(z_x)/z_x$. This uses the elementary identity of [the GLn project](https://math.mit.edu/~drew/gln/), revision `2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474`, `AnabelianGeometry/AbsoluteGrothendieckConjecture/MarkedLineExtensions/LineClasses/ResidueKummerCocycle.lean`, lines 30–60, lemmas `lc_unit_root` and `lc_tau_fld`. Two lifts acting identically on the constants multiply the root by factors whose quotient is the factor on the ratio of the two endpoint roots. This follows by dividing their two root equations. Passing to the inverse limit and tensoring with $\mathbf Q_p$ yields the usual Kummer map, which factors through depth one.

For a finite set of primes $S$ containing $p$ and all bad primes, global classes in $H^1(G_{\mathbf Q,S},\mathbf Q_p(1))$ are specified by their valuations at the primes of $S$, by the Kummer sequence on $\mathbf Z[1/S]$ and triviality of the class group. All valuations are zero since the local classes come from integral points, using $x$ itself at $p$. Thus the global class vanishes. The kernel on $\mathbf Z_p^\times$ of the local rationalized Kummer map is the torsion subgroup by the structure of the units. This proves (1).

Write $f_i(X,Y)=Y^{d_i}F_i(X/Y)$. For any $a=(a_i)\in\mathbf Z^r$ with $\sum_i d_i a_i=0$, the product $\prod_i f_i^{a_i}$ is an integral unit on the open model and equals one at infinity. We call a geometric point off the boundary a **candidate** if all these products are roots of unity at the point. In particular $b$ is a candidate. By (1) all the points in question satisfy the condition over $\overline{\mathbf Q}_p$. They are algebraic over $\mathbf Q$ since, for instance, the nonconstant rational function $f_1^{d_2}/f_2^{d_1}$ has a root of unity as its value. Thus the condition may be studied over $\mathbf C$, and every conjugate of a candidate is again a candidate.

## 3. A reciprocal equation

Use just the first three factors. Write $g=\gcd(d_1,d_2,d_3)$ and $e_i=d_i/g$. Give the variables $Z_i$ weights $e_i$. There is a primitive irreducible weighted homogeneous relation
$$
P(f_1,f_2,f_3)=0,\qquad P\in\mathbf Z[Z_1,Z_2,Z_3]
$$
generating the relation ideal over $\mathbf Q$. Indeed the map from the three-variable ring to $\mathbf Q[X,Y]$ respects weighted degree up to the factor $g$. Its image has transcendence degree two. A homogeneous relation on $f_1,f_2$ alone would give a constant polynomial relation on the nonconstant ratio $f_1^{e_2}/f_2^{e_1}$ after dividing out a monomial and taking the two exponents in lowest terms. Hence the kernel is a homogeneous height-one prime, thus principal.

Let $E$ be the weighted degree of $P$. In weight $n$ the image has dimension at most $gn+1$. Comparing the Hilbert series for $0<z<1$ gives
$$
 \frac{1-z^E}{(1-z^{e_1})(1-z^{e_2})(1-z^{e_3})}
 \le \sum_{n\ge0}(gn+1)z^n .
$$
Indeed the relations are just the multiples of $P$, accounting for the numerator on the left. Multiply by $(1-z)^2$ and let $z$ tend to one. This gives
$$
E\le g e_1e_2e_3,\qquad gE\le M.
\tag{2}
$$

We need the fact that $P$ contains the pure power $Z_i^{E/e_i}$ for each $i$, so in particular the indicated exponents are integers. The map from the affine plane with coordinates $X,Y$ onto the relation surface is finite and surjective over $\mathbf C$. To see this, scalar extension preserves the relation ideal by linear algebra. Since $f_1,f_2$ have no common projective zero, their ideal contains every form of sufficiently high degree by the Nullstellensatz. Reducing degree shows that the finitely many monomials below that cutoff generate $\mathbf C[X,Y]$ as a module over $\mathbf C[f_1,f_2]$. This proves finiteness also over $\mathbf C[f_1,f_2,f_3]$, and lying over gives surjectivity. No point on a coordinate axis except the origin is attained, as two of the $f_i$ cannot vanish together away from the origin. Evaluating $P$ on each axis proves the assertion.

Define
$$
P^\vee(Z)=\left(\prod_i Z_i^{E/e_i}\right)
 P(Z_1^{-1},Z_2^{-1},Z_3^{-1}),\qquad
 W(X,Y)=P^\vee(f_1,f_2,f_3).
$$
The polynomial $P^\vee$ is irreducible over $\mathbf Q$. Indeed inversion preserves irreducibility in the Laurent ring and the pure powers in $P$ ensure that no variable divides $P^\vee$. Its weight is $2E$, so $P$ does not divide it. Therefore $W$ is nonzero of degree $2gE\le2M$.

At a candidate write $z_i=f_i(X,Y)$ for one complex lift of the projective point. Since $z_i^{e_j}/z_j^{e_i}$ has absolute value one, $|z_i|^2=c^{e_i}$ for a single $c>0$. Thus
$$
P(z_1^{-1},z_2^{-1},z_3^{-1})
=c^{-E}\overline{P(z_1,z_2,z_3)}=0 .
$$
This proves that $W$ vanishes at every candidate, including those obtained from any $p$.

At a real candidate choose a real local lift and differentiate in a local parameter. Put $P_i=\partial P/\partial Z_i$. At the point we have
$$
\frac{d}{dt} P(z_1^{-1},z_2^{-1},z_3^{-1})
= -\sum_i c^{-E+e_i}P_i(z)c^{-e_i}z_i'
= -c^{-E}\frac{d}{dt}P(z)=0 .
$$
We used $z_i^{-1}=c^{-e_i}z_i$ at the point and homogeneity of the derivatives. The prefactor in $P^\vee$ is a unit there. This proves the multiplicity assertion. Since infinity is a real candidate, Theorem 1 follows.

## 4. Simultaneous equality for most coefficients

All candidates have degree at most $2M$ over $\mathbf Q$ by Theorem 1. Every root of unity appearing in their unit tests belongs to a field of that bounded degree. Thus all such roots belong to a fixed finite set depending only on the degrees. Indeed a primitive root of order $h$ has degree $\varphi(h)$ and $\varphi(h)^2\ge h/2$ by the prime-power formula.

Fix the first two monic polynomials, still assumed coprime. A finite candidate $x$ must satisfy
$$
 F_1(x)^{d_2}=\zeta F_2(x)^{d_1}
$$
for one of those roots $\zeta$. Each equation is nontrivial, leaving boundedly many possible $x$.

For every $i\ge3$ fix all coefficients except the constant. Then
$$
 F_i(x)^{d_1}=\zeta_i F_1(x)^{d_i}
$$
leaves boundedly many choices for that constant. Crucially the same $x$ occurs for every $i$. Thus the number of tuples admitting any finite candidate is bounded as in Theorem 2. The full family has size comparable to $B^{\sum_i d_i}$ since failure of squarefreeness is the vanishing of a fixed nonzero discriminant polynomial, which costs one power of $B$ by induction on the number of variables. This proves Theorem 2 since integral points always belong to the loci.

## 5. A real orbit and two rational punctures

**Theorem 3.** Suppose the punctures include two integers $a,a+h$ with $h=1$ or $2$ and an additional Galois orbit of totally real points. Then for every good odd prime $p$ and all $n\ge1$,
$$
L_{n,p}=\mathcal X(\mathbf Z).
$$
Besides infinity only $a+h/2$ can occur, and it occurs exactly when it is integral on the open model.

Refine the factorization by using the two linear factors and the indicated orbit separately, which is possible over $\mathbf Z$ by monicity. For a finite candidate write
$$
\zeta=\frac{x-a}{x-a-h}.
$$
It is a root of unity different from one. For any further monic factor $A$ of degree $d$, with roots $\lambda$, (1) gives the torsion condition on
$$
\frac{A(x)}{(x-a-h)^d}
=\prod_{\lambda}\left(1+(\zeta-1)\left(1-\frac{\lambda-a}{h}\right)\right).
\tag{3}
$$
In particular we may use the totally real orbit. Put $\zeta=\exp(i\theta)$ and $s=\sin^2(\theta/2)>0$. The squared absolute value in (3) becomes
$$
1=\prod_\lambda (1-s+s u_\lambda^2),
\qquad u_\lambda=1-2(\lambda-a)/h.
$$

If one $u_\lambda$ vanishes this orbit consists of the midpoint alone, and the equality is impossible. Otherwise the $u_\lambda$ are nonzero algebraic integers, using $h=1,2$. None equals $\pm1$ since the orbit avoids the two specified punctures. If $s<1$, strict weighted arithmetic–geometric mean now gives
$$
 1>\prod_\lambda |u_\lambda|^{2s}\ge1
$$
by integrality of the norm. Thus $\zeta=-1$ and $x=a+h/2$.

Write this midpoint as a primitive pair $[m:n]$ with $n>0$. The condition $h=1,2$ gives $|m-an|=|m-(a+h)n|=1$. Equation (3) for every remaining factor forces its homogenization at $[m:n]$ to have absolute value one. These integral values show that the section misses the boundary at every finite prime. Thus every finite candidate is integral, proving Theorem 3.

In particular, taking an additional rational puncture gives only infinity in this situation. In fact three distinct rational punctures alone, regardless of their differences, already force this. At a finite candidate the complex distances to all three must be equal by the ratio tests, which is impossible for three collinear distinct points.

