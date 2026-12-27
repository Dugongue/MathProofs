# Elementary abelian first cohomology and source-algebra finiteness

Fix a nontrivial finite $p$-group $P$ and an algebraically closed field $k$ of characteristic $p$. Let $B$ vary over blocks with identified defect group $P$, let $i$ be a source idempotent, and set $A=iBi$. The [Puig finiteness question](https://arxiv.org/abs/2010.08541) asks for finitely many isomorphism classes of these interior $P$-algebras. The defect-zero case has source algebra $k$.

We use the Morita finiteness theorem of the [OpenAI integral Donovan preprint](https://github.com/openai/math/tree/main/preprints/Integral-Donovan-Finiteness-over-Witt-Vectors-September-25-2026) as an input. Only a uniform bound $C_P$ on the sum of the Cartan entries is needed. Indeed integral Morita equivalences reduce modulo the maximal ideal, and passage from $\overline{\mathbb F}_p$ to $k$ preserves split blocks, simples and Cartan entries by scalar extension. The source idempotent is full in its block, so the Cartan matrix is unchanged. Without this input our estimates still apply with the actual Cartan sum.

## Criterion

For each simple left $B$-module $V$ observe only
$$
 h_E(V)=\dim_k H^1(E,iV)
$$
for representatives $E$ of the $P$-conjugacy classes of **maximal elementary abelian** subgroups of $P$. The idempotent acts on the same module before every restriction. Write $h$ for the largest of these numbers over $V,E$ in the given block.

**Theorem.** There is a constant $K_P$ depending only on $P$ such that
$$
 \dim_k A\le C_P K_P^2 h^2 .
$$
Consequently Puig finiteness is equivalent, with the stated input, to a uniform bound on these first cohomology dimensions. A sublinear power estimate $h\le D(\dim A)^\theta$ with fixed $\theta<1/2$ would suffice. The result gives no such estimate in general.

### Why projective summands cannot escape the test

Every simple $A$-module has the form $S=iV$. Its restriction to $P$ has **no nonzero projective summand**. Indeed $A^P=iB^Pi$ is local by primitivity. The ideal $\operatorname{Tr}_1^P(A)$ of sums of conjugates lies in its radical, since the Brauer map at $P$ kills these sums and is nonzero on $i$. The action $A\to\operatorname{End}_k(S)$ is surjective by split simplicity of the corresponding matrix factor of $A/J(A)$. Hence every trace of a linear endomorphism is the image of a radical element and is nilpotent. But projection onto a regular summand would be the trace of the rank-one projection onto its identity basis vector, extended by zero. This proves the claim since projectives over $kP$ are free.

### Quantitative detection

For a nontrivial $p$-group $Q$ write $d_Q(M)$ for the dimension left after removing all free summands from a finite $kQ$-module. Put $q=|Q|$. We have
$$
 d_Q(M)\le q^2\dim H^1(Q,M).
 \tag{1}
$$
Remove free summands first. The injective hull $I$ of the remainder $M_0$ is free, since $kQ$ is local symmetric with one-dimensional socle. We have $M_0\subseteq J(kQ)I$, since any vector nonzero modulo the radical generates a free summand splitting also in $M_0$. For $N=I/M_0$ the socle dimension is $\dim H^1(Q,M)$ by the exact sequence on invariants and essentiality. Its injective hull therefore has dimension $q\dim H^1(Q,M)$. Meanwhile $\dim I/q=\dim\operatorname{top}N\le\dim N$. This gives (1).

We now prove for any $M$ that
$$
 d_Q(M)\le K_Q\max_{E\text{ maximal elementary abelian in }Q}\dim H^1(E,M).
 \tag{2}
$$
If $Q$ is elementary abelian take $K_Q=q^2$. Otherwise use [Serre's vanishing product, in Rouquier's formulation](https://www.math.ucla.edu/~rouquier/papers/cohomology.pdf). There is a zero Yoneda class represented by an exact sequence
$$
 0\to k\to k[Q/L_1]\to\cdots\to k[Q/L_n]\to k\to0
$$
with $[Q:L_j]=p$. Equivalently splice inflated cyclic two-extensions for a vanishing product of Bocksteins. Let $Z_0=Z_n=k$ and split the sequence at its images into short exact sequences with terms $Z_{j-1},k[Q/L_j],Z_j$. The composite of the connecting maps
$$
 \operatorname{Ext}^{j}_{kQ}(Z_{j-1},M)\longrightarrow
 \operatorname{Ext}^{j+1}_{kQ}(Z_j,M),\quad 1\le j\le n,
$$
is zero by Yoneda composition. The initial dimension is at most the sum of the kernel dimensions. Exactness and Shapiro bound this sum by
$$
 \sum_{j=1}^n \dim H^j(L_j,M)
 \le \sum_{j=1}^n |L_j|^j d_{L_j}(M)
$$
using ordinary cochains after removing free summands. For any elementary abelian $F\le L_j$ choose a maximal elementary abelian $E$ of $Q$ containing it. Restriction preserves free modules, so
$$
 \dim H^1(F,M)\le |F| d_E(M)\le q^3\dim H^1(E,M).
$$
Induction and (1) give (2), for instance with $K_Q=q^5\sum_j |L_j|^j K_{L_j}$. Thus all simple $A$-modules have dimension at most $K_P h$. The regular module decomposition gives $\dim A=\sum_{a,b}c_{ab}\dim S_a\dim S_b$ for Cartan entries $c_{ab}$, proving the estimate.

### From dimensions to marked isomorphisms

Here is a quantitative argument for the bounded-dimension rigidity step normally attributed to Puig. For each fixed $r$ there are at most
$$
 (r!)^{|P|^2}2^{r^3+r}
$$
interior types of dimension $r$. First the underlying $P\times P$-module is a permutation module, being a direct summand of $kG$ by the equivariant projection $x\mapsto ixi$. Transitive permutation modules of a $p$-group are indecomposable since each has a one-dimensional invariant space and every nonzero module has invariants. Apply Krull–Schmidt. There are at most $(r!)^{|P|^2}$ choices of action on a basis.

Fix the resulting $R=kP$ bimodule $W$. Consider associative $R$-bimodule products $W\otimes_R W\to W$ and units $e\in W$ commuting with $R$. These conditions have degree at most two in $r^3+r$ scalar variables. The interior map is recovered as $a\mapsto ae$ using the given action. The group of bimodule automorphisms is open in a vector space, and its orbits are exactly the interior types.

At a source algebra point the multiplication $A\otimes_R A\to A$ splits as an $A$-bimodule map. Indeed [Linckelmann, proof of Theorem 1.1](https://arxiv.org/pdf/1703.07820) recalls the separable equivalence giving $A$ as a summand of $A\otimes_R A$. To see the splitting for multiplication itself, write the retraction as $x\otimes y\mapsto xcy$ with $c$ commuting with $R$, and compose its section with $x\otimes y\mapsto xc\otimes y$. Write the image of the unit under the resulting section as $\sum x_j\otimes y_j$.

For any tangent product variation $f$, linearized associativity says
$$
 a f(b,c)-f(ab,c)+f(a,bc)-f(a,b)c=0 .
$$
Put $u(a)=\sum x_j f(y_j,a)$. Centrality of the section tensor and balancing give $R$-bilinearity of $u$ and
$$
 f(a,b)=a u(b)-u(ab)+u(a)b
$$
by substituting $(y_j,a,b)$ in the identity and multiplying by $x_j$ before summing. The unit variation is necessarily $-u(1)$ by the unit equation. Thus every tangent vector comes from transporting structure by $1-\epsilon u$ with $\epsilon^2=0$. The orbit dimension is at least this differential rank and at most the local dimension, itself at most the tangent dimension. Hence the irreducible orbit closure is a component and the orbit is open in that component. Two distinct such orbits cannot occupy the same component. The affine Bézout bound gives at most $2^{r^3+r}$ components, also for mixed dimensions, by successive intersection with quadrics and counting degrees with weight $2^{\dim}$.

This proves finiteness for bounded $h$. The converse follows because $h$ is intrinsic to the interior algebra and its simple modules.

## A limitation of cyclic observations

Already for $P=C_p^2$ take $M_n=\Omega^n k$ in a minimal projective resolution, $n\ge1$. Restriction to any order-$p$ subgroup gives the corresponding cyclic syzygy up to free summands by Schanuel's lemma. Its first cohomology has dimension one by the cyclic resolution. Yet $\dim M_n$ is unbounded. Tensoring the two cyclic resolutions gives a minimal resolution with free ranks $n+1$ in degree $n$, so $\dim M_n+\dim M_{n+1}=(n+1)p^2$. The $M_n$ have no projective summand by minimality and self-injectivity. These are examples for the module test only. Realization by simple modules of actual source algebras would require additional block-theoretic information. The missing bound concerns precisely those realizable restrictions.
