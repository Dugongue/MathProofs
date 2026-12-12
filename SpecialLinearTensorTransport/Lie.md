# Removing inner actions on split Lie algebras in tensor isomorphism

## 1. Result

Work over a fixed finite field $k$ of characteristic $p\ge5$. Use bilinear coordinates $T:X\times Y\to Z$, with comparison $hT(x,y)=T'(fx,gy)$. We recover the set of simultaneous triples $(\det f,\det g,\det h)$. In the natural tensor convention invert the first two entries.

Compute by linear equations the Lie algebra
$$
 \mathfrak d(T)=\{(a,b,c):cT(x,y)=T(ax,y)+T(x,by)\}.
$$
Use either of the following two Lie algebras $L$, in the indicated ambient matrix spaces.

* For the three-mode test take $L=[\mathfrak d(T),\mathfrak d(T)]$ on $X\oplus Y\oplus Z$.
* For the one-mode test take its projection on $X$ alone. One may instead first choose either other mode as the label.

The bracket is the commutator, and brackets of subspaces mean their linear span. Genuine comparisons carry $L$ onto its counterpart by conjugation. One may also iterate the derived operation until it stabilizes. Use the same rule on both sides.

**Theorem.** The following conditions suffice for a polynomial-time Turing reduction to ordinary three-tensor isomorphism over $k$.

1. On each side $L$ is a direct sum of split $\mathfrak{sl}_{r_i}(k)$, with $r_i\ge3$ and $p\nmid r_i$.
2. The elementary inner actions of Section 3 on the source lift to actual tensor automorphisms. This condition is **tested by ordinary TI**, one comparison per generator.
3. Write $E_W=\operatorname{End}_L(W)$ for the commutant on each designated mode. In the three-mode test require every matrix factor $\operatorname{Mat}_t(F)$ of $E_W/\operatorname{rad}E_W$ to have $t\le C\log_2(N+2)$. In the one-mode test require $t[F:k]\le C\log_2(N+2)$ on $W=X$ only. Here $N$ is the input length and $C$ is fixed.

For the one-mode test there is no hypothesis on the other two commutants, and one can recover an ordinary transporter and generators for the full attainable determinant subgroup. All algorithms are deterministic given verified Lie bases. On the class in condition 1 such bases are obtained from the raw input by a Las Vegas algorithm in expected polynomial time. Bounded trials instead give a polynomial-time test which may abstain and cannot certify an incorrect basis.

In particular the sizes of the Lie factors, the degrees of their natural representations and the lengths of radical filtrations are unrestricted. No assumption identifies a Lie algebra with an algebraic group of symmetries. The lifting test is essential to this argument in positive characteristic. This is an informal sufficient theorem for [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/abs/2306.03135). Arbitrary tensors need not pass these tests.

## 2. Lie automorphisms

Here are elementary facts used in the reduction. Put $L_r=\mathfrak{sl}_r(k)$ under the stated hypotheses. With respect to the trace-zero diagonal space, the weights of the off-diagonal units $e_{ij}$ are the distinct nonzero functions $\alpha_{ij}(d)=d_i-d_j$. This follows since a difference of two weight vectors has sum zero and cannot be a nonzero constant vector when $p\nmid r$. Two such functions are proportional only for the same or reversed pair. Projection onto simultaneous eigenspaces preserves every ideal, by interpolation for each diagonal operator separately. A nonzero diagonal element has nonzero bracket with some off-diagonal unit. From an off-diagonal unit one obtains its diagonal difference by a bracket with the reverse unit, then the reverse unit and all others by brackets. This proves simplicity. The centroid, equivalently the commutant of the adjoint operators, is $k$. Indeed it preserves each root line and its scalar is unchanged by bracketing with a matrix unit when the bracket is nonzero. These brackets connect all root lines and generate all diagonal differences.

Call $0\ne e\in L_r$ extremal if $[e,[e,L_r]]\subseteq ke$. These are precisely the rank-one matrices $u\phi$ with $\phi(u)=0$. The latter satisfy $[e,[e,y]]=-2\phi(yu)e$. Conversely $\operatorname{ad}(e)^3=0$, so after extension to an algebraic closure all eigenvalues of $e$ agree, by taking their differences on the full matrix algebra $kI\oplus L_r$. Trace zero now makes $e$ nilpotent. In Jordan form a block of length at least three gives a nonzero second superdiagonal in a double bracket with a diagonal matrix having a one in the first position of that block, after subtracting a scalar to give trace zero. This cannot be a multiple of $e$. If there are two blocks of length two and no larger one, taking the reverse unit in just one block gives a nonzero multiple of its forward unit alone. This too is impossible. This proves the assertion.

