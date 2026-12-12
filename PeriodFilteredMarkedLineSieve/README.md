# Period Filtered Marked Line Sieve

## Result and status

Let \(K\) be a number field, let \(C\) be a smooth geometrically irreducible
curve over \(K\), and let \(u:C\to\mathbf P^1\) be a nonconstant finite map.
Assume that \(C\) carries a regular modular observation map

\[
        j=(j_1,\ldots,j_m):C\longrightarrow Y(1)^m .
\]

The entries may be Plücker ratios of a family of lines.  They may also carry a
finite Manin--Lens marking: for each algebraic point \(c\), a finite
\(V\)-set \(R_c\) of marked roots or lines, together with synchronized
Frobenius observations at good primes.  For \(c\) algebraic, put

\[
 p(c)=\operatorname {trdeg}_{\overline{\mathbf Q}}
 \overline{\mathbf Q}(P_{E_{j_1(c)}\times\cdots\times E_{j_m(c)}}),
\]

where the full de Rham--Betti comparison matrices are used.  If \(r(c)\) is
the number of non-CM elliptic isogeny classes and \(s(c)\) is the number of
distinct CM fields among the CM factors, then the period input gives

\[
                         p(c)=1+3r(c)+s(c).                 \tag{1}
\]

Here is the new arithmetic conclusion.  Fix integers \(B,q,N\ge 0\), a real
number \(\Delta\), a finite set \(S\) of places of \(K\), an observation
length \(0\le k\le\dim_{\mathbf F_2}V\), and a prescribed synchronized
observation table \(\tau\).  The set of algebraic points \(c\in C\) satisfying

\[
\begin{aligned}
 [K(c):K]&\le q, &
 \frac{\log|\operatorname {Disc}K(c)|}{[K(c):\mathbf Q]}&\le\Delta,\\
 p(c)&\le B, &
 N_S(\{0,1,\infty\},u(c))&\le N,
\end{aligned}                                      \tag{2}
\]

and having table \(\tau\) through length \(k\), is finite.  It is effectively
enumerable from equations for \(C,u,j\), the fixed modular presentation, and
the finite marking data.  The word 'effective' uses the effective
Zilber--Pink listing and the effective Vojta input stated below; the proof is
informal, not Lean-verified.

The discriminant condition in (2) is essential.  The Vojta inequality contains
the normalized discriminant of the field of definition, so a degree bound by
itself does not give a uniform height bound.

The period part has an independent geometric description.  For an irreducible
locally closed image \(Y\subseteq Y(1)^m\), let \(\mathcal O(Y)\) be the finite
list of effective Zilber--Pink optima.  For \(Z\in\mathcal O(Y)\), put

\[
 \delta(Z)=\dim S_Z-\dim Z,\qquad
 b(Z)=1+\max\{1,3\delta(Z)+c_Z\},
\]

where \(S_Z\) is the smallest special closure and \(c_Z\) counts the distinct
CM fields fixed in that special closure.  Then

\[
 \overline{\{c\in C(\overline{\mathbf Q}):p(c)\le B\}}^{\rm an}
 =\overline{C\cap j^{-1}
   \bigcup_{\substack{Z\in\mathcal O(Y)\\b(Z)\le B}} Z}^{\rm an}.       \tag{3}
\]

For a curve the right side is especially concrete: if the image of a component
of \(C\) is contained in the displayed union, the period-bounded points are
dense in that component; otherwise their intersection with that component is
finite.  Thus (3), followed by the arithmetic sieve (2), separates a modular
period condition from a genuinely arithmetic height condition.

## Period calculation and the closure formula

For a product of elliptic curves, the Mumford--Tate group has one derived
\(\mathrm{SL}_2\) for every non-CM isogeny class and one norm-one torus for
every CM isogeny class.  The common weight similitude contributes one further
dimension.  The period assertion in the Mumford--Tate input, with the lower
bound supplied by the period orbit theorem, therefore gives (1).  CM curves
are isogenous exactly when their imaginary quadratic fields agree, so the
formula also handles repeated factors and all CM special cases.

