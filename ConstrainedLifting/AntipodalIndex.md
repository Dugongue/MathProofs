# The absolute antipodal index in dimension four

**Theorem.** For a finite simplicial complex \(X\) with a free simplicial involution and \(\dim X\le4\), the decision problem for the existence of an equivariant map \(X\to S^2\) with the antipodal action is computably many-one equivalent to \(\mathrm{H10}(\mathbb Q)\). The lower reduction gives simply connected \(X\) whose index is either \(2\) or \(3\). The problem is decidable for \(\dim X\le3\).

The reductions use classical arithmetic. The October 2026 [rational Hilbert tenth preprint](https://github.com/openai/math/tree/main/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026) gives the undecidability implication by a Turing reduction. [Bhargava–Burungale, Theorem A](https://arxiv.org/html/2611.16130v2) gives a Diophantine definition of \(\mathbb Z\) in \(\mathbb Q\), which, combined with Davis–Putnam–Robinson–Matiyasevich, gives a many-one reduction from halting. The equivalence below is independent of those two recent preprints.

## Lower reduction

Put \(R=\mathbb Z_{(2)}\), the rationals with odd denominator in lowest terms. Rational solvability reduces to solvability over \(R\) by writing each rational variable with a common denominator \(b\in R\) and testing \(b\ne0\) by
\[
bu=1+\sum_{j=1}^4v_j^2,\qquad u,v_j\in R.
\]
Indeed if \(b\ne0\), choose an integer \(u\) with \(bu\ge1\). Every nonnegative element of \(R\) is a sum of four squares in \(R\): rewrite it with an odd square denominator and use Lagrange's theorem on its numerator. Clear \(b\) from the input polynomial and impose the denominator test. Introduce registers so the resulting equations over \(R\) have degree at most \(2\). Homogenize all rows to degree \(2\) using the same variable \(d\), obtaining homogeneous forms \(Q_j(d,x)\). The system over \(R\) is solvable exactly when all the \(Q_j\) vanish at an integer vector with \(d\) odd. The reverse direction divides by \(d\), and the forward direction clears all denominators with one odd integer.

Build a core consisting of an antipodal anchor sphere \(S^2_0\) and one free orbit of based \(2\)-spheres for each \(x_i\), attached at a fixed point on the anchor and its antipode. The involution interchanges the two copies. Any equivariant map on the anchor has odd degree \(d\), by the degree-parity theorem for antipodal maps. Every odd \(d\) occurs, for example by suspending the odd-degree circle map. At the chosen point, the first member of each sphere orbit can be mapped with any integral degree \(x_i\). The involution then prescribes the other member. Let \(\iota_i\) denote the chosen inclusions, including the anchor.

For each \(Q_j\), attach one \(4\)-cell along the combination of Whitehead products \([\iota_i,\iota_k]\) with the same coefficients as the monomials of \(Q_j\), using the Whitehead square for \(i=k\). Attach its free partner along the translated map. If a core map has degree vector \((d,x)\), its composite with the first attaching sphere has homotopy class
\[
                    2 Q_j(d,x)\,\eta\in\pi_3(S^2)=\mathbb Z\eta
\]
up to the common choice of sign for the Hopf generator \(\eta\). This follows by naturality and \([\iota,\iota]=\pm2\eta\). The partner is filled using equivariance once the first is filled. Thus extending over all cells is exactly equivalent to solving all the rows. This construction is effective on finite simplicial models: use the attaching map of the top cell of \(S^2\times S^2\) for each product, degree maps and pinch maps for integer combinations, and replace the paired attachments by simplicial mapping cylinders and cones. Each cell pair is free and the core is simply connected.

The anchor excludes an equivariant map to \(S^1\) by Borsuk–Ulam. An equivariant map to \(S^3\) always exists for these instances: start with the equatorial inclusion on the anchor, extend to the attached \(2\)-spheres, and use \(\pi_2(S^3)=0\) to make every Whitehead attaching word null. This proves the stated two-value promise. For instance the single row \(x^2-2d^2=0\) gives an instance of index \(3\).

## Upper reduction

Write \(B=X/C_2\), and let \(\rho:B\to BC_2\) classify the double cover. Put \(G=\mathrm{Pin}(2)=S^1\cup jS^1\subset SU(2)\), using unit quaternions, with \(j^2=-1\) and \(j z j^{-1}=\bar z\). The homogeneous spaces \(SU(2)/S^1=S^2\) and \(SU(2)/G=\mathbb{RP}^2\) have precisely the antipodal covering between them. An equivariant map is a lift up to homotopy of \(\rho\) to \(\mathbb{RP}^2\). The two maps
\[
BG\longrightarrow BC_2,\qquad BG\longrightarrow BSU(2)
\]
express this as lifting \(\rho\) to \(BG\) and trivializing the induced \(SU(2)\)-bundle. Indeed the homotopy fiber of the second map is \(SU(2)/G\), and its map to \(BC_2\) classifies the specified double cover. On a \(4\)-complex the \(SU(2)\)-bundle is trivial if and only if \(c_2=0\), since \(BSU(2)\) has just \(\pi_4=\mathbb Z\) in degrees at most \(4\), detected by \(c_2\).

The first map has fiber \(BS^1=K(\mathbb Z,2)\) with sign monodromy. The primary obstruction to a lift is an effectively computable class in \(H^3(B;\mathbb Z_\rho)\), where \(\mathbb Z_\rho\) denotes the sign local system. If it vanishes, choose one lift \(s_0\), and all lift classes form a torsor for \(H^2(B;\mathbb Z_\rho)\). This follows also by realizing \(BG\to BC_2\) as the torsor for the local \(K(\mathbb Z,2)\) classified by its twisted degree-three obstruction. Denote lifts by \(s_x\), and let \(q(x)=c_2(s_x)\).

These data are effective by cellular obstruction theory. A finite model adequate in degrees at most \(4\) is
\[
S^{4N-1}/G\longrightarrow S^{4N-1}/SU(2)=\mathbb{HP}^{N-1},\qquad N\ge2.
\]
The covering on the left is induced by \(S^{4N-1}/S^1=\mathbb{CP}^{2N-1}\). These are effectively triangulable compact semialgebraic spaces, and the quotient maps are semialgebraic and admit effective simplicial approximations. For explicit coordinates, represent complex projective space by rank-one Hermitian projectors \(P\), and let \(J(P)\) be its free quaternionic involution. The pair \((P+J(P),(P-J(P))^{\otimes2})\) gives an embedding of its orbit space. Projecting to \(P+J(P)\), now a quaternionic line projector, gives the map to quaternionic projective space. Their classifying maps have \((4N-2)\)-connected homotopy fibers. Use the given covering labels on the \(1\)-skeleton and fill the \(2\)-cells. The obstructions on \(3\)-cells are integral degrees on the projective-space cover, with sign transport. Solve the twisted cochain equations and change the \(2\)-cell choices accordingly. Filling the \(3\)-cells now terminates by nullhomotopy search, and \(4\)-cells extend because the model has \(\pi_3=0\). The same procedure realizes any specified cohomology coordinate by changing the \(2\)-cells. Pullback of the quaternionic projective degree-four generator evaluates \(q(x)\). In dimension at most \(3\), \(c_2\) is automatically zero, so the primary test decides the problem.

There is a twisted Euler class \(e\in H^2(BG;\mathbb Z_\rho)\), obtained from the orthogonal real plane on which \(z\) acts by rotation by \(z^2\) and \(j\) by complex conjugation. Its restriction to \(BS^1\) is twice the degree-two generator. Naturality of the difference class in the lift torsor gives \(e(s_x)=e(s_0)+2x\). Also
\[
                              e^2=-4c_2\quad\text{on }BG.
\]
To see this integrally, the fibration \(\mathbb{RP}^2\to BG\to BSU(2)\) gives \(H^4(BG;\mathbb Z)=\mathbb Z c_2\) by its Serre spectral sequence. Restricting to \(BS^1\), the two classes become \(4u^2\) and \(-u^2\), respectively. The same restriction shows that for every odd \(d\) the homomorphism
\[
                 \psi_d:G\to G,\qquad z\mapsto z^d,\quad j\mapsto j
\]
preserves the map to \(C_2\) and has \(\psi_d^*c_2=d^2c_2\).

Split \(H^2(B;\mathbb Z_\rho)\) into its free lattice and finite torsion subgroup. In each torsion coset, the [finite-difference theorem](LiftingTheorem.md) makes \(q(x)\) an effective quadratic in the free coordinates with values in \(H^4(B;\mathbb Z)\). Fix \(N_2\) a power of \(2\) annihilating the \(2\)-primary output torsion, using \(N_2=1\) when there is none. The test that the \(2\)-primary component of \(q(x)\) vanishes is constant on each class modulo \(M=2N_2\). List those residues by finite evaluation. Let \(e_0=e(s_0)\). Over \(R\), solve the finite disjunction of the systems
\[
 (e_0+2x)^2=0\text{ in }H^4(B;\mathbb Q),\qquad x_i-r_i\in M R,
\]
with the free coordinates \(x_i\) ranging over \(R\) and \((r_i)\) one retained residue for one fixed torsion coset. The cup product in this display only uses the rational image of \(x\).

An actual equivariant map gives a solution. Conversely, given a solution over \(R\), choose an odd integer \(d\) divisible by the free-coordinate denominators and congruent to \(1\bmod 2M\). In free coordinates put \(y=d x+(d-1)e_0/2\), and give \(y\) the integral torsion coordinate of the chosen coset. The free coordinates are integral and have the original residue modulo \(M\), because \(R/MR=\mathbb Z/M\mathbb Z\). The rational class \(e_0+2y\) is \(d(e_0+2x)\). Therefore \(q(y)\) is torsion by the identity \(e^2=-4c_2\), and its \(2\)-primary component is zero by the residue test. Choose an odd \(l\) divisible by its order. Applying \(\psi_l\) to the lift kills \(q(y)\) and preserves the original covering class, giving an actual equivariant map.

Congruence is an equation over \(R\) with an extra variable. The ring \(R\) is existentially definable in \(\mathbb Q\), for example by [Koenigsmann, Proposition 10(a)](https://annals.math.princeton.edu/wp-content/uploads/annals-v183-n1-p02-p.pdf), so each system is effectively a rational polynomial system. A finite disjunction can be combined by taking the product of sums of squares, using independent variables for the disjuncts. This completes the many-one reduction to \(\mathrm{H10}(\mathbb Q)\).

## Relation to the literature

[Čadek–Krčál–Matoušek–Vokřínek–Wagner](https://arxiv.org/abs/1302.2370) proved undecidability with a prescribed boundary map into an even sphere. [Vokřínek](https://link.springer.com/article/10.1007/s00454-016-9835-x) gave an equivariant algorithm for odd spheres and determined the general \(\mathbb Z/2\)-index up to one. The lower reduction here uses absolute equivariant existence and lands precisely on that two-value ambiguity. Its free anchor cannot fix degree \(1\), since every odd-degree equivariant self-map of the target can be postcomposed. The proof uses this freedom as a common odd denominator.

## Every fixed positive even sphere dimension

Let \(n\ge2\) be even. The lower proof works with antipodal \(S^n\), paired \(n\)-spheres, and paired \(2n\)-cells. Each quadratic row becomes \(Q_j(d,x)[\iota_n,\iota_n]\). The Whitehead square has Hopf invariant \(\pm2\), so it has infinite order, and all rows must vanish integrally. Every constructed complex has index \(n\) or \(n+1\), since the anchor gives the lower bound and every attaching word becomes null in \(S^{n+1}\). The equivariant stable-range algorithm decides the problem in source dimensions at most \(2n-1\). Thus the first dimension where rational Hilbert tenth reduces to the problem is exactly \(2n\) if rational Hilbert tenth is undecidable. Bhargava–Burungale's arithmetic theorem makes the problem computably enumerable complete there. Positive odd target dimensions have the all-dimension algorithm of Vokřínek. [Equivariant stable-range algorithm](https://arxiv.org/abs/1307.6444) · [Odd targets](https://link.springer.com/article/10.1007/s00454-016-9835-x)
