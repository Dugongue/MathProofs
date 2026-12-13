# A decision procedure for real exponentiation with abelian logarithms and multiple zeta values

**Conditional theorem.** There is a single decision algorithm for the complete first-order theory of the ordered real exponential field with the following real constants named simultaneously.

* All convergent multiple zeta values.
* Both parts of every degree-one period matrix of an abelian variety over the algebraic numbers.
* Both parts of every ordinary abelian logarithm of an algebraic point, in an algebraic tangent basis, on all branches.
* Both parts of all complex logarithms of nonzero algebraic numbers, including arguments on all branches.

One may also name the real algebraic closure of this real field of constants by ordered real roots of polynomials with coefficients given by expressions in these names. In particular this language includes complete and incomplete elliptic integrals of the first kind between algebraic points on elliptic curves, on specified paths. No functions for varying the elliptic or zeta arguments are added.

An abelian variety, point, algebraic basis and Betti cycles are given by exact algebraic and semialgebraic data. For a logarithm use a piecewise smooth semialgebraic path from the origin to the given point. Such paths with algebraic descriptions realize every branch by semialgebraic triangulation. We can equivalently use any initial such path and an integral lattice vector.

## 1. Inputs and the obstruction from ordinary logarithms

We assume both relative ranks of [Long and Le Blanc, Theorem 1.1](https://hexagonmath.org/pdf/2612.01535v1), including their external hypotheses. We use the following previous written arguments with all their stated inputs.

1. [Computing abelian period ideals](../ComputingAbelianPeriodIdeals/README.md), in particular the period orbit bound and Mumford–Tate comparisons.
2. [Mixed period disjointness](../MixedPeriodDisjointness/README.md), including its assertion on logarithms.
3. [The effective integral presentation of multiple zeta values](../IntegralMultipleZetaAlgebra/README.md), including numerical Hoffman independence and Hirose's confluence reduction. We need only the effective rational polynomial presentation.
4. [Independence of abelian logarithms](../AbelianLogarithmsAndRealOrbitClosures/README.md), in particular the comparison for 1-motives.

These are dependencies of the theorem. The arguments below do not verify the underlying preprints.

Write $k=\overline{\mathbb Q}$ and $\tau=2\pi i$. Let $C$ be the field generated over $k$ by the four lists, and $B=C\cap\mathbb R$. Taking conjugate varieties, paths and bases supplies conjugates, so one gets the same field by taking the complex entries. It lies in the field $F_{\rm one}$ of Long and Le Blanc. Indeed an ordinary abelian logarithm is the row of integrals of invariant differentials on a lifted path in the realization of $[\mathbb Z\to A]$ sending $1$ to the specified point. Set

$$
L_+=\{\log a:a>0,\ a\in k\}\subset B.
$$

For any $S\subset B$, definable closure in the real exponential field satisfies

$$
B\cap\operatorname{dcl}(S)
=\{b\in B:b\text{ is algebraic over }\mathbb Q(S,L_+)\}.
\tag{1}
$$

To see this, an element on the right can be specified using ordered roots since all of $L_+$ is definable without parameters. For a transcendental $b$ over the displayed base extend the assignment $b\mapsto1$ to a derivation of $B$ killing the base, and then to a derivation $\delta$ of $\mathbb R$. Choose representatives $x$ of a rational vector space basis of $\mathbb R/L_+$. The forms $dx-d\exp(x)/\exp(x)$ are independent in $\Omega_{\mathbb R/B}$ by mapping to $\Omega_{\mathbb C/F_{\rm one}}$ and applying the second relative rank. A real linear combination is detected there, since the rational span of the representatives meets the complex logarithms of algebraic numbers only at zero.

Prescribe a real-linear functional on these forms taking values $\delta(\exp(x))/\exp(x)-\delta(x)$ and extend it to the entire differential space. Adding its derivation to $\delta$ yields an exponential derivation. The discrepancy vanishes on the chosen representatives and already vanishes on $L_+$, so rational additivity suffices. It kills $S$ and moves $b$. As in [the proof for Gamma and zeta constants, §2](../RealExponentiationWithGammaAndZetaConstants/Proof.md), [Jones and Wilkie, Theorem 3.2](https://arxiv.org/pdf/math/0701523) put each definable element in a nonsingular exponential system over the parameters. Applying the derivation and the chain rule kills every coordinate. This proves (1).

## 2. Exact equality for the four lists

We give a positive enumeration of polynomial identities. All finite searches can run in parallel. All complex coefficients in $k$ are effective.

**Periods and multiple zeta values.** Include the two conjugate data sets whenever real and imaginary parts are used. The abelian period algorithm computes the ideal of any finite list of full period matrices. Include an elliptic curve with an algebraic de Rham cup pairing and a symplectic Betti basis to recover $\tau$ as its determinant up to a known nonzero algebraic factor, by compatibility of the cup product and trace. Inverting the comparison convention just requires a rational expression.

After rationalizing the integral presentation, the multiple zeta algebra is a polynomial algebra on $\zeta(2)$ and the indicated effective homogeneous generators $z_{m,j}$. Substitute $\zeta(2)=-\tau^2/24$. The remaining generators are algebraically independent over $k(\tau)$ since this field is algebraic over $\mathbb Q(\zeta(2))$. Linear disjointness in input 2 makes them algebraically independent even over all the abelian periods. Thus expand in these generators and test coefficients in the abelian ideal. This step accounts for the shared Tate parameter.

**Complex logarithms.** Given $\ell_i$ with $\exp(\ell_i)=a_i\in k^\times$, enumerate rational linear relations among $\tau,\ell_i$. Clear denominators and test $\prod a_i^{n_i}=1$ exactly. If it holds, $\sum n_i\ell_i/\tau$ is an integer recovered by approximation within $1/3$. This gives all linear relations. At any stage reduce by the known relations and treat the remaining free logarithms as polynomial variables. A zero so obtained is sound. Eventually a basis of the relations occurs, and the remaining logarithms are independent modulo $\tau\mathbb Q$. Their exponentials are multiplicatively independent modulo torsion. Input 2 now gives algebraic independence over the preceding field, proving completeness of this enumeration.

**Abelian logarithms.** Form the product $A$ of the varieties of the listed logarithms, repeating factors and including conjugates as needed. Let $P$ be the combined point and $v$ the combined logarithm. Enumerate abelian subvarieties $i:J\hookrightarrow A$ and positive integers $m$ with $mP=i(Q)$ for some $Q\in J$. One can enumerate defining homogeneous equations over $k$ and test smoothness, irreducibility, identity, closure under subtraction and membership by algebraic geometry over $k$. The zero subgroup is included.

Choose a path to $Q$ in $J$ and let $w$ be its logarithm. Then

$$
m v=di(w)+\lambda,\qquad \lambda\in\ker(\exp_A).
$$

The lattice vector is effective. The path to $P$ multiplied by $m$ followed by the reverse of the included path to $Q$ gives a loop, whose homology is computed by triangulation. Integrating invariant forms on a homology basis expresses $\lambda$ by abelian period entries. The differential $di$ has algebraic coefficients.

Substitute this formula and treat the coordinates of $w$ as indeterminates. If all coefficients vanish by the preceding tests, the original relation is true regardless of any dependencies in $w$. For completeness take the identity component $J$ of the Zariski closure of $\mathbb Z P$, and take $m$ killing its component group. The closure of $\mathbb Z(mP)$ is exactly $J$ by surjectivity of multiplication on $J$ and properness of multiplication on the closure. These data occur in the enumeration, since the closure of algebraic points is defined over $k$ by linear algebra in each degree. Now input 4 gives joint algebraic independence of the coordinates of $w$ over the previous field. For this choice the coefficient test is necessary too. This argument requires no stopping rule for detecting the minimal abelian subvariety.

**Approximation.** All named values admit uniform certified approximations. For zeta values use the harmonic-sum tail bound in [§5 of the Gamma and zeta argument](../RealExponentiationWithGammaAndZetaConstants/Proof.md). For a degree-one de Rham class on a smooth projective variety take a Čech representative on a finite affine cover, consisting of regular one-forms on charts and transition functions in degree zero. Evaluation on a subdivided loop adds ordinary integrals to the signed transition evaluations at the break points, by the Čech comparison. Betti one-cycles may be represented by sums of such loops. For ordinary logarithms use invariant differentials, including $dz/z$ on the multiplicative group.

For precision, use piecewise semialgebraic paths in complex affine charts viewed in real coordinates. Such paths and desired homology representatives can be chosen by semialgebraic triangulation and subdivision, and break points are algebraic. A coordinate is piecewise monotone by effective semialgebraic decomposition. On each piece approximate the integral of $f\,dx$ by a sum of sample values times coordinate increments. The error is bounded by the largest oscillation of $f$ on a subdivision piece times the total variation of $x$, known from endpoints. Bounds on oscillations are tested by real closed field elimination, and continuity on compact subarcs ensures termination. This also treats endpoint singularities of the parametrization. For $f$ use the individual coefficients of the regular differential in an ambient presentation, refining charts where needed. Thus nonzero polynomial values can also be enumerated by approximation.

## 3. Deciding arbitrary formulas

The first relative rank implies real Schanuel, so use the Macintyre–Wilkie decision procedure for the ordinary real exponential field. For a sentence with a tuple $a$ of the new names, replace the names by variables to get $\varphi(x)$. Enumerate polynomial equations over finitely many elements of $L_+$ true of $a$, by §2. These coefficients already have parameter-free definitions. Enumerate rational open boxes about $a$ by approximation. For each finite system and box decide whether the system implies $\varphi$ throughout the box, and whether it implies $\neg\varphi$. Any positive result is sound.

Take a transcendence basis $a_I$ among the coordinates over $\mathbb Q(L_+)$. By (1) these coordinates are independent for definable closure. For each remaining coordinate choose a polynomial over the basis with simple root at its value, clearing denominators. On a sufficiently small rational box these equations give a single continuous definable graph over an open neighborhood of $a_I$ by the implicit function theorem. Its coefficients are definable without parameters. The truth boundary on that graph, pulled back to the free coordinates, has dimension below $|I|$ by o-minimality. It cannot contain $a_I$, since in a lower-dimensional parameter-free cell some coordinate is definable from its predecessors. For $I$ empty the graph is a singleton locally. Hence some enumerated box and finite system decide the sentence. Ordered algebraic root names reduce to formulas specifying the roots by their order. This finishes the decision procedure.
