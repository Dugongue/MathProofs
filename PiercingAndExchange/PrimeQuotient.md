# Stone–Weierstrass by prime quotients and hereditary subalgebras

Let $B\subseteq A$ be a norm-closed self-adjoint subalgebra of a complex $C^*$-algebra. Write $P(A)$ for the pure state space. Suppose $B$ separates $P(A)\cup\{0\}$, in the sense that no two distinct members have identical restrictions to $B$. There are no countability or unit assumptions. This is the hypothesis in the [Kaplansky problem, ProofAtlas 434, edition 36 status 6](https://www.proofatlas.ai/data/open-problems/top500-v36-status-6.json).

For an ideal $I$ of $A$ write $A_I=A/I$ and $B_I=(B+I)/I$. Ideals are closed and two-sided. For $h\geq0$ write $\operatorname{her}_C(h)=\overline{hCh}$ if $h\in C$. A prime ideal is proper and its quotient has no two disjoint nonzero ideals.

**Theorem 1.** Suppose that for every prime ideal $I$ of $A$ there is **one** nonzero positive $h\in B_I$ such that at least one of

$$
 \operatorname{her}_{B_I}(h),\qquad
 \operatorname{her}_{A_I}(h)/\operatorname{her}_{B_I}(h)
$$

is separable, the second space being a Banach quotient. Then $A=B$. In particular this holds if every nonzero prime quotient of $B$ contains a nonzero separable hereditary subalgebra.

The separability input is [Teng Zhang, On the Stone–Weierstrass problem, Theorem 1.2](https://hexagonmath.org/pdf/2611.01252v1), a preprint. Its conclusion applies directly when $B$ or $A/B$ is separable. We apply it only after selecting the quotient and the corner. The argument for that selection, including the following equality of matrix distances, does not use the preprint.

**Theorem 2.** Fix $n\geq1$, $x\in M_n(A)$ and put

$$
 d_I(x)=\operatorname{dist}(x+M_n(I),M_n(B_I)).
$$

Then for any ideals $I,J$,

$$
 d_{I\cap J}(x)=\max(d_I(x),d_J(x)).
$$

If $d_0(x)>0$, it is attained at a prime ideal $I$ with the following property. No nonzero positive $h\in B_I$ has $\operatorname{her}_{A_I}(h)=\operatorname{her}_{B_I}(h)$. Each of these hereditary inclusions still separates pure states and zero.

Thus one can locate any failed approximation at a single prime quotient on which *every* nonzero hereditary cut from the smaller algebra remains proper. A criterion that forces equality at just one cut suffices there.

## Passing the separation hypothesis

We use standard facts on pure states, irreducible representations and approximate identities, as in G. K. Pedersen, *C∗-Algebras and Their Automorphism Groups*, and give the pertinent details.

In an irreducible representation $\pi$ of $A$, every unit vector gives a pure state. Two orthogonal unit vectors give distinct states, by weak operator density in $\mathcal B(H_\pi)$. If $\pi(B)$ had a nontrivial reducing subspace, choose unit vectors $\xi,\eta$ on opposite sides. Then $(\xi\pm\eta)/\sqrt2$ would give orthogonal unit vectors with identical $B$-states. Moreover $\pi(B)\ne0$ by separation from zero. Thus $\pi(B)$ acts irreducibly and nondegenerately, and every pure state restricts to a pure state of $B$.

Every pure state of $B$ has a pure extension to $A$. Indeed its positive contractive extensions form a nonempty compact face of the positive dual unit ball, using positive Hahn–Banach extension, extremality and norm one. An extreme point of this face is pure. There is only one such extension by separation, so the face is a singleton by Krein–Milman. Every quotient inclusion $B_I\subseteq A_I$ has the same separation property by pullback of pure states.

For $0\leq h\in B$ let $H=\operatorname{her}_A(h)$ and $D=\operatorname{her}_B(h)$. Every pure state of $H$ has a pure extension to $A$ as above. For $e_k=h(h+1/k)^{-1}$ in $D$, a state extension $\phi$ satisfies $\phi(e_k)\to1$, since $(e_k)$ is an approximate identity of $H$. By Cauchy–Schwarz, $\phi(b)=\lim_k\phi(e_k b e_k)$ for every $b\in B$, and $e_k b e_k\in D$. Thus agreement on $D$ would force agreement of the extensions on $B$, hence equality. Separation from zero follows from the same approximate identity.

## Ideals and approximation from within the smaller algebra

For an ideal $I\subseteq A$ put $J=B\cap I$. If a pure state of $A$ vanishes on $J$, its pure restriction to $B$ factors through $B_I\cong B/J$. A pure extension to $A_I$, pulled back to $A$, agrees on $B$. Hence the original state vanishes on $I$. By taking the weak-star closed face of positive functionals of norm at most one vanishing on $J$, the same implication holds for all positive functionals. Indeed every extreme point is zero or a pure state of $A$.

It follows that every positive contractive approximate identity $(e_\lambda)$ of $J$ is one for $I$. Otherwise for some $y\in I$ we can pass to a subnet and choose positive functionals $\phi_\lambda$ of norm at most one with

$$
 \phi_\lambda((1-e_\lambda)yy^*(1-e_\lambda))\geq c>0.
$$

A weak-star cluster point of $a\mapsto\phi_\lambda((1-e_\lambda)a(1-e_\lambda))$ vanishes on $J$ and is positive on $yy^*$, a contradiction. This proves left approximation, and taking adjoints gives right approximation. All expressions with $1$ may be read in the unitization.

In particular $I$ is generated by $B\cap I$. Conversely for an ideal $J\subseteq B$ the ideal $K$ generated in $A$ satisfies $K\cap B=J$. To see this, pull a pure state of $B/J$ back to $B$ and extend purely to $A$. In the associated irreducible representation the cyclic vector is killed by $J$, and hence so is the dense space generated by $B$ from that vector. The representation kills $K$. All pure states of $B/J$ therefore vanish on the image of $B\cap K$, which proves the equality. We have inverse order isomorphisms of the two ideal lattices, so prime ideals correspond.

We may also choose the approximate identity in $B\cap I$ quasicentral for $A$. Indeed in every nondegenerate representation of $A$ the original approximate identity of $I$ converges strongly to the projection onto the closed space generated by $I$. That projection commutes with the representation. Thus for a finite list $a_j\in A$ the tuple $([e_\lambda,a_j])_j$ tends weakly to zero in a finite product of copies of $A$, by the vector functional description in the universal representation. Convex combinations from every tail have arbitrarily small tuple norm by Hahn–Banach separation. Direct the choices by finite lists, tolerances and tails. The resulting net still approximates $I$ and lies in $B\cap I$.

## Pasting two approximations

Pass to $A/(I\cap J)$, so the two image ideals have zero intersection and annihilate each other. The inequality from left to right in Theorem 2 follows by contractivity. For the reverse inequality fix $c>\max(d_I(x),d_J(x))$. Choose $b_1,b_2\in M_n(B)$, $y_1\in M_n(I)$ and $y_2\in M_n(J)$, with

$$
 \|x-b_i-y_i\|<c\qquad(i=1,2).
$$

Choose the quasicentral approximate identity in $B\cap I$ just constructed. Regard $e=e_\lambda$ as a diagonal matrix and put $u=(1-e)^{1/2}$ and $v=e^{1/2}$. Both commute asymptotically with $x$ by polynomial approximation. The operation

$$
 (z_1,z_2)\longmapsto uz_1u+vz_2v
$$

is a contraction for the maximum norm, being compression by the isometry with entries $u,v$. It sends $(x,x)$ to $x+o(1)$ and $(b_1,b_2)$ into $M_n(B)$. Also $uy_1u\to0$ and $vy_2v=0$. Consequently the distance from $x$ to $M_n(B)$ is at most $c$. This proves the max formula.

## Isolating an approximation failure

Suppose $d_0(x)>0$. Among ideals preserving $d_0(x)$ take a maximal one $I$ by Zorn's lemma. A chain has upper bound the closure of its union since a strict improvement in the quotient norm can be witnessed up to an arbitrarily small error by a matrix in one member of the chain. The max formula shows $I$ prime. In the quotient, every nonzero ideal strictly decreases the distance. In particular there can be no nonzero ideal of $A_I$ contained in $B_I$, since quotienting by such an ideal would preserve the distance.

Write $C=A_I$, $D=B_I$. If $\overline{hCh}=\overline{hDh}$ for $0\ne h\in D_+$, let $L$ be the ideal generated by $h$ in $D$, and $K$ the one generated in $C$. By ideal correspondence $L=K\cap D$, and $LCL\subseteq L$ by approximating its two outer factors with finite sums of products $d_1 h d_2$. Indeed $hCh\subseteq\overline{hDh}\subseteq L$. An approximate identity of $L$ approximates $K$, so every element of $K$ is a norm limit of elements of $LCL$. This gives $K\subseteq D$, the excluded possibility. This proves Theorem 2.

Under the hypotheses of Theorem 1 use the specified $h$ at this prime ideal. Zhang's theorem applied to the hereditary inclusion forces equality, contradicting Theorem 2. Taking $n=1$ gives $A=B$. For the last assertion use the prime correspondence and take a nonzero positive element of the separable hereditary subalgebra, whose own hereditary subalgebra lies inside it.

## Example and scope

Take $B=\mathcal K(H)\otimes D$, where $H$ is nonseparable and $D$ is the separable infinite tensor product of $2$-by-$2$ complex matrix algebras. This simple nonseparable algebra has a nonzero separable corner obtained with a rank-one projection on $H$. Simplicity follows by taking matrix entries of a nonzero ideal with respect to an orthonormal basis, using simplicity of $D$ on a diagonal corner, and transporting that corner by matrix units. Hence this $B$ exhausts every $A$ under the stated separation assumption without imposing any size restriction on $A/B$. The criterion also applies to arbitrary $c_0$-sums of these examples, since a prime quotient can retain at most one summand.

This is a sufficient case of the pure-state problem. It does not cover arbitrary prime quotients with no separable hereditary pieces. The prime reduction and the hereditary criterion are written arguments, with no claim of exhaustive priority or independent verification of Zhang's preprint.
