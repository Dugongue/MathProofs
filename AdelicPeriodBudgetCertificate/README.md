# Adelic Period Budget for Marked Line Retractions

## Result and status

This package gives a single certificate theorem for three kinds of data that are
usually recorded separately: marked Manin sphere retractions, Ganz line
parameters, and Lens labelled joint Frobenius observations.  The conclusion is
that exact finite recovery and period-preserving compression have different
requirements.  Full-rank Manin marks and the effective height input make the
retraction set finite; the universal line scheme transfers those retractions to
actual lines; labelled joint Frobenius tests recover the finite Galois set only
at the subgroup-generator threshold; and a nontrivial period orbit cannot be
replaced by an algebraic scalar.  Consequently a pairwise wire certificate for
the synchronized line, prime, and period index has asymptotic weighted cost at
least

\[
             \frac32\log_2 d
\]

per copy when the common index has \(d\ge3\) values.  The lower bound remains
valid with a vanishing Euclidean error and a much larger dyadic congruence
error, provided the denominator bits are negligible compared with the
congruence bits.

The proof is informal and written.  The finite Manin enumeration uses OpenAI,
*The abc conjecture*, Theorem A.  Effective finiteness of integral line
parameters uses OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem
A.  Effective labelled-prime supply uses OpenAI, *The extended Riemann
hypothesis for Dedekind zeta functions*, Theorem 1.1 and Corollary A.1.  The
period assertion uses OpenAI, *Monodromy and algebraic relations among
periods*, Theorem 7.3, and the local-to-global audit uses OpenAI, *Adelic
comparison for tensors and Hodge filtrations*, Theorem A.1.  The compression
bound uses OpenAI, *Arithmetic tensor geometry*, Theorem 1.1 and Corollary
1.2.  The exceptional-locus audit uses OpenAI, *Effective Zilber–Pink for
mixed Shimura varieties*, Theorems 1.1 and 1.2.  These December 12 inputs are
treated as conditional mathematical inputs; no formal verification is claimed.

## The data

Let \(d_0\ge2\) be even.  Take a wedge

\[
 W=S^{d_0}_0\vee S^{d_0}_1\vee\cdots\vee S^{d_0}_n
\]

and attach finitely many \(2d_0\)-cells by the common torsion-clearing
multiplier used in the marked-retraction construction.  Write

\[
 Q_j(x)=0\quad(1\le j\le r)
\]

for the resulting integral quadratic extension equations.  A marking pencil is
given by \(A\in M_{m,n}(\mathbb Z)\), \(c,h\in\mathbb Z^m\), with every
\(h_a\ne0\).  Its admissible degree set is

\[
 \mathcal M=\{x\in\mathbb Z^n:Q_j(x)=0,\ (Ax+c)_a\text{ and }(Ax+c)_a-h_a
 \text{ are 3-full for every }a\}.
\]

Assume \(\operatorname{rank}A=n\).  The topological part says that the
relative homotopy classes of marked retractions are in bijection with
\(\mathcal M\), with a fixed finite multiplicity for every degree vector.

Next let \(K/\mathbb Q\) be finite Galois with group \(G\), and let \(R\) be a
finite \(G\)-set of distinct geometric roots of a separable polynomial.  A
labelled prime means a rational good prime together with a chosen prime of
\(K\) above it.  If its Frobenius is \(g\in G\), a tuple of labelled primes
with Frobenius elements \(g_1,\ldots,g_s\) records

\[
 J_R(g_1,\ldots,g_s)=|R^{\langle g_1,\ldots,g_s\rangle}|.
\]

This is a synchronized count: the same root must pass every test.

Finally choose a squarefree homogeneous form \(F(X,Y)\in K[X,Y]) of degree
\(r\ge3\), put \(D=V(F)\subset\mathbf P^1_K\), and set
\(U=\mathbf P^1_K\setminus D\).  Ganz's line-scheme theorem supplies a smooth
hypersurface whose complete scheme of lines is \(\mathbf P^1_K\).  Thus a
parameter in \(U(K)\) is an actual marked line, not merely a formal root.
For each retained pair \((x,\rho)\in\mathcal M\times R\), suppose a
compatibly presented period system is attached to the corresponding line and
write \(c_{x,\rho}\) for its Betti-to-de Rham comparison matrix.  The identity
component \(G_{x,\rho}\) of the dyadic Galois closure is assumed to descend to
the rational Betti marking.

Put \(I=\mathcal M\times R\), discard empty cases, and write \(d=|I|\).  The
three-way synchronization tensor is

