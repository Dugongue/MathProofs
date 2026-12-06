# Ordinary rank eight for four independent AND gates

**Theorem.** Let \(V\) be any finite-dimensional binary vector space, let \(S_0\subseteq V\) be the common zero set of any finite system of Boolean quadratic equations, and let \(\pi\) be linear with
\[
 \pi(S_0)=\{(x,y,xy):x,y\in\mathbb F_2\}^4.
\]
The ordinary generic rank of the pencil of alternating polar forms of the defining quadratics is at least eight. The bound is sharp, with no limit on the number of auxiliary coordinates or effective compatibility equations.

Ordinary generic rank is rank over the rational function field in the pencil coefficients. The proof uses the cited classifications of low-rank matrix spaces and an exhaustive local image calculation with independent replays. The finite calculation is included in full in Part I. The dimension and contraction results are proved in Part II.

## Assembly of the rank theorem

Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Write the original source as \(V=T\oplus H\), where \(H\) is the common radical of all the defining polars. The equations at \(u+h\) take the form \(q(u)+Lh=0\) with \(L\) linear. The visible image of \(\ker L\) stabilizes \(A^4\) under translations. The four points of \(A\) are affinely independent, so each nonzero difference identifies one unordered pair and no nonzero translation can stabilize \(A\). Thus the visible image of \(\ker L\) is zero. The effective feasible domain \(S\subseteq T\) is defined by compatibility equations with values obtained by applying the annihilator of \(\operatorname{im}L\) to \(q\). A linear right inverse to \(L\) on its image, extended to the equation-value space, gives a quadratic visible map \(\Phi\) on \(T\) with \(\Phi(S)=A^4\). All these polar forms belong to the effective pencil.

Write \(n=\dim T\), \(c\) for the dimension of the compatibility equations, and \(\delta=|S|/2^n\). Suppose the ordinary rank is less than eight. Part I bounds the image of a rank-four pencil by \(5\cdot 2^4\), so the only remaining rank is six. The sign expansion proved in Part I shows that every nonempty visible fiber has size at least \(2^{n-c-7}\): there are \(c\) compatibility conditions and four affine point indicators, each composed with one visible block, and the half-rank is three. Summing over \(4^4\) distinct labels gives
\[
 \delta\ \ge\ 2^{1-c}.
\]
In particular \(c\ge2\), since a nonzero compatibility equation excludes at least one effective point.

Part II shows \(n\le10\). For \(n\le9\), surjectivity forces \(\delta\ge1/2\). If none of the nonzero compatibility equations has positive mean sign and polar rank two, each has mean sign at most \(1/4\). Expanding the indicator of \(S\) in the \(c\)-dimensional compatibility space yields
\[
 \delta\ \le\ 2^{-c}\bigl(1+(2^c-1)/4\bigr)\ \le\ 7/16 .
\]
This is incompatible with \(\delta\ge1/2\). Thus some compatibility equation has rank two and positive mean sign. Its zero set is the union of three affine cosets of its polar radical. By the first-order Schur argument in Part I the generic rank drops by at least two on that radical. The image on each coset is at most \(5\cdot16\); their union has at most \(240\) labels, short of \(256\). This excludes \(n\le9\).

If \(n=10\), Part II proves there is a binary six-dimensional commonly isotropic subspace \(J\), and the cross pencil on \(J\) consists of contractions of \(\bigwedge^2 (T/J)^*\) by its four-dimensional quotient. All sixteen \(J\)-cosets are inhabited by \(S\). For a compatibility quadratic \(f\), take its cross parameter \(v\in T/J\) under this description. On the selector coset \(x+J\), \(f\) is affine and its derivative on \(J\), after identifying \(J^*=\bigwedge^2(T/J)\), is \(\lambda+x\wedge v\) for a fixed \(\lambda\). If \(v\ne0\), the map \(x\mapsto x\wedge v\) has one-dimensional kernel, so the derivative is zero on at most two of the sixteen cosets. If \(v=0\) and the derivative is zero, \(f\) is constant on every coset, hence vanishes identically because each coset is inhabited. Thus a nonzero \(f\) has sign mean at most \(1/8\): an affine restriction of nonzero derivative has mean zero, and each of the at most two constant cosets contributes at most \(1/16\). Consequently
\[
 \tfrac14\ \le\ \delta\ \le\ 2^{-c}\bigl(1+(2^c-1)/8\bigr),
\]
where the lower bound follows from 256 visible labels. This inequality gives \(2^c\le7\), so \(c\le2\). But the upper bound multiplied by \(2^c\) is then strictly less than two, contradicting the fiber divisor bound \(2^c\delta\ge2\). This excludes \(n=10\) and proves the theorem.

For sharpness, use the four defining equations \(z_i+x_iy_i=0\) on twelve bits and project to all twelve bits. The generic alternating matrix has four disjoint nonsingular two-dimensional blocks on the pairs \(x_i,y_i\), and its rank is eight.

## Part I. A rank-four image bound and four-AND rank-six exclusions

Work over \(\mathbb F_2\). Write \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Let \(S\) be a simultaneous zero set of Boolean quadratics on an affine space, and let \(\Phi\) be a quadratic map whose image on \(S\) lies in \(A^m\). Include the polars of the constraints and all coordinates of \(\Phi\) in the combined pencil. Its ordinary rank is the rank of a generic linear combination over the rational function field in its coefficients.

**Theorem.** A combined pencil of ordinary rank at most four has \(|\Phi(S)|\le5\cdot2^m\). Consequently a Boolean quadratic system projecting linearly onto four independent AND gates has ordinary rank at least eight whenever its effective compatibility constraints contain a rank-two quadratic with positive sign mean. This allows arbitrarily many other compatibility constraints and auxiliary variables.

## Preliminaries

On an \(n\)-dimensional affine domain a quadratic \(q\) of polar rank \(2s\) has sign mean \(\beta(q)=0\) or \(\pm2^{-s}\). Indeed, square the mean and use a translation by \(v\) for one summation variable. The inner linear character average vanishes unless \(v\) lies in the polar radical. On that radical, \(q(v)+q(0)\) is linear, so the remaining sum is zero or \(2^{n-2s}\) before normalizing by \(2^n\). In the nonzero case \(q(v+x)=q(x)\) for all \(v\) in the radical. In particular, a positively biased rank-two quadratic is the indicator of one of the four cosets of its polar radical and is a product of two affine bits.

