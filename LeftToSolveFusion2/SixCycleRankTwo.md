# Rank-two universality with six-cycle unit components

Over each fixed field, binary rank-at-most-two partial matrix completion remains polynomial-time equivalent to the field's existential theory when every row and column has at most four specified entries, the specified zeros form a forest, and every nontrivial connected component of the specified ones is either a single edge or a six-cycle. The reduction for fields with at least eight elements uses one common entry-list construction. Over the reals the resulting restricted problem is \(\exists\mathbb R\)-complete. The comparison uses the nonzero-arithmetic preprocessing from the existing [rank-two universality proof](https://github.com/Dugongue/MathProofs/blob/main/RankTwoAndRingUniversality/RankTwoCompletion.md).

## Projective lines and normalization

Write the specified entries as determinant pairings \([u,v]=u_1v_2-u_2v_1\) of row and column factors. This is equivalent to a dot-product factorization through two dimensions. Every vertex incident to a one has a nonzero factor. A prescribed zero between such vertices identifies their projective lines.

Use one zero-edge tree per projective line label. Give every occurrence a distinct leaf of the right bipartition type. One can use a tree of maximum degree three and subdivide a pendant edge once where necessary to respect the bipartition. Assign each auxiliary vertex a private specified-one leaf to force nonvanishing. This has degree at most four, and witnessed auxiliary vertices lie on disjoint single-edge unit components. An isolated specified-one edge between two terminals can impose that the corresponding lines are distinct. Use it to enforce pairwise distinct reference labels \(0,1,\infty\), to keep every arithmetic variable finite, and to force designated variables to be nonzero. Use a separate terminal for every end of every such edge. Designated terminals on arithmetic cycles use at most one zero edge and two one edges.

After a common projective change of coordinates take representatives \(r_t=(1,t)\) and \(r_\infty=(0,1)\); transformations change all brackets by the same nonzero determinant and preserve the ratios used below. For an isolated one, distinct lines suffice to attain the required value. For a six-cycle, use row line labels \(R_0,R_1,R_2\), and column label \(C_i\) linked to both \(R_i\) and \(R_{i+1}\), with indices modulo three. If all six unscaled brackets are nonzero, the unit equations are solvable exactly when
\[
\prod_{i=0}^2 \frac{[R_i,C_i]}{[R_{i+1},C_i]}=1.
\]
Indeed after choosing a nonzero scale for the first row, the first unit equation determines the first column scale, the second determines the next row scale, and the process closes exactly under the product condition. All these scales are local to the one component. Zero-tree edges identify lines and allow unrelated nonzero scales. Thus any compatible projective assignment extends to every matrix entry.

## Arithmetic from six-cycles

Use the same row labels \(R_0=0,R_1=1,R_2=\infty\) for every gate, with fresh occurrence leaves.

- Translation \(y=x-1\) for finite \(x\) and finite nonzero \(y\) uses \((C_0,C_1,C_2)=(\infty,x,y)\). The ratios are \(1,-(x-1),-1/y\). The required nonzero brackets hold exactly on the stated relation and domain.
- The nonzero constant \(m=-1\) uses \((\infty,0,m)\). The ratios are \(1,1,-1/m\). The construction works in characteristic two as well.
- Define \(G(x,y,z)\) with \((C_0,C_1,C_2)=(x,y,z)\) all finite. Its exact relation is
\[
z=\frac{x(y-1)}{x-1},
\qquad x\notin\{0,1\},\quad y\ne1,\quad z\ne0 .
\]
The ratios are \(x/(x-1),-(y-1),-1/z\). Let \(d\) be the value \(2\), imposed by the translation \(d-1=1\). Here \(d\) is a finite variable which can be zero in characteristic two.

To implement \(ab=c\) for nonzero \(a,b,c\) when \(a\ne1\), introduce \(x,y\) and impose \(G(x,d,a)\), \(y-1=b\), and \(G(x,y,c)\). The first relation forces \(a=x/(x-1)\), and any \(a\ne0,1\) extends by \(x=a/(a-1)\). The other relations then force \(ab=c\) and admit it. Call this the restricted multiplication relation.

For arbitrary nonzero \(a,b,c\), choose auxiliary nonzero \(p,q,u\) and impose the restricted products \(pq=a\), \(qb=u\), \(pu=c\), with \(p,q\ne1\). Every valid product \(ab=c\) admits such a factorization: choose \(p\) outside \(\{0,1,a\}\) and put \(q=a/p\). The converse follows by multiplication. The construction uses a fixed number of six-cycles per gate.

For the nonzero addition gate \(a+b=c\), use the multiplication relation to require \(ac^{-1}=u\) and \(bc^{-1}=v\) via \(uc=a\) and \(vc=b\), introduce \(w=mv=-v\), and impose \(u-1=w\). These are equivalent to the original gate, with every variable declared nonzero except finite-only auxiliaries explicitly allowed above. In particular \(a,b,c\ne0\) ensures \(u-1\ne0\). Pins to one identify the corresponding label with the reference \(1\).

## Assembly and scope

The previous nonzero-arithmetic reduction turns an existential field formula into a polynomial-size system of these gates over every field with at least eight elements. Each gate produces a fixed number of unit components. The zero forests and private witnesses have size linear in the total occurrence count. Every satisfying field assignment yields a completion by normalization, and every completion yields the required field assignment in the projective frame. Membership in the existential theory uses two coordinates per row and column.

For smaller fixed finite fields, use the earlier [subcubic coloring reduction](https://github.com/Dugongue/MathProofs/blob/main/LeftToSolveCrossovers/SparseRankTwo.md). It gives NP-hardness with the specified ones a matching and the specified zeros a union of paths. Since the existential theory of the fixed finite field is in NP, this gives the stated equivalence there as well. A disjoint \(2\times2\) identity anchor preserves all restrictions and forces exact rank two on yes instances.

All claims above have written proofs. The construction uses the projective determinant pairing from the chromatic crossover and the nonzero-gate system from the rank-two universality result. Priority is provisional.
