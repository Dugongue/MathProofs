# Exact recurrence for a strictly convex Hamiltonian

## Statement

There is a computable smooth autonomous Hamiltonian \(K\) on standard symplectic \(\mathbb R^4\), with a uniform positive lower bound for \(D^2K\), and one effectively open observation set \(\mathcal O\). There is a computable positive integer \(C\) such that for every \(E\in[9C/10,11C/10]\) the level \(\Sigma_E=K^{-1}(E)\) is a compact strictly convex smooth hypersurface, diffeomorphic to \(S^3\). One fixed computable scheme gives marked Cantor sections on each level, uniformly from \(E\) and the program index. Under the marking, visits to \(\mathcal O\) at arbitrarily late times realize every effective \(G_\delta\) relation on the two binary coordinates.

In particular, let \((T_t)\) be a uniformly recursive tree family on \(\mathbb N^{<\mathbb N}\) that is complete for ill-foundedness. Uniformly in \(t\), fix the first coordinate in a marked section and let the second vary. The entire space of marked starting points with arbitrarily late visits is computably homeomorphic to \([T_t]\). At the fixed computable energy \(E=C\), nonemptiness is \(\Sigma^1_1\)-complete. These conclusions hold for both Hamiltonian dynamics and the Reeb flow of the standard Liouville form restricted to \(\Sigma_E\). The Hamiltonian-time return on the marked page occurs exactly every \(2\pi\).

## Realizing the symbolic table by a planar Hamiltonian

Use the finite reversible table giving the planar recurrence theorem. The input used here is the finite list of positive diagonal determinant-one affine maps from source rectangles to target rectangles. Each of the source and target families consists of rational closed axis-aligned rectangles with positive pairwise clearance. On every marked start, the iterates are given by these branches. In the separated base expansion this follows because a branch preserves the sum of the two prefix lengths, so the product of the two coordinate scale factors is one. The checkpoint is detected by a fixed open slab \(O\) on the square. The two marked coordinates are recoverable by their separated digit intervals.

Here is a computable smooth Hamiltonian realization of any such table. Write the source and target centres as \(c_i,d_i\), and fix a rational \(R\) bigger than the circumradii of every source and target rectangle. Fix a rational \(L>1\) so that the spread centres \(Lc_i\) are pairwise at distance greater than \(10R\), and the spread centres \(Ld_i\) satisfy the same condition.

1. Translate all source centres simultaneously from \(c_i\) to \(Lc_i\) without resizing. A coordinate that separates any pair of source rectangles continues to separate them with at least its initial clearance. Each moving rectangle can therefore be given a slightly larger moving rectangular neighbourhood, with the neighbourhoods pairwise disjoint.
2. At the spread positions, reshape each rectangle to its target dimensions by a positive diagonal path of determinant one. If the first scale factor of the prescribed map is \(s_i>0\), interpolate that factor from \(1\) to \(s_i\) and use its reciprocal in the other coordinate. The moving rectangle stays within radius \(R\) of its fixed centre.
3. First move the resulting boxes one at a time to rational parking centres separated by more than \(10R\) from each other and from both sets of spread centres. Then move them one at a time to their designated spread target centres. At each move the stationary centres are pairwise separated by more than \(10R\). The complement of the closed radius-\(3R\) disks about them is path connected, and both endpoints of the move lie in this complement. A rational polygonal path with positive clearance from all the disks can be found by enumerating paths and checking squared distances of their segments to the centres. The moving box then has a cutoff neighbourhood disjoint from the stationary boxes.
4. Translate the spread targets simultaneously back to \(d_i\). The coordinate clearance is bounded below by the original target clearance.

Parametrize every segment and reshaping with standard computable smooth time changes flat at both endpoints. Reserve a time interval in one period for these motions and use zero velocity on a phase collar of \(0\in\mathbb R/(2\pi\mathbb Z)\). For each active box, in a neighbourhood of its moving image the required velocity is affine with linear part \(\dot A_i A_i^{-1}\), where \(\det A_i=1\). Its divergence is zero. Thus \(-\iota_V(dx\wedge dy)\) is a closed affine one-form, with a polynomial primitive of degree at most two obtained by integration along straight radial segments from the box centre. Multiply the primitive by a smooth cutoff equal to one near the moving box and supported in its chosen neighbourhood. The finite sum of these localized Hamiltonians has the required velocity on every active box and leaves the stationary boxes fixed. Uniqueness of the trajectory through each point of a box gives the prescribed affine action at the end of the period. The product of the motions has exactly the specified diagonal linear parts and centres. All cutoffs, affine paths and derivative bounds are computable, and their supports fit in a fixed disk.

