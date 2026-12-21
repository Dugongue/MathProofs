# Undecidable homotopy questions for zero-cost matrix sublevels

**Status:** Informal, for review. The transfer is proved directly below; the source undecidability theorem is due to Novikov, as presented by Tancer. The construction is closely related to classical Dowker complexes; no originality claim is made.

For a binary matrix $C\in\{0,1\}^{a\times b}$ define
\[
Y(C)=\{(p,q)\in\Delta_{a-1}\times\Delta_{b-1}:p^{\mathsf T}Cq=0\}.
\]

**Theorem.** No algorithm decides, given $C$, whether $Y(C)$ is contractible. Consequently no algorithm decides, given $C,D$, whether $Y(C)$ and $Y(D)$ are homotopy equivalent. The result uses only a fixed threshold zero and binary entries. Undecidability persists when each column of $C$ has at most six zero entries.

**Proof.** Given a nonempty finite simplicial complex $K$ by its vertices $V$ and maximal faces $\mathcal F$, form the matrix $C_{vF}=1$ if $v\notin F$ and $0$ otherwise. This construction is polynomial in the incidence-list encoding. Write $Y=Y(C)$. For each facet $F$ let $U_F=\{(p,q)\in Y:q_F>0\}$. These open sets cover $Y$.

For a nonempty set $J$ of facets, $\bigcap_{F\in J}U_F$ is empty exactly when $\bigcap_{F\in J}F=\varnothing$. Zero expected cost means $C_{vF}=0$ whenever $p_vq_F>0$, so positive mass at every $F\in J$ forces $\operatorname{supp}(p)\subseteq\bigcap_{F\in J}F$. Conversely any vertex in that intersection supplies a point of the open intersection.

Every nonempty such intersection is contractible. First replace $q$ linearly by the uniform distribution on $J$, leaving $p$ fixed. This stays in $Y$ because every facet in $J$ contains the support of $p$, and positivity of the $J$ coordinates persists. Then replace $p$ linearly by a chosen vertex of $\bigcap_{F\in J}F$, leaving $q$ fixed. This stays in the intersection and ends at one point. Thus the $U_F$ form a finite good open cover. The nerve theorem gives $Y\simeq\mathcal N$, where $\mathcal N$ is the nerve of the facet family.

The facet simplices $\{|F|:F\in\mathcal F\}$ form a finite good cover of $|K|$: every nonempty intersection is a simplex. The simplicial nerve theorem gives $|K|\simeq\mathcal N$. Hence $Y(C)\simeq|K|$. This is the classical Dowker correspondence in a probability-space presentation; see [Brun and Salbu](https://link.springer.com/article/10.1007/s00009-022-02213-0) for the related rectangle-complex formulation.

Novikov's contractibility undecidability theorem for simplicial complexes of dimension at most five is stated and discussed in [Tancer, Appendix A, Theorem 11](https://arxiv.org/pdf/1211.6254#page=20). Therefore $Y(C)$ is contractible exactly on an undecidable set of matrix inputs. Every facet of a five-dimensional complex has at most six vertices, so each constructed matrix column has at most six zero entries. Taking $D$ to be the one-by-one zero matrix, for which $Y(D)$ is a point, gives the second claim. ∎

**Scope.** This settles the unrestricted-dimension computational question for the topological type of a binary expected-cost sublevel. It does not show hardness for fixed matrix dimensions, nor for numerical tasks such as evaluating $\min p^{\mathsf T}Cq$ (which is just the smallest matrix entry). The matrix realization above has no polynomial-size guarantee for an arbitrary semialgebraic space presented by equations; the polynomial reduction above starts from a finite simplicial complex explicitly listed by its facets.
