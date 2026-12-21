# Two Banach-space criteria for the pure-state Stone–Weierstrass problem

**Theorem.** Let $B$ be a norm-closed self-adjoint subalgebra of a complex $C^*$-algebra $A$, separating the pure states of $A$ and zero. Let $X=A/B$ be the Banach quotient. Each of the following hypotheses suffices for $A=B$.

1. $X$ is Asplund, meaning that every separable closed subspace has separable dual.
2. $X^*$ contains no complemented subspace isomorphic to $\ell^1(\omega_1)$, where $\omega_1$ is the first uncountable ordinal.

In particular $A=B$ if $X$ contains no isomorphic copy of $c_0$. Neither a common unit nor a density bound is required.

The two main conditions address different aspects of the quotient. For example $c_0(\omega_1)$ is Asplund and its dual is $\ell^1(\omega_1)$. Conversely there are non-Asplund spaces with no $c_0$, such as $\ell^1$. These comparisons concern the abstract Banach-space conditions only.

We use [Teng Zhang, *On the Stone–Weierstrass problem*, Proposition 4.2](https://hexagonmath.org/pdf/2611.01252v1) for separable unital algebras. Zhang's Theorem 1.2 also treats separable $B$ or separable $A/B$. The present argument extends the idea of making a separable reduction from Section 5 of that preprint. The main difference is that quotient functionals need only vanish on the atomic summand of the **smaller** bidual after restriction. To achieve this, we preserve absence of pure vector states in countably many specified cyclic representations. The general [Kaplansky problem, ProofAtlas 434](https://www.proofatlas.ai/data/open-problems/top500-v36-status-6.json), remains outside these criteria. The dependence on Zhang's preprint is explicit.

## 1. Atomic and diffuse parts

First assume $A,B$ have a common identity. For a $C^*$-algebra $D$ let $z_D$ be the central projection in $D^{**}$ supporting the atomic summand, the direct product of the type I factors belonging to the inequivalent irreducible representations. We regard elements of $D^*$ as normal functionals on $D^{**}$. Inclusions of $C^*$-algebras induce normal injective bidual homomorphisms. Call a functional diffuse if it vanishes on $z_D D^{**}$.

Under the separation hypothesis,

$$
 z_A=z_B,\qquad z_A A^{**}=z_B B^{**}.
 \tag{1}
$$

This is the atomic summand identity used in Zhang, equation (39), citing Bunce and Chu. Here is the argument. In an irreducible representation of $A$, two unit vectors on opposite sides of a nontrivial reducing projection for $B$ would yield, by their normalized sum and difference, distinct pure states of $A$ with identical restriction to $B$. Thus restrictions of irreducible representations remain irreducible. Every pure state of $B$ extends uniquely to a state of $A$, since its extensions form a nonempty compact face whose extreme points are pure and separation gives at most one such point. Consequently inequivalent irreducibles of $A$ restrict to inequivalent irreducibles of $B$, and every irreducible of $B$ occurs. This gives the full atomic image of $B$ on $z_A$ by the bicommutant theorem and gives $z_A\le z_B$. Conversely, if $z_B(1-z_A)$ acted nontrivially in a faithful normal representation of $A^{**}$, its range, which reduces $B$, would carry a nonzero normal representation of the atomic summand of $B^{**}$. A unit vector in an irreducible copy for $B$ there gives a state pure on $B$, hence pure on $A$, impossible on $1-z_A$. This proves (1).

Write $q:A\to X$ for the quotient map and identify $X^*$ with $B^\perp$ by $q^*$. Every functional in $B^\perp$ is diffuse by (1) and weak-star continuity of its normal extension. We use standard bidual, support projection and GNS facts as in G. K. Pedersen, *C∗-Algebras and Their Automorphism Groups*.

## 2. Preserving diffuseness in a separable subalgebra

Let $\mu$ be a diffuse state of $A$ and $(\pi,H,\xi)$ its cyclic representation. Then $\pi(A)''$ has no minimal projection, since it is a central summand of $(1-z_A)A^{**}$. No unit vector $\eta\in H$ gives a pure state of $A$. Indeed, the normal extension of its state is supported off $z_A$.

For a unit vector $\eta$ put

$$
 D(\eta)=
 \sup_{0\le T\le1,\ T\in\pi(A)',\ \|a\|\le1,\ a\in A}
 \left|
 \langle\pi(a)T\eta,\eta\rangle
 -\langle T\eta,\eta\rangle\langle\pi(a)\eta,\eta\rangle
 \right|.
 \tag{2}
$$

This number is strictly positive. The cyclic space $\overline{\pi(A)\eta}$ is reducing and its representation is reducible. Take a nontrivial reducing projection there and extend by zero on the orthogonal complement to obtain $T$. If the expression vanished for all $a$, cyclicity would give $T\eta=\langle T\eta,\eta\rangle\eta$, impossible for a nontrivial projection on that cyclic space. Moreover the expressions in (2) are uniformly Lipschitz in $\eta$ on the unit sphere, by the norm bounds, so the same is true of the supremum.

For a separable unital $C\subset A$ we will arrange that in (2) the same supremum for every unit $\eta\in H_C=\overline{\pi(C)\xi}$ is obtained by restricting $a$ to $C$, still leaving $T$ in the full commutant. To do so in an increasing chain $C_n$, choose at each stage countably many dense unit vectors in $H_{C_n}$ and for each one put a sequence of contractions $a$ approaching the supremum into $C_{n+1}$. At the norm closure of the union, density and the uniform Lipschitz estimate give the assertion. The construction works simultaneously for countably many states, even when each state enters the construction only at some finite stage.

In this situation $\mu|_C$ is diffuse. For each unit vector in $H_C$ the functional $c\mapsto\langle\pi(c)T\eta,\eta\rangle$ is positive and dominated by the vector state on $C$. The strictly positive supremum shows that some such functional is not proportional to the state, so **no** unit vector in $H_C$ gives a pure state of $C$. If the normal extension to $C^{**}$ of this cyclic representation had a nonzero atomic part, that part would contain an irreducible copy and hence a pure vector state. In particular

$$
 \mu(z_C)=0,
 \tag{3}
$$

with $z_C$ viewed as a projection in $A^{**}$. If $p_\mu$ is the support projection of $\mu$ in $A^{**}$ then $z_C\le1-p_\mu$. No centrality of $z_C$ in $A^{**}$ is used.

## 3. A simultaneous reduction

Suppose $a_0\in A\setminus B$. Construct an increasing sequence of separable unital subalgebras $C_n$ containing $a_0$. At each stage, for each $a$ of a countable norm-dense subset of $C_n$ put in $C_{n+1}$ a sequence of $b\in B$ with $\|a-b\|\to\operatorname{dist}(a,B)$. In the resulting closed union $C$,

$$
 \operatorname{dist}(a,C\cap B)=\operatorname{dist}(a,B)
 \quad(a\in C).
 \tag{4}
$$

Indeed the equality holds on a dense subset and both sides are continuous. In particular $Y=q(C)$ is closed and isometric to $C/(C\cap B)$.

It suffices to ensure that every functional on $Y$ extends to some $h\in X^*$ such that

$$
 (h\circ q)|_C\text{ is diffuse on }C.
 \tag{5}
$$

For if two pure states of $C$ agreed on $C\cap B$, their difference would give a bounded functional on $Y$ by (4). Its extension as in (5) would make the difference diffuse. But that difference is supported on $z_C$, so it vanishes. The common unit handles separation from zero. Zhang's separable theorem would imply $C=C\cap B$, contradicting $a_0\in C$.

## 4. The Asplund case

Use [Cúth and Fabian, Theorem 2.3(iii)](https://arxiv.org/pdf/1505.07604) on the underlying real space of $X$. The real and complex Asplund conditions agree by taking complex spans and identifying complex functionals with their real parts. The cited theorem gives a cofinal family of pairs $(V,W)$ of separable closed real subspaces of $X$ and its real dual, closed under taking the coordinatewise closed unions of increasing sequences. For each pair the restriction $W\to V^*$ is onto.

At stage $n$ choose such a pair $(V_n,W_n)$ containing $q(C_n)$ in the first coordinate and containing the preceding pair. Include in $C_{n+1}$ arbitrary lifts of a countable dense subset of $V_n$. For a countable dense set of $f\in W_n$, put $h_f(x)=f(x)-i f(ix)$ and consider $h_f\circ q$. Each such functional is diffuse on $A$. Write it as a linear combination of at most four diffuse states by taking real and imaginary parts and Jordan decompositions, omitting zero parts. These states are diffuse because both parts of each Jordan decomposition are supported on the same diffuse central summand. Starting at this stage impose the requirements of Section 2 for all those states, continuing at every later stage.

Write $V,W$ for the two closed unions. Then $V=Y$ as real subspaces, by the lifts and (4). For every $f\in W$, the restriction of $h_f\circ q$ to $C$ is diffuse, by the construction, linearity and norm closure. Given a complex functional on $Y$, extend its real part to some $f\in W$ using the restriction theorem for $(V,W)$. Since $Y$ is complex, $h_f$ extends the original functional. This establishes (5).

## 5. The dual criterion

We claim there is a countable family of diffuse states with support join $p\in A^{**}$ such that

$$
 h((1-p)A^{**}(1-p))=0
 \quad\text{for every } h\in B^\perp .
 \tag{6}
$$

The empty family is allowed. Suppose this fails. Recursively for $\alpha<\omega_1$, let $p_\alpha$ be the join of all supports chosen earlier, a countable family. Choose $h_\alpha$ in the unit ball of $B^\perp$ and a contraction $u_\alpha\in(1-p_\alpha)A^{**}(1-p_\alpha)$ with $h_\alpha(u_\alpha)\ne0$. Add the supports of the finitely many diffuse states in a Jordan decomposition of $h_\alpha$ as in Section 4. With $e_\alpha=p_{\alpha+1}-p_\alpha$ put $v_\alpha=e_\alpha u_\alpha e_\alpha$. Since $h_\alpha$ is supported on $p_{\alpha+1}$ on both sides, $h_\alpha(v_\alpha)=h_\alpha(u_\alpha)$. Also $h_\alpha(v_\beta)=0$ if $\beta>\alpha$.

Thin to an uncountable set of indices $I$ where $|h_\alpha(v_\alpha)|\ge\delta>0$. Since the $v_\alpha$ lie in orthogonal corners, the map

$$
 T:X^*\longrightarrow\ell^1(I),\qquad
 T(h)=(h(v_\alpha))_{\alpha\in I}
$$

has norm at most one. Indeed finite sums of the $v_\alpha$ with coefficients of modulus at most one are contractions. For each $\alpha\in I$ choose a finite set $F_\alpha\subset I\cap\alpha$ with

$$
 \sum_{\beta\in (I\cap\alpha)\setminus F_\alpha}
 |h_\alpha(v_\beta)|<\delta/2 .
$$

There is an uncountable $J\subset I$ with $J\cap F_\alpha=\varnothing$ for all $\alpha\in J$. To see this, color the indices in increasing order with countably many colors, avoiding for $\alpha$ the colors of the finitely many earlier indices in $F_\alpha$. Take an uncountable color class.

Restrict $T$ to the $J$ coordinates, writing the resulting map as $T_J$. Define $S: \ell^1(J)\to X^*$ by sending unit vectors to $h_\alpha/h_\alpha(v_\alpha)$. It has norm at most $1/\delta$. The column estimates show that $\|T_JS-I\|\le1/2$. Thus $S(T_JS)^{-1}$ is a bounded right inverse of $T_J$. Its range is complemented by the projection $S(T_JS)^{-1}T_J$ and is isomorphic to $\ell^1(\omega_1)$. This contradicts the dual hypothesis and proves (6).

Now impose Section 2 for the countably many states of (6) throughout the construction in Section 3. By (3), $z_C\le1-p$. Thus every $h\in B^\perp$ vanishes on $z_CC^{**}z_C$ by (6). Every functional on $Y$ has a Hahn–Banach extension to $X$, and **every** such extension has property (5).

## 6. Consequences and unitization

If $X$ contains no copy of $c_0$, the quotient map $q$ is weakly compact by Pełczyński's property (V) for $C^*$-algebras, due to H. Pfitzner, *Weak compactness in the dual of a C*-algebra is determined commutatively*, Math. Ann. 298 (1994), 349–371. See also [the formulation in terms of non-weakly-compact operators](https://arxiv.org/abs/1605.04900). Indeed a non-weakly-compact operator out of a $C^*$-algebra fixes a copy of $c_0$. Since $q$ is onto, the closed unit ball of $X$ lies in the weakly compact closure of the image of twice the unit ball of $A$. Hence $X$ is reflexive. So is $X^*$, which proves the stated consequence by the second criterion.

Finally, for arbitrary $A,B$ use external unitizations $A^+,B^+$, adjoining the same new unit even if an algebra already had one. The pure states of $A^+$ are the pure-state extensions from $A$ and the scalar character, by restricting irreducible representations to the ideal $A$. They are separated by $B^+$ by hypothesis. The map $A/B\to A^+/B^+$ is a bounded linear bijection of Banach spaces, hence an isomorphism. Both criteria are invariant under such isomorphisms. Thus $A^+=B^+$, giving $A=B$. $\square$
