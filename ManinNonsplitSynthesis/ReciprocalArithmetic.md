# Finite valuation bounds for reciprocal arithmetic and dual-number cube hardness

Reciprocal linear arithmetic (RLA) asks for rational \(a\), integer \(t\), and nonzero integers \(\mu_i\in a_i+q_i\mathbb Z\) with \(q_i\ge1\), satisfying
\[
 A a+B t+C r=f,\qquad r_i=\mu_i^{-1}.
\]
The homogeneous problem here has only \(E r=0\) and the denominator congruences. A dual-number cube is the trilinear form \(T(x,y,z)=\ell(xyz)\), where \(x=n_x+b_x\varepsilon\), \(\varepsilon^2=0\), and \(\ell(n+b\varepsilon)=b\). The three slots carry fixed full rational lattices, with the original integral normalization of the cube. An explicit vertex domain is a point, a rank-one affine lattice, or a full slot lattice. A domain is scalar-constant when \(n_x\) is constant on it. In fragment F1 every nonzero-labeled hyperedge has at most one scalar-varying domain. Zero labels are unrestricted.

**Theorems.**

1. Homogeneous RLA has polynomial-bit solutions and is NP-complete. Hardness uses only unconstrained denominators and denominators congruent to \(1\) modulo \(3\). The upper bound uses explicit finite integer moduli and elementary valuation calculations.
2. General RLA has solutions of bit length \(2^{\mathrm{poly}(L)}\) whenever it is feasible, where \(L\) is the binary input length. It lies in NEXP. In particular the characterization of the homogeneous residual cases can be decided without an oracle for a \(p\)-adic field theory.
3. For every fixed dual-number cube with full slot lattices, explicit-domain F1 is NP-hard and lies in NEXP. The lower bound uses a fixed finite alphabet. For the standard lattice \(\mathbb Z+\mathbb Z\varepsilon\), its explicit-domain alphabet can be \(\{0,1\}\). On an always bounded normalized subfamily of the standard cube, counting witnesses is parsimoniously \(\#\mathrm P\)-complete and selecting the first minimum-height witness is \(\mathrm{FP}^{\mathrm{NP}}\)-complete under metric reductions.

## 1. A finite modulus for a homogeneous residual system

By rational Gaussian elimination, write the linear subspace of solutions of \(Er=0\) as
\[
 r=(\ell_i(u)/M)_i,
\]
where the \(\ell_i\) are integer linear forms in \(d\) variables, \(u\in\mathbb Z^d\), and \(M\in\mathbb Z\setminus\{0\}\). A rational basis cleared of denominators gives polynomial-bit coefficients. Such a representation describes every rational point of the subspace, because one can clear the denominators of the coordinates in that basis. A coordinate identically zero makes the instance infeasible. If there are no reciprocal variables, the homogeneous instance is trivial. We thus assume the remaining forms are nonzero and their values on the sought \(u\) are nonzero.

The condition \(\mu_i=M/\ell_i(u)\in a_i+q_i\mathbb Z\) is exactly
\[
 M\in a_i\ell_i(u)+q_i\ell_i(u)\mathbb Z.
\]
By the generalized Chinese remainder theorem a simultaneous \(M\) exists if and only if each pair of residues agrees modulo \(\gcd(q_i\ell_i(u),q_j\ell_j(u))\). Its sign is unrestricted. A nonempty congruence class always has a nonzero representative. For primes \(\pi\) outside \(Q=\prod_i q_i\), pairwise agreement is automatic because both summands in the residue difference \(F_{ij}=a_i\ell_i-a_j\ell_j\) are divisible by the common \(\pi\)-power of the two form values. At \(\pi\mid Q\), write \(v=v_\pi\) and put \(v(0)=\infty\). The pairwise tests become
\[
 v(F_{ij}(u))\ \ge\
 \min\bigl(v(q_i)+v(\ell_i(u)),\,v(q_j)+v(\ell_j(u))\bigr).
 \tag{1}
\]

Fix such a prime. In addition to the \(\ell_i\) and nonzero forms \(F_{ij}\), list all \(d\) coordinate forms. Let \(m\) be the number of listed forms, \(C_0\) an upper bound on the valuation of every nonzero square minor of their integer coefficient matrix, and \(A_0=\max_i v(q_i)\). A single integer \(C_0\) works uniformly for all primes. One can take a rounded-up upper bound for \(\log_2(d!\max(1,U)^d)\), where \(U\) is the largest absolute coefficient. Put \(D=1+\max(C_0,A_0)\).

Suppose first there is a local solution \(u\in\mathbb Z_\pi^d\). It is nonzero since every \(\ell_i(u)\ne0\). Divide by the largest common power of \(\pi\) on its coordinates. This preserves (1), which is homogeneous, and makes the least finite listed valuation zero. Consider successive distinct finite listed valuations \(a<b\) with \(b-a>D\). Partition the forms into those evaluated at valuation at most \(a\) and those evaluated at valuation at least \(b\). The second group includes forms evaluated at zero. Choose a rational row basis \(H\) of the high group and a nonzero square pivot minor of that basis. Solve
\[
 H(u_{\mathrm{hi}})=H(u)
\]
using the pivot coordinates and setting the other coordinates to zero. Cramer's rule gives \(v((u_{\mathrm{hi}})_j)\ge b-C_0\) for every coordinate. Every high-group form annihilates \(u-u_{\mathrm{hi}}\), since the basis spans that group as linear forms. Set \(\delta=b-a-D>0\) and replace \(u\) by
\[
 u'=u-u_{\mathrm{hi}}+\pi^{-\delta}u_{\mathrm{hi}}.
\]
The new vector is integral because \(b-C_0-\delta=a+D-C_0\ge a+1\). Every low-group form keeps its old valuation because its difference is a linear combination of coordinates with valuation greater than \(a\). Every finite high-group valuation falls by \(\delta\), and every zero evaluation in that group remains zero. Thus the gap becomes \(D\), and all other successive gaps are preserved.

In (1), the comparison between \(v(F_{ij})\) and either term on the right is unchanged when both finite valuations come from one group, since they were translated by the same amount. Across the gap their order after adding any shift between zero and \(A_0\) is unchanged, since the new gap is greater than \(A_0\). Infinite valuations cause no change to the tests. Thus every compression retains (1) and retains nonzero values of all \(\ell_i\). Repeat until every successive finite gap has size at most \(D\). All finite listed valuations are then at most
\[
 W=(m-1)D.
\]
The residue of this vector modulo \(\pi^{W+A_0+1}\) preserves each finite valuation and each comparison in (1). A previously infinite valuation of \(F_{ij}\) may become finite, but it remains at least \(W+A_0+1\), which exceeds every right-hand threshold. This gives an explicit finite local test by enumeration of residues in \((\mathbb Z/\pi^{W+A_0+1})^d\).

If all such local tests pass, combine the corresponding residues of the coordinate vector by the Chinese remainder theorem. The resulting \(u\in\mathbb Z^d\) has the required nonzero \(\ell_i(u)\) and valid comparisons at each \(\pi\mid Q\). Outside these primes the earlier automatic divisibility applies. Thus there is a compatible integer \(M\). When \(Q=1\), it is enough to choose an integer vector outside the finitely many hyperplanes \(\ell_i=0\). For example use \((1,t,\ldots,t^{d-1})\) and test \(t=0,\ldots,m(d-1)\); each nonzero form excludes at most \(d-1\) of these integers. This also handles \(d=1\).

The combined residue modulus has polynomial bit length because \(W+A_0+1\) is polynomial in the input length and \(\sum_{\pi\mid Q}\log_2\pi\le\log_2 Q\). The integer vector \(u\) can be taken with all coordinates bounded by that modulus. The combined modulus for \(M\) divides \(\prod_i |q_i\ell_i(u)|\), so a nonzero \(M\) can also be chosen with polynomial bit length. Hence the resulting denominators \(\mu_i\) have polynomial bit length. A verifier checks them directly in \(Er=0\) by exact rational arithmetic and verifies their congruences. It needs no factorization of \(Q\). Deterministic factorization by trial division and finite residue enumeration would suffice for the elementary decision procedure. The earlier homogeneous reduction uses the same CRT and primal valuations and then delegates local nonemptiness to the first-order theory of \(\mathbb Q_\pi\); the finite modulus gives the stronger effective bound. [Earlier RLA reduction, Result 2](https://github.com/Dugongue/MathProofs/blob/45a546528d6317687c5fe2be0ccf047efd9897f7/NonsplitCubePairings/ReciprocalArithmeticAndBarrier.md)

**Hardness with modulus three.** Take a positive one-in-three formula. Define a linear subspace \(V\) by the following coordinates, with \(u_0,u_1,\ldots,u_s\) free:
\[
 \ell_0=u_0,\qquad \ell_i=u_i,\qquad \ell_i'=u_0+3u_i,
 \qquad \ell_C=\sum_{i\in C}u_i .
\]
Since the list contains all the free variables themselves, this subspace is directly given by integer linear equations \(Er=0\). Require \(\mu_0,\mu_i',\mu_C\equiv1\pmod 3\). Each \(\mu_i\) is an unrestricted nonzero integer. For any solution \(r=\ell(u)/M\), the congruences on \(\mu_0,\mu_i'\) give
\[
 (u_0+3u_i)/u_0=\mu_0/\mu_i'\equiv1\pmod3
 \quad\text{in } \mathbb Z_3.
\]
Thus \(u_i/u_0\in\mathbb Z_3\). Integrality of \(\mu_i=M/u_i\) and the fact that \(M/u_0=\mu_0\) is a \(3\)-adic unit give \(v_3(u_i/u_0)\le0\), so this ratio is a unit. Interpret residue \(2\) as true and residue \(1\) as false. The same calculation for \(\mu_C\) gives \(\sum_{i\in C}u_i/u_0\equiv1\pmod3\). Among triples of residues \(1,2\), this says exactly one is \(2\).

Conversely choose \(u_0=1\), and choose \(u_i=1\) or \(2\) from an accepting assignment. All listed forms are nonzero \(3\)-adic units, and \(\ell_0,\ell_i',\ell_C\equiv1\pmod3\). Take \(M\) divisible by every listed form value and congruent to \(1\) modulo \(3\). For example multiply their lcm by its inverse residue. All constraints hold. This proves NP-hardness and hence NP-completeness. [Schaefer](https://doi.org/10.1145/800133.804350)

## 2. General reciprocal arithmetic

Eliminate the rational unknowns by linear algebra. For the resulting projected integer matrix \(B'\) after denominator clearing, the set \(B'\mathbb Z^I\) has an effectively computable lattice basis of polynomial bit length. Separating membership in its rational span from integrality of its lattice-basis coordinates gives linear equations in \(r\) and constraints \(g_j-\psi_j(r)\in\mathbb Z\). Lattice bases, projections and integral lifts in this step can be computed with Smith or Hermite normal forms. The bounds used below concern the bit length of the original rational inputs and of the guessed integers. [Kannan–Bachem](https://doi.org/10.1137/0208040)

Because each \(r_i=1/\mu_i\) satisfies \(\lvert r_i\rvert\le1\), the integers \(g_j-\psi_j(r)\) have polynomial bit length. Guess them, and clear the denominators of the resulting linear system to get \(E r=h\) with integer entries of polynomial bit length. Keep \(E\) fixed during the following descent. Let \(A_1\ge1\) bound the sum of absolute coefficients on each row, and let \(P\) be the product of absolute values of denominators already fixed, with initial value one. Any nonzero residual right-hand entry has absolute value at least \(1/P\). Its row therefore forces some remaining \(\mu_i\) to satisfy
\[
 \lvert\mu_i\rvert\le A_1P.
\]
A branch in which that row has no remaining nonzero coefficient is infeasible. Otherwise choose the indicated variable and its value, enforce its progression, substitute it and continue. On every feasible path one can follow choices from a solution. The product bound obeys \(P_{\mathrm{new}}\le A_1P^2\), hence after \(k\) choices \(P\le A_1^{2^k-1}\). This gives an exponential bound on bit length since \(k\) is at most the number of reciprocal variables. When all residual right-hand entries vanish, use the polynomial witness bound from Section 1 on the remaining submatrix. For an empty residual system there is just the final equality check. After the reciprocal values have been fixed, rational and integral back-substitution gives original \(a,t\) of bit length polynomial in the resulting data size. Thus all needed bits are at most exponential in the original input length. Guessing and checking them by exact arithmetic gives NEXP membership. This argument bounds the inhomogeneous recursion even when its successive nonzero residuals have very small magnitude.

## 3. All-lattice F1 bounds and hardness

**Upper bound.** Work in standard rational dual-number coordinates. Fix \(N\) with \(N\mathbb Z^2\subseteq L_i\subseteq N^{-1}\mathbb Z^2\) for each slot. All lattices are fixed for the complexity assertion. Every domain in an input has an effective rational point and direction or an explicitly given point, with binary coefficients.

Guess the zero-divisor pattern \(n_v=0\) and, within it, the pattern \(x_v=0\). A scalar-varying line with \(n_v=0\) gives at most one point, and a free slot with \(n_v=0\) is its vertical lattice. With at least two zero divisors an edge value is always zero. With exactly one, say \(x\), the value is \(b_x n_y n_z\). A zero label forces \(x=0\). For a nonzero label, if \(x\) was originally scalar-varying then the other two scalar values are fixed and this edge fixes \(b_x\). Otherwise at most one of the other two scalar parts can vary. If one does, say \(n_y\), the equation fixes the nonzero integer product \((N b_x)(N n_y)\). Each of its factors has polynomial bit length, so they can be guessed. If both scalar parts are fixed the equation again fixes \(b_x\). A whole slot lattice with scalar part now fixed can be restricted to its resulting affine lattice by elementary integer linear algebra. The zero-divisor values left without any constraint beyond nonvanishing can be chosen with polynomially many bits.

For unit vertices put \(a_v=b_v/n_v\). After the above guesses any unit edge has a constraint of one of the forms
\[
 a_x+a_y+a_z=0,\qquad
 a_x+a_y+a_z=\frac{c_e}{\nu\,n_x},
\]
where in the second form \(x\) is the only scalar-varying vertex and \(\nu=n_yn_z\ne0\) is fixed. A nonzero edge with all three scalars fixed just has a constant right-hand side. A scalar-constant line contributes a slope affine in an integer parameter. A scalar-varying line has \(b_v=\kappa n_v+\beta\), so its slope is \(\kappa+\beta/n_v\), and \(Nn_v\) ranges over an integer progression. These descriptions also cover pinned points as constants.

A free unit vertex with only zero labels can use any rational slope \(a_v\). Choose its scalar part to be \(N\) times a denominator of \(a_v\), placing the vector in \(N\mathbb Z^2\). For a free unit vertex \(v\) on a nonzero edge, the other slopes on that edge sum to an affine rational expression \(A_e(t)\) in integer line parameters, by F1. The edge determines
\[
 b_v=c_e/\nu-A_e(t)n_v .
\]
In the coordinates \(\mu_v=Nn_v\), \(N b_v=Nc_e/\nu-A_e(t)\mu_v\), actual lattice membership is equivalent to finitely many polynomial congruences on the integer parameters and \(\mu_v\). Explicitly, clear a common denominator \(D_0\) from the expression for \(Nb_v\), require its integer numerator to vanish modulo \(D_0\), and impose the integer linear congruences defining the lattice \(N L_i\) on the resulting quotient. This can be checked modulo \(D_0 M_0\), where a fixed \(M_0\) satisfies \(M_0\mathbb Z^2\subseteq N L_i\). A common modulus for all these tests has polynomial bit length. Guess a residue for each integer parameter and each \(\mu_v\) modulo that modulus, check the congruences on the representatives, and substitute the parameter progressions. All remaining equations are rational linear equations in rational slopes, integer line parameters, and the reciprocals of nonzero denominator variables in progressions. They give a polynomial-size RLA system after polynomial-bit guesses. Other nonzero edges that use the same free vertex remain in the system and enforce consistency of its readout.

Theorem 2 now bounds an F1 witness by exponentially many bits. Reconstructing each free vector from its slope or its specified nonzero edge preserves that bit bound. Guessing and verifying the original cube instance therefore gives NEXP membership. This argument makes explicit the congruence reduction behind the published F1 decision proof. It uses F1 on the original domains, before any branch shrinks them. [Earlier F1 reduction, Result 3](https://github.com/Dugongue/MathProofs/blob/45a546528d6317687c5fe2be0ccf047efd9897f7/NonsplitCubePairings/ReciprocalArithmeticAndBarrier.md)

**Standard-lattice hardness.** Use a scalar-constant register \((1,t)\) and a scalar-varying register \((s,1)\) in distinct slots. A zero edge with the fixed third vector \((1,0)\) reads \(1+st=0\). Its only integer solutions are \(t=\pm1\), \(s=-t\). On scalar-constant registers a zero edge with \((1,0)\) imposes negation across slots. Two such edges through a fresh intermediate register make an equality copy between any pair of slots. A clause on three copied registers reads the sum of their \(t\)-values. Interpret \(-1\) as true and require sum \(1\). Exactly one of three signs is then \(-1\). All nonzero edges in this reduction involve only scalar-constant variables. Its explicit-domain edge alphabet is \(\{0,1\}\).

**Arbitrary lattices.** Write \(\beta_i,\gamma_i>0\) for the primitive vertical and horizontal periods in slot \(i\). Choose a common positive integer \(M\) with \((M\beta_i,0)\in L_i\) and \(K_i=M\beta_i/\gamma_i\in\mathbb Z_{>0}\) for all slots. A scalar-constant register in slot \(i\) is \((M\beta_i,\beta_i t)\) with \(t\in\mathbb Z\). Its slope is \(t/M\), the same convention in every slot. Zero edges with scalar pins give negation and copies, and edge labels on three such registers prescribe their integer parameter sum after multiplying by a fixed nonzero factor. In particular a shift to \(t+c\) can be realized using a negation copy and a two-register linear equation with a pinned scalar. All coordinates and labels in these tests are values in the fixed transformed integral lattices.

For a register in slot \(i\), take a fresh helper in a different slot \(j\) with domain \((\gamma_j s,\beta_j h)\), where \(h\) is a fixed integer. Zero against these two vertices and a scalar pin in the third slot gives
\[
 s t=-K_j h.
\]
For \(h=1\) this restricts \(t\) to the signed divisors of \(K_j\). For each such divisor \(t\ne\pm1\), choose a distinct prime \(\pi_t\) not dividing \(K_j(t-1)(t+1)\). Use the CRT to fix an integer \(c\ne\pm1\) with \(\pi_t\mid c+t\) for all unwanted divisors. Now use a shifted register with value \(t+c\) and the same helper test with \(h=\operatorname{lcm}(|c-1|,|c+1|)\). Its effect is \(t+c\mid K_j h\). Both desired signs pass. For every unwanted divisor, \(\pi_t\) divides \(c+t\) and divides neither \(K_j\) nor \(c-1,c+1\). It therefore causes failure. If \(K_j=1\) the first helper suffices. A shifted value zero cannot satisfy the second nonzero right-hand product. This leaves precisely the two signs. The shifts, choice of primes and all pin values are fixed for each cube. Use the same equality copies and clause labels as for the standard lattice, with the corresponding fixed factors. The domain directions used are the primitive periods, so the lines are saturated. All nonzero edges still involve only scalar-constant vertices. This proves NP-hardness for every indicated dual-number cube and remains inside F1.

## 4. Exact bounded witnesses in the standard cube

For an exact counting refinement, use the standard \((1,t)\) sign restriction and put \(b=(t+1)/2\) on an additional scalar-constant register by linear equations and copies. Thus \(b\in\{0,1\}\), and all Boolean restrictions have unique helper values. Across scalar-constant registers one edge prescribes a ternary sum, and sign copies implement signed linear equations of constant arity using intermediate partial sums with uniquely determined values. Boolean NOT is \(x+z=1\). For Boolean AND, use three Boolean slack variables and impose
\[
 s_1=x-z,\qquad s_2=y-z,\qquad s_3=z-x-y+1.
\]
The first two inequalities from these slack bits give \(z\le x,y\). The last gives \(z\ge x+y-1\). Conversely an AND gate forces all three slack values uniquely in \(\{0,1\}\). To implement the last equation use \(w=x+y\) and one signed sum. All intermediate values and their sign copies have absolute value at most two. These gates simulate a Boolean circuit, and a final pin accepts precisely output \(1\). The assignment of every auxiliary vector is unique once the input bits are supplied. Fix the coordinate frame and include one marker vector \((0,2)\). Hence every witness of this construction has height two in the normalized frame, and there is a bijection with the accepting input assignments. This proves parsimonious \(\#\mathrm P\)-hardness of normalized fixed-height counting on this subfamily. Membership follows by guessing box coordinates and verifying the observations.

Place the input-bit registers first in the coordinate tie order. Then the least normalized witness in its minimum-height box selects the lexicographically first satisfying assignment. Prefix-existence queries on the fixed box are in NP. The usual reduction from lexicographic satisfiability search gives \(\mathrm{FP}^{\mathrm{NP}}\)-completeness under metric reductions, with failure on infeasible instances. Thus an exact canonical witness result already occurs within F1 and does not use unbounded general cube arithmetic. [Krentel](https://doi.org/10.1016/0022-0000(88)90039-6)

## Comparison and scope

The pinned repository release identifies F1 as decidable and leaves its hardness open. Its other NP-complete register subclass permits nonzero labels with two scalar-varying vertices. The Boolean gadget above places the restriction on a zero label and works in F1 itself. The prior double-exponential witness chain uses nonzero labels on at least two scalar-varying variables and does not imply the same lower bound for F1. The real-quadratic unit and free-vertex analysis concerns the nonsplit field case, whose scalar algebra has no dual-number nilpotent direction. The F1 arguments here apply to dual numbers. The affine-line tests used in the earlier reduction cut a rational affine line intersected with the slot lattice. That is the saturated affine lattice, so an arbitrary given nonsaturated progression needs its own congruence or an additional gadget. The F1 upper bound treats explicit domains directly, and the all-lattice hardness uses saturated lines. [Release summary](https://github.com/Dugongue/MathProofs/blob/45a546528d6317687c5fe2be0ccf047efd9897f7/NonsplitCubePairings/README.md) · [Axis-register class](https://github.com/Dugongue/MathProofs/blob/45a546528d6317687c5fe2be0ccf047efd9897f7/NonsplitCubePairings/DualNumberDecidableClasses.md) · [Gadgets and witness size](https://github.com/Dugongue/MathProofs/blob/45a546528d6317687c5fe2be0ccf047efd9897f7/NonsplitCubePairings/GadgetsAndWitnessSize.md) · [Real quadratic units](https://github.com/Dugongue/MathProofs/blob/45a546528d6317687c5fe2be0ccf047efd9897f7/NonsplitCubePairings/RealQuadraticUnits.md) · [Reciprocal arithmetic and barriers](https://github.com/Dugongue/MathProofs/blob/45a546528d6317687c5fe2be0ccf047efd9897f7/NonsplitCubePairings/ReciprocalArithmeticAndBarrier.md) · [Affine-line tests, Result 2](https://github.com/Dugongue/MathProofs/blob/45a546528d6317687c5fe2be0ccf047efd9897f7/OneValuePairingExtensions/ArityAndOutputs.md#result-2-affine-lines-are-cut-out-by-finitely-many-one-value-tests)
