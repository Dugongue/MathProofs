# Hamming geometry of maximal spaces on the sparse cubic family

This companion note depends on the full construction and proof in `CubicMaximalSpacesBinary.md` in the same package.

Let $H=([p],E)$ be a simple 3-uniform hypergraph with $p\ge3$, and let $X_H$ be the cubic in that proof. Write $C(H)$ for its proper 2-colorings. For $c\in C(H)$, let $P_c\subset X_H$ be the corresponding projective $5p$-plane through the marked point. Every $P_c$ contains the common projective marker space $P_0=\mathbb P(\langle w,t_1,s_1,\dots,t_p,s_p\rangle)$ of dimension $2p$. The coordinate blocks selected at different vertices are pairwise disjoint. Hence, for $c,d\in C(H)$,
$$
 \dim(P_c\cap P_d)=2p+3\#\{i:c_i=d_i\}=5p-3d_H(c,d).
$$
Indeed the vector-space intersection has dimension $1+2p+3\#\{i:c_i=d_i\}$, so the displayed projective dimension is one less. This holds over every field, including characteristic two.

The images of the vector spaces underlying $P_c$ and $P_d$ modulo the fixed $(2p+1)$-dimensional vector space underlying $P_0$ are complementary in the $6p$-dimensional $x,y$ space exactly when $d_H(c,d)=p$, or $d=1-c$. NAE constraints are invariant under global color complementation. Thus $c\mapsto(P_c,P_{1-c})$ is a bijection from $C(H)$ to ordered complementary pairs.

The maximal-space Fano scheme is split finite étale with one component per coloring, by the cubic proof. Its ordered-pair scheme is again split finite étale. The complementarity rank condition selects precisely the components indexed by $(c,1-c)$, so the pair scheme is split finite étale of length $|C(H)|$ and has $|C(H)|$ points over any field $K$. The same parsimonious transfer gives NP-hardness of pair existence and #P-completeness under polynomial-time Turing reductions for pair counting on this constructed family.