\[
        Y_I=\sum_{i\in I} e_i^{(L)}\otimes e_i^{(P)}\otimes e_i^{(\Pi)},
\]

with the line, prime, and period factors placed at the vertices of a unit
equilateral triangle.  It records one common decorated index at all three
vertices.  The tensor is only a certificate format; it does not assert that
the period matrices are equal or that a period is algebraic.

## The certificate theorem

Assume the stated December 12 inputs.  Then the following assertions hold.

1. **Finite Manin side.** The set \(\mathcal M\) is contained in an explicit
   finite box depending only on the marking data.  It is effectively enumerable
   by testing the quadratic equations and the 3-full conditions.  Consequently
   the marked relative retraction classes are effectively enumerable.

2. **Line side.** Under the effective truncated Vojta inequality, the
   \(S\)-integral points of \(U(K)\) are finite and effectively enumerable.
   The line-scheme realization therefore turns the finite selected Manin and
   Lens labels into an effectively enumerable family of actual marked lines.

3. **Exact Lens threshold.** Let
   \[
       d_*(G)=\max_{H\le G}d(H),
   \]
   where \(d(H)\) is the least number of generators of \(H\).  Joint labelled
   observations of length at most \(d_*(G)\), including the empty observation,
   determine the finite \(G\)-set \(R\) up to equivariant isomorphism.  For
   \(V=(\mathbb Z/2\mathbb Z)^q\), observations of length at most \(k<q\)
   have a sharp worst-case blind spot: two nonisomorphic \(V\)-sets can have
   the same observations and the same degree, with each set of size
   \[
             N(k)=\prod_{j=0}^{k}(1+2^j).
   \]
   Thus separate one-prime counts cannot replace synchronized observations.

4. **Period noncollapse.** If \(\dim G_{x,\rho}>0\), then
   \[
        \operatorname{trdeg}_{\mathbb Q}\mathbb Q(c_{x,\rho})
        \ge \dim G_{x,\rho}>0.
   \]
   In particular the comparison matrix cannot be replaced, for that label, by
   algebraic line and prime data alone.  Any certificate that claims to recover
   the full decorated object must retain a genuinely period-valued leg or an
   equivalent transcendental invariant.

5. **Three-leg budget.** Suppose for every \(n\) there is a decomposition

   \[
        Y_I^{\otimes n}=Z_n+G_n+L_n,
   \]

   where \(Z_n\) is a sum of \(2^{o(n)}\) restrictions of products of wires
   joining pairs of the three vertices, \(G_n\) has all entries divisible by
   \(2^{q_n}\), \(L_n\) tends to zero in Frobenius norm relative to
   \(\|Y_I\|_F^n\), and the binary denominator exponent \(b_n) of \(Z_n\)
   satisfies \(b_n/q_n\to0\).  Then one summand in \(Z_n\) has weighted wire
   length at least

   \[
       n\,\frac32\log_2 d-o(n).
   \]

   If at least one retained period label has positive orbit dimension, item 4
   shows why the third vertex cannot be deleted before applying this bound.

6. **Adelic consistency.** If the certificate is represented by a nonzero
   tensor \(T\) over a totally imaginary number field, then for every
   \(\lambda>0\) and every place \(v\), the local functional supplied by the
   adelic comparison theorem obeys

   \[
      P_v(T)\le H(T)+\lambda\log F_v(T),
      \qquad
      \sum_v n_v\bigl(\mathbb E P_v(T)-H(T)\bigr)\ge0.
   \]

   Therefore local pairwise savings cannot be selected independently at all
   places: their expected deficits are paid for by the logarithmic height of
   the same algebraic tensor.  This is an audit condition in addition to the
   three-leg lower bound.

For a specified algebraic collapse locus in a mixed Shimura parameter space,
the effective Zilber–Pink inputs add a finite exceptional-locus audit: for an
irreducible input of degree at most \(a\), the sum of the degrees of its
optimal subvarieties is at most the recursive value \(F_S(a)\), and the
optima, defects, and special closures can be listed over \(\mathbb Q\).  This
does not assert that every period degeneration is special; it gives an
effective list of the optimal and special cases that a proposed collapse
certificate must inspect.

## Proof

### 1. The finite Manin enumeration

The homotopy classification is the standard degree calculation for the wedge.
Maps fixing \(S^{d_0}_0\) have degree vector \((1,x_1,\ldots,x_n)\).  Naturality
and bilinearity send the attaching map of cell \(j\) to

