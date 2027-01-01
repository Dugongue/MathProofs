# Quotients of imprimitive groups with few positions

Let $V=\mathbb F_p^e$ and $N=p^e$. Fix $c\ge1$. Let $L\le\mathrm{GL}(V)$ be linearly primitive of order at most $N^c$. Use a cyclic normal subgroup $U$ of $L$ and a normal subgroup
$$
                  S=T_1\times\cdots\times T_\ell
                  \ \trianglelefteq\ P=L/U
$$
with nonabelian simple factors as in [Small, Sections 2–4](../GraphPrimePowerActions/Small.md). In particular $\ell\le\log_2 e$ and $[P:S]$ is short, where a short quantity is bounded by $2^{\operatorname{poly}(\log_2\log_2(4N))}$ with fixed polynomial. The trivial kernel and the empty product are allowed. The result works for any choices satisfying these conditions. Suitable choices can be found on the multiplication table as in the cited sections, by trying cyclic normal subgroups and products of nonabelian minimal normal subgroups in their quotients.

Put $1\le t\le\log_2(e+1)$, $n=N^t$, and use the natural wreath product of $L$ by $\operatorname{Sym}(t)$. All time bounds below are deterministic and polynomial in $n$ for fixed constants. Local image at a position means the image of its stabilizer on the corresponding copy of $V$.

**Proposition.** The following procedures are available.

1. List all groups $A=XU^t$ for subgroups $X\le L^t\rtimes\operatorname{Sym}(t)$ transitive on the positions with full local image $L$ at every position.
2. For each $A$ take $M=A$ or any maximal proper $M<A$ containing $U^t$. Write $M_1$ for its first local image. Compute a subgroup $D\trianglelefteq M_1$ of short index, containing $U$ centrally, with
$$
                   D/U\simeq S_0\times B_1\times\cdots\times B_h.
$$
Here $S_0$ is a product of nonabelian simple groups. Each $B_i$ is the intersection of a maximal subgroup of an almost simple group with its simple socle, and these socles are isomorphic to a single simple group $T$ among the factors of $S$. The number of simple factors in $S_0$ plus $h$ is at most $\ell$. Each $B_i$ needs at most four generators, and when $h>0$ one has
$$
                              |T|^{h^2}\le N^{\max(c,5)}.
$$
The factors and the isomorphism can be supplied by tables. No transitivity assumption on $M$ is needed.

## 1. Listing the quotients

The full ambient wreath product has order at most $N^{ct}t!=n^{O(1)}$, so its elements and all needed subgroup tables can be used explicitly. Write $W=P^t\rtimes\operatorname{Sym}(t)$, $Y=A/U^t\le W$, and
$$
                            R=Y\cap S^t.
$$
The group $S^t$ is normal in $W$. The index $[Y:R]$ is at most
$$
                           b=[P:S]^t t!,
$$
which is short. For each position the projection of $R$ to that position is normal in $P$ since the stabilizer in $Y$ has full local image $P$. This projection is contained in $S$ and hence is a product of some of its simple factors. In fact a normal subgroup with nontrivial projection to a simple factor contains that entire factor by taking commutators with it. The product of the orders of the omitted factors at one position is at most $b$, since the stabilizer modulo $R$ maps onto $P$ modulo the projection. Thus the product for all omissions is at most $b^t$.

On the retained simple coordinates, $R$ is a subdirect product and so is a direct product of full diagonals on a partition of those coordinates. To see this, drop the last coordinate and use induction. The kernel on the last simple group is either the whole group or trivial by normality. In the latter case the map onto that coordinate from the preceding product of simple groups factors isomorphically through just one factor, since the images commute and are normal.

Try all choices of retained coordinates and their partitions, checking the omission bound. There are at most $t\ell$ coordinates, giving only a short number of choices. Try all isomorphisms defining the diagonals. Each simple factor has a generating pair, so propagation from such a pair gives at most the square of its order in choices for an identification. The product of these costs is at most $|S|^{2t}\le n^{2c}$.

For each resulting $R$ compute $N_W(R)$ by table searches. Inside $S^t$ its normalizer is $R$ times the omitted factors. Indeed conjugation by a base element cannot move a diagonal to a different support. Within a diagonal the coordinate conjugations must agree in the identified simple group and hence their conjugating elements agree by centerlessness. Therefore
$$
                         [N_W(R):R]\le b^{t+1}.
$$
List all subgroups of this short quotient by generating tuples of length at most the floor of the binary logarithm of its order. This costs a short number of trials. Pull back, keep only the required transitive groups $Y$ with full local images and prescribed intersection $R$, and take their full inverse images in $L^t\rtimes\operatorname{Sym}(t)$. This works because $A$ contains the full kernel $U^t$, and conversely an inverse image with these tests qualifies by taking $X=A$.

## 2. A maximal subgroup in the quotient

Use [Small, Section 1](../GraphPrimePowerActions/Small.md) to list the maximal subgroups of $Y$ if needed. Put $H=M/U^t$ and $C=H\cap R$. Define $D$ to be the inverse image in $M_1$ of $\operatorname{pr}_1(C)$. This is defined because $C$ fixes every position and $M$ contains $U^t$. The group $D$ is normal in $M_1$ since $C$ is normal in $H$, and its index is at most $[H:C]\le b$ by taking the image of the first position stabilizer. It centralizes $U$ since $\operatorname{pr}_1(C)\le S$, and the conjugation action of $P$ on $U$ is trivial on the perfect group $S$. It remains to analyze the projection.