Write the resulting \(2\pi\)-periodic Hamiltonian as \(H_\theta\). It vanishes on a neighbourhood of phase zero. Its \(2\pi\)-return map \(F\) agrees with the table on all marked orbits, including the branch on every subsequent step. The realization only uses the finite table and its marked symbolic action.

## A uniformly strictly convex autonomous suspension

Use coordinates \(z,w\in\mathbb R^2\), with \(\omega=dx_1\wedge dy_1+dx_2\wedge dy_2\) and the convention \(\iota_{X_K}\omega=-dK\). Write \(a=|w|^2/2\) and \(\theta=\arg w\) away from \(w=0\), so that the second summand of \(\omega\) is \(da\wedge d\theta\). Let \(R_\psi\) denote planar rotation through angle \(\psi\). Choose an integer
\[
\kappa>2+2\sup_{\theta,z}\|D_z^2 H_\theta(z)\|,
\qquad
q(z)=\frac{\kappa}{2}|z|^2,
\qquad
U(\theta,z)=H_\theta(R_{-\kappa\theta}z).
\]
Let \(\chi\) be a computable smooth function valued in \([0,1]\), supported in \((1/4,2)\) and equal to one on \([1/2,3/2]\). Define
\[
K(z,w)=a+q(z)+\chi(a/C)U(\theta,z).
\]
The perturbation is zero near \(w=0\), so this defines a computable smooth function everywhere.

The \(zz\) block of the Hessian of \(K\) is at least \(\kappa I/2\). Fix \(\kappa\) before choosing \(C\). Wherever the perturbation or its derivatives are supported, \(|w|\) is comparable to \(\sqrt C\). The derivatives of \(\theta\) in a local angular chart satisfy \(\|D_w\theta\|=O(C^{-1/2})\) and \(\|D_w^2\theta\|=O(C^{-1})\), uniformly on that support. The first and second \(w\)-derivatives of \(\chi(a/C)\) have those same bounds. Uniform bounds for the derivatives of \(U\) are computable and independent of \(C\). Thus the mixed Hessian block is \(O(C^{-1/2})\), and the correction to the \(ww\) block \(I\) is \(O(C^{-1})\). Choose \(C\) effectively so that the operator norm of the symmetric matrix made of these error blocks is less than \(1/2\). Then \(D^2K\ge I/2\) globally.

The perturbation is bounded and vanishes near the origin, so \(K\) is proper with \(K(0)=0\) and \(dK(0)=0\). Strict convexity gives a unique minimum and no other critical point. Along every ray from the origin the derivative of \(K\) is strictly positive away from the origin. Each positive level is smooth and compact and bounds a strictly convex body. Smooth radial projection identifies it with \(S^3\).

## The exact return and observation

Choose a disk of radius \(R_0\) containing the planar marks and the support of the entire planar isotopy in its interior. The planar vector fields vanish on a collar of this disk, so it is invariant. Increase \(C\) if needed to guarantee \(|q(z)|+|U(\theta,z)|<C/8\) for \(|z|\le R_0\). For \(E\in[9C/10,11C/10]\) use the phase-zero page map
\[
s_E(z)=\bigl(z,(\sqrt{2(E-q(z))},0)\bigr).
\]
This lies in \(\Sigma_E\) because \(H_\theta=0\) near phase zero. Its inverse on its image is projection onto \(z\).

For an initial marked \(z_0\), let \(y(\theta)\) solve the planar time-dependent equation \(\dot y=X_{H_\theta}(y)\) with \(y(0)=z_0\). Set \(z(\theta)=R_{\kappa\theta}y(\theta)\) and \(a(\theta)=E-q(z(\theta))-U(\theta,z(\theta))\), with \(w(\theta)=\sqrt{2a(\theta)}(\cos\theta,\sin\theta)\). The inequalities ensure \(a(\theta)/C\in(1/2,3/2)\) along this path. There \(K=a+q+U\), so Hamilton's equation gives \(\dot\theta=1\), and the rotation generated by \(q\) makes the \(z\)-equation in rotating coordinates exactly the equation for \(y\). The \(a\)-equation follows from differentiating \(K=E\), since the \(z\)-direction derivative of \(q+U\) along its Hamiltonian field vanishes. This proves that the prescribed path is the actual \(K\)-trajectory by uniqueness. Because \(\kappa\) is an integer, the first phase-zero return is in Hamiltonian time \(2\pi\) and is
\[
s_E(z_0)\longmapsto s_E(F(z_0)).
\]

