# Joint lifting arity of finite covers

For a finite group \(G\) acting on \(X\), write \(m_X(L)=|X^L|\) for the number of points fixed by every element of \(L\le G\). On the fibre of a cover this counts starting sheets from which a given tuple of based loops all lift to closed loops. For two nonisomorphic transitive \(G\)-sets \(X,Y\), let their **distinguishing arity** be the least number of generators of a subgroup \(L\) with \(m_X(L)\ne m_Y(L)\). The arity exists since subgroup marks determine finite \(G\)-sets. Equality through arity one is Gassmann equivalence and gives Sunada isospectrality. [Sunada](https://annals.math.princeton.edu/1985/121-1/p04) · [Burnside marks](https://www.lamfa.u-picardie.fr/bouc/burnamscorr.pdf)

**Theorem.** Fix an odd prime \(p\) and \(r\ge 2\). Among pairs of faithful transitive actions of finite groups of nilpotency class at most two and exponent dividing \(p\), the least common degree of a pair with distinguishing arity \(r\) is

\[
p^{\,r+\binom{r+1}{2}-1}.
\]

The bound is attained by \(p\) actions of one group, with each distinct pair having arity exactly \(r\). In this group class, for any faithful transitive pair with equal cyclic marks, distinguishing arity also equals the minimum number of generators of a subgroup on which their restricted actions are nonisomorphic.

## Recovering the arity by a rank calculation

Write \(X=G/H\), \(Y=G/K\), and \(C=Z(G)\). Suppose cyclic marks agree. A central element fixes a point of \(G/H\) exactly when it lies in \(H\), in which case it fixes every point. Faithfulness gives \(C\cap H=C\cap K=1\). The quotient \(G/C\) is an elementary abelian \(p\)-group. Since an element of \(H\) fixes the coset \(H\), it is conjugate into \(K\), and conjugation does not change its projection into \(G/C\). Interchanging the two subgroups shows that their images coincide. Write \(A\) for that common image. Its inverse image is the direct product \(H C\cong A\oplus C\), since the projection identifies \(H\) with \(A\) and \(C\) is central. In these coordinates \(H\) is the zero graph and \(K\) is the graph of a linear map \(f:A\to C\).

Conjugation by \(g\in G\) acts on \(A\oplus C\) as \((a,z)\mapsto(a,z+b_g(a))\). Write \(B\subseteq\operatorname{Hom}(A,C)\) for the vector space of shifts \(b_g\). Indeed \(g\mapsto b_g\) is a group homomorphism to the additive group, and \(HC\) lies in its kernel. Thus

\[
\dim B\le \dim(G/C)-\dim A.
\]

A subgroup outside \(HC\), or intersecting \(C\) nontrivially, has zero marks in both actions. Every other subgroup is the graph of a map \(h:W\to C\) on some \(W\le A\). Write \(B|_W\) for the image of restriction. Each mark is nonzero precisely when the graph is contained in a conjugate of the stabilizer. For \(G/H\) the condition is \(h\in B|_W\), and for \(G/K\) it is \(h\in f|_W+B|_W\). Whenever the condition holds, the number of conjugating elements mapping the stabilizer to a subgroup that contains the graph is the size of a fibre of \(G\to B|_W\), and the number of fixed cosets is that size divided by \(|H|=|K|\). This gives the same positive value in either action. Hence the first discrepancy occurs at the smallest dimension of \(W\) on which \(f|_W\notin B|_W\).

The trace pairing of \(u:A\to C\) with \(T:C\to A\) is \(\langle u,T\rangle=\operatorname{tr}(Tu)\). It is perfect, and the dual of restriction to \(W\) identifies with the maps \(T\) with image contained in \(W\). In particular the distinguishing arity is

\[
\min\{\operatorname{rank}T:T\in B^\perp,\ \langle f,T\rangle=1\}.
\]

If a subgroup \(U\le G\) has fewer than \(r\) generators, its image in \(G/C\) has dimension less than \(r\). All subgroups of \(U\) with a possibly nonzero mark are graphs over subspaces of that image. They have dimension less than \(r\), so every mark of the two restrictions to \(U\) agrees. The restrictions are isomorphic because subgroup marks determine finite \(U\)-sets. For completeness, a difference of finite \(U\)-sets with all marks zero would have a nonzero coefficient at some transitive type \(U/V\) maximal by stabilizer order. Its \(V\)-mark is that coefficient times \(|N_U(V):V|\), because any other surviving type contributing to that mark would have a strictly larger stabilizer. This is impossible. At arity \(r\) the subgroup witnessing unequal marks also witnesses nonisomorphic restrictions.

## The degree bound

Choose a rank-\(r\) witness \(T\) and put \(W=\operatorname{im}T\). With \(c=\dim C\), consider the affine space in \(\operatorname{Hom}(C,W)\)

\[
\{S:S\perp B|_W,\ \langle f|_W,S\rangle=1\}.
\]

It is nonempty, and all its matrices have rank at least \(r\) by the minimum characterization. Its codimension is \(\dim(B|_W)+1\). The affine lower-rank bound of de Seguins Pazzis over fields with at least three elements implies \(\dim B+1\ge\binom{r+1}{2}\). As \(c\ge r\), the common index \(p^{c+\dim(G/C)-\dim A}\) is at least the asserted degree. [Affine lower-rank bound, Theorem 1](https://arxiv.org/abs/1102.4027)

## Equality and a fixed base surface

Take \(A=C=\mathbb F_p^r\), \(N\) the strictly upper triangular matrices, \(B=(\mathbb F_p I+N)^\perp\), and \(F=E_{11}:A\to C\). Define

\[
(a,b,z)(a',b',z')=(a+a',b+b',z+z'+b(a')).
\]

Bilinearity gives associativity, the commutator has last coordinate \(b(a')-b'(a)\), and the \(p\)-th power is the identity since \(p\) is odd and \(p\) divides \(\binom p2\). The center is \(C\) in the last coordinate. A nonzero \(b\) acts nontrivially on some \(a'\), and no nonzero \(a\) is killed by every \(b'\) because \(B\) contains all traceless diagonal matrices. Define \(H_\lambda=\{(a,0,\lambda Fa):a\in A\}\) for \(\lambda\in\mathbb F_p\). Each intersects the center trivially, and its core is trivial since every nontrivial normal subgroup of a finite \(p\)-group meets the center nontrivially. Here that last fact also follows directly because conjugating a noncentral element of \(H_\lambda\) yields a nontrivial central commutator. The common index is \(p^{r+\dim B}\), with \(\dim B=\binom{r+1}{2}-1\). For each pair the difference map is \((\lambda-\mu)F\). Its trace pairs to zero with \(N\) and is nonzero on \(I\). Every witness is a nonzero scalar multiple of \(I\) plus a strictly upper triangular matrix, hence invertible. Each pair therefore has arity \(r\).

There are examples at every arity over a single fixed closed orientable genus-two base surface with any chosen Riemannian metric. To see this, embed the constructed \(G\) in \(S_d\) by its faithful action on \(X=G/H_0\) of degree \(d\). The embedded \(H_0,H_1\) are still nonconjugate in \(S_d\), because \(H_0\) fixes a point of \(X\) and \(H_1\) does not. Induce the two actions to \(S_d\), giving \(S_d/H_0\) and \(S_d/H_1\). For a subgroup \(L\le S_d\), the projection to \(S_d/G\) sends its fixed points to fixed cosets \(sG\), and the contribution of each such coset is the original mark at \(s^{-1}Ls\). Thus the marks still agree below arity \(r\). The subgroup \(H_0\) distinguishes at arity \(r\) since it is not conjugate to \(H_1\) and they have the same order. The genus-two surface group maps onto a free group of rank two by killing one generator of each handle, and hence maps onto \(S_d\). The two resulting connected covers are inequivalent over the base and isospectral by equality of cyclic marks. The fixed-base transfer uses the larger covering degree \([S_d:H_0]\).
