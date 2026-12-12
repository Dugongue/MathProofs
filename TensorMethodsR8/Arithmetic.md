# Hard rank decoding for two binary intertwining equations

For two pairs of binary matrices acting on vector spaces $V,W$, form the entire space

$$
\mathcal C=\{X:V\to W\mid XD_V=D_WX,\ XT_V=T_WX\}.
$$

**Theorem.** Given the matrices, a binary observation $B$ and an integer radius $r$, deciding whether some $X\in\mathcal C$ has $\operatorname{rank}(X-B)\le r$ is NP-complete. Counting such $X$ is #P-complete under parsimonious reductions. The same conclusions hold for the full space of module homomorphisms over one fixed five-dimensional binary algebra. These are general-radius statements.

The underlying transfer uses finite field conjugates as selectors. One intertwining equation separates blocks. A second equation couples them through a binary code and simultaneously prevents extra solutions over a larger field.

## Exact distance embedding

Given a binary matrix $G$ of size $n\times k$, $n\ge1$, and a binary target $y$, form $2n$ rows $g_i$ and bits $y'_i$ by duplicating each row and bit. Take $K=\mathbb F_{2^d}$ and choose $2n+1$ elements $\alpha_0,\ldots,\alpha_{2n}$ of degree $d$ in distinct Frobenius orbits. One can take $d=4\lceil\log_2(2n+2)\rceil$. The elements of smaller degree number at most $\sum_{j\le d/2}2^j<2^{1+d/2}$, so there are enough orbits of size $d$. Even exhaustive construction is polynomial in $n$, by testing monic degree-$d$ binary polynomials for irreducibility and enumerating Frobenius orbits.

Use spaces over $\mathbb F_2$

$$
V=K\oplus K^{2n},\qquad W=K^{k+1}\oplus K^{2n}.
$$

Let $D$ on either space multiply the first block by $\alpha_0$ and the remaining scalar blocks by their respective $\alpha_i$. Define

$$
T_V(z,r)=(z^2,(z)_i),\qquad
T_W(v,b,r)=((v_j^2)_{j=1}^k,0,(g_i v)_i),
$$

where $v\in K^k,\ b\in K$, and the unused input $r$ has $2n$ coordinates. The first equation forces block preservation because distinct minimal polynomials are coprime. On corresponding blocks a map commuting with multiplication by the common tag is $K$-linear, since that tag generates $K$.

Consequently $X$ sends $z$ to $(uz,cz)$ on its first block and multiplies the remaining blocks by scalars $s_i$. The second equation forces $u_j^2=u_j,\ c=0,\ s_i=g_i u$. Every binary $u$ gives exactly one such solution $X_u$.

Take $B(z,r)=(0,z,(y'_i r_i)_i)$. The extra coordinate makes the first difference block injective for every $u$. Thus

$$
\operatorname{rank}(X_u-B)=d(1+2\,\mathrm{wt}(Gu-y)),\qquad
\operatorname{rank}(X_u)=d(\mathbf 1_{u\ne0}+2\,\mathrm{wt}(Gu)).
$$

In particular the construction also preserves the strict unique-decoding regime. If $G$ is injective with minimum Hamming distance $\delta$ and $2t<\delta$, then $2d(1+2t)<d(1+2\delta)$. This implication does not prove hardness at that radius.

## Counting without extra witnesses

For a three-literal clause, let $\ell\in\mathbb F_2^3$ be its vector of literal truth values, affine in the assignment $u$. Insert the seven parity tests $a\ell=1$ for nonzero binary rows $a$ of length three. Move the constants into the target. If the clause fails, all seven tests fail. If it is true, precisely three tests fail, since a nonzero linear functional takes value one four times. For $m$ clauses this gives

$$
\mathrm{wt}(Gu-y)=3m+4\cdot\#\{\text{failed clauses}\}.
$$

Radius $d(1+6m)$ therefore retains exactly one matrix per satisfying assignment. This proves both lower bounds by [parsimonious three-SAT](https://hardness.mit.edu/drafts/2022-08-25.pdf#page=288). Matrix verification takes polynomial time, giving both upper bounds.

## One fixed algebra

Take the binary path algebra of two vertices with three parallel arrows from the first to the second. Its basis consists of the two vertex idempotents and three arrows. Products of two arrows vanish. Use the representation with space $V$ at each vertex and maps $I,D_V,T_V$, and likewise for $W$. A homomorphism preserves vertices. Commutation with the first arrow makes the two blocks identical, and the other arrows impose precisely our two equations. Thus the entire homomorphism space consists of $\operatorname{diag}(X,X)$. Use $\operatorname{diag}(B,B)$ and double the radius. This is a bijection.

For comparison, in the regular-domain code $\operatorname{Hom}_A(A,W)$ a single generator determines a map, and simple submodules control its minimum distance. Arbitrary source modules admit the above embedding. The construction also transfers the [hardness of binary minimum distance](https://dblp1.uni-trier.de/rec/journals/tit/Vardy97.html) by the second rank formula for injective $G$.

## Checks and prior work

A finite check uses $G$ with rows $(1,1),(1,0)$, target $(1,0)$, and $\mathbb F_{32}$ modulo $T^5+T^2+1$. It takes the first five distinct degree-five Frobenius orbits in binary coefficient order. Elimination on all 875 matrix entries yields dimension two, and all four maps obey both rank formulas. It checks all eight clause truth patterns.

The [three-arrow Kronecker quiver](https://arxiv.org/abs/1612.09141) is classical. Hamming embeddings also appear in [rank-metric hardness results](https://arxiv.org/abs/2610.40825). The candidate contribution here is the deterministic binary embedding into **all** simultaneous intertwiners, including exact multiplicities and the fixed-algebra consequence. No priority claim is made.