If a quadratic system has \(d\) independent constraints and all combinations have polar rank at most \(2s\), expand its zero indicator as the mean of all sign functions. Every nonempty zero set has size at least \(2^{n-d-s}\). This follows by divisibility when the exponent is nonnegative and by integrality otherwise. A visible fiber on \(S\) requires one more constraint per visible block, since an indicator of a point of \(A\) is the restriction of an affine function on the three visible coordinates. In particular, if the constraint span has dimension \(c\) and has no positively biased nonzero function, \(|S|\le 2^{n-c}\) and \(|\Phi(S)|\le 2^{m+s}\).

An affine subset of \(A^m\) has at most \(2^m\) points. Indeed, the four points of \(A\) are affinely independent. Also, any nonzero difference between two points of \(A\) determines the unordered pair uniquely. Consequently, whenever affine images of several slices all have the same fixed direction, every visible block on which that direction is nonzero uses the same fixed pair in all inhabited slices.

More generally, let \(D\) be a subspace in the common radical of the combined pencil. Along \(D\), the constraints and the output have fixed linear derivatives, independent of the base point. In a feasible \(D\)-coset the feasible points are an affine translate of the kernel of the constraint derivative. Hence all inhabited cosets have visible images with one fixed direction \(E\). If \(h\) of the \(m\) blocks have zero projection of \(E\) and at most \(N\) cosets are inhabited, the number of visible values is at most
\[
  2^{m-h}\min(N,4^h).
\]
For the inactive blocks, membership in \(A^h\) and the constancy on each coset give the two bounds in the minimum.

A rank-two pencil either has a common linear factor in its nonzero alternating forms or is supported on a fixed three-dimensional covector space. Indeed, each nonzero polar is a decomposable alternating product. Its support plane meets the support plane of every other polar, because two disjoint supports give a sum of rank four. If two distinct planes intersect in a line, and a third omits that line, then the three lie in the same three-space. A fourth plane outside that three-space could meet the first two only in their common line and would miss the third. In the common-factor case the two cosets of the annihilator hyperplane are affine domains for all equations and the output, so \(|\Phi(S)|\le 2^{m+1}\). In the three-space case the common radical has codimension at most three, and the preceding bound with \(N=8\) gives the same result. A rank-zero pencil gives \(|\Phi(S)|\le 2^m\).

Two elementary rank facts will be used. First, if the pencil contains a polar \(M\) of rank \(2d\), its restriction to the radical of \(M\) has ordinary rank at most \(R-2d\), where \(R\) is the full ordinary rank. Take a generic pencil element \(B\) and form \(M+tB\) with independent \(t\). Pivot on the nonsingular principal block of \(M\). The first-order term of the Schur complement is \(tB\) restricted to the radical. Any nonzero minor there gives a corresponding nonzero leading term. Second, if \(W\) is commonly isotropic and \(V=U\oplus W\), let \(X:W\to U^*\) be the generic cross block. Its rank is at most \(R/2\), since \(d\) independent cross-pairings yield an alternating nonsingular principal block of size \(2d\). If a fixed subspace \(W_0\subset W\) maps into a fixed \(d\)-space \(D_0\subset U^*\) and the generic image of \(W_0\) spans \(D_0\), then the restriction to \(\operatorname{ann}(D_0)\oplus W\) has rank at most \(R-2d\). Indeed \(W_0\) is in the radical of the restriction and its independent cross-pairings with the omitted \(d\) directions add \(2d\) to the rank.