For completeness, consider an irreducible relatively closed \(Z\subseteq Y\).
Starting at an algebraic point, enlarge inside \(Y\) while the defect does not
increase.  Dimension increases only finitely often, so this reaches an optimum
\(Z\).  The variables in the remaining non-CM blocks contribute at most three
each to (1), and fixed CM blocks contribute their distinct fields.  Hence every
point with \(p(c)\le B\) lies in an optimum with \(b(Z)\le B\).  This proves the
containment in (3).

For the reverse density, first take an optimum of defect zero.  In each free
modular block specialize one coordinate to CM, using a fixed CM field when one
is already prescribed and otherwise using any imaginary quadratic field.  CM
points are dense in the upper half-plane and the modular map is open on its
smooth locus, so the resulting algebraic points are analytically dense and have
the required period bound.

For positive defect, choose independent local coordinates on \(Z\) and one
anchor in a remaining modular block.  At a smooth point choose lifts to the
upper half-plane.  Rational positive-determinant fractional linear maps from
the anchor to the chosen coordinates impose modular equations.  Their Jacobian
is

\[
 1-\sum_i g_i'(u_0)\,\partial_i u,
\]

after the rank-one determinant formula.  Rotations fixing the anchor make this
nonzero: the phase average is one.  The implicit function theorem then gives
nearby solutions for rational approximations to the maps.  Each solution is
algebraic because it lies on finitely many modular correspondences, and all
selected coordinates join the anchor's isogeny class.  The unjoined blocks and
the fixed CM fields give the bound \(b(Z)\).  Algebraic points are dense on the
resulting correspondences by an étale projection on their smooth loci.

Apply this argument to every optimum and pull it back along \(j|_C\).  If an
irreducible component of \(C\) maps into the union in (3), the construction is
dense there.  If it does not, the inverse image is a proper closed subset of a
curve and is finite.  This proves (3), including constant modular coordinates
and zero-dimensional special closures.

## The arithmetic height sieve

Let \(D=[0]+[1]+[\infty]\) on \(\mathbf P^1\), and remove the finitely many
points of \(C\) above \(D\) for the moment.  Put

\[
        q' = q[K: \mathbf Q].
\]

