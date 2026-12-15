# How many simultaneous probes force a common strategy?

Fix finite-dimensional spaces $V,W$ over a field $F$, a linear family $B\subseteq\operatorname{Hom}_F(V,W)$ and a target $A:V\to W$. For a list of challenges $v_1,\ldots,v_k$ the response must be a single $T\in B$ with $Tv_i=Av_i$ for all $i$. Different lists can have different responses. We determine the least list size that forces a global response. This is a linear instance of the shared-witness question in Geometric Strategies. The arithmetic construction below recovers the cover cost in its tensor catalyst theorem and extends the probe cost to multiple coverage.

## 1. Exact obstruction and its rank

Use the perfect pairing $\langle S,T\rangle=\operatorname{tr}_V(ST)$ with $\operatorname{Hom}_F(W,V)$, perfect because transposed matrix units are dual. Write
$$
 C=B^\perp,\qquad C_{\le k}=\operatorname{span}_F\{S\in C: \operatorname{rank}S\le k\},\qquad
 w(C)=\min\{k:C_{\le k}=C\}.
$$
This measures the rank of individual matrices needed to span the space. The number of matrices in a spanning family is unrestricted.

**Probe theorem.** Targets passing every list of size at most $k$ form $C_{\le k}^\perp$. Their quotient by $B$ is canonically $(C/C_{\le k})^*$. The least size of a failing list for $A\notin B$ is
$$
 \min\{\operatorname{rank}S:S\in C,\ \operatorname{tr}(SA)=1\}.
$$
The least size sufficient for all targets is $w(C)$, including zero when $C=0$.

**Proof.** If $i:U\hookrightarrow V$ includes the span of the list, the restriction $T\mapsto Ti$ has adjoint $D\mapsto iD$ by the rectangular trace identity. Thus $Ai$ lies outside the image of $B$ precisely when some $S\in C$ with image in $U$ pairs nontrivially with $A$. Scale that pairing to one. Conversely a basis of the image of any such $S$ gives a failing list. Taking all spans proves the target formula. The quotient duality and the uniform threshold follow from the perfect pairing. $\square$

This gives a commuting affine action of the additive group $V$ on $W\oplus B$ by
$$
 g_v(w,T)=(w+(T-A)v,T).
$$
A list has a common fixed point precisely when its probes pass. For $V=W=F^n$, choose $B=\ker\operatorname{tr}$ and $\operatorname{tr}A=1$. Here $C=F I_n$. Every family of at most $n-1$ group elements has a common fixed point, but the action has none. This works even for finite groups on finite spaces over a finite field.

## 2. Primitive summands give the exact threshold

Suppose $V=W\ne0$ and $C$ is a unital subalgebra containing $I_V$. A nonzero idempotent is primitive if it cannot split into two nonzero mutually orthogonal idempotents in $C$. Successive splitting terminates by rank and gives $I_V=\sum_i e_i$ with orthogonal primitive terms.

**Primitive formula.** For every such decomposition,
$$
 w(C)=\max_i\dim_F e_i V .
$$
For $C=\operatorname{End}_R(V)$, the right side is the largest dimension among the indecomposable module summands of $V$ in any decomposition.

**Proof.** Each $S=\sum_i S e_i$ is a sum of elements of the asserted rank bound. Conversely let $e=e_i$, $E=eV$, and let $D=eCe$ act faithfully on $E$. For $x\in D$ and large $a$, stabilization of kernels gives $E=\ker x^a\oplus\operatorname{im}x^a$. On the image, $x^a$ is invertible with inverse polynomial in $x^a$ by Cayley–Hamilton. Multiplying the polynomial by $x^a$ gives the projection onto the image inside $D$. Primitivity forces that projection to be zero or $e$. Thus each member of $D$ is nilpotent or invertible in $D$.

