# Tensor isomorphism at every bounded width ratio

**Research draft.** Fix constants $0<\epsilon\le C$. Let $X,Y,Z$ have dimensions $n,n,c$ over $k=\mathbb F_q$ with
$$
                         \epsilon n\le c\le Cn.
$$
We consider ordinary isomorphism of trilinear forms, with three independent invertible maps on these distinguished spaces.

**Theorem.** A deterministic algorithm recognizes a basis-invariant class of sources and, on acceptance, lists every isomorphism to any target. The bit cost in standard field coordinates is $2^{O(n)}q^{O(1)}$. For a uniform source the decline probability is at most
$$
                              O(1/q)+q^{-\Omega(n)} .
$$
The constants depend only on $\epsilon,C$. In particular the class has density tending to one and the time is $q^{o(n)}$ for every $q\to\infty$. The width can oscillate arbitrarily in this range. The algorithm can decline, and it gives no subexponential guarantee at fixed field size.

The key step is to use linear combinations of rank-one contractions. Single pairs $x,y$ with $A(x,y,-)=0$ are rare when $c\ge2n$. A high-rank matrix in a small pair of frames can still contract to zero. We choose a small matrix space for these contractions, combine them with stars of ordinary pairs, and balance the number of equations in each ambient dimension separately.

## 1. Small matrix spaces

Fix $s=8$, $L=4$ and an integer $d\ge 10+C$. Put $p=sd$. In two copies of $k^p$ fix $s$ coordinate blocks of dimension $d$. Write $\mathcal G$ for the product of the two block-diagonal general linear groups, acting on $k^p\otimes k^p$ in its two factors. We use $q$ spaces $T$ of dimension $s$ in this tensor product with these properties.

* Every nonzero element of $T$ over $k$ has matrix rank at least $p-L$. The total supports on both sides are full, meaning that contracting one factor against any nonzero covector is nonzero on at least one matrix of $T$.
* The stabilizer in $\mathcal G(k)$ consists only of the two overall scalars. Likewise if block-diagonal endomorphisms $G,H$ satisfy $(G\otimes I+I\otimes H)T\subseteq T$, both are scalar.
* Distinct spaces are inequivalent under $\mathcal G(k)$ even allowing simultaneous permutations of the blocks.

These can be found deterministically in $q^{O(1)}$ time for all sufficiently large $q$ by exhaustive enumeration. To prove existence take an ordered list of $s$ independent uniform draws from the full matrix space. Any specified nonzero linear combination is uniform. The chance its rank is below $p-L$ is at most $4q^{-(L+1)^2}$ by counting kernel subspaces with the Gaussian bound. A union over fewer than $q^s$ combinations also ensures linear independence with probability tending to one. The probability of missing full support on either side is at most $2q^{p-sp}$ by a union over nonzero covectors.

View the list as a tensor in $k^p\otimes k^p\otimes k^s$. A stabilizer of its span acts on this tensor together with a compensating matrix $J$ on the third factor so as to fix the tensor. In the infinitesimal case the sum of the three actions annihilates the tensor for a suitable third endomorphism $J$. Write $G_i,H_j$ for the blocks on the first two factors, invertible in the group case. We bound the probability of either kind of nonscalar symmetry.

If $J$ is nonscalar, each of the $s^2$ independent $d$ by $d$ by $s$ blocks pays at least $d^2$ equations. Indeed triangularize $G_i,H_j$ over the algebraic closure. The diagonal blocks acting on the third factor are nonzero scalar multiples of $J$ minus identity in the group case, or $J$ plus a scalar in the sum case. Each has rank at least one. Rank of a block triangular matrix is at least the sum of its diagonal block ranks, and extension preserves rank. This gives cost $s^2d^2$ against at most $q^{2sd^2+s^2}$ choices.