We use the classification of binary linear spaces of rectangular matrices of upper rank two. Its alternatives are fixed image dimension at most two, fixed common kernel codimension at most two, a compression \(X=e\otimes\alpha+f\otimes\ell\) with \(e,\ell\) fixed, or a reduced exceptional space supported on three rows and three columns. Of the primitive exceptions, only the full alternating \(3\times3\) space has generic rank at most two. In a primitive subspace of the trace-zero triangular exception, the diagonal parameters \(a,b\) are independent and the generic determinant is \(ab(a+b)\). The other two nonalternating exceptions have nonzero generic determinants, directly from the displayed matrices in the source. For rank-one matrix spaces the elementary alternatives are fixed image line or fixed functional line. For that assertion, two rank-one matrices with independent image lines must have the same row line, as otherwise their sum has rank two. Comparing any other matrix with those two forces this row line throughout. [De Séguins Pazzis, Theorem 3.5 and Notation 1](https://arxiv.org/abs/1405.1575)

## A positively biased rank-four constraint

Let \(q\) have rank four and positive sign mean. Its radical \(H\) is commonly isotropic by the rank drop, and \(q\) descends to the four-dimensional complement \(U\). It has ten zero values there. With \(M=B_q\), the Schur complement in \(M+tB\) vanishes. Its quadratic term in \(t\) is \(X^{\mathsf T}M^{-1}X\), where \(X:H\to U^*\) is the generic cross block and \(M^{-1}\) is restricted to \(U^*\). Thus the generic cross image is symplectically isotropic and has dimension at most two.

When the dimension of the cross domain is at most two, the common-kernel alternative below is immediate. In the other cases the rectangular classification gives either a fixed proper span \(I\subset U^*\) of all cross images or a common kernel of codimension at most two in \(H\). In the exceptional cases the common image has dimension at most three. In the compression case, use \(H_0=\ker\ell\). If \(X(H_0)\) is generically zero, this is a common kernel of codimension one. Otherwise \(e\) belongs to the generic cross image. Isotropy puts the whole generic image, and hence all coefficient images, in the fixed symplectic orthogonal hyperplane of \(e\). This proves the two alternatives. The common-kernel case has a common polar radical of codimension at most six. There are at most \(40\) inhabited cosets, since \(q\) has zero fraction \(5/8\). The fixed-direction bound gives at most \(5\cdot2^m\).

If \(\dim I=3\), the induced symplectic form on \(I\) has a one-dimensional radical line. Modulo that line the cross matrices have rank at most one. Their images cannot all be in a fixed line, since the full images span \(I\). Hence there is a fixed hyperplane in \(H\) whose generic image lies in the radical line. Either it is a common kernel or its image is generically the entire radical line. In the latter case the second rank fact gives a hyperplane restriction of rank at most two. Its two affine cosets have combined image at most \(2\cdot2^{m+1}\).

If \(\dim I\le2\), put \(F=\operatorname{ann}(I)\subset U\). If \(\dim F=2\) and \(F\) is symplectic, \(I\) is also symplectic for \(M^{-1}\). The generic cross rank is then at most one, so either \(\dim I\le1\) or there is a common kernel of codimension one. Otherwise \(F\) contains a two-dimensional isotropic subspace for \(q\). Write \(P\) for such a subspace. On each of the four \(P\)-cosets in \(U\), \(q\) is affine. The number of feasible selector points is therefore \(0,2,\) or \(4\) before any other constraints. Two points lift to one affine domain with zero restricted pencil, while four points lift to an affine domain of rank at most two, since all cross terms from \(P\) to \(H\) vanish. The image bound in either case is at most \(2^m\) times half the selector count. Summing over the ten selector points gives \(5\cdot2^m\).

## A positively biased rank-two constraint

Choose affine coordinates \(a,b\) with \(q=ab\) and let \(H\) be its radical. The restricted pencil on \(H\) has rank at most two. If it has a common covector factor there, choose a commonly isotropic \(W\subseteq H\) of codimension one in \(H\). If the restriction is zero, use \(W=H\). Thus the dimension of a complement \(U\) to \(W\) is at most three. With cross block \(X:W\to U^*\), apply the second rank fact and the rectangular classification. If \(\dim W\le 2\), whole polar support has dimension at most five and no classification is needed.

If the cross images have proper span in \(U^*\), a nonzero direction \(u\in U\) crosses trivially with \(W\). When \(\dim U=3\), the six \(q=0\) selector points contain at least two disjoint \(u\)-lines. To see this, a direction with nonzero \((a,b)\)-component occurs between two of the three allowed pairs, each with two values of the third coordinate. A direction with zero \((a,b)\)-component occurs at each allowed pair. Their lifts and the remaining single selector lifts are at most four affine domains with zero pencil. When \(\dim U=2\) there are just three selectors, which also gives the required bound. A common cross kernel of codimension at most two gives whole common polar support of dimension at most five. At most \(24\) cosets are inhabited since \(q\) has zero fraction \(3/4\). The fixed-direction bound gives \(4\cdot2^m\). In a compression \(X=e\otimes\alpha+f\otimes\ell\), either \(\ker\ell\) is common cross kernel or its generic image spans the line of \(e\). The latter gives a hyperplane restriction of rank at most two and image at most \(4\cdot2^m\). The same arguments cover cross rank at most one by the rank-one alternatives. In the remaining case the reduced cross pencil is the alternating \(3\times3\) space and whole common polar support has dimension at most six. Any invertible change on the three selector coordinates preserves this normal form by a matching change on the three free coordinates, using congruence of alternating matrices. Therefore we may keep \(q=ab\).

It remains to consider the case where the pencil on \(H\) has no common factor. Its support is then a fixed three-space, and its restriction on a three-dimensional complement of the common radical \(J\subset H\) is the full alternating pencil. Work over the parameter field and denote by \(k=(k_1,k_2,k_3)\) the generic kernel vector on this complement. Its components are independent linear forms in the parameters. Pivoting the rank-two block on this complement leaves rank at most two, so the cross rows from \(a,b\) into the remaining radical \(\langle k\rangle+J\) have joint rank at most one.

If the cross rows on \(J\) vanish altogether, the full common polar support has dimension at most five. If their images on \(J\) span a fixed line in the selector dual space, there is one fixed nonzero selector direction whose cross row vanishes on \(J\). The joint rank-one property and the other nonzero row on \(J\) force that direction to pair trivially with \(\langle k\rangle+J\). The hyperplane adding only this selector direction to \(H\) has rank at most two. The remaining possibility by the rank-one classification gives a common kernel of codimension one in \(J\). Remove that common radical temporarily. Write \(t\) for the one remaining coordinate from \(J\), so the effective support has dimension six. Write \(l_1,l_2\) for the two cross coefficients with \(t\) and \(R_1,R_2\) for the cross rows with the three-space. The coefficient image on \(J\) spans the full selector dual plane, so \(l_1,l_2\) are independent. The generic rank-one conclusion says
\[
 l_2(R_1 k)+l_1(R_2 k)=0.
\]
In the polynomial ring, the two independent linear forms are coprime. It follows that \(R_i k=l_i d\) for a single homogeneous linear form \(d\).

If \(d\) lies in the span of \(k_i\), a linear change of \(t\) by a function on the three-space makes \(R_i k=0\). Any row with linear entries satisfying this identity has the form \(k^{\mathsf T}C\) for a constant alternating \(3\times 3\) matrix \(C\), by comparison of monomials in the independent \(k_i\) and the other parameter coordinates. Such a row is also the pairing of a fixed three-space vector with the generic alternating form on that three-space. Thus adding a fixed three-space vector to each selector direction kills both rows. The full pencil is supported on two disjoint alternating three-spaces, with \(q=ab\) in the first.

Otherwise evaluation modulo \((k_1,k_2,k_3)\) shows that \(l_i\) are in the span of the \(k_i\). Choose the three-space basis with \(k_1=l_1,k_2=l_2\). Denote its coordinates by \(x,y,z\). Subtracting \(d\) times the first and second coordinate rows, respectively, reduces \(R_i k=l_i d\) to the zero identity just handled. After the same fixed adjustments, the remaining pencil is generated by the polars of
\[
 ab,\qquad yz+at,\qquad zx+bt,\qquad xy,\qquad ax+by.
\]
Thus every case still to be bounded is supported on one of three explicit six-coordinate models: alternating cross, disjoint alternating three-spaces, and the displayed mixed model.

## Output bounds in six-coordinate support

Split off a common polar radical \(D\), retaining six coordinates and equations with \(q=ab\) among them. Let \(L\) be the fixed constraint derivative along \(D\). Applying the annihilator of \(\operatorname{im} L\) to the constraints gives effective compatibility on the six coordinates, including \(q\). Choosing a linear right inverse for \(L\) on its image and extending it linearly gives a quadratic representative of the output on each inhabited \(D\)-coset. Its polars are linear combinations of the original polars, so remain in the stated model. Directions along \(D\) act through the fixed derivative of \(\Phi\) on \(\ker L\). The fixed-direction bound with \(N=48\) gives \(|\Phi(S)|\le 5\cdot2^m\) except possibly when exactly three blocks are inactive. Only these three blocks then need consideration, since the other blocks each use a fixed pair.

Suppose there is another independent effective compatibility equation \(f\) in addition to \(q\). Its restriction to the three allowed \((a,b)\)-cosets has the same quadratic part in the four free variables on each. If that polar is nonzero, \(f=1\) on at least four points of each coset by the sign formula. Otherwise its restrictions are affine. If every restriction vanished identically, coefficient comparison at the three \((a,b)\)-points gives \(f\in\langle ab\rangle\). Thus at least one restriction is a nonzero affine function, and excludes at least eight points. In either case at most \(40\) feasible six-coordinate points remain. This suffices for the three inactive blocks.

When only \(q=ab\) is imposed, the three-block map is defined on the entire 48-point set. For such a domain, a single output block induces a partition of those points by its labels in \(A\). A common refinement of any three single-block partitions with at least two of them having at most three cells, or any one having at most two, has at most 36 cells. It suffices to bound refinements of two distinct four-cell partitions and one partition of three or four cells. Repeating a four-cell partition gives at most 16 cells.

The following exhaustive finite lemma checks the three six-coordinate cases. It works directly with Boolean functions on the 48 feasible inputs and verifies the count rather than sampling partitions. A scalar function from the model is a linear combination of the listed quadratics and all affine polynomials. Represent its truth table by a mask. For a block with coordinate truth tables \(x,y,z\), the condition of being in \(A\) is exactly \(z=x\mathbin{\&}y\). Thus to list all its partitions, it suffices to take each pair \(x,y\) in the scalar function space for which \(x\mathbin{\&}y\) also lies there. The cells corresponding to input pairs \(11,10,01,00\) are respectively \(z,x+z,y+z,1+x+y+z\), with addition as XOR. The common refinement is given by nonempty intersections of cells. The table records all four-cell partitions and the number of triples exceeding 40 cells after omitting repetitions and using the product bound above.

| Six-coordinate pencil | Four-cell partitions | Refinements exceeding 40 cells |
| --- | ---: | ---: |
| Alternating cross | 185 | 0 |
| Disjoint alternating three-spaces | 170 | 0 |
| Mixed | 2 | 0 |

Here is a standalone verification of every entry. Integers in each mask use the increasing binary order of the source vectors, with coordinates indexed from zero. The names \((a,b,t,x,y,z)\) are used for the six coordinates; in the alternating cross case \((a,b,t)\) is the selector triple.
```python
from itertools import combinations, combinations_with_replacement

inputs = [v for v in range(64) if v & 3 != 3]
whole = (1 << len(inputs)) - 1
variables = [
    sum(((v >> j) & 1) << i for i, v in enumerate(inputs))
    for j in range(6)
]
a, b, t, x, y, z = variables

models = [
    (
        (a & b, a & t, b & t,
         (a & y) ^ (b & x), (a & z) ^ (t & x), (b & z) ^ (t & y)),
        185,
    ),
    ((a & b, a & t, b & t, x & y, x & z, y & z), 170),
    ((a & b, (y & z) ^ (a & t), (z & x) ^ (b & t),
      x & y, (a & x) ^ (b & y)), 2),
]

for quadratics, expected_four in models:
    space = {0}
    for generator in [whole, *variables, *quadratics]:
        space |= {mask ^ generator for mask in space}

    partitions = set()
    for left, right in combinations_with_replacement(sorted(space), 2):
        product = left & right
        if product not in space:
            continue
        cells = (product, left ^ product, right ^ product,
                 whole ^ left ^ right ^ product)
        partition = tuple(sorted(cell for cell in cells if cell))
        if len(partition) >= 3:
            partitions.add(partition)
    four = sorted(partition for partition in partitions if len(partition) == 4)
    assert len(four) == expected_four

    for left, right in combinations(four, 2):
        joined = tuple(a & b for a in left for b in right if a & b)
        if len(joined) * 4 <= 40:
            continue
        for third in partitions:
            if len(joined) * len(third) <= 40:
                continue
            assert sum(bool(a & b) for a in joined for b in third) <= 40
    print(expected_four)

```

Thus the three inactive blocks have at most 40 outputs, giving the general \(5\cdot2^m\) bound. The case with no positively biased constraint was already covered by sign counting.

## Application to the original projected AND problem

For a system of quadratic equations with linear projection onto \(A^m\), decompose the original source into an effective complement and the common radical \(D\) of the original equation polars. The equations have the form \(q(u)+Lw=0\), with \(w\in D\) and \(L\) linear. The visible image of \(\ker L\) stabilizes \(A^m\) by translation, so is zero by affine independence of \(A\). Each feasible complement coordinate therefore has a unique visible label. Applying a linear right inverse of \(L\) gives a quadratic representative map for that label, with its polars and the effective compatibility polars all in the restricted original pencil.

Now assume \(m=4\) and ordinary rank at most six. If a positively biased rank-two compatibility quadratic exists, its zero set is three cosets of its polar radical. On each coset the rank drops by two, so the rank-four image bound applies to the restricted constraints and visible map. Their union has at most \(3\cdot5\cdot16=240\) values, below the required 256. This proves the ordinary rank bound eight in the stated regime. In particular it applies to either normal form \((ab,uv)\) or \((ab,uv+aw)\), since both contain \(ab\).

## Part II. A ten-dimensional reduction for ordinary rank six

Work over \(\mathbb F_2\), and let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). A quadratic presentation of \(A^4\) means a common zero set of binary quadratics whose linear projection is exactly \(A^4\). Its polar pencil is the linear space of alternating forms obtained from the defining quadratics. Ordinary rank is the rank of a generic pencil matrix over the rational function field in its coefficients. Effective dimension is the codimension of the common radical of the pencil.

