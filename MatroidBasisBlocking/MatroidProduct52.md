# The exact cost of blocking every product of two matroid bases

Let two finite matroids have ranks $r,s\ge1$. Give their elements positive masses. A set of forbidden pairs blocks every choice of a basis on each side if no product of two bases is disjoint from it. We determine the best universal lower bound on its mass and classify all equality cases in positive nontrivial ranks. The statement applies to nonrepresentable matroids as well.

A consequence for matrices is stronger than a distance bound to lower rank. Even if the unspecified entries are never filled in, a small erasure pattern must leave a full-rank minor all of whose entries are specified.

## 1. The product bound

Let the ground sets be $I,J$. Write $|U|$ for the sum of masses of elements in $U$ and
$$
 D=\min\{|U|: I\setminus U\text{ has rank below }r\},\qquad
 E=\min\{|V|: J\setminus V\text{ has rank below }s\}.
$$
Thus $D,E$ are minimum cocircuit masses. For $\mathcal F\subseteq I\times J$ let $w(\mathcal F)$ sum the products of the endpoint masses over its pairs.

**Theorem 1.** If $\mathcal F$ meets every product $B\times C$ of bases, then
$$
 \boxed{w(\mathcal F)\ge DE\,\frac{r+s-1}{rs}.}
$$
For $r,s\ge2$ equality holds precisely as follows, after ignoring loops. On each side the nonloops consist of $r+s-1$ parallel classes, with the simplifications uniform of ranks $r,s$ respectively. Every row class has mass $D/s$ and every column class has mass $E/r$. The forbidden set is the union of the full products of paired classes for a bijection between the two families. There are no forbidden pairs involving loops in equality.

The constant is sharp for every $r,s$, including rank one, by taking uniform matroids on $r+s-1$ elements with the diagonal forbidden. Indeed bases of sizes $r,s$ must share an index, and at unit masses the cocircuit sizes are $s,r$.

### Site version

One may also group elements into sites, each of positive mass, defining $D,E$ by deletion of whole sites. A site may have rank greater than one. A forbidden site pair forbids all element pairs in its block, charged only the product of the two site masses. The bound and the equality classification hold in this version, interpreting loops as rank-zero sites. In equality for $r,s\ge2$ each active site has rank one and the parallel classes are classes of sites. Within a site one may ignore any loop elements.

## 2. Proof by contraction on one side and deletion on the other

Work throughout with sites. A family of sites spans if the union of its elements spans the matroid. Blocking all products of bases is equivalent to blocking all products of spanning families. Remove all rank-zero sites, which affects neither the ranks nor the deletion thresholds and cannot increase the forbidden weight. Let
$$
 F(r,s)=\frac{r+s-1}{rs}=1-(1-1/r)(1-1/s).
$$
Induct on $r+s$. If $r=1$, each row site by itself spans and so must have forbidden neighbors of mass at least $E$. The total active row mass is $D$, giving the bound. The other rank-one case is symmetric.

Let $xE,yD$ be the minimum masses of forbidden neighbors of row and column sites respectively. If either ratio reaches one the result follows from total row mass at least $D$ and total column mass at least $E$. Suppose both are less than one.

Pick a minimizing row site $i$ and write $S$ for its forbidden neighbors. Delete $S$ on the column side. This leaves rank $s$ and deletion threshold at least $(1-x)E$. Contract all elements of $i$ on the row side and discard any resulting rank-zero sites. If $i$ has rank $h$, the new rank is $r-h$. This is positive, because a spanning site would require $x\ge1$. The new deletion threshold is at least $D$. Indeed, a spanning family in the contraction is exactly one which spans with $i$ adjoined in the original matroid. Sites turned into loops add no rank in this test. Thus any deletion destroying spanning in the contraction also destroys it in the original matroid while leaving $i$ present.

The remaining forbidden pairs still block every spanning product. Otherwise adjoining $i$ to a surviving row family gives a spanning product without any forbidden pair, since all neighbors of $i$ have been removed. The deleted columns cost at least $xyDE$. By induction
$$
 \frac{w(\mathcal F)}{DE}\ge xy+(1-x)F(r-h,s)
                 \ge xy+(1-x)F(r-1,s).
$$
There is a second bound $xy+(1-y)F(r,s-1)$ by transposition.

