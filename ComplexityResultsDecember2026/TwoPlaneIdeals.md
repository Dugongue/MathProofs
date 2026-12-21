# Exact two-plane ideal count at every nilpotence level

**Status:** Informal, for review; proved. This gives a tractable dimension slice for local Gorenstein multiplication tensors, including the unresolved radical-fourth-power class. The result is elementary and no originality claim is made.

Let $F$ be a finite-dimensional commutative local Gorenstein algebra over $\mathbb F_q$, with $N=\dim F\ge3$, maximal ideal $\mathfrak m$, and socle $S=\operatorname{Ann}(\mathfrak m)$, which has dimension one. Define
\[
R=\{x+S\in\mathfrak m/S : \mathfrak m x\subseteq S\}.
\]
This is the socle of the $F$-module $\mathfrak m/S$ and can be found by solving linear equations from the multiplication table.

**Theorem.** The number of two-dimensional ideals of $F$ is $(q^{\dim R}-1)/(q-1)$. The number of codimension-two ideals is the same. Consequently both counts are computable in polynomial time in the table size and $\log q$, with no restriction on the nilpotence index.

**Proof.** Every nonzero ideal contains $S$. To see this, take a nonzero $x$ in the ideal and multiply by a suitable power of $\mathfrak m$ until a nonzero product is annihilated by $\mathfrak m$; Gorenstein makes that one-dimensional socle $S$. Thus a two-dimensional ideal $I$ has $S\subset I\subset\mathfrak m$ and $I/S$ is a line in $\mathfrak m/S$. It is an ideal exactly when $\mathfrak m(I/S)=0$: a nilpotent endomorphism of a one-dimensional $\mathbb F_q$-space is zero, and stability under the residue scalars is automatic. Hence $I/S$ is exactly a line of $R$. The number of lines is the stated quotient.

Choose a linear functional $\theta$ nonzero on $S$. The pairing $\langle x,y\rangle=\theta(xy)$ is nondegenerate: every nonzero principal ideal meets $S$. For each ideal $I$, its orthogonal complement is $\operatorname{Ann}(I)$ and has dimension $N-\dim I$. Indeed $x\perp I$ means $\theta(xI)=0$; if $xI\ne0$, that nonzero ideal meets $S$, contradicting $\theta(S)\ne0$. Double annihilation recovers $I$, so this bijects dimension-two and codimension-two ideals. ∎

**Tensor form.** For $T(x,y,z)=\theta(xyz)$, zero rectangles of dimensions $(2,N-2)$ and $(N-2,2)$ are in bijection with those ideals, by the unit-contraction argument. Their exact counts are therefore the same formula.

**Limit.** This does not determine the complexity of counting ideals of unrestricted dimension when $\mathfrak m^4=0$.