**Theorem.** Every quadratic presentation of \(A^4\) of ordinary rank six has effective dimension at most ten. Consequently, every such presentation of effective dimension at least eleven has ordinary rank at least eight. There is no bound on the number of defining equations or auxiliary coordinates.

**Proof.** We first give the two ingredients used to connect the quadratic presentation to an alternating pencil.

Choose a complement to the common radical. In these effective coordinates \(x\), the original equation vector has the form \(q(x)+Lh\), where \(h\) ranges through the common radical and \(L\) is linear. Write \(S\) for the set of \(x\) for which \(q(x)\) belongs to the image of \(L\). The image of \(\ker L\) under visible projection is a translation stabilizer of \(A^4\), hence zero. In fact the four elements of \(A\) are affinely independent, so the difference of two distinct points determines the unordered pair uniquely. A linear right inverse of \(L\) on its image, extended to the equation-value space, therefore defines a quadratic map \(\Phi\) from the complement with \(\Phi(S)=A^4\). The polars of its coordinate functions and of the compatibility equations defining \(S\) belong to the effective pencil.

The second ingredient is that a binary hyperplane on which the effective pencil has ordinary rank at most four excludes rank six for any presentation of \(A^4\). We give the image bound underlying this step. Let \(S'\) be a common zero set of quadratics on an affine \(N\)-space, let \(\Psi(S')\subseteq A^m\), and suppose the combined polar pencil of the equations and quadratic map has ordinary rank at most \(2r\). A visible fiber uses one more quadratic equality per block: compose \(\Psi\) with the affine function that restricts on \(A\) to the desired point indicator. If \(c\) is the dimension of the equations, each nonempty fiber has size at least \(2^{N-c-m-r}\). To see this, a quadratic of polar rank \(2s\) has sign sum \(0\) or \(\pm2^{N-s}\), by squaring the sum and summing first over translations. Only the polar radical survives, where the normalized quadratic is linear. Expanding the indicators of \(c+m\) equations then gives divisibility by \(2^{N-c-m-r}\) when that exponent is nonnegative. For a negative exponent the same expression is a lower bound.