The nonunits form a two-sided ideal $J$. Products with a singular factor are singular. If singular $x,y$ had invertible sum $z$, then $z^{-1}x$ would be nilpotent, making $z^{-1}y=e-z^{-1}x$ invertible by a finite geometric series. Hence compressing any expression $I_V=\sum_\ell S_\ell$ with $S_\ell\in C$ by $e$ on both sides forces some $eS_\ell e$ to be invertible on $E$. Its rank is $\dim E$, proving the lower bound. For a module, its endomorphism idempotents are precisely the projections along module decompositions. $\square$

The ideal $J$ is nilpotent. Its powers stabilize at a finite-dimensional left module $P=JP$. A nonempty minimal generating list for $P$ would express its last member as a left combination of the list with coefficients in $J$. Moving the last term to the left leaves a unit coefficient, contradicting minimality. Thus $P=0$.

## 3. Multiple coverage as an exact degree of descent

Let $\mathcal E$ be a finite nonempty hypergraph on $n$ vertices with nonempty edges. Choose distinct positive primes $p_v$ and put
$$
 K=\mathbb Q(\sqrt{p_v}:v\in[n]),\quad
 K_e=\mathbb Q(\sqrt{p_v}:v\in e),\qquad N=\max_e |e|.
$$
The Galois group of $K$ is $G=\mathbb F_2^n$ acting by sign changes. Indeed inductively an extra prime square root in the preceding field would be an eigenvector for every sign change. The simultaneous eigenbasis of square-root monomials, with distinct characters, forces it to be a rational multiple of one such monomial, impossible by prime valuations.

Let $C=\prod_e K_e$ act on $V=\bigoplus_e K_e^{\,2^{N-|e|}}$ by componentwise multiplication. For a number field $L$ inside a fixed algebraic closure, write $H=\operatorname{Gal}(KL/L)\le G$ by restriction, and $\pi_e$ for coordinate projection onto $e$.

**Coverage theorem.** The probe threshold for $(C_L)^\perp$ is
$$
 w(C_L)=\max_e 2^{N-|e|+\dim\pi_e H}.
$$
For $1\le t\le\min_e |e|$, let $\tau_t$ be the minimum size of a vertex set meeting every edge in at least $t$ vertices. Then
$$
 \min\{[L: \mathbb Q]: w(C_L)\le 2^{N-t}\}=2^{\tau_t}.
$$
The minimizing fields are exactly $K^H$ for subspaces $H$ of codimension $\tau_t$ such that $|e|-\dim\pi_eH\ge t$ for every edge. At $t=1$ this is precisely the family of subspaces in the optimal catalyst classification of Geometric Strategies. The higher coverage assertion concerns the probe problem.

**Proof.** After scalar extension each $K_e\otimes L$ is a product of separable field factors of degree $|\pi_e H|$. Indeed choose a primitive element, for instance the sum of the indicated square roots, whose conjugates are distinct by the monomial basis. Its roots form a sign cube on which $H$ acts by translations through $\pi_e H$. The irreducible factors over $L$ correspond to the orbits, each of that stated size. Each primitive projection in this product has rank $2^{N-|e|}|\pi_e H|$ on the repeated regular representation. This proves the width formula.

Choose a set $I$ of $\dim H$ coordinates on which projection is injective, by taking independent columns of a basis matrix for $H$. Since $\pi_IH=\mathbb F_2^I$, one has $\dim\pi_e H\ge |I\cap e|$. Under the requested bound, $I^c$ therefore meets each $e$ in at least $t$ vertices. The fixed field $K^H=K\cap L$ lies in $L$, giving
$$
 [L: \mathbb Q]\ge 2^{n-\dim H}\ge 2^{\tau_t}.
$$
Conversely a minimum multiple cover $S$ gives the coordinate subspace supported on $S^c$, which attains the bound over its fixed field. Equality in both inequalities forces $L=K^H$ and codimension $\tau_t$, proving the classification. $\square$

More generally for prescribed deficits $0\le t_e\le |e|$, use multiplicities $2^{N+t_e-|e|}$ and ask for threshold at most $2^N$. The identical proof gives degree $2^\tau$ for the minimum size $\tau$ of a set meeting each edge in at least $t_e$ vertices. Thus one shared field simultaneously enforces unequal demands.