For \(c\) in (2), the point \(x=u(c)\) has degree at most \(q'\).  Apply the
effective three-mark Vojta inequality with any rational \(\eta>0\):

\[
 h(x)\le (1+\eta)N_S(D,x)+
 \frac{\log|\operatorname {Disc}K(c)|}{[K(c):\mathbf Q]}
 +C(q',\eta).
\]

Consequently every such \(x\) satisfies

\[
                    h(x)\le H:=(1+\eta)N+\Delta+C(q',\eta).       \tag{4}
\]

The effective Vojta theorem also supplies a proper closed exceptional subset
of \(\mathbf P^1\).  It is finite, and its inverse image under the finite map
\(u\) is finite.  Outside it, Northcott's theorem gives finitely many \(x\) of
degree at most \(q'\) and height at most \(H\).  The exceptional fibers and the
points above \(D\) are finite as well.  Enumerating bounded-height algebraic
numbers and solving the finitely many equations \(u(c)=x\) therefore produces
a finite list containing all points satisfying the first, second and fourth
conditions in (2).

Retain from this list only points satisfying the exact period inequality
\(p(c)\le B\), using (1), the fixed modular presentation, CM class polynomials,
and exact modular correspondence tests; (3) supplies the computable ambient
modular locus.  Finally compute the finitely many synchronized Frobenius counts
and retain table \(\tau\).  This gives the claimed effective enumeration.
Notice that the period and Frobenius filters can only remove points; they are
not used to smuggle an unproved height estimate into (4).

## The synchronized Manin--Lens filter

Let \(V\cong(\mathbf Z/2\mathbf Z)^r\) and let \(R\) be a finite \(V\)-set.
For a subgroup \(H\le V\), write \(m_R(H)=|R^H|\).  A synchronized observation
at labels \(g_1,\ldots,g_s\) is the number of the same elements fixed by all
labels, hence it is exactly \(m_R(\langle g_1,\ldots,g_s\rangle)\).  Therefore
observations through length \(k\) give precisely the marks of subgroups of
rank at most \(k\).

This information is sharp.  Choose two virtual \(V\)-sets whose first differing
mark occurs on a smallest subspace \(A\) of dimension \(\ell>k\), with
difference \(m\) at \(A\).  Möbius inversion on the binary subspace lattice gives
for a subgroup of codimension \(j\) the orbit coefficient

\[
 \frac{(-1)^j2^{j(j-1)/2}m}{2^j}.
\]

The hyperplane coefficients force \(m\) even.  The sum of the absolute positive
and negative orbit sizes is therefore at least

\[
                         \prod_{i=0}^{k}(1+2^i).
\]

Taking \(\ell=k+1\) and \(m=2\) attains the bound, after splitting positive
and negative coefficients and inflating from \(A\) to \(V\).  At length \(r\),
all subgroup marks are known and triangular Möbius inversion recovers every
orbit multiplicity.  Thus the table in (2) is an exact full-fiber filter when
\(k=r\), while for \(k<r\) it has the precise blind spot just displayed.

For a marked pencil with splitting field \(K_R\), the labels are supplied by
good primes.  Away from the discriminant and bad-reduction factors, Frobenius
acts on the same geometric roots, line parameters, or Manin input wires.  Under
the stated Dedekind ERH, the explicit prime bound from the Lens construction
supplies a prime for each required label; this is the only conditional part of
the prime-realization step.

## Returning to actual lines

Let \(W\) be the projective closure of the chosen curve in a projective space.
Ganz's full-line-scheme construction embeds \(W\) as the line scheme of a
smooth hypersurface.  On a standard chart, ratios of cross-block Plücker
minors recover the coordinate functions of \(W\), and hence recover the
rational functions \(u,j_1,\ldots,j_m\).  The finite Manin--Lens marking is
carried by the selected marked pencil and its finite root/line data.  Therefore
the theorem applies to an honest family of lines, not merely to an abstract
curve of parameters.

The argument does not assert that a truncated Frobenius table determines a
fiber when \(k<r\), does not remove the discriminant hypothesis, and does not
turn any of the conditional December 12 inputs into unconditional theorems.

## Inputs and prior art

The conditional inputs used above are:

1. OpenAI, *The Mumford--Tate conjecture for abelian varieties*, Theorem 1.1,
   [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-Mumford-Tate-conjecture-for-abelian-varieties-December-11-2026/paper.pdf).
2. OpenAI, *Monodromy and algebraic relations among periods*, Theorem 7.3,
   [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Monodromy-and-algebraic-relations-among-periods-December-11-2026/paper.pdf).
3. OpenAI, *Effective Zilber--Pink for mixed Shimura varieties*, Theorems 1.1
   and 1.2,
   [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/paper.pdf).
4. OpenAI, *Vojta's conjecture and strong Bombieri--Lang*, Theorem A and
   Corollary 1.1,
   [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf).
5. OpenAI, *The extended Riemann hypothesis for Dedekind zeta functions*,
   Theorem 1.1,
   [paper](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf).

The unconditional geometric line input is David Ganz, *Every projective scheme
over an infinite field is the scheme of lines on a smooth hypersurface*,
Theorem 2.1, [paper](https://hexagonmath.org/2612.00619v1).  The modular
special-subvariety description used in the closure argument is reviewed by
Aslanyan, Eterovic and Fowler,
[arXiv:2509.03160](https://arxiv.org/abs/2509.03160).  Earlier effective work
on integral points on modular curves includes Bilu, Bilu and Matschke,
[arXiv:1212.0665](https://arxiv.org/abs/1212.0665), while related modular
Zilber--Pink height methods appear in Daw and Orr,
[arXiv:2208.06338](https://arxiv.org/abs/2208.06338), and Papas,
[arXiv:2611.39180](https://arxiv.org/abs/2611.39180).  Those works do not
contain the combined period, synchronized-mark, and three-mark sieve stated
here.