If $C=R$ there are just simple factors. Otherwise $H$ is maximal in $Y$. Conjugation by $Y$ permutes the simple direct factors of $R$. Take an orbit whose product $R_0$ is not contained in $H$, and put $R=R_0\times R'$. Both products are normal in $Y$, so
$$
                            H R_0=Y .
$$
In particular $H$ is transitive on the factors of $R_0$, since inner automorphisms of $R_0$ fix the indices. Also $C$ projects onto $R'$ by the displayed equality. Its projection $Z$ to $R_0$ is normalized by $H$. If $Z=R_0$ then $C$ is subdirect on all simple factors of $R$ and the diagonal argument gives only simple factors upon projection to the first position. This includes possible links between different orbits.

If $Z<R_0$, then $HZ$ is proper in $Y$ since $H\cap R_0\le Z$ and $HR_0=Y$. Hence $Z\le H$ by maximality, and
$$
                         C=Z\times R'.
$$
The cases $Z=1$ and $Z$ subdirect on the factors of $R_0$ again contribute just simple factors. Otherwise, writing the factors of $R_0$ as $F_j$, the projections $Z_j<F_j$ are all nontrivial and proper by transitivity. Their product is normalized by $H$ and is proper in $R_0$. The same maximality argument forces $Z=\prod_j Z_j$.

Fix a factor $F_j$ and let $\widehat Y_j,\widehat H_j$ be the automorphism groups induced on it by the factor stabilizers in $Y,H$, respectively. Identify $F_j$ with its inner automorphism group. Then $\widehat Y_j=F_j\widehat H_j$ is almost simple and $\widehat H_j$ normalizes $Z_j$. No subgroup strictly between $Z_j$ and $F_j$ can be invariant under $\widehat H_j$. Otherwise its transports under $H$ give a well-defined proper product strictly enlarging $Z$ inside $R_0$, again contradicting maximality. Thus
$$
                          \widehat H_j\cap F_j=Z_j .
$$
Indeed this intersection contains $Z_j$, is invariant and cannot equal $F_j$ since $Z_j$ is proper nontrivial. Similarly a proper strict enlargement of $\widehat H_j$ in $\widehat Y_j$ would have a strictly larger proper intersection with $F_j$. Thus $\widehat H_j$ is maximal. By [Burness, Liebeck and Shalev, Theorem 2](https://seis.bristol.ac.uk/~tb13602/docs/maxgen28.pdf#page=2), $Z_j$ is generated by at most four elements.

In the first position each surviving diagonal factor of $R$ uses at least one of the $\ell$ simple coordinates there. Different factors use disjoint coordinates. Projection retains an entire simple factor, or the indicated subgroup of it, whenever its support meets that position. Thus the number of factors of the displayed decomposition of $D/U$ is at most $\ell$. The nonsimple-type entries $B_i$ in the statement are precisely the retained $Z_j$ from this last case, even if some $Z_j$ happen to be simple. Their ambient groups $F_j$ are mutually isomorphic by transitivity, and each uses a separate occurrence of this isomorphism type $T$ in $S$. Every step can be performed on tables by taking images and stabilizers, finding simple factors by minimal normal closures inside direct products, and using the projections to one coordinate per diagonal. Generating tuples of length four can be found by direct trials.

## 3. Repeated factors and the dimension bound

Let $\widetilde S$ be the inverse image of $S$ in $L$. It is a central extension by $U$, since $S$ centralizes $U$. The inverse images $D_j$ of the simple factors commute pairwise for distinct indices. Their commutators are central and trivial when one argument is in $U$, so they give bihomomorphisms on pairs of perfect groups and are trivial.

The restriction of $V$ to $\widetilde S$ is homogeneous. Translates of a simple submodule span by irreducibility, giving semisimplicity, and the isotypic spaces would otherwise give a nontrivial permuted direct sum for $L$. In particular a single simple constituent is faithful. Its image algebra over $\mathbb F_p$ is a full matrix ring over a field $k=\mathbb F_{p^f}$ by the structure theorem for finite simple algebras. Thus it gives a faithful absolutely irreducible representation on a $k$-space of dimension $u$ with $fu\le e$.

Over an algebraic closure pull this representation back to the direct product of the commuting $D_j$. An absolutely simple representation of a direct product is a tensor product of simple modules. Indeed the radicals of the factor algebras act trivially, as their extensions to the tensor product are nilpotent ideals, and the resulting split semisimple algebras are products of full matrix algebras. Write $m_j$ for the dimensions of these tensor factors, so $\prod_j m_j=u$. Each is at least two by faithfulness on the nonabelian $D_j$.

There is no extra field-degree charge for a factor. The $k$-linear span of the image of $D_j$ has dimension $m_j^2$ since extension to the algebraic closure gives exactly the full matrix algebra on its tensor factor acting identically on copies. Dimension of a span of matrices over $k$ is unchanged by field extension. Hence
$$
                  |T_j|\le |D_j|\le p^{f m_j^2}.
$$
For the $h$ different occurrences of $T$ in Section 2 take $m$ to be the smallest of their $m_j$. We have $e\ge f m^h$ and $|T|\le p^{f m^2}$. For $h\ge2$ this gives
$$
             h^2\log_p |T|\le h^2 f m^2
               \le \frac{h^2}{2^{h-2}}e \le 5e.
$$
For $h=1$ use $|T|\le |L|\le N^c$. This proves the asserted bound. $\square$