\[
       LQ_j(x)[\iota,\iota]\in\pi_{2d_0-1}(S^{d_0}).
\]

For even \(d_0\), the Whitehead square has infinite order because its Hopf
invariant is \(2\).  Hence extension over every cell is equivalent to
\(Q_j(x)=0\).  The common multiplier only changes the finite choices of
nullhomotopy, so every admissible degree vector has the same finite fibre.

It remains to bound the marked coordinates.  Fix a row and write
\(u=(Ax+c)_a\) and \(h=h_a\).  If \(u\) and \(u-h\) are nonzero 3-full
integers, let \(g=\gcd(|u|,|h|)\) and
\(H=\max(|u|,|u-h|,|h|)\).  After dividing by \(g\), the three absolute values
form a primitive additive triple.  Since a 3-full integer \(v\) satisfies
\(\operatorname{rad}(|v|)\le |v|^{1/3}\), its radical is at most

\[
       H^{2/3}|h|/g.
\]

Apply effective abc with \(\varepsilon=1/11\) and
\(T=\operatorname{tow}_6(10^{15}\cdot12)\).  If \(H/g>T\), the radical
inequality gives \(H^3\le |h|^{12}/g\), hence \(H\le |h|^4\).  Otherwise
\(H\le T|h|\).  Thus every marked value satisfies

\[
       |(Ax+c)_a|\le B_a:=\max(T|h_a|,|h_a|^4).
\]

Choose an invertible \(n\times n\) row submatrix \(A_I\).  Cramer's rule gives

\[
 |x_k|\le
 \frac{\sum_{a\in I}|C_{ak}|(B_a+|c_a|)}{|\det A_I|},
\]

where \(C_{ak}\) are the cofactors.  This is the promised finite box, and
exact testing inside it proves item 1.

### 2. Lines and labelled marks

For a morphism \(f\colon\mathbf P^1_K\to U\), the pullback of the degree-\(r\)
section \(F\) is a nowhere-vanishing section of \(\mathcal O(r\deg f)\).  If
\(f\) is nonconstant this is impossible over an algebraic closure.  Thus the
line-parameter open set has no nonconstant rational curves, and the universal
line-scheme realization transfers its points to actual lines.

For effective finiteness, apply the effective truncated Vojta inequality to
\((\mathbf P^1,D)\), with \(A=\mathcal O(1)\), degree bound one, and the chosen
finite set \(S\).  Outside a computed proper closed set \(Z\), an
\(S\)-integral point satisfies

\[
       (r-2-\varepsilon)h(P)\le d(K)+C+O_{K,F}(1).
\]

The intersection \(Z\cap U\) is finite because \(Z\) is proper in
\(\mathbf P^1\).  The bounded-height part is finite by Northcott and can be
enumerated in projective coordinates, so item 2 follows.

For a good labelled prime with Frobenius \(g\), a root is rational in the
residue field exactly when it is fixed by \(g\).  Therefore a tuple gives the
mark of the subgroup it generates.  Every subgroup \(H\le G\) has a generating
tuple of length at most \(d_*(G)\), and the table of marks is triangular when
subgroups are ordered by decreasing size.  All marks therefore determine all
orbit multiplicities and hence \(R\).

For the sharp binary example, take a smallest subgroup \(A\) on which two
virtual sets differ, of dimension \(\ell>k\).  Möbius inversion on the
subspace lattice gives the coefficient

\[
       2^{-j}\mu(H,A)m,
       \qquad \mu(H,A)=(-1)^j2^{j(j-1)/2},
\]

for a subgroup of codimension \(j\).  The Gaussian identity

\[
 \prod_{i=0}^{\ell-1}(1+2^it)
 =\sum_j {\ell\brack j}_2 2^{j(j-1)/2}t^j
\]

at \(t=-1\) gives the inversion, while \(t=1\) gives total absolute size
\(\prod_{i=0}^{\ell-1}(1+2^i)\).  Hyperplane integrality forces the first
nonzero mark difference to be even.  Taking \(\ell=k+1\) and difference two,
then splitting positive and negative orbit coefficients, gives equal sets of
size \(N(k)\).  This proves item 3.

### 3. Why the period leg is real data

The period orbit theorem says that every rational polynomial vanishing at
\(c_{x,\rho}^{-1}\) vanishes on the orbit
\(G_{x,\rho}(\mathbb C)c_{x,\rho}^{-1}\), and in particular