The maximal linear spaces of extremals together with zero are
$$
 A_u=\{u\phi:\phi(u)=0\},\qquad B_\phi=\{v\phi:\phi(v)=0\},
$$
indexed by projective vectors and covectors. Indeed a sum of two rank-one matrices with independent images and independent covectors has rank two. Once two independent matrices share one side, any third must share that side. Each indicated space has dimension at least two. Distinct spaces in one family have zero intersection. Across families the intersection is nonzero exactly for incidence $\phi(u)=0$. This incidence graph is connected since two vectors admit a common annihilating covector, and dually.

An automorphism of $L_r$ thus preserves the two families or interchanges them. After composing if needed with $x\mapsto-x^t$, assume it preserves them. Images of the coordinate stars give vectors $v_i$ and covectors $\phi_i$ with $\phi_i(v_j)=0$ exactly for $i\ne j$. Thus the $v_i$ are a basis. After an inner change by a matrix in $GL_r(k)$ each $e_{ij}$ goes to $c_{ij}e_{ij}$. Brackets for distinct triples give $c_{ij}c_{j\ell}=c_{i\ell}$, hence $c_{ij}c_{ji}=1$ and $c_{ij}=d_i/d_j$. These multipliers are diagonal conjugation. Since the root units generate, every automorphism is now accounted for. Between direct sums the minimal nonzero ideals are exactly the factors by simplicity and zero center. Thus factors can only permute within a common $r$.

## 3. The lifting test and determinant-preserving normalization

Use the chosen bases to prescribe, for each factor, conjugation by $I+t e_{ij}$ on that factor and the identity on all others, for $i\ne j$ and $t\in k$. Ask whether a tensor self-comparison induces this action on $L$. These are ordinary TI queries. In fact a desired correspondence $A\mapsto B$ on an operator amounts to a commuting square $gA=Bg$. For a tuple require all component squares. Use every member of a basis of $L$ in a single query for the generator.

Suppose all tests succeed. The group $P_0$ of inner actions by $\prod_i SL_{r_i}(k)$ is generated by these elementary conjugations, by elementary row reduction. It is perfect since for distinct $i,j,\ell$ the commutator of $I+t e_{i\ell}$ and $I+e_{\ell j}$ is $I+t e_{ij}$. Let $A$ be the preimage of $P_0$ in the true source automorphism group. The image of $[A,A]$ is all of $P_0$. Every member of $[A,A]$ has **all three determinants one**, even when the tested Lie algebra was projected to a single mode. Consequently every such inner action can be implemented at zero determinant cost. This uses no choice of compatible lifts of individual generators.

In each factor form the finite set of all nonzero scalar multiples of off-diagonal units in the chosen coordinates, regarded as operators or tuples of operators. Mark their union $S$ as an unordered set, and similarly $S'$ at the target. Every comparison can be adjusted on the source, preserving its three determinants, so that it maps $S$ to $S'$. Indeed Section 2 gives its action as a factor permutation, possible negative transposes and $GL_r$ conjugations. Every $GL_r$ matrix is a diagonal matrix times an $SL_r$ matrix. Negative transpose normalizes the inner $SL_r$ action, so all $SL_r$ contributions can be moved to the source and removed. The remaining operations preserve the required sets. The argument applies equally to source self-comparisons.

The restricted comparisons thus have the full determinant sets. They need not include all transporters. The restricted source self-comparisons form a group and every nonempty restricted cross-comparison is a coset of it.

## 4. Queries and fixed permutations

To mark a finite operator set use the coordinate algebra $k^S$ with its multiplication. Its algebra isomorphisms permute the coordinate idempotents. Include the bilinear evaluation map from $k^S\times W$ into $W$ given by $(a,w)\mapsto\sum_s a_s s_W w$ on each designated mode. For tuples use the same coordinate algebra throughout. Marking coordinate vectors prescribes partial matches.