A combined rank-two pencil has image size at most \(2^{m+1}\), even with compatibility equations. Its nonzero polar supports are pairwise intersecting two-dimensional covector spaces. They either share a fixed line, or lie in a fixed three-dimensional space. Indeed, if two supports meet in a line omitted by a third, the third is spanned by its intersections with both, and any further support outside their three-space could meet both first supports only in the omitted line. In the common-line case, restrict to its two affine level sets. The equations and outputs are affine on each, and an affine subset of \(A^m\) has size at most \(2^m\). In the fixed-three-space case, the annihilator of that space is in the common radical. On each inhabited coset the visible affine image has the same direction \(E\), since both the compatibility and output derivatives along the common radical are fixed. Each block with nonzero projection of \(E\) must use the same edge of \(A\) on every inhabited coset, by uniqueness of the difference. If \(j\) blocks have zero projection of \(E\), at most \(2^{m-j}\min(8,4^j)\le 2^{m+1}\) labels are possible.

A combined rank-four pencil has image size at most \(7\cdot2^m\). If all nonzero compatibility equations have nonpositive sign mean, its feasible density is at most \(2^{-c}\), so the fiber lower bound gives at most \(2^{m+2}\). A positive-mean rank-two compatibility equation has three feasible cosets of its polar radical. Restriction to that radical lowers ordinary rank by at least two by the Schur complement calculation given below. The rank-two bound on each coset gives at most \(3\cdot2^{m+1}\). There remains a positive-mean rank-four compatibility equation with polar \(M\). Its radical \(J\) is isotropic for the combined pencil by the same calculation. The cross matrix from \(J\) into the dual of a four-dimensional complement has generic isotropic image for the inverse form of \(M\), so has ordinary rank at most two. The binary upper-rank-two classification shows that either its collective image is proper or its common kernel has codimension at most two. To check this consequence, the compression spaces either already have one of those properties, or have matrices of form \(e\otimes\alpha+f\otimes\ell\) with \(e,\ell\) fixed. The latter case has common kernel of codimension at most one if every \(\alpha\) is a multiple of \(\ell\). Otherwise the generic image contains \(e\), so isotropy puts all images in the fixed hyperplane perpendicular to \(e\). The exceptional spaces all have collective image of dimension at most three. Rank one follows from the elementary outer-product criterion, and a domain of dimension at most two already gives the kernel case. [De Séguins Pazzis, Theorem 3.5](https://arxiv.org/abs/1405.1575)

In the proper image case, some nonzero complement direction is orthogonal to all cross pairings. The positive-mean rank-four compatibility equation has ten zero points on this four-dimensional complement. For any nonzero direction \(v\), six of these points are paired with another zero in direction \(v\): expand the two zero indicators and use that the derivative is a nonconstant affine function. The zeros therefore partition into three such affine lines and four singletons. On their seven lifts the polars all vanish, giving the bound \(7\cdot2^m\). In the common-kernel case that kernel lies in the common radical of the full pencil and has codimension at most six. At most \(40\) of its cosets satisfy the rank-four compatibility equation, whose zero fraction is \(5/8\). The fixed-direction count used in the rank-two case gives \(2^{m-j}\min(40,4^j)\le 5\cdot 2^m\). Applying the rank-four bound on the two cosets of a binary hyperplane gives at most \(14\cdot2^4=224\) labels, less than \(256\). Applying it on the whole source also excludes ordinary rank at most four.

We now prove the dimension bound for rank six. The operator-space argument uses a zero common radical and the absence of a nonzero fixed binary covector in the generic row space. These conditions will also suffice for the matrix-structure statements used in Part III. Extend scalars to an algebraic closure \(k\) of \(\mathbb F_2\) and pick a rank-six matrix \(Q\) from the pencil, possible over the infinite field \(k\). Write the effective space as \(U\oplus H\), with \(H=\operatorname{rad}(Q)\) and \(\dim U=6\). For an independent generic matrix \(B\) the Schur complement of the nonsingular \(U\)-block in \(Q+tB\) must vanish, since the rank is at most six. Its coefficient of \(t\) is \(B|_H\), so \(H\) is isotropic for the full pencil. For the generic cross map \(X\colon H\to U^*\) its coefficient of \(t^2\) is \(X^{\mathsf T}Q_U^{-1}X\). Consequently the image of \(X\) is isotropic in the symplectic six-space \(U^*\), and \(\operatorname{rank}X\le 3\). The common kernel of the cross maps is zero because a vector in that kernel would lie in the common radical of the effective pencil.

No nonzero fixed \(k\)-vector belongs to the image of the generic \(X\). Indeed, its extension by zero on \(H\) would belong to the generic row space of \(B\): the rows obtained by pairing vectors of \(H\) with \(B\) give exactly the cross image. The condition that a fixed covector lies in the generic full row space is specified by augmenting the generic binary-coefficient matrix by a row and requiring all seven-row minors to vanish. Coefficient comparison in the generic parameters gives homogeneous linear equations over \(\mathbb F_2\) on the fixed row. Existence of a nonzero solution over \(k\) therefore implies a nonzero binary solution. Its kernel is a binary hyperplane containing the generic radical of \(B\), so has restricted rank four. To see the rank drop, pass to the symplectic quotient of \(B\). The hyperplane becomes the orthogonal hyperplane of a nonzero vector, and its restricted radical has dimension one. This contradicts the image bound.

We use two facts about operator spaces over \(k\). A reduced space has zero common kernel and collective image equal to its target. A reduced space is primitive when its upper rank drops neither by restricting its domain to a hyperplane nor by quotienting its target by a line. For the upper-rank-two primitive classification, the largest field size avoids the exceptional binary spaces, and the sole primitive type is the three-dimensional alternating matrix space on a three-dimensional domain. For upper rank three over \(k\), the primitive space or its transpose has the form \(h\mapsto\varphi(v\wedge h)\), where \(v\) varies through a four-dimensional space and \(\varphi\) is a fixed surjection from its second exterior power to the target. [De Séguins Pazzis, Local linear dependence seen through duality II, Theorems 5.5 and 5.8](https://arxiv.org/abs/1306.5722)

Consider first any generic rectangular pencil of rank at most two with zero common kernel and no nonzero fixed vector in its generic image. Reducing the target to the collective image preserves both properties. Rank one forces domain dimension at most one: two nonzero rank-one matrices of incompatible row and column directions would sum to rank two, so either there is a fixed image line or all matrices vanish on one fixed hyperplane. If rank two drops upon restricting to a hyperplane, the restricted pencil still has no common kernel and no fixed generic image, so that hyperplane has dimension at most one. If no such drop occurs, quotient by a fixed target line also cannot lower generic rank, by the condition on fixed vectors. The rank-two primitive classification gives domain dimension three. Thus in all cases the domain has dimension at most three.

It follows that when \(\operatorname{rank}X\le 2\), \(\dim H\le 3\), and when \(\operatorname{rank}X=3\) drops on a domain hyperplane, \(\dim H\le4\). Otherwise, reduce the target to the collective image of the cross maps. The resulting rank-three pencil is primitive, so Atkinson's classification applies. If it is of alternating kind, its domain has dimension four. In the transpose case the reduced target has dimension four. Its fixed annihilator \(R_0\subset U\) has dimension two. The generic selector kernel \(\ker(X^{\mathsf T})\) contains \(R_0\), and modulo \(R_0\) is the line of the generic operator's parameter \(v\) in the four-dimensional source of the alternating-kind transpose. Indeed the generic rank is three and the alternating map kills \(v\). These generic lines span \(U/R_0\).

In the transpose case, the cross rank is three, so it already contributes six to the full rank. The selector block of \(B\) must vanish on \(\ker(X^{\mathsf T})\). To check this, pair three independent selector directions with three directions of \(H\) and eliminate that alternating principal block. The selector directions in \(\ker(X^{\mathsf T})\) are orthogonal to the pivot directions in \(H\), so elimination preserves their mutual pairings. Now add an independent multiple of \(Q\) to \(B\). The cross map is unchanged, so \(Q_U\) must itself vanish on \(\ker(X^{\mathsf T})\). Each element of \(R_0\) then pairs trivially with \(R_0\) and the generic line modulo \(R_0\). Since those lines span the quotient, this would give a nonzero radical for the nonsingular \(Q_U\). Thus the transpose case is impossible. We have proved \(\dim H\le4\) and the effective dimension bound \(\dim U+\dim H\le10\).

## Structure at effective dimension ten

**Theorem.** In any ordinary-rank-six quadratic presentation of \(A^4\) with effective dimension ten, there is a unique binary six-dimensional subspace \(J\) isotropic for all pencil forms. If \(V\) denotes the four-dimensional quotient, there is a binary identification \(J=\bigwedge^2 V^*\) under which the space of cross maps consists of all contractions by \(v\in V\). All sixteen binary \(J\)-cosets are inhabited. Their visible images partition \(A^4\) into sixteen Cartesian products of four two-point edges.

**Proof.** Keep \(Q,U,H,X,k\) from the first theorem. Now \(\dim H=4\). If \(X\) is primitive, the preceding proof shows it has alternating kind. Thus \(X(v)(h)=\varphi(v\wedge h)\) for a linear map \(\varphi\) from \(\bigwedge^2 H\) to \(U^*\). Pull back the inverse form \(Q_U^{-1}\) under \(\varphi\). Its value on \((v\wedge h,v\wedge k_1)\) is zero by isotropy. The multilinear four-slot form
\[
 (a,b,c,d)\ \longmapsto\ Q_U^{-1}\bigl(\varphi(a\wedge b),\varphi(c\wedge d)\bigr)
\]
is therefore alternating: it vanishes when two adjacent slots in a pair agree by the wedge, and when one slot from each pair agrees by the stated isotropy. It is a scalar times the four-dimensional volume form. If that scalar is zero, the collective cross image is isotropic, with dimension at most three. Generic rank three would then make its generic image fixed, which has already been excluded. Otherwise the volume pairing is nondegenerate on \(\bigwedge^2 H\), as is seen by pairing complementary two-subsets of a basis, so \(\varphi\) is an isomorphism.

For any nonzero \(v\), wedge with \(v\) now has rank three, giving rank six of the full alternating matrix by its cross block. If a pencil element has zero cross block, its \(U\)-block vanishes on every selector kernel of \(X(v)^{\mathsf T}\), by adding an independent multiple of that pencil element to the generic form. The symplectic identification \(Q_U^{-1}\) takes the Lagrangian cross image to its annihilator in \(U\). Therefore, after transport to \(\bigwedge^2 H\), the \(U\)-block of such a pencil element again gives an alternating four-slot form by the same argument. It is a scalar multiple of the volume pairing and hence of \(Q_U\) after transporting back. We conclude that every nonzero full pencil matrix over \(k\) has rank six.

This constant rank conclusion contradicts the existence of the presentation. Let \(c\) be the dimension of the effective compatibility equations and \(\delta\) the feasible density. For one fixed visible block, let \(f_y\) be its four quadratic point indicators, obtained from affine functions on \(A\) as before. For every \(y\) and compatibility equation \(q\), the polynomial \(f_y+q\) is nonconstant on \(S\) by surjectivity. Its sign mean is at most \(1/8\), since it has rank six when its polar is nonzero and mean zero when affine. The conditional sign means of the \(f_y\) on \(S\) average to \(1/2\). Expanding the compatibility zero indicators gives \(\delta\le 1/4\). Surjectivity in dimension ten gives \(\delta\ge 1/4\), so equality holds and \(\Phi|_S\) is bijective. Also no nonzero compatibility function is constant, and each has sign mean at most \(1/8\). Thus
\[
 \tfrac14\le 2^{-c}\bigl(1+(2^c-1)/8\bigr),
\]
which forces \(c\le2\). The sign sum on \(S\) of the sum of the four visible products is exactly \(2^4\) by bijectivity, because each block contributes three positive signs and one negative sign. Its expansion over the \(c\) compatibility equations is divisible by \(2^{10-3-c}\) since each scalar term has rank at most six. The exponent is at least five, a contradiction.

It remains that \(X\) has ordinary rank three and restricts to rank two on a three-dimensional hyperplane \(D\subset H\). The reduced restriction \(X|_D\) has zero common kernel and no fixed generic image vector. Its rank cannot drop on a further hyperplane since that would be a two-dimensional rank-one space with these same two properties. Its target cannot be quotiented by a line to drop rank by the condition on fixed vectors, so it is primitive. The rank-two classification identifies it with the alternating three-dimensional operator space. In particular, its collective image \(E_0\) has dimension three and, after choosing bases, \(X|_D\) is the map \(h\mapsto v\wedge h\), where \(v\) ranges over the three-dimensional \(D\), and \(E_0=\bigwedge^2 D\). The subspace \(E_0\) is isotropic for \(Q_U^{-1}\). Every two nonzero bivectors in dimension three are decomposable and their support planes meet in a line, making them elements of \(v\wedge D\) for a common \(v\). The latter spaces are isotropic for all \(v\).

Take \(h_0\) complementary to \(D\) in \(H\) and put \(U_0=\operatorname{ann}(E_0)\subset U\), a three-dimensional space. The pairing of \(X(h_0)\) against \(E_0\) under \(Q_U^{-1}\) is proportional, in volume coordinates \(E_0^*\simeq D\), to \(v\), since it annihilates \(v\wedge D\). Both this pairing and \(v\) are linear in the pencil coefficients. Hence the proportionality is by one fixed scalar: compare two independent values of the surjective parameter \(v\), and compare their translates by an element of its parameter kernel. The scalar is nonzero, since otherwise all cross images lie in the Lagrangian \(E_0\), making the generic cross image of rank three fixed. Via \(Q_U^{-1}(E_0)=U_0\), we may therefore use coordinates on \(U_0\) in which \(h_0\) pairs with \(U_0\) by the linear covector \(v\) after rescaling.

The generic form restricted to \(U_0\) vanishes on \(\ker v\), because that subspace lies in the selector kernel of \(X^{\mathsf T}\). In volume coordinates on \(U_0\), its alternating block is represented by a vector \(r\) linear in the coefficients. The vanishing says \(v\cdot r=0\). Comparing coefficients of the three independent entries of \(v\) and of the complementary parameters forces \(r=Mv\) for a fixed alternating three-by-three matrix \(M\). Every such \(M\) is the cross-product matrix for a fixed vector \(c\). Expanding determinants therefore shows that the \(U_0\)-block is the wedge of the fixed covector \(c^*\) with \(v\), where \(c^*\) is the associated coordinate row. On \(U_0+H\), the whole pencil is \((c^*+h_0^*)\wedge v\), with \(h_0^*\) one on \(h_0\) and zero on \(U_0+D\). Its restriction to the six-dimensional hyperplane \(J=\ker(c^*+h_0^*)\) of \(U_0+H\) vanishes.

A descent argument makes \(J\) binary and identifies its cross maps. For the cross space \(X'\) on \(J\) into the dual of the four-dimensional quotient, the common kernel is zero and its generic image has no fixed nonzero vector by the same arguments as for \(X\). Thus \(X'\) has ordinary rank three (the rank-two case has domain dimension at most three), and all domain hyperplanes retain rank three (otherwise the domain has dimension at most four). The collective target must have dimension four because dimension three would make the image fixed. The space is primitive, and only the transpose alternating-kind classification can apply to a six-dimensional domain. Since the domain has dimension six, the exterior-power map in that classification is invertible. Thus over \(k\) all cross maps of \(X'\) are contractions of \(J=\bigwedge^2 V^*\) by vectors in the quotient \(V\).

To prove that \(J\) is intrinsic, suppose \(J'\) is another common isotropic six-dimensional space, and its projection to \(V\) has dimension \(d\). Each \(h\in J\cap J'\), regarded as an alternating form on \(V\), vanishes when one argument lies in that projection: pair \(h\) with \(J'\) under every cross map and allow its parameter to run through \(V\). Therefore \(6-d=\dim(J\cap J')\le\binom{4-d}{2}\). This is impossible for \(d=1,2,3,4\), so \(J'=J\). Its reduced row-echelon matrix is invariant under Frobenius, hence has binary entries.

Let \(W\) be the binary space of cross maps of \(X'\), of dimension four. Over \(k\), the contraction description gives an isomorphism \(f_0\) from \(W\) to \(V\) such that \(X'(b)^{\mathsf T} f_0(b)=0\) for all \(b\in W\). This polynomial identity imposes homogeneous linear equations over \(\mathbb F_2\) on \(f_0\). Over \(k\) all solutions are scalar multiples of \(f_0\), since the generic kernel is its parameter line and a fixed linear transformation preserving every line is scalar. Thus a nonzero binary solution \(f\) exists and is an isomorphism. For each \(h\in J\), the bilinear form on \(W\) obtained by pairing \(X'(b)(h)\) with \(f(b')\) is alternating by the identity on the diagonal. This identification of \(J\) with all alternating forms on \(W\simeq V\) is injective by zero common kernel and surjective by dimension. This proves the contraction claim over \(\mathbb F_2\).

Finally the compatibility equations and visible map restrict to affine functions on each \(J\)-coset. Each visible image is affine, so has at most \(16\) elements of \(A^4\). There are sixteen cosets and the total image has \(256\) labels. Thus all bounds are attained and the images are pairwise disjoint. An affine subset attains \(16\) only if its four projections each have size two, and it is then their full Cartesian product. This proves the stated partition.

## Exclusion at effective dimension ten

**Theorem.** At effective dimension at least ten, every quadratic presentation of \(A^4\) has ordinary rank at least eight.

**Proof.** Only dimension ten remains by the first theorem. Suppose its rank is six, and use the binary \(J\) of the preceding theorem. Identify its quotient with the four-dimensional binary space \(V\). The effective compatibility space \(C\) has dimension \(c\). On the coset with selector \(x\in V\), the derivative along \(J\) of a compatibility function \(q\) is the covector
\[
 \lambda_x(q)=\lambda_0(q)+x\wedge v(q)\ \in\ \bigwedge^2V=J^*,
\]
where \(v(q)\) is its binary cross parameter. In fact the derivative is affine linear in the coset selector, with linear term given by the cross map just identified.

Each of the sixteen cosets has a feasible affine domain mapping onto sixteen labels. Its dimension must be at least four. Since the ambient coset has dimension six, \(\lambda_x\) has rank at most two on \(C\) for each \(x\). For every nonzero \(q\in C\), its derivative is zero on at most two cosets. If \(v(q)\ne0\), wedge with that vector has one-dimensional kernel, so the equation \(\lambda_x(q)=0\) has either zero or two solutions \(x\). If \(v(q)=0\), a zero derivative would make \(q\) constant on each coset. Every coset is inhabited, so these constants would all be zero and \(q\) would be the zero function.

Count pairs \((x,q)\) for which \(q\ne0\) and \(\lambda_x(q)=0\). If \(c\ge3\), the rank bound gives at least \(16(2^{c-2}-1)\) such pairs, and the per-equation bound gives at most \(2(2^c-1)\). The lower bound is strictly larger for \(c\ge3\), so \(c\le2\). Since any nonzero compatibility equation has zero derivative on at most two cosets, its mean sign is at most \(1/8\), by canceling the sign sum on the other cosets. The density of feasibility is at most \(2^{-c}(1+(2^c-1)/8)\). The fiber lower bound for rank six yields density at least \(2^{1-c}\) because there are \(256\) visible labels. These two inequalities contradict each other when \(c\le2\). Thus dimension ten is also excluded.

## Part III. A universal image bound for ordinary rank six

This is the image-counting consequence of the rank-four bound in Part I and the rank-six structure proof in Part II.

**Theorem.** Let \(A=\{(x,y,xy):x,y\in\mathbb F_2\}\). Let \(S\) be the common zero set of any finite system of Boolean quadratic equations on an affine space, and let \(\Phi\) be a quadratic map with \(\Phi(S)\subseteq A^m\). If the ordinary generic rank of the combined polar pencil of the equations and the coordinates of \(\Phi\) is at most six, then
\[
  |\Phi(S)|\le 15\cdot 2^m.
\]
In particular, ordinary rank six cannot present four independent AND gates, with arbitrary auxiliary variables.

**Proof.** The rank-four bound gives the result directly when the rank is at most four, so suppose the generic rank is exactly six. Also assume \(S\ne\varnothing\).

First split off the common polar radical \(D\). The equation and output derivatives along \(D\) are linear and independent of the base point. Write \(L\) for the derivative of the equation vector along \(D\). On each inhabited \(D\)-coset the solutions form a translate of \(\ker L\), and their visible image has the same direction \(E\), the image of \(\ker L\) under the output derivative. When \(E\) projects nontrivially to a block, every inhabited coset uses the same edge of \(A\) in that block. Indeed, a nonzero difference determines its unordered pair in \(A\) uniquely. Let \(h\) be the number of remaining blocks. The image size is at most \(2^{m-h}\) times the image size on these \(h\) blocks. If \(h\le3\) this gives at most \(2^{m+h}\le8\cdot 2^m\). Suppose \(h\ge4\).

In a complement to \(D\), write \(n\) for the effective dimension. The feasible set in that complement is the zero set of the quadratic compatibility functions obtained by annihilating \(\operatorname{im}L\) in the equation-value space. A linear right inverse on \(\operatorname{im}L\), extended to the entire equation-value space, gives a quadratic map on the complement for the \(h\) remaining blocks. The value on each inhabited coset is well-defined because its direction \(E\) projects to zero on these blocks. The original combined polar pencil descends to the complement, retains ordinary rank six, and has zero common radical there. It contains the polars of the new constraints and of the \(h\)-block map. It therefore suffices to show that this map has at most \(15\cdot2^h\) labels.

If the rank-six generic row space of the effective pencil contains a nonzero fixed binary covector, its kernel is a hyperplane on which the ordinary rank drops to four. In the six-dimensional symplectic quotient of the generic form, that hyperplane is the perpendicular of a nonzero vector. The restriction has one-dimensional radical there and rank four. The two affine cosets give at most \(2\cdot5\cdot2^h=10\cdot2^h\) labels by Part I.

Otherwise apply the rank-only structure argument of Part II to this effective pencil. Its hypotheses are ordinary rank six, zero common radical, and absence of a fixed binary covector in the generic row space. It gives \(n\le 10\). At \(n=10\), its primitive case gives a pencil all of whose nonzero binary members have rank six. Its other case gives a common isotropic subspace \(J\) of dimension six, a four-dimensional quotient \(V\), and binary coordinates \(J=\bigwedge^2 V^*\) in which every cross map is contraction by some \(v\in V\). Here we use the matrix-structure statements before imposing surjectivity or deriving saturation of the \(J\)-cosets.

Let \(c\) be the dimension of the compatibility functions on the effective domain. The sign mean \(\beta(q)=\mathbb E(-1)^{q}\) of a Boolean quadratic of rank \(2s\) is zero or \(\pm2^{-s}\). Thus the feasible density \(\delta\) satisfies
\[
  2^c\delta=1+\sum_{q\ne 0}\beta(q),
\]
where the sum is over that compatibility space. No nonzero constant belongs to the compatibility space because the feasible set is nonempty. Any visible fiber has at least \(2^{n-c-h-3}\) points: expand the signs of its \(c\) compatibility conditions and one point-indicator condition per visible block, and every sign sum is divisible by \(2^{n-3}\) when that quantity is integral. If the displayed fiber bound is below one, it follows simply from nonemptiness. Write \(I\) for the number of visible labels. We have
\[
  I\le 2^{h+3}\left(1+\sum_{q\ne 0}\beta(q)\right)
  \quad\text{and}\quad
  I\le 2^n\delta .
\]

If \(n\le9\) and a compatibility equation has rank two and positive bias, its zero set is the union of three affine cosets of its polar radical. Restriction to that radical has ordinary rank at most four by the Schur-complement pivot on the rank-two form. The three cosets give at most \(3\cdot5\cdot2^h=15\cdot2^h\) labels. Otherwise all nonzero compatibility biases are at most \(1/4\). For \(c\le2\), the fiber bound gives
\[
  I \le 2^h(6+2^{c+1})\le14\cdot2^h .
\]
For \(c\ge3\), the feasible mass bound gives
\[
  I \le 2^9(1/4+3/(4\cdot2^c))\le176<15\cdot2^h.
\]

Now let \(n=10\). In the primitive case every nonzero compatibility function has bias at most \(1/8\), because its polar is rank six or the function is nonconstant affine. In the other case, all functions restrict to affine functions on each \(J\)-coset. If some coset is empty of feasible points, at most 15 cosets contribute, each giving an affine image of size at most \(2^h\). Suppose all 16 cosets are inhabited. For a compatibility function \(q\), the derivative on \(J\) on the coset with parameter \(p\in V\) has the form
\[
  \lambda_q+v_q\wedge p\in\bigwedge^2 V = J^*
\]
for a fixed \(\lambda_q\in J^*\) and the cross parameter \(v_q\in V\). If \(v_q\ne0\), this derivative vanishes on at most two cosets, since \(p\mapsto v_q\wedge p\) has one-dimensional kernel. On all other cosets the sign average is zero, so \(\beta(q)\le2/16=1/8\). If \(v_q=0\) and \(\lambda_q\ne0\), every coset has sign average zero. If both vanish, then \(q\) is constant on each coset, and it vanishes on all of them since each contains a feasible point. Thus every nonzero compatibility bias is at most \(1/8\) in either structural case that remains.

When \(c\le3\) the fiber bound now gives
\[
  I\le2^h(7+2^c)\le15\cdot2^h .
\]
When \(c\ge4\) the feasible mass bound gives
\[
  I \le 2^{10}(1/8+7/(8\cdot2^c))\le184<15\cdot2^h .
\]
Multiplying by the factor for the discarded blocks proves the claim. Four AND gates require \(4^4=256>15\cdot 2^4=240\) labels. Since alternating forms have even rank, every exact presentation has ordinary generic rank at least eight. The usual four disjoint AND equations attain eight.