\[
       \operatorname{trdeg}_{\mathbb Q}\mathbb Q(c_{x,\rho})
       \ge\dim G_{x,\rho}.
\]

When the dimension is positive, at least one comparison entry is transcendental
over \(\mathbb Q\).  Line parameters, finite Frobenius labels, and all finite
tables of marks are algebraic data.  A map that retains only those data cannot
recover that comparison entry.  Thus a full decorated certificate must retain
the period factor or a mathematically equivalent nonalgebraic invariant.  This
is item 4 and is stronger than merely renaming the third factor.

### 4. The three-leg lower bound

At the unit equilateral placement, the convex hull of the three vertices has
half-perimeter \(3/2\).  The tensor \(Y_I\) is the diagonal shared index of
dimension \(d\), so the geometric value in Arithmetic tensor geometry is

\[
       w(Y_I)=\frac32\log_2 d.
\]

Apply its two-error theorem to \(Y_I^{\otimes n}=Z_n+G_n+L_n\).  The assumptions
on \(L_n\) make the norm-error parameter tend to zero.  The condition
\(b_n/q_n\to0\) makes the congruence-error parameter tend to zero as well.
Corollary 1.2 therefore gives

\[
       \liminf_{n\to\infty}\frac{P(Z_n)}n
       \ge \frac32\log_2 d.
\]

Write \(Z_n\) as a direct sum of its subexponentially many wire products and
map the blocks into the common tensor format.  Monotonicity and the direct-sum
rule imply that the value of the sum is at most the largest weighted wire
length plus \(o(n)\), because the number of blocks is \(2^{o(n)}\).  One block
therefore has weighted length at least

\[
       n\,\frac32\log_2 d-o(n).
\]

The period noncollapse in the preceding section is what licenses treating all
three vertices as necessary for a full decorated certificate.  Pairwise cut
ranks alone do not see this: the standard three-wire comparison tensor can
have the same nontrivial cut ranks while its planar spectral value is smaller.

### 5. The adelic audit and exceptional loci

For a nonzero algebraic tensor \(T\), the adelic comparison theorem supplies a
geometric functional \(H\) and local functionals \(P_v\) with

\[
 P_v(T)\le H(T)+\lambda\log F_v(T),
 \qquad
 \sum_v n_v\mathbb E P_v(T)-H(T)\ge0.
\]

Subtracting the second inequality from the weighted sum of the first shows
that the total expected local gap is bounded by \(\lambda\) times the
logarithmic height of the coefficient tensor.  Hence an alleged local saving
at the line or prime places must be balanced by the same global algebraic
tensor; it cannot be chosen independently at each place.  This proves item 6.

If the period parameters are placed in a fixed mixed Shimura variety \(S\),
apply Effective Zilber–Pink to any explicitly specified algebraic collapse
locus \(Y\subset S\).  Theorem 1.1 bounds the sum of degrees of its optimal
subvarieties by \(F_S(\deg Y)\), and Theorem 1.2 lists their defects and special
closures over \(\mathbb Q\).  The conclusion is deliberately limited to this
listed exceptional audit; it does not turn an optimal point into a special
point or claim that every period degeneration is special.

The six parts together establish the advertised separation: exact recovery
needs full-rank arithmetic marks and synchronized subgroup tests, while any
period-preserving algebraic compression must keep a three-way tensor leg and
pay the planar budget, subject also to the adelic height inequalities.

## Scientific citations

1. OpenAI, *The abc conjecture*, Theorem A, December 2026:
   [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/paper.pdf).
2. OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A:
   [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf).
3. David Ganz, *Every projective scheme over an infinite field is the scheme
   of lines on a smooth hypersurface*, Theorem 2.1:
   [arXiv:2612.00619](https://arxiv.org/abs/2612.00619).
4. OpenAI, *The extended Riemann hypothesis for Dedekind zeta functions*,
   Theorem 1.1 and Corollary A.1:
   [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf).
5. OpenAI, *Monodromy and algebraic relations among periods*, Theorem 7.3:
   [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Monodromy-and-algebraic-relations-among-periods-December-11-2026/paper.pdf).
6. OpenAI, *Arithmetic tensor geometry*, Theorem 1.1 and Corollary 1.2:
   [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf).
7. OpenAI, *Adelic comparison for tensors and Hodge filtrations*, Theorem
   A.1:
   [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/paper.pdf).
8. OpenAI, *Effective Zilber–Pink for mixed Shimura varieties*, Theorems 1.1
   and 1.2:
   [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/paper.pdf).