For scalar $J$, let $a_i,b_j$ be the defects of the largest geometric eigenspaces of $G_i,H_j$, measured from dimension $d$. The same triangular argument, leaving one of the first two factors untriangularized, costs at least $sd\max(a_i,b_j)$ per block. Put $D_0=\sum_i a_i+\sum_j b_j$. The total is at least $s^2dD_0/2$. For actual defect $e$ the number of possible matrices is at most $q^{1+2de}$. Indeed for $e<d/2$ the eigenvalue belongs to $k$ by Frobenius, and the difference from its scalar matrix factors through dimension $e$. Otherwise trivial counting suffices. Thus when $D_0>0$ the exponent $2dD_0+2s+1$ in the choice count loses to the equation cost, even after summing over the bounded defect patterns. When all blocks are scalar but the two overall actions are not both scalar, some block equation forces its entire tensor block to vanish. This costs $sd^2$ against exponent $2s+1$. This proves that both rigidity properties hold with probability tending to one.

Each equivalence class of ordered bases of spaces under the allowed transformations has size at most $s!q^{2sd^2+s^2}$. The original list space has size $q^{sp^2}$. Hence there are at least $q$ required classes for large $q$. Fix the same selected spaces, bases and coordinate orders for both inputs. Small fields below the absolute threshold for these fixed parameters can be handled by declining if the construction fails.

## 2. Frames and equations

For one such $T$ mark ordered independent frames of $p$ vectors in each of $X,Y$, considered up to **one common scalar per frame**. Write $X_i,Y_i$ for the subspaces of their respective blocks. Mark $s$ independent ordered projective points $z_i$ in $Z$. Use the frames to embed $T$ into $X\otimes Y$. For a trilinear form $A$ impose
$$
       A(X_i,-,z_i)=A(-,Y_i,z_i)=0 \quad(1\le i\le s),
       \qquad A(T,-)=0 .
       \tag{1}
$$
The last expression means contraction on the first two modes for each member of a basis of $T$. In the coordinate tensor product of the two frames let
$$
             B_i=X_i\otimes k^p+k^p\otimes Y_i ,
$$
identifying blocks with their coordinates. This space has dimension $2pd-d^2$ and is disjoint from $T$ since its elements have rank at most $2d$. Choose a coordinate subspace $S_i$ spanned by $t_i$ elementary matrices so that $B_i+T+S_i$ is direct, with
$$
       t_1=d^2-3,\qquad t_i=d^2-1\ (i>1),\qquad
       \sum_i t_i=sd^2-s-2.
$$
This is possible by extending a basis of $B_i+T$ with coordinate matrices, since $p^2-2pd+d^2-s\ge d^2$. Select these spaces in fixed coordinate order from the prescribed $T$. Add the scalar equations
$$
                           A(S_i,z_i)=0 .
                           \tag{2}
$$
All tests are unaffected by the allowed scalings of frames and points.

For fixed marked data, the stars in (1) cost $2pn-sd^2$ independent equations because each $z_i$ has $d^2$ overlaps. The matrix contractions cost $sc$ additional equations, by disjointness from the star spaces at every marked $z_i$ and by independence elsewhere. Equation (2) supplies the remaining independent conditions. Thus the incidence probability is $q^{-D}$ where
$$
                         D=2pn+sc-s-2
$$
is the dimension of the parameter space of frames and points. We require the solution to be simple, meaning that the differential on these parameters has trivial kernel. Sections 3 and 4 estimate this property given incidence.

## 3. A dimension estimate for partial projections

Use bases adapted to the marks and call the complements external. The following estimate serves both the derivative calculation and the comparison of two configurations. Consider linear projections of the marked frames and $Z$ points into external spaces. Write $r,t,w$ for the respective ranks of the three projected lists, and $r_i,t_i'$ for the projected block ranks in the first two modes. Let $U$ be the subset of indices of $Z$ points with nonzero projection and $u=|U|$.

There are at most
$$
                       q^{n(r+t)+cw+O(1)}
                       \tag{3}
$$
choices for lists of these ranks, even allowing arbitrary internal components. Choose independent columns and then the boundedly many coefficients of linear combinations. Let $\ell$ be the rank of $T$ under the combined map taking the projection in the first factor and the projection in the second factor separately, leaving the other factor unchanged in each output. If $\ell<s$ some nonzero member of $T$ is supported on the two projection kernels. Its rank is at least $p-L$, so $r,t\le L$.

