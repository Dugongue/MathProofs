# Unique Kronecker factorization of connected weighted bipartite graphs

Let $K$ be any field. A nonempty rectangular matrix over $K$ is **connected** when the bipartite graph of its nonzero entries is connected. Matrix equivalence in this note allows independent permutations and nonzero scalar multipliers on rows and on columns. We keep the two sides labelled.

**Theorem.** The monoid of connected matrices up to this equivalence, under Kronecker multiplication, is free commutative on its indecomposable nonunit classes.

The unit is the nonzero one-by-one class. In particular every complex Hadamard matrix has a unique Kronecker factorization up to the usual equivalence and permutation of the indecomposable factors. The theorem allows zeros, repeated rows and columns, positive characteristic and arbitrary rectangular dimensions.

There are two steps. First we separate factors after allowing multiplication on both sides by certain full matrices built from characters of finite abelian groups. Second we detect exactly when one of these factors can be removed. The second step uses the pairing between row and column symmetries of the entire matrix.

## 1. Conventions and transitive matrices

All matrices considered have no zero row or column. A **full** matrix is one without zero entries. Its projective rows lie in the group $(K^\times)^J/K^\times$, where $J$ is the column set and the quotient removes common scalars. A full matrix is **transitive** when the subgroup of translations preserving its projective row multiset acts transitively on its distinct projective rows, and the analogous condition holds on columns. For example the character table of a finite abelian group with all its characters defined over $K$ is transitive. A constant nonzero matrix is also transitive.

Products of transitive matrices are transitive. Indeed the projective Kronecker map on two nonzero vectors up to scale is injective, and the product of the two translation actions is transitive on the product of the supports. More generally every period of the product is a ratio of product points and hence belongs to the embedded product group. Projection of the uniform empirical laws shows that both its coordinates are periods.

Products of connected matrices are connected. Join rows through common columns, moving in one coordinate at a time. Every column has a neighbor. Conversely connectedness of a product implies connectedness of its factors by projection of paths, and the absence of zero rows and columns descends to factors as well.

## 2. A partition that respects restriction and products

Use row labels $i\in I$ and column labels $j\in J$. The support of a row is $S_i\subseteq J$. Given $S\subseteq J$ and a partition $\mathcal P$ of the row labels, restrict the rows to $S$, dropping zero restrictions. Keep their projective classes with multiplicities and with their $\mathcal P$-classes as marks. Zeros in a nonzero vector remain part of its projective class.