Set $A=F(r-1,s)$, $B=F(r,s-1)$ and $z=\max\{A(1-x),B(1-y)\}$. Since $A,B>F(r,s)$ we are done if $z\ge\min(A,B)$. Otherwise
$$
 xy+z\ge(1-z/A)(1-z/B)+z
      = F(r,s)+\frac{(z-(r+s-2)/(rs))^2}{AB}.
$$
This proves the inequality. The scalar optimization is also used in [Exact Rank Distance](../ExactRankDistance/RankDistance46.md). Here the two residual operations depend only on deletion and contraction.

## 3. Equality forces parallel classes

Suppose $r,s\ge2$. The last quadratic and equality of both product factors force
$$
 x=1/r,\qquad y=1/s.
$$
Write $e=E/r$, $d=D/s$. Both contraction arguments are equalities for every minimum site. In particular each minimum row site has rank one, since $F(r-h,s)>F(r-1,s)$ for $h>1$. Every column neighboring a minimum row has degree exactly $d$, by equality in the cost of deleting its neighborhood. By transposition every row neighboring such a column has degree $e$.

Fix a minimum row $i$ and write $S$ for its neighborhood. On contraction of $i$, any site turning into loops must have all its neighbors in $S$, since edges outside $S$ on these discarded rows would be an extra cost. The residual deletion thresholds are exactly $D,E-e$, since a strict improvement in either would force strictness in the bound. In the residual every active row has degree at least $e$: this follows from the equality minimum-degree calculation with $r-1,s$ when $r>2$, and from the rank-one argument when $r=2$.

Any row meeting $S$ has degree $e$ by the preceding neighbor argument. It cannot have a remaining neighbor outside $S$, or its residual degree would be positive and below $e$. Consequently the rows meeting $S$ have exactly that neighborhood, giving an isolated full component of masses $d,e$. They are precisely the sites contracted to loops together with $i$, since any other such row would have to have all its neighbors in $S$, and every original row has positive degree. Hence the component's row class is a single parallel class. Applying the same argument at any of its minimum columns identifies the column class as a parallel class too.

To show every site has minimum degree, induct on $r+s$. If $r>2$, contract the row class just found and delete its column class. The remaining equality configuration has parameters $r-1,s,D,E-e$ and the same minimum scales $d,e$. It has all degrees minimal by induction, and isolation means those degrees were unchanged. Use the opposite operation if $s>2$. At $r=s=2$ the residual after the first operation has row rank one, total row mass $D=2d$ and weight $2de$. Each row has degree at least $e$, forcing equality for all, including in the original array. The component argument now applies to each row and covers all columns by positivity of their degrees.

The number of paired classes is $w(\mathcal F)/(de)=r+s-1$. Any $r$ of the row classes span, since their complement has mass $(s-1)d<D$. As each class has rank one, the simplification is uniform. Likewise any $s$ of the column classes span. The converse follows by the same pigeonhole argument as for the diagonal construction. $\square$

## 4. Universal full-rank minors despite arbitrary erasures

**Theorem 2.** Suppose a rank-$k$ matrix $L$ over any field has nonzero column and row combinations of minimum site supports $D,E$ respectively. If blocks of total weight less than
$$
 DE\,\frac{2k-1}{k^2}
$$
are erased, a nonsingular scalar $k$ by $k$ minor survives whose entire rectangle avoids the erased blocks. This is sharp. For $k\ge2$ equality in the minimum weight needed to destroy all such minors forces the paired parallel classes of Theorem 1 on the row and column matroids.

Indeed deleting row sites drops rank exactly when some nonzero column combination vanishes on the remaining sites. Similarly on the other side. Use the two matroids represented by the scalar rows and columns with the prescribed grouping into sites. A basis on each side gives a nonsingular intersection, since in a full rank factorization the minor is a product of two nonsingular matrices. Theorem 1 proves the result.

For sharpness let $G$ be a $k$ by $2k-1$ rational Vandermonde matrix at distinct points, take $L=G^{\mathsf T}G$ and erase the diagonal. Each set of $k$ columns of $G$ is independent. Thus both site supports at unit masses equal $k$, and every full minor meets the diagonal. The construction works also for $k=1$.

If two matrices, one of rank $k$ and the other of smaller rank, agree off a forbidden set, that set must destroy every full minor. Thus the full-minor conclusion also recovers the sharp distance bound for lowering rank by one. It certifies a concrete surviving minor even when the unspecified values may be chosen inconsistently from one proposed completion to another.