Define
$$
             R=2du+\sum_{i\notin U}(r_i+t_i').
$$
Except when all three ranks vanish or all three are full,
$$
             nR+c\ell-n(r+t)-cw\ge \eta n
             \tag{4}
$$
for a constant $\eta>0$. Indeed $R-r-t\ge\sum_{i\in U}(2d-r_i-t_i')\ge0$. If $\ell<s$ and $u>0$, this gives surplus at least $(2d-2L-C)un$. If $\ell<s$ and $u=0$ but either frame projection is nonzero, full supports of $T$ ensure $\ell>0$. Thus the surplus here is at least $c$. Finally when $\ell=s$, a deficit in $w$ gives at least $c$ surplus, and if $w=s$ then $R=2p$, completing (4).

For derivatives take the projections of the variations of the individual frame vectors and point representatives, using an affine normalization for their scalars. The differentiated $XZ$ stars give edge tensors
$$
                  x'\otimes z_i+x\otimes z_i'
$$
for each marked vector $x$ in block $i$, with primes denoting external components of the variations. Their rank is $du+\sum_{i\notin U} r_i$. Indeed projecting to the second summand forces all coefficients at indices in $U$ to vanish in any relation, by independence of the original $x$ vectors. Projecting to the first then gives the remaining rank, using the independent $z_i$. The same argument applies to $YZ$, giving total $R$. The differentiated $XY$ contractions give rank $\ell$ in the two blocks with one external factor, exactly as in its definition.

Test each family at a complement of all marks and variations in the missing mode. In the entries with two external indices these three sets of tests involve disjoint blocks. For example on the $XZ$ tests the $Y$ index lies outside the span of the marks and variations, whereas the other two tests use $Y$ only inside that span. All two-external entries are free under (1) and (2). Hence the conditional cost is at least $nR+c\ell-O(1)$. Together with (3) and (4) this bounds the probability of any nonzero tangent with intermediate ranks by $q^{-\Omega(n)}$.

## 4. The two extreme tangent cases

If all variations are internal, the derivative of an edge space can first be tested modulo the original edge space in the same mode pair. Any nonzero rank here costs at least $\min(n-p,c-s)$ equations, by testing all external coordinates in the missing mode. In these blocks the only incidence constraints are those of the original edge space. There are only $q^{O(1)}$ internal choices. If the $XZ$ edge space is preserved infinitesimally, no $z_i$ can vary toward another $z_j$, since $X_i$ has zero intersection with $X_j$. Each $X_i$ must also be preserved, by testing the coefficient at $z_i$. The same holds for the $Y$ blocks. Therefore if all three edge spaces are preserved infinitesimally, the two frame variations are block-diagonal endomorphisms preserving $T$ infinitesimally. By §1 they are scalar. The affine normalizations remove both these variations and the scalings of the $z_i$, leaving only zero.

Suppose now all external projections are independent within each mode. Use them as part of adapted external bases, so there are copies $X_1',Y_1',Z_1'$ of the three marked spaces $X_0,Y_0,Z_0$ formed from these projected variations. The primes here denote whole lists. Use the coordinates of the original frames to identify them with their copies.

**External tests.** Test every differentiated vector equation in (1) on all external coordinates of its missing mode. We show full row rank in the entries with two external indices. On coordinates beyond both marks and their copies, this follows as in §3, with no interaction with the tests at the copies. To check the remaining rows, consider first the free block $X_1',Y_0,Z_1'$. At the copy of $z_i$ the differentiated $XY$ tests contribute a linear combination of $T$ in $X_1'\otimes Y_0$ from the variation of the $X$ frame. The differentiated $YZ$ tests, evaluated at $X_1'$, contribute arbitrary coefficients in $X_1'\otimes Y_i$ from the variation of $z_i$. These two coefficient spaces are disjoint by the minimum rank bound. No other external test involves this block. Thus any row relation vanishes on the $XY$ and $YZ$ tests at the copies. The block $X_0,Y_1',Z_1'$ then forces vanishing on the $XZ$ tests at the copies as well. This proves full rank for the external tests.

**Internal tests.** These involve no two-external entries. At $z_i$ the internal star and extra tests are precisely the tests against $B_i+S_i$, keeping only one of each duplicated star equation. Their derivatives using the variation of $z_i$ meet the block $X_0,Y_0,Z_1'$ in this same space at its $i$-th slice. The incidence constraints there are exactly $T$ in each slice. By directness these tests are independent modulo incidence. The internal tests of the $XY$ equations use no such entries. Their terms varying $X$ meet the block $X_1',Y_0,Z_0$ with coefficient spaces equal to the copy of $T$ at each $z_i$. The only incidence constraints there kill columns in $Y_i$. Again the minimum rank condition proves independence.

Thus the differentiated equations have full rank $D$ as constraints on the tensor modulo incidence for this fixed variation. There are at most $q^D/(q-1)$ choices up to simultaneous scaling of all variations. A union bound proves conditional simplicity except with probability $O(1/q)+q^{-\Omega(n)}$. All ranks may be checked over $k$, since the derivative matrix of a rational solution has unchanged rank over the algebraic closure.

## 5. Recovering maps

Use the $s$ slices $M_i=A(-,-,z_i)$ from $X$ to $Y^*$. Require injectivity of the full $Z$ pencil. Require also that the linear system
$$
                  P M_i=M_i Q\quad(1\le i\le s),\qquad Qx=0
$$
has only the zero solution in endomorphisms of $Y^*,X$, with $x$ the first vector of the marked $X$ frame. Call a configuration good if it passes incidence, simplicity, independence, injectivity and this test.

Conditional on incidence, the $s$ marked matrices are independent uniform with $d$ prescribed zero rows and columns per slice, each row or column used only once across the family, and with the additional scalar conditions from $T$ and (2). There are $s^2+\sum_i t_i$ independent additional scalar conditions on these slices. The [linear test estimate, §§1–2](../TensorOrbitsAndMinRank/CycleExtension.md) with multiplicity one gives failure at most
$$
                 16n^2q^{s^2+\sum_i t_i-(s-4)(n-1)}.
$$
Indeed prior to the additional conditions the estimate applies directly, and conditioning on them costs at most the reciprocal of their probability. Noninjectivity costs at most $q^{c-n^2+D}$ by dividing the unconditional bound by the incidence probability. Both bounds are $q^{-\Omega(n)}$.

## 6. Second moment with different frame patterns

Let $W$ count good configurations over the selected $q$ spaces, with frames and points taken modulo their allowed scalings. The number of marked choices per pattern is
$$
         \frac{\prod_{j=0}^{p-1}(q^n-q^j)^2\prod_{j=0}^{s-1}(q^c-q^j)}
              {(q-1)^{s+2}}
           =q^D(1+O(1/q)).
$$
Thus $\mathbb EW=q(1+O(1/q)+O(q^{-\Omega(n)}))$. For two configurations with jointly independent marked lists in every mode, all their incidence constraints occupy disjoint entries in adapted coordinates. This gives a contribution at most $q^2(1+O(1/q))$ to $\mathbb EW^2$.

Fix an old configuration conditioned only on its incidence and a second pattern. For new marked lists project them modulo the old spans in each mode, and use $r,t,w,U,u,R,\ell$ as in §3 for these projections. In each mode pair we need the rank contributed by the new edge space modulo the old. The contribution from the two star families together is at least $R$. Indeed a combination of new $XZ$ edges in the old span must vanish on projecting the $Z$ factor. By independence of the new $X$ vectors, all coefficients at active $Z$ indices vanish. Projecting the $X$ factor then gives the remaining block ranks as in §3. The same holds for $YZ$. The new $XY$ edge space contributes at least $\ell$, since any combination lying in the old span vanishes on projecting either factor, with the unchanged factors embedded by the injective new frames. Testing on complements of all old and new marks in the missing mode gives at least $nR+c\ell-O(1)$ fresh equations. Indeed in those blocks only the corresponding old edge equations were imposed. By (3) and (4) the contribution of intermediate ranks is at most $q^{-\Omega(n)}$ per fixed old choice and new pattern, conditional on old incidence.

At zero ranks the three new marked spans are exactly the old ones. If some edge space differs it adds a fresh constraint at all external coordinates of the missing mode, giving probability $q^{-\Omega(n)}$ even after counting the $q^{O(1)}$ possible internal choices. Otherwise the spaces of the two star families coincide. The $Z$ lines are recovered from the $XZ$ edge space as precisely those $[z]$ in the marked span with a nonzero vector $v$ such that $v\otimes z$ lies in this edge space. Indeed a $z$ with two nonzero coordinates would require $v$ in the intersection of the corresponding disjoint blocks. At the selected lines the allowed vectors recover the blocks themselves. The $YZ$ spaces recover the other blocks in the same order. Thus new frames differ only by a simultaneous permutation of blocks and changes of bases within each block.

Equality of the $XY$ edge spaces now implies that the two selected matrix spaces are equivalent, so the pattern is the same by construction. For each fixed permutation there is at most one choice of new frames modulo the two scalar freedoms, by the group rigidity of §1. There are at most $s!$ such configurations per old one. This case therefore contributes $O(q)$ to the unconditional second moment. We conclude
$$
                    \mathbb EW^2\le q^2(1+O(1/q)+O(q^{-\Omega(n)})).
$$
Cauchy–Schwarz gives the claimed bound on $\Pr[W=0]$.

## 7. Finding and comparing configurations

Use affine charts with one projective normalization for each of the two frames and each $z_i$. Thus the frame itself is a single point of projective matrix space. Keep all $XZ$ equations. At each $z_i$ omit $d$ coordinates per $YZ$ edge using a nonzero minor on the $d$ neighboring $X$ vectors. The omitted contractions follow from the $XZ$ equations. On this chart the remaining equations including all $XY$ tests and (2) form a system of $D$ equations of degree at most three in $D$ variables, equivalent to the full system also at the level of differentials. There are $n^{O(1)}$ charts including the choices of minors.

The scalar tests (2) can be made quadratic with $O(n)$ more variables and equations. Each test uses a coordinate matrix, hence has the form $A(x,y,z_i)=0$ with $x,y$ selected frame vectors. Introduce a fresh covector $v=A(x,y,-)$ with $c$ quadratic defining equations and replace the scalar test by $v(z_i)=0$. This uniquely determined variable leaves the kernel of the differential unchanged by substitution. All other equations were already quadratic or lower. Use [simple-root enumeration, §4](../TensorCyclesAndSearch/NextSelection.md) on the resulting square system. Retain rational solutions passing every chart restriction and every goodness test. This takes $2^{O(n)}q^{O(1)}$ bit operations over all patterns.

Accept precisely when the source has a good configuration. Fix one good source configuration and try all good target configurations of the same pattern, with all representative scalings. For the first $X$ vector $x$ and its target $x'$ solve over $k$ for maps $P,Q$ with
$$
                          P M_i=M'_i Q,\qquad Qx=x'.
$$
Retain only unique invertible solutions. If a genuine transporter matches these data, composing the homogeneous difference equations with its inverse gives the source test of §5, ensuring uniqueness. Recover the map $h$ on $Z$ by matching the full pencils under $P,Q$, checking solvability and invertibility. Verify the triple $(Q,P^{-\mathsf T},h)$ against the original tensor equations. Every transporter respects all equations and tests and appears among the trials. Removing duplicates completes the listing in the asserted time. $\square$

By conditioning on an injective $Z$ pencil and counting bases, the same result holds for uniform $c$-dimensional subspaces of $n$ by $n$ matrices under left-right equivalence, in arbitrary presentations. Conditioning loses probability at most $q^{c-n^2}$, and for injective pencils the omitted label map is uniquely determined by $P,Q$.

## 8. Growing width ratios

**Corollary.** Allow $n,c\to\infty$ with $c=o(n^{3/2})$, with no lower bound on $c/n$. There is a version of the same algorithm with bit cost
$$
                  2^{O(n+c)}q^{O(1+(c/n)^2)}
$$
and decline probability at most
$$
                  O(1/q)+q^{-\Omega(\min(n,c))}.
$$
All implied constants are absolute. Thus over any growing field the cost is $q^{o(\max(n,c))}$, including superlinear widths $n\ll c\ll n^{3/2}$ satisfying the stated little-oh condition.

Use $d=\lceil10+c/n\rceil$, keeping $s,L$ fixed. In particular $p=8d$, $d^2=o(\min(n,c))$ and $D=O(n+c)$. We detail the uniformity checks.

1. **Patterns.** The probability of a rank failure in §1 is at most $4q^{8-25}$ uniformly in $d$. The full support estimate is also uniform. The nonscalar third-factor cost has surplus $(s^2-2s)d^2-s^2$, and the scalar-block exception costs $sd^2-2s-1$ in the exponent after counting choices. For the remaining defect patterns the surplus when $D_0>0$ is at least $30dD_0-17$. There are at most $(d+1)^{16}$ such patterns. Hence the probability of any failure tends to zero as $q$ grows uniformly in $d\ge 10$. The class count has surplus $(s^3-2s)d^2-s^2$ before the fixed permutation factor. Some absolute field threshold therefore suffices. Direct enumeration of tensor lists, rank tests over their coefficient vectors and equivalence tests over block transformations cost $q^{O(d^2)}$ times a polynomial in $d,\log q$.

2. **Projection bounds.** In (3) one can use $O(d^2)$ for the lost exponent. There are at most $2^{2p+s}$ spanning sublist choices, at most $2p^2+s^2$ coefficients of linear combinations and at most $2p^2+s^2$ internal coordinates. The losses from testing on complements of marks and variations, or two sets of marks, are at most $4p^2+2s^2$ equations since $R\le2p$ and $\ell\le s$. The rank and activity choices cost at most $q^{O(d^2)}$. The surplus (4) is at least $\min(n,c)$ by the same proof with $C$ replaced by $c/n$. At zero ranks the number of choices is $q^{O(d^2)}$, and a fresh external constraint costs at least $\min(n-p,c-s)$. These estimates apply to both the tangent and pair counts. At full ranks the $1/(q-1)$ tangent bound is unchanged.

3. **Recovery and moments.** The loss from extra scalar equations in §5 is $O(d^2)$. Pencil noninjectivity costs at most $q^{c-n^2+D}$ with $c+D=o(n^2)$. The frame count retains relative error $O(1/q)$ because the number of scalar normalizations is the absolute constant $s+2$, and the products of independence factors lose at most $O(q^{p-n}+q^{s-c})$ by geometric summation. The zero-rank multiplicity $s!$ is fixed. The error $q^{-\min(n,c)+O(d^2)}$ from intermediate and zero ranks with fresh constraints is absorbed in the stated exponential error.

4. **Elimination.** Keep the cubic scalar equations as they are. For $D$ equations of degrees at most three, the same [simple-root construction](../TensorCyclesAndSearch/NextSelection.md) uses $U_i^4=z P_i(U)$ over the rational function field in $z$. The leading monomials are pairwise coprime and reduction lowers total degree. The quotient has basis of size $4^D$ with exponents below four. Multiplication matrices require reductions through degree $3D+1$, with at most $\binom{4D+1}{D}$ monomials and degrees at most $3D+1$ in $z$. A simple root lifts in powers of $z^{-1}$ using the original invertible Jacobian, including in characteristic two. The determinant encoding, top-coefficient argument and root recovery are unchanged, with degrees polynomial in $4^D$. The time per chart is therefore $2^{O(D)}q^{O(1)}$. There are at most $(n+c)^{O(d)}$ charts by the coordinate and minor choices, absorbed by $2^{O(n+c)}$ since $d=O(1+c/n)$. This proves the corollary. $\square$
