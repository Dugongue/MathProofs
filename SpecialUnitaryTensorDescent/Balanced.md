# Balanced special unitary comparison over the four-element field

Write $k=\mathbf F_4$ with $\bar a=a^2$. All spaces have standard Hermitian forms, and all three mode actions are independent. Call a tensor $S$ balanced if in each of its three matrix flattenings $A$ one has
$$
 A A^\dagger=I,\qquad A^\dagger=\bar A^t .
$$
In particular every mode support is full. The condition is invariant under unitary changes in all three modes.

**Theorem.** Arbitrary special-linear three-tensor comparison over $k$ and special unitary comparison of balanced tensors of equal side lengths over $k$ reduce to each other by deterministic polynomial-time many-one reductions. The balanced instances can even have odd side length divisible by three.

More precisely, let $T,T'$ be any concise tensors of format $(n_1,n_2,n_3)$ with every $n_i$ a multiple of three. The construction below gives balanced cubes of side $O(n_1+n_2+n_3)$ whose set of determinant triples under ordinary **unitary** comparisons is exactly
$$
 \left\{(d_1^{-1},d_2^{-1},d_3^{-1}):
   (d_1,d_2,d_3)\text{ is a determinant triple under ordinary linear comparisons of }T,T'\right\}.
 \tag{1}
$$
It preserves emptiness. All witnesses are over $k$. The construction starts with the Hermitian double of *Classical tensor actions and the remaining determinant question*. In that embedding the payload is supported on totally isotropic halves. Here we fill out every support and fix the entire family of one-mode contractions. The determinant conditions survive on the same comparison.

## 1. Three sets of nine couplings

Use cyclic indices $i,j=i+1,h=i+2$ modulo three. Put $N=\max_i n_i$. In mode $i$ put a space $H_i$ of dimension $2n_i$, with a chosen totally isotropic half $U_i$. For example use the pair sums of standard coordinate vectors on disjoint coordinate pairs. Place $T$ on $U_1\otimes U_2\otimes U_3$ in those bases. Retain the standard orthonormal coordinates on the whole $H_i$.

In mode $j$ take nine copies $K_{i,l}$ of the based space $H_i$, indexed by $l=0,\ldots,8$. In mode $h$ take nine tag vectors $t_{i,l}$. In modes $i,j$ take paired private spaces $P_{i,S},Q_{i,S}$, each of dimension $3r_{i,S}$, for every three-element subset $S$ of the nine labels and also for the full set $S=*$ of nine. All the spaces and tag lines just specified, over all $i$, are mutually orthogonal coordinate summands within their respective modes. Use
$$
 R=2(N+100),\qquad r_{i,S}=R+2\sum_{l\in S} l\quad(|S|=3).
$$
For the full set let
$$
 b_i=n_i/3+3n_{i-1},\qquad r_{i,*}=1+2 b_{i-1}.
$$
These latter multiplicities are odd, and all triple multiplicities are even. If $R_0$ is the sum of the triple multiplicities for one index $i$, the dimension of mode $i$ is
$$
 2 n_i+18 n_{i-1}+3(2R_0+r_{i,*}+r_{i-1,*})+9
 =6\sum_l b_l+6R_0+15 ,
$$
where the sum on the right is over the three modes.

Choose $\omega\in k^\times$ of order three and define
$$
 X e_a=e_{a+1},\qquad Z e_a=\omega^a e_a
 \quad(a\in\mathbf Z/3).
$$
The nine matrices $X^a Z^b$ are unitary, each has determinant one, and they are orthonormal for the entrywise Hermitian pairing. Indeed a nonidentity shift gives zero trace and $1+\omega+\omega^2=0$, while the identity has trace $3=1$ in $k$. Assign the nine matrices bijectively to the full-set labels, writing $L_{*,l}$ for them. For each triple $S$, assign $I,X,Z$ in order to its three labels, writing $L_{S,l}$.

Add to the payload, at the tag $t_{i,l}$, the matrix $M_{i,l}$ in modes $i,j$ with only the following nonzero blocks.

* Between $H_i$ and $K_{i,l}$ use the identity matrix.
* Between $P_{i,S}$ and $Q_{i,S}$ for every $S\ni l$ use $L_{S,l}\otimes I_{r_{i,S}}$.

Here the full set contains every label. Do this for each cyclic choice of $i$. Denote the resulting tensor by $S(T)$.

## 2. Balance

In a one-mode contraction the other two modes use their Hermitian pairings. The payload has zero contribution against itself since those factors are totally isotropic. For a coupling viewed in either of its first two modes, contractions against its other tags vanish by tag orthogonality. In a fixed tag the matrix blocks are unitary on disjoint supports. Thus $H_i$ contributes nine copies of the identity, each $K_{i,l}$ contributes one, and each private space contributes three or nine. These sums are the identity in characteristic two.

For the tag mode, different tags of this family are orthogonal by the distinct $K_{i,l}$ and the matrix orthogonality on shared private spaces. The diagonal is
$$
 2n_i+3\sum_{S\ni l} r_{i,S}=1\quad\text{in }k.
$$
For different cyclic families, at least one of their two different tag modes is contracted, giving zero. The payload is orthogonal to each family when that family's tag mode is contracted. When it is left free, the $j$ side of every matrix lies outside $H_j$, so again the cross terms vanish. This proves balance, and the same matrices serve at the target.

## 3. Recovering the blocks

Consider a contraction by an arbitrary covector on mode $h$. If it vanishes on its nine tags, its rank is at most $N+18$. Indeed the payload contributes at most $N$, and in each other cyclic family one of the two remaining factors is a space of just nine tags. If it is nonzero on label $l$, pick any triple containing this label. A private matrix on this triple is isolated from all other terms outside the $i$ family. Its restriction is a nonzero combination of $I,X,Z$ tensored with the identity on $r_{i,S}$ coordinates. Hence the whole rank is at least $R>N+18$. The low-rank covectors therefore recover the annihilator of the tag space. A unitary comparison must preserve that space and its orthogonal complement. In particular pure tag contractions are now intrinsic.

For a pure tag contraction supported at one label $l$ the rank is
$$
 2n_i+3r_{i,*}+3(28R+42l+504).
 \tag{2}
$$
Indeed a given label lies in 28 triples and each other label occurs with it seven times. These ranks are distinct. For support on at least two labels, at least $28+28-7=49$ triples contribute. Each contributes rank at least $2R$. In fact a combination $aI+bX+cZ$ of nonempty support has rank at least two. If $b\ne0$ its kernel has dimension at most one by the cyclic recurrence. If $b=0$ at most one diagonal entry vanishes. Thus rank is at least $98R$, greater than (2) even at its largest value, using $r_{i,*}\le1+20N/3$. This identifies each tag line separately. Write its multiplier as $\lambda_{i,l}$.

On the $j$ side the supports of the nine matrices $M_{i,l}$ intersect in $Q_{i,*}$. The intersection over any three distinct labels $S$ is $Q_{i,*}\oplus Q_{i,S}$. Taking orthogonal complements inside these intersections recovers every $Q_{i,S}$. Removing all private spaces from each support by the same method gives $K_{i,l}$. All the spaces used as summands are nondegenerate. Finally restricting the contracting covectors on the $j$ side to the dual of each recovered summand, extended by zero on its orthogonal complement, yields the corresponding $i$-side support. These are precisely the private $P$ spaces and $H_i$. Hence every unitary comparison preserves all named blocks even though none are explicitly marked.

Projecting in all three modes onto $H_i$ now recovers the payload. Concision of $T,T'$ forces the three half spaces $U_i$ to match. In their chosen bases the restrictions $g_i$ give a linear comparison of the input tensors.

## 4. Determinants of the auxiliary maps

Fix $i$ and suppress it in the notation. On paired private spaces of multiplicity $r$ the two maps $A,B$ obey
$$
 \lambda_l A (L_{S,l}\otimes I_r) B^t=L_{S,l}\otimes I_r .
$$
Take the label $l_0$ of the identity in this set. Then $B=\lambda_{l_0}^{-1} A^{-t}$, and conjugation by $A$ multiplies each $L_{S,l}\otimes I_r$ by $\lambda_{l_0}/\lambda_l$. In particular it scales $X\otimes I_r$ and $Z\otimes I_r$. All these ratios are cube roots of unity. Since $ZX=\omega XZ$, conjugation by a suitable $X^a Z^b\otimes I_r$ gives the same two scalings. The residual map centralizes both operators, hence equals $I_3\otimes C$ by the distinct eigenvalues of $Z$ and cyclic permutation by $X$. Consequently $\det A=\det B=1$, since $(\det C)^3=1$ and the identity tag scalar is raised to a multiple of three.

On the full set the ratios are $\alpha^a\beta^b$ on $X^aZ^b$ for some fixed $\alpha,\beta\in k^\times$. Their product over the nine pairs is one. Since $\lambda_{l_0}^9=1$ this proves
$$
 \prod_l\lambda_l=1 .
$$
Thus the entire tag action has determinant one. Write $G$ for the action on $H_i$. The maps on $K_{i,l}$ have to be $\lambda_l^{-1} G^{-t}$. Their product of determinants is also one, by the tag product and $(\det G)^9=1$.

In mode $i$ only the determinant on $H_i$ survives. In paired hyperbolic bases the diagonal blocks on $H_i$ are $g_i,\bar g_i^{-t}$ by preservation of the Hermitian form. Therefore
$$
 \det G=\det g_i/\overline{\det g_i}=(\det g_i)^{-1}.
$$
Conversely any input comparison extends by these two diagonal blocks on each $H_i$, setting all tags and private actions to identity and taking the inverse transpose on every corresponding copy. These copy maps are unitary since the inverse transpose of a unitary matrix in standard coordinates is its entrywise conjugate. Hyperbolic bases with the chosen first halves exist already in each coordinate pair. For example, against $(1,1)$ take $(\omega,\omega^2)$ as the other isotropic vector with pairing one. This proves (1).

## 5. Unrestricted input

Apply *One three-tensor carrying three arbitrary determinant characters* to an arbitrary source and target with the three original determinants as its characters. Its construction gives concise inputs of dimensions divisible by $q-1=3$ and exactly the original joint profile. Hence (1) reduces unrestricted special-linear comparison to the balanced special unitary comparison. Conversely record the three Hermitian forms and the tensor as a named system and use the same construction with its three determinants. For each Hermitian form the conjugate action is recorded on the span of the basis squares inside the symmetric square, with the latter forced by the bilinear quotient map. This is ordinary bounded-order data over $k$.

Thus the balanced restriction still carries the entire joint test. In particular a reduction from this balanced special unitary problem to ordinary tensor comparison would imply the unrestricted special-linear reduction over $k$. No such last step is assumed here.