Let $H_S(\mathcal P)\subseteq(K^\times)^S/K^\times$ consist of the coordinate multipliers preserving this marked multiset. Start with the row partition by identical support. At each step put two rows $i,i'$ in the same new class exactly when their supports agree, say with $S$, and
$$
 [A_{i'j}/A_{ij}]_{j\in S}\in H_S(\mathcal P).
$$
Here $\mathcal P$ is the previous partition. This is an equivalence relation by the subgroup property. The partitions refine successively since preserving finer marks implies preserving coarser ones. They stabilize by finiteness. Call the limiting classes the row classes, and obtain the column classes by transposition. All are intrinsic under the allowed equivalence. In particular scaling columns commutes with coordinate multipliers and cancels in the displayed ratio.

We need three properties of these partitions.

**Products.** At every step the partition of a Kronecker product is the product of the partitions. This is true for support sets, which are nonempty rectangles. For the induction step restrict to a support $S\times T$. The nonzero marked projective rows are the products of the corresponding nonzero marked restrictions. The ratio of two rows with that support is the product of the two ratios. It preserves the joint multiset if and only if each ratio preserves its factor multiset. The forward direction uses the injectivity of the projective Kronecker map and projection of the two marginal empirical laws. Thus the assertion holds also at stabilization.

**Restriction.** Keep any union of whole row classes and any union of whole column classes, assuming no zero rows or columns in the resulting submatrix. The new partitions can merge old classes but cannot split them. Indeed rows in one retained class start with the same restricted support. Suppose the current partition of the submatrix is a union of old classes. For two rows with original support $S$ in one old class, their ratio preserves the marked multiset restricted to $S$ with the old final marks. Retain whole marked classes, project further to the kept columns of $S$, discard zero restrictions and coarsen marks. The ratio still preserves the resulting multiset. This proves the induction, and the same argument works for columns.

**Rectangles.** Each nonzero rectangle on a single row class and a single column class is full and transitive. Fullness follows from the original support partitions. By the restriction property, on this rectangle there is just one class on each side. For a full matrix one row class means exactly transitivity of the row translation action. Indeed the first refinement already tests all projective row ratios against the unmarked multiset, and if it does not split there can be no later refinement. This proves both the rectangle assertion and the fact that a connected matrix has just one class on each side exactly when it is transitive.

## 3. Two Cartesian graphs

We construct a weight on the final row classes that multiplies under Kronecker products, is positive exactly for intersecting supports and is one exactly on the diagonal. A direct comparison of marked multisets by counting equal marked points could give zero between rows of different marks even when their supports intersect. To maintain connectivity we give distinct marks a positive inner product when their supports intersect.

It suffices to construct the weights consistently for any given finite list of matrices, including all factors, partial products and products under comparison. Choose the same exponents below for that list. Write $\mathcal P_m$ for the partition after $m$ refinements. Start with
$$
 w_0(i,i')=\frac{|S_i\cap S_{i'}|}{\sqrt{|S_i|\,|S_{i'}|}} .
$$
This is symmetric in $[0,1]$, constant on pairs of $\mathcal P_0$-classes and equal to one exactly within each class. It multiplies under products.

Inductively suppose these assertions hold at stage $m$ for $\mathcal P_m$, with positivity exactly on intersecting supports. Choose a positive integer $d_m$ so large that the matrix with entries
$$
 w_m(C,C')^{d_m}
$$
on class labels, including its unit diagonal, is strictly diagonally dominant on every matrix in the list. This is possible since the off-diagonal entries are less than one. It is positive definite, so there are linearly independent real vectors $b_C$ with this Gram matrix.

For $S=S_i\cap S_{i'}\ne\varnothing$ put
$$
 v_S=\sum_{r : \,S_r\cap S\ne\varnothing}
        e_{[A_{r,S}]}\otimes b_{\mathcal P_m(r)} .
$$
The $e_z$ are orthonormal basis vectors indexed by nonzero projective restrictions. The ratio $[A_{i',S}/A_{i,S}]$ acts by a permutation $t$ of this basis and trivially on the second factor. Define
$$
 w_{m+1}(i,i')=w_0(i,i')\frac{\langle v_S,t v_S\rangle}{\langle v_S,v_S\rangle}.
$$
For empty intersections take zero. All sums are finite. The weight is symmetric and lies in $[0,1]$. The numerator is positive, since the summand from $i$ is shifted to the projective point of $i'$ and the corresponding inner product of marks is positive by induction. All other summands are nonnegative.

Equality to one requires identical supports and $t v_S=v_S$. Independence of the mark vectors makes this equivalent to preservation of the marked multiset, precisely the criterion for membership in a common $\mathcal P_{m+1}$-class. Replacing $i$ by another row in that class does not change the weight against any $i'$. Indeed the replacing ratio preserves the marked multiset on the whole support of $i$, hence also on $S$ after projection and omission of zero restrictions. It therefore fixes $v_S$. This proves constancy on the new classes.

The construction respects matrix equivalence since the initial weights do, and reordering and rescaling columns commute with the comparison of projective restrictions after the corresponding coordinate change. For a product, the Gram matrix of the marks is the tensor product of the two Gram matrices by the induction hypothesis. Hence the product mark vectors can be taken as tensor products. The projective restrictions and the shifts in the formula for $v_S$ multiply as well, using the injective projective Kronecker map. Both inner products factor, proving multiplicativity at the next step.

Stop after all partitions on the finite list have stabilized. Call the resulting weight $w$. On the row classes join distinct classes $X,Y$ if $w(X,Y)>0$ and there is no third class $Z$ with
$$
 w(X,Z)w(Z,Y)\ge w(X,Y).
$$
Use the same construction on columns. The graphs are connected for connected matrices, since the support intersection graph is connected and every deleted positive pair admits two pairs of strictly higher weights. The two graphs take products of matrices to Cartesian products of graphs. Indeed a pair changing two or more coordinates has a witness obtained by making just one of those changes. In a pair changing one coordinate, a witness there lifts and any witness projects there because other weights are at most one and are strictly smaller off the diagonal. All statements hold consistently over the chosen finite list.

## 4. Factoring modulo transitive matrices

Say two connected matrices agree up to transitive factors if they become equivalent after multiplying each by some transitive matrix, which can differ between the two sides. This is an equivalence relation compatible with multiplication. Its unit class consists of the transitive matrices, by multiplicativity of the numbers of row and column classes. Prime classes in this quotient exist by descent on the product of these two counts.

We prove uniqueness of the prime factorization in the quotient. Consider any comparison of two products of prime representatives with transitive matrices on the two sides. Choose the finite list of Section 3 to include the matrices and products in this comparison. The row graphs give two Cartesian presentations of the same connected graph, and likewise on columns. The transitive factors have only singleton graphs.

Choose a base edge of the support and use the corresponding row and column classes as bases. In each Cartesian presentation a slice varying one coordinate through the base is convex, meaning that all shortest paths between points of the slice are in the slice. A convex set is a product of its projections in the other presentation because shortest paths can change coordinates in any order. Also variation is reciprocal. If a source slice varies in a target coordinate, take a shortest path in the source slice from the base changing that target coordinate first. Its first edge belongs to both slices, proving variation in the reverse direction.

Take a single source prime. Restrict to its row and column slices together, keeping all labels in each selected class. On the source this leaves the prime times transitive rectangles on frozen base edges. On the target, the restricted matrix is the product of submatrices selected by projecting the two slices. No factor has isolated labels and each is connected because the source restriction is connected.

The class partitions within the restriction cannot split old classes by Section 2. They cannot merge classes on the source either, by multiplicativity and transitivity of the frozen rectangles. Since the original equivalence preserves all classes, no classes merge on the target. Thus every varying target coordinate contributes a nonunit and every fixed coordinate a transitive factor. Primality forces just one varying target coordinate across both slices. Applying the same argument in reverse, reciprocity shows its two slices vary in the original source prime alone. The respective slices therefore contain one another, so we have a match of whole prime classes. All primes are paired in this way, proving uniqueness in the quotient.

## 5. Global periods and their pairing

For a connected matrix $A$ define $H$ to be the group of column multipliers modulo common scaling preserving the entire projective row multiset, including zero positions. Define $L$ by interchanging rows and columns. They are finite abelian. Indeed an element of $H$ fixing every projective point is constant on each row support, hence globally constant by connectedness. Thus $H$ acts faithfully on a finite set, and likewise for $L$.

For representatives $h=(h_j)\in H$, $l=(l_i)\in L$ choose permutations $\pi,\rho$ of rows and columns and nonzero scalars $a_i,b_j$ such that
$$
 A_{\pi(i),j}=a_i h_j A_{ij},\qquad
 A_{i,\rho(j)}=b_j l_i A_{ij}.
$$
Comparing the two expressions for $A_{\pi(i),\rho(j)}$ shows that on every edge
$$
 \frac{h_{\rho(j)}}{h_j}=\frac{l_{\pi(i)}}{l_i}.
$$
By connectedness both sides have one constant value $\beta(h,l)$. Each side shows independence of the permutation choices on the other side. Common scalings have no effect. Using a fixed $\rho$ proves multiplicativity in $h$, and using a fixed $\pi$ proves it in $l$. This gives an intrinsic pairing on the period groups. Row and column permutations relabel the equations, and row and column scalings simply change the choice of $a_i,b_j$.

The groups and pairing split as direct products under Kronecker multiplication. To see the point for zeros, consider a column multiplier $h_{jv}$ preserving the projective row multiset of $A\otimes B$. On every product of row supports $S_i\times T_u$ it is a ratio, up to a common factor, of two pure product rows. Thus
$$
 h_{jv} h_{j'v'}=h_{jv'} h_{j'v}
$$
whenever $j,j'$ have a common row neighbor and $v,v'$ do too. Fix $j,j'$ with a common neighbor. Connectedness of $B$ makes $h_{jv}/h_{j'v}$ independent of $v$. Following paths in $A$ proves this for every $j,j'$, so $h$ factors into two multipliers. Injectivity of projective Kronecker products and projection of the empirical laws show they are periods of the respective matrices. The inverse construction is immediate. This proves splitting for $H$ and symmetrically for $L$. The formula for $\beta$ gives the orthogonal product pairing.

## 6. Detecting transitive factors

We use the following additive nonnegative integers.

* For each prime number $p$, take the $p$-adic valuation of the greatest common divisor of the multiplicities of distinct projective rows. Take the analogous column invariant as well. Multiplicities multiply in pairs by injectivity of projective products, giving additivity.
* For $q=p^a$, $a\ge1$, restrict $\beta$ to $H[q]\times L[q]$ on elements killed by $q$ and raise its values to the power $p^{a-1}$. The result takes values in the group of $p$th roots of unity in $K$. If that group is trivial use invariant zero. Otherwise identify it with the additive group of $\mathbb F_p$ and take the rank of the resulting bilinear form on $H[q]/pH[q]$ and $L[q]/pL[q]$. Call it $r_q$. This is independent of the identification, and is additive by Section 5.

A positive row multiplicity invariant at $p$ is equivalent to having a constant $p$-by-one factor. Normalize proportional rows to be equal, then group into $p$ identical copies. The column assertion is identical.

A positive $r_q$ gives $h,l$ of orders $q$ with $\zeta=\beta(h,l)$ a primitive $q$th root. We claim that the $q$-by-$q$ Fourier matrix $(\zeta^{ab})_{0\le a,b<q}$ splits off. Normalize one coordinate of each multiplier to one, so all coordinates are $q$th roots. The action of $h$ on projective rows is free in the sense that every orbit has length $q$. If a power fixes a projective row, take a permutation realizing that power which fixes the given row label, possible by matching equal projective copies. The formula for $\beta$ then forces the corresponding power of $\zeta$ to be one. Likewise for $l$ on columns.

Choose $\pi,\rho$ implementing these translations in cycles of length $q$ on the actual labels, by numbering copies uniformly around each orbit. Since
$$
 l_{\pi(i)}=\zeta l_i,\qquad h_{\rho(j)}=\zeta h_j,
$$
each row cycle has a unique representative $i$ with $l_i=1$ and each column cycle a unique representative $j$ with $h_j=1$. The equations of Section 5 now give
$$
 A_{\pi^a(i),\rho^b(j)}=u_{i,a}v_{j,b}\zeta^{ab} A_{ij},
$$
where $u_{i,a}$ is the product of the $a$ successive row scalars and $v_{j,b}$ the analogous column product. This proves the claim, including the zero positions.

For the Fourier matrix of size $p^a$ the two period groups are cyclic of order $p^a$, with perfect pairing given by $\zeta$. Indeed the projective rows form a cyclic subgroup and every translation preserving the subgroup belongs to it. Thus $r_{p^a}=1$ and all other rank invariants vanish. At a smaller power $p^b$ both arguments are multiples of $p^{a-b}$, so the character values have order dividing $p^{b-1}$. At a larger power the final exponent kills all values. All multiplicity invariants are zero. The constant prime-sized row and column factors each contribute one to their own invariant and zero to the rest.

Every transitive matrix is a product of the displayed factors. First remove repetitions, which leaves the action transitive on distinct projective points. In the absence of repetitions both period actions are transitive on labels, so $\beta$ has trivial radicals. Indeed if $h$ pairs trivially with $L$, its coordinates are constant along the transitive column action, forcing $h=1$ in the quotient. The other argument is symmetric. If this matrix is a nonunit, choose an element $h$ of maximum $p$-power order $q>1$ in $H$ for some $p$. The corresponding character on $L$ has order $q$ by injectivity, and hence attains a primitive $q$th root on the $p$-primary subgroup of $L$. No element of that subgroup can have order larger than $q$, by the reverse injection into characters of $H$. Thus $r_q>0$. Remove the Fourier factor. Any factor of a transitive matrix is transitive by Section 2, so descent on size finishes the proof.

In particular the displayed list is exactly the list of transitive primes, and their multiplicities are detected by the additive invariants. The choice of primitive root for a Fourier factor only permutes labels.

## 7. Lifting the factorization

Call a connected matrix reduced if none of the invariants in Section 6 is positive. Every connected matrix is a product of a reduced matrix and transitive primes by successive removal, with the multiset of removed primes determined by the invariants. A product of reduced matrices remains reduced.

Two reduced matrices $A,B$ agreeing up to transitive factors are equivalent. Indeed write $A\otimes P\simeq B\otimes Q$ with $P,Q$ transitive. The additive invariants give $P\simeq Q$. Since this common factor is full, it cancels by [the full scalar cancellation lemma](AllMatrices.md), Section 1. That lemma uses only equality of empirical distributions of projective restrictions and the strict convexity of the squared Euclidean norm.

Each prime class of Section 4 consequently has a unique reduced representative up to equivalence. It is indecomposable. A decomposition would either split its prime class or remove a nonunit transitive factor, impossible for a reduced matrix. Conversely, factor any reduced matrix in the quotient and multiply the reduced representatives. The product is reduced and in the same quotient class, and hence equivalent to that matrix. This proves existence and uniqueness of the full prime list.

## 8. Hadamard matrices and context

Suppose the matrix is complex Hadamard, with all entries of modulus one and orthogonal rows. In a Kronecker decomposition up to the stated equivalence, divide each factor entry by its modulus. The resulting unit-modulus product is still equivalent to the original by permutations and phase multipliers, by taking phases of the original equivalence entrywise. The rows of each factor are orthogonal by fixing every other row coordinate, and similarly for columns. Thus each factor is square and complex Hadamard. Conversely two unit-modulus matrices equivalent under arbitrary nonzero scalings are equivalent under phases by the same argument. The real sign case follows by using signs.

For the Fourier special case compare W. Tadej, [Permutation Equivalence Classes of Kronecker Products of Unitary Fourier Matrices](https://arxiv.org/abs/math/0501233). For the wider context of comparing multiplicative data see the anonymous [weighted sample classes](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Classes.lean). The equivalence here is specifically by permutations and scalings. This informal proof develops [the projective period decomposition for full matrices](Subexponential.md) using marked restrictions and the global pairing, without assuming any general theorem on the factorization of bipartite graphs.