Extend the planar observation slab \(O\) to an open slab in \(\mathbb R^2\) with the same intersections with the symbolic carrier. Fix a nonempty open phase interval \(J\) in the zero collar immediately after phase zero. Define the open set, independently of energy, by
\[
\mathcal O=\{(z,w):w\ne0,\ \arg w\in J,\ R_{-\kappa\arg w}z\in O\}.
\]
Its open conditions are computably given. During \(J\) the rotating coordinate is constant. Thus the trajectory starting at \(s_E(z_0)\) visits \(\mathcal O\) at arbitrarily late times exactly when \(F^n(z_0)\in O\) for infinitely many \(n\). This equivalence holds pointwise for every witness coordinate and rules out extra visits from the intervening motion.

Let \(\lambda=\frac12\sum_{j=1}^2(x_j\,dy_j-y_j\,dx_j)\). The radial Liouville vector field \(Y\), defined by \(\iota_Y\omega=\lambda\), satisfies \(dK(Y)>0\) on \(\Sigma_E\) by the positive radial derivative. Thus \(\alpha_E=\lambda|_{\Sigma_E}\) is contact, and \(\lambda(X_K)=dK(Y)>0\). The Reeb field is \(X_K/\lambda(X_K)\) on \(\Sigma_E\). Its time change is bounded above and below by positive constants on the compact level. Arbitrarily late visits are identical for the two flows.

## Exact fibres and degree

For a uniformly recursive tree \(T_t\), use the planar program that ignores the first tape and reads the witness tape in unary delimiter coding
\[
(b_0,b_1,\ldots)\longmapsto 0^{b_0}1\,0^{b_1}1\cdots.
\]
At every completed block it tests the decoded prefix for membership in \(T_t\). The checkpoint is visited infinitely often exactly when there are infinitely many completed blocks and every decoded prefix is in \(T_t\). Apply the phase-zero embedding \(s_E\) to the corresponding marked section. The result gives precisely the full marked fibre, with the computable inverse obtained by projecting onto \(z\), reading the separated Cantor digits, and stopping at the requested delimiter. The same argument transports arbitrary effectively closed relations in the first input and the Baire-space witness, with the maps commuting with the first input.

The recurrence predicate on the two Cantor coordinates is effective \(G_\delta\) because it requires that for every \(N\) some \(n\ge N\) has \(F^n(z_0)\in O\). Projection along the witness coordinate is effective analytic. The tree reduction gives \(\Sigma^1_1\)-completeness of nonemptiness for computable section indices at energy \(C\). The homeomorphisms hold also for empty fibres. In a single program the first tape can instead be the characteristic function of an arbitrary coded tree. Each new witness prefix queries its designated bit on the first tape. This gives the usual analytic-complete projection on the closed Cantor space of tree codes.

Among autonomous Hamiltonian flows on compact regular energies in a Euclidean symplectic space, ambient dimension four is minimal for this non-Borel projection behaviour with continuous product markings on two Cantor spaces. In dimension two a compact regular level is a finite union of circles, and the nonvanishing Hamiltonian flow on each circle is periodic. The recurrent subset for any open observation is the union of the components meeting it, hence clopen in that level. The pulled-back relation is then clopen in the product, and its projection is clopen by compactness of the second Cantor factor and openness of projection.

The Reeb result also gives a fixed stationary Euler flow for a smooth metric on the same energy surface. Choose a metric on \(\ker\alpha_E\) with area form \(d\alpha_E\) and make the Reeb field unit and orthogonal to that plane. Its metric dual is \(\alpha_E\), and the volume form is \(\alpha_E\wedge d\alpha_E\). It follows that \(\operatorname{curl} R=R\), \(\operatorname{div}R=0\), and \(\nabla_RR=0\). Thus the Reeb trajectories are unit-speed geodesics of this metric and the steady Euler equations hold with constant pressure. The witness spaces above refer to the specified marks in these flows.

## Comparison with previous work

Cardona, Miranda, Peralta-Salas and Presas realize area-preserving disk maps as Reeb return maps and construct Turing-complete stationary Euler fields on \(S^3\). Cieliebak, González-Prieto and Miranda realize partial computable functions on \(\mathbb N\) through Reeb return maps. The conclusion here concerns the entire marked infinite-witness fibre for one observation set, with \(\Sigma^1_1\)-complete nonemptiness on strictly convex standard-symplectic levels and an exact Hamiltonian return clock. [Reeb suspension and Euler flows](https://arxiv.org/pdf/2012.12828#page=4), [Computable functions as Reeb flows](https://arxiv.org/abs/2607.10022)

Miranda and Ramos give an exact planar billiard simulation for finitely supported tapes. The argument above uses an autonomous smooth Hamiltonian and its characteristic Reeb flow. [Two-dimensional billiards are Turing complete](https://doi.org/10.1073/pnas.2614500123)