Test feasibility and then fix the permutation of one cross-comparison by trying images one index at a time, retaining all previous choices. For self-comparisons fix earlier points and try each image of the next point. Complete every feasible choice to one full permutation by the same method. By successive point stabilizers the completed permutations generate the source permutation image. Keep also the identity task. For each fixed permutation it will suffice to compute the determinant set or obtain one representative together with the determinant image for the identity task. Indeed lifts of the generating permutations together with the kernel generate the source group. Translate the resulting determinant subgroup by a single attained cross tuple.

For a fixed feasible permutation on $S$, the matrix space $M_W$ of linear maps satisfying its commuting squares has the form $uE_W$ for an invertible $u$, by taking any actual comparison for the proof. This follows because the off-diagonal units generate the Lie algebra under brackets. Compute a generator $Q_W$ of this right module without knowing $u$. Write $J=\operatorname{rad} E_W$. Modulo $M_W J$ this is the regular module for $E_W/J$. On each matrix factor choose an $F$-basis $w_1,\ldots,w_t$ of the image of the first diagonal matrix unit on the right, and take $\sum_i w_i e_{1i}$. This generates that component by multiplication by matrix units. Lift the sum over the factors. The resulting $Q_W$ generates $M_W$ since the quotient by its generated module equals its own product with $J$ and $J$ is nilpotent. Thus $Q_W=u b$ for a unit $b$ and is invertible. For self-comparisons with identity permutation use $Q_W=I$. Finite algebra computations here use [Ivanyos and Qiao, Theorem 18](https://arxiv.org/abs/1708.03495).

All remaining maps on $W$ have form $Q_W b$ with $b\in E_W^\times$. The action by left multiplication by $b$ on $E_W$ can be exposed exactly. Include one map $y\mapsto yv$ into $W$ per basis vector $v$ and target map $y\mapsto Q_W yv$. The forced auxiliary action is therefore $y\mapsto by$. Quotients and subspaces are exposed by projections and inclusions.

### Three modes

On each matrix factor take the first-column quotient of the left action. This gives the $F$-linear matrix $b_i$ of size $t$. Successive exterior multiplications over the pinned field $F$ force the actions on the exterior powers because their images span. Their total dimension over $k$ is $[F:k]2^t$, polynomial by hypothesis. The last line carries $\det_F b_i$. By multiplying copies of $F$ along a binary exponentiation chain for $(|F|-1)/(q-1)$ and taking the inclusion of $k$, obtain a $k$-line carrying its norm. These are bilinear maps over $k$. On a composition series of the $E_W$-module $W$, the factors are the column modules with computable multiplicities $m_i$, so
$$
 \det_k(Q_W b)=\det_k Q_W\prod_i N_{F_i/k}(\det_{F_i} b_i)^{m_i}.
$$
Multiply the lines with these multiplicities. Test all prescribed triples by marking their values in the same original comparison, accounting for the known $\det Q_W$. There are constantly many triples. This concludes this case.

### One mode

Write $E=E_X$. Starting from $Q_X E^\times$, each column action of $b_i$ has at most $q^{t[F_i:k]}$ possible images of a basis vector. These images can be pinned in order by the preceding first-column construction with vector marks. After all columns are fixed, lift the resulting unit of $E/J$ arbitrarily into $E$. Every lift is a unit by nilpotence. Update the translate by right multiplying by this lift. The residual matrices now lie in $1+J$.

Proceed from $1+J^a$ to $1+J^{a+1}$ using the additive quotient $J^a/J^{a+1}$. A coordinate $\lambda$ of that quotient can be pinned by exposing $k1+J^a$ in the left multiplication action, then quotienting by the kernel of $\lambda$ inside $J^a$. The subspaces are preserved by the surviving maps, and the image of $1$ records precisely that coordinate. Test every scalar value with the earlier pins retained. Update the translate by $1+u$ for any lift $u$ of the chosen quotient vector. The new residual lies in $1+J^{a+1}$. Nilpotence ends this chain at a known label map.

Apply the same stabilizer procedure as above throughout the column and additive chains. More explicitly, on the source identity task the successive stabilizers fix previous columns, then previous additive coordinates. For each possible next image in these subgroups complete one feasible choice through the remaining stages. For the initial comparison and earlier permutation tasks simply take one completion. At a partial column stage the source subgroup fixes the corresponding basis vectors and the target maps have their specified images. At an additive stage multiplication adds coordinates modulo $J^{a+1}$. Thus each task is a coset of the indicated source subgroup, and only the sum of the numbers of next images gives rise to representative tasks. Each completion uses at most a polynomial number of queries. All earlier restrictions depend only on the label and hold automatically once that label is fixed.

For a known label $f$, the other two maps are a simultaneous equivalence of ordered matrices $hT(x_i,-)=T'(fx_i,-)g$ for a basis $x_i$. These are module isomorphisms of a two-vertex diagram. For clarity, form the endomorphism algebra of the direct sum of the two diagrams by linear equations. The projections $e,e'$ onto the summands are conjugate by a unit exactly when the diagrams are isomorphic. Modulo the radical, test equality of the ranks of these projections on each simple matrix factor and choose a conjugating matrix by bases. Lift the unit. If the transported projection $u$ now differs from $e'$ by a radical element, the unit $e'u+(1-e')(1-u)$ carries $u$ to $e'$ by conjugation. Restrict to recover one actual comparison. For the final source kernel with identity label all solutions are units of the source diagram endomorphism algebra. Their joint determinants on the two vertex spaces follow from the same column multiplicity formula as above. Each matrix factor can independently give any norm determinant in $k^\times$ by surjectivity of finite-field norms and unit lifting. This gives the final kernel subgroup and completes the proof of the one-mode assertion.

**Compilation.** All the queries retain the original comparison. Pack named spaces and separate copies for map occurrences into one direct sum with projections by an auxiliary coordinate algebra whose basis is pinned by a forward shift and first vector. A single block map links occurrences to their underlying spaces by identity identifications, using the sum into each underlying slot. Bundle the unary and bilinear maps separately on disjoint occurrence slots, with mixed terms zero. Vector marks use arrows from a pinned line. This packing leaves the moving coordinate algebra of $S$ as an ordinary named space with its own multiplication. The result uses a constant number of tensors of orders at most three, so [Chen et al., Theorem 4.1](https://arxiv.org/abs/2306.03135) gives one polynomial-size ordinary TI pair per query.

## 5. Constructing split Lie bases

For a direct sum as in condition 1 the centroid is a product of copies of $k$. Indeed the previous centroid calculation applies factor by factor, with no cross maps since each factor equals its own derived algebra and commutes with the others. Compute the centroid by linear equations and split it by simultaneous eigenspaces of a basis at all elements of $k$. The nonzero simultaneous eigenspaces are exactly the simple summands. For each, infer $r$ from dimension $r^2-1$. Ultimately verify every basis by rank and its full bracket table. A malformed input cannot be certified by this procedure.

Here is the randomized step on a promised summand. Pick uniform $x$ and find the simultaneous eigenspaces over $k$ of the adjoint action of a basis of the center of its Lie centralizer. Iterate through the basis, intersecting each surviving space with the eigenspaces at the $q$ possible values. The nonzero spaces remain in direct sum, so there are only polynomially many. Test generators of the one-dimensional spaces for extremality and a nonzero double bracket.

In the unknown standard coordinates it suffices that $x$ be conjugate to $\operatorname{diag}(0,1,A)$ with $A$ having irreducible characteristic polynomial of degree $m=r-2>1$ and trace $-1$. Then $x$ has distinct eigenvalues over the closure, its Lie centralizer becomes the full trace-zero diagonal space, and the root from the first two rational eigenlines is a one-dimensional simultaneous eigenspace over $k$. The probability of this event is $\Omega_q(1/r)$ for all large $r$. Indeed the trace fiber in $\mathbb F_{q^m}$ has $q^{m-1}$ elements, of which at most $m q^{m/2}$ lie in proper subfields. Divide the remainder by $m$ to count distinct irreducible polynomials. Each gives a disjoint matrix conjugacy class of size $|GL_r(k)|/((q-1)^2(q^m-1))$. Divide their total size by $q^{r^2-1}$, using $|GL_r(k)|/q^{r^2}=\prod_{i=1}^r(1-q^{-i})$ bounded below at fixed $q$. For the bounded exceptional dimensions one may simply enumerate the summand to find an extremal.

Given an extremal $e$, solve $[[e,f],e]=2e$ for $f$ and put $h=[e,f]$. In standard coordinates write $e=u\phi$. The equation says $\phi(fu)=1$, and $h=u\phi f-fu\phi$. It acts on $u$ by $1$, has image in $\langle u,fu\rangle$ and acts modulo $u$ there by $-1$. Thus $h$ is diagonalizable with eigenvalues $1,-1,0$ of multiplicities $1,1,r-2$. We may now use hidden coordinates with $h=e_{11}-e_{22}$ and $e=e_{12}$. The $-2$ eigenspace of $\operatorname{ad} h$ is the reverse line, since $p\ge5$. Normalize its generator $f'$ by $[e,f']=h$.

Take a nonzero element $c$ in the center of the joint centralizer of $e,f',h$. In these coordinates this center is the line of $\operatorname{diag}(a,a,b,\ldots,b)$ with $2a+(r-2)b=0$. We have $a\ne b$ since $p\nmid r$. On the $+1$ eigenspace for $\operatorname{ad} h$, the two eigenspaces of $\operatorname{ad} c$ are the spans of $e_{1i}$ and $e_{i2}$ for $i\ge3$. Choose either one and pair with the opposite $c$-eigenvalue in the $-1$ space for $h$. Either orientation can be called $e_{1i}$ and $e_{i1}$, by negative transpose followed by interchanging the first two coordinates and correcting the sign of $e$. Choose dual bases under
$$
 \frac{\operatorname{tr}(\operatorname{ad} x\,\operatorname{ad} y)}{2r}=\operatorname{tr}(xy).
$$
The identity follows by expanding left and right multiplication on the full matrix space and using the trivial scalar summand. Dual bases amount to choosing a basis on the remaining $r-2$ coordinates and its dual. Brackets with $e,f'$ and between opposite spaces give the remaining off-diagonal units and diagonal differences. All operations in this paragraph take place in the given Lie algebra and require only linear algebra. This proves the expected time and certification claims.

## 6. An explicit family

Take the raw bracket tensor $L_r\times L_r\to L_r$ in arbitrary independent bases. Its derived algebra of triples is the diagonal adjoint copy of $L_r$. Here is a verification.

Suppose $[a x,y]+[x,b y]=c[x,y]$. Swapping the inputs gives $[d x,y]=[x,d y]$ for $d=a-b$. For diagonal $h$ this gives $[dh,h]=0$. Extending the bilinear identity to the algebraic closure and using the dense set of diagonals with distinct entries shows $d$ preserves diagonals. Taking $h,e_{ij}$ now gives $d e_{ij}=s_{ij}e_{ij}+t_{ij}$ with $t_{ij}$ diagonal and $\alpha_{ij}d=s_{ij}\alpha_{ij}$ on diagonals. The relation $\alpha_{ij}+\alpha_{j\ell}=\alpha_{i\ell}$ makes all $s_{ij}$ equal, since the two summands are independent. After subtracting this scalar, the equation on two different root units forces every $t_{ij}$ to commute with every other root unit, hence to vanish. Thus $d$ is scalar.

Absorb the input scalar difference into $c$ to reduce to $a=b$. For diagonal $h,h'$ the equation implies that the $ij$ entry of $a h$ is proportional to $\alpha_{ij}(h)$. Subtract a common inner derivation on all three spaces so $a$ preserves diagonals. The equation for $h,e_{ij}$ then gives
$$
 a e_{ij}=u_{ij}e_{ij}+v_{ij}e_{ji}+t_{ij},\qquad
 c e_{ij}=(s+u_{ij})e_{ij}-v_{ij}e_{ji},
$$
where $t_{ij}$ is diagonal and $a h=sh$ follows from the same root addition argument. Subtract $sI$ on the two inputs and $2sI$ on the output. For distinct $i,j,\ell$ apply the equation to $e_{ij},e_{j\ell}$. The reverse-unit cross brackets vanish, so comparison gives $v_{i\ell}=0$, $u_{i\ell}=u_{ij}+u_{j\ell}$ and $\alpha_{j\ell}(t_{ij})=\alpha_{ij}(t_{j\ell})=0$. Varying the triple forces every $t_{ij}=0$, using both positions of the pair. The additive equations give $u_{ij}=d_i-d_j$ for some $d_i$, yielding a diagonal inner derivation after subtracting a scalar from its implementing matrix. All brackets span $L_r$, so the output is forced. This proves the assertion since the remaining scalar triples are central.

Simultaneous conjugations lift the elementary actions and the adjoint commutant is $k$. Thus this family passes both tests for unbounded $r$. Direct sums also pass. In fact for distinct summands the mixed equation forces the cross components of $a,b$ to have central image and hence to vanish. The bracket spans each summand, forcing $c$ to preserve them as well. The commutants on the modes are then products of copies of $k$. No basis alignment or matching of the summands is required as input.
