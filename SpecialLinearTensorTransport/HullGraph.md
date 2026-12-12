# One graph for a nontrivial code hull and two rank-one tensor bases

Fix $k=\mathbb F_q$. For a length-$n$ linear code $C$ in column coordinates let $h=\dim(C\cap C^\perp)$. There is a deterministic reduction of permutation code equivalence to **one graph isomorphism instance** of construction time and size
$$
                           q^{O(h)} n^{O(1)}.
$$
The same bound works for signed permutations. Over $\mathbb F_4$ use the Hermitian hull for full monomial equivalence. In particular over $\mathbb F_2,\mathbb F_3,\mathbb F_4$ the corresponding monomial tests are polynomial for logarithmic hull. For a uniform source code of arbitrary fixed dimension between zero and $n$ the expected construction cost is polynomial, uniformly in the dimension, with an arbitrary target. These are bounds on reduction costs.

The graph preserves the **exact image** on the coordinate action. This will give a graph oracle algorithm for simultaneous determinant witnesses and counts on a family of tensors with only two rank-one bases. The third contraction space can have large minimum rank.

The starting point is the orthogonal projector for a trivial hull in [Bardet, Otmani and Saeed-Taha](https://arxiv.org/abs/1905.00073). [Ishizuka](https://arxiv.org/abs/2605.23120) studies changing the inner product. Here the projector can depend on an arbitrary complement. We account for changes of complement by allowing each row and each column an independent translation. In particular there is no need to enumerate sets of $h$ coordinate positions. We make no priority claim.

## 1. A matrix modulo two kinds of translations

Let $E=k^n$. The following slightly more general setup allows a code $C\le E$ and another space $D\le E^*$ transported by $G$ and $G^{-t}$ respectively, with $G e_i=a_i e_{\pi i}$ a monomial matrix. Allowed scalars are in a specified subgroup $A\le k^\times$. Put
$$
         H=C\cap D^\perp,\qquad J=D\cap C^\perp .
$$
Here annihilators use the natural pairing. For permutations and signed permutations, take $D=C$ in dual coordinates. For the Hermitian case take $D=\bar C$ using field conjugation, and allow all norm-one scalars. Over $\mathbb F_4$ this includes every nonzero element. These rules make $D$ transport automatically and give $\dim H=\dim J=h$.

Choose bases in arbitrary complements to $H,J$ in $C,D$, respectively, with basis matrices $U,V$ in columns. They have equal column counts since the induced pairing is perfect. Form
$$
               P=U(V^t U)^{-1}V^t,
$$
using zero for the empty product. Its class in $(E/H)\otimes(E^*/J)$ is independent of the choices. Indeed basis changes cancel and adding column corrections from the two radicals leaves the middle pairing unchanged. In ordinary matrices the ambiguity consists of sums of two matrices
$$
               P\longmapsto P+B+L
$$
where the columns of $B$ belong to $H$ and the rows of $L$ to $J$ in row notation. These are exactly the kernel of the tensor quotient map, by taking bases adapted to the radicals.

From this quotient tensor together with $H,J$ we recover both spaces. Its two contraction images in the quotients are $C/H$ and $D/J$, since both projected basis matrices are injective and the intervening matrix invertible. Take inverse images. Consequently a monomial map $G$ is a comparison precisely when it matches $H,J$ and
$$
             P'-GPG^{-1}=B'+L'
             \tag{1}
$$
with the indicated target column and row conditions. The two corrections may be independent, even when $P$ is symmetric and the characteristic is two.

## 2. Realizing the quotient tensor by one graph

Use a colored finite relational structure. Give each position $i$ a vertex and a fiber of ports $(i,s)$ for $s\in A$, attached to it. Within each fiber record the ordered relations $s\mapsto s b$ for every named $b\in A$. The action on ports must be $(i,s)\mapsto(\pi i,a_i s)$.

Add vertices of separate types for the individual words of $H$ and $J$. For each port $(i,s)$ record the pair labels $s^{-1}u_i$ to each word $u\in H$ and $s v_i$ to each word $v\in J$. These conditions enforce the required transport of the two radicals. Now attach to each port the following two sets of vertices, with distinct types:

* row choices $(i,s,\alpha)$ indexed by $\alpha\in J$,
* column choices $(i,s,\beta)$ indexed by $\beta\in H$.

The indices of these choices are not marked. Between the row choice $(i,s,\alpha)$ and the column choice $(j,t,\beta)$ put the label
$$
                   s^{-1}(P_{ij}+\alpha_j+\beta_i)t.
                   \tag{2}
$$
An isomorphism induces the requisite $G$ on ports. Compare the images of all zero choices at ports of scalar one. The target labels in (2) imply (1), with corrections the negatives of the target choices in the corresponding rows and columns. Conversely given (1), map row choices by $\alpha'_{\pi j}=a_i a_j^{-1}\alpha_j-L'_{\pi i,\pi j}$ and column choices by $\beta'_{\pi i}=a_i a_j^{-1}\beta_i-B'_{\pi i,\pi j}$. These are bijections of their respective sets by the transport of $J,H$. Substitution verifies (2).

Use a tuple vertex and ordered incidence vertices per relation instance with distinct colors for types, field values and argument positions. This gives colored simple graphs, with no constraint on degrees. Colors can be removed by attaching to each original vertex a color-dependent number of leaves larger than the number of original vertices, using the same palette and size bound on both sides. The counts of leaf neighbors identify the colors. Thus a single ordinary graph decision suffices. The cost is polynomial in $n,q,q^{\dim H},q^{\dim J}$. Test the dimensions before generating the graphs and reject mismatches directly.

The graph can have additional symmetries fixing the ports. Only the image on them is used. By individualizing ports successively and querying graph isomorphism one recovers a cross permutation and generators of the source image by a stabilizer chain on the ports. Its order is the product of the successive orbit sizes. No order of an auxiliary kernel is needed.

### Large hulls with short checks

Instead of a bound on the two hull dimensions, it suffices that the annihilators $H^\perp$ and $J^\perp$ are each spanned by their words of weight at most a fixed constant. List all these short words, including all supported choices of coefficients. Encode the two lists by their entries against ports with the appropriate dual or primal scalar rule. This already tests transport of $H,J$. For each pair of listed words $x\in H^\perp,\ y\in J^\perp$ record the label $x^t P y$. This array tests exactly (1), since the two lists span the duals of the two quotients. The number of vertices is polynomial even for large radicals. Repetitions of one self-dual length-two code over $\mathbb F_2$ illustrate arbitrarily large hull dimension with a weight-two check bound.

## 3. Distribution of the cost

For the ordinary or Hermitian hull take a uniform $d$-space $C$ in $k^n$. If $h\ge t$ then some totally isotropic $t$-space $W$ satisfies $W\le C\le W^\perp$. We can assume $t\le\min(d,n-d)$. Choose the successive members of an ordered basis of $W$, imposing only orthogonality to the preceding ones, to get at most $q^{nt-t(t-1)/2}$ tuples. Divide by $|\mathrm{GL}_t(k)|\ge c_q q^{t^2}$ where $c_q=\prod_{j\ge1}(1-q^{-j})$. For each $W$ there are at most $c_q^{-1}q^{(d-t)(n-d-t)}$ choices for $C$ by the Gaussian binomial bound on $W^\perp/W$. The total number of $C$ is at least $q^{d(n-d)}$. Thus
$$
                 \Pr(h\ge t)\le c_q^{-2}q^{-t(t-1)/2}.
$$
In particular every fixed exponential moment $\mathbb E q^{b h}$ is bounded independently of $n,d$. This proves the expected-cost claim, and a cutoff at any positive constant times $\log_q n$ has failure probability smaller than every inverse polynomial for sufficiently large $n$.

## 4. From two hidden rank-one bases to a code

Consider concise trilinear forms on $X,Y,Z$ with comparisons $T'(fx,gy,hz)=T(x,y,z)$. Assume $Y,Z$ each have some basis consisting of rank-one contractions. In those bases each row and each column in the array of forms on $X$ uses a single projective direction. Thus the nonzero entries in a connected component of the bipartite support all have the same direction. Grouping by projective direction, concision gives a direct sum of invertible square pairings between the corresponding subspaces of $Y,Z$ with $X$ shared. The dimensions on both sides of each pairing agree, since a radical on either side would be a radical of $T$.

These directions and the blocks can be found without the bases. Use [Charts](Charts.md) with parameters one to list all lines $L\le X^*$ occurring as images $T(-,y,Z)$ of rank one. They are exactly the directions above, since the image of a vector with nonzero projections in several blocks is the span of their directions. Solve for $Y_L=\{y:T(-,y,Z)\subseteq L\}$ and likewise $Z_L$. Check the direct sums, the vanishing between unequal blocks, and that the pairing in each block is invertible after choosing any representative $a_L\in L\setminus\{0\}$. Failure on the target excludes comparison.

In computed adapted bases the tensor is
$$
          \sum_L a_L(x)y_L^t z_L,\qquad m_L=\dim Y_L=\dim Z_L.
$$
Form the linear code $C$ of the words $(a_L(x))_{L,\nu}$ for $x\in X$, using $m_L$ copies labelled by $1\le\nu\le m_L$. The encoding is injective by concision. All choices give monomially equivalent codes.

A tensor comparison sends the blocks by a bijection $\rho$ of equal multiplicities. It satisfies
$$
                 a'_{\rho L}(fx)=s_L a_L(x),\qquad
                 h_L=s_L^{-1}g_L^{-t}
                 \tag{3}
$$
in these bases, with arbitrary invertible $g_L$. The first equation gives a monomial comparison of codes. Conversely each monomial comparison induces a unique $f$ by injectivity and carries proportional coordinates to proportional coordinates, so gives the first equation with a common multiplier per block. Arbitrary choices in the second equation give genuine tensor comparisons.

For $q=2,3,4$ apply Sections 1–2 with the full scalar group and the indicated hull. An arbitrary target with a different hull dimension is rejected. For the self problem divide the order of the code image on ports by $\prod_L m_L!$ to count possible maps on $X$. Indeed for each $f$ the multipliers and destination blocks are fixed, and all internal position bijections are allowed. Multiply the result by $\prod_L |\mathrm{GL}_{m_L}(k)|$ to count all tensor automorphisms. Lift the port generators by (3) with $g_L$ identity in block coordinates and do the same for a cross comparison. In the kernel on $X$ the determinant triples are generated by reciprocal scalings of one pair of corresponding coordinates on the two other modes. Thus the lifts and these scalings give generators of the entire determinant image. Convert maps to the original bases **before** taking determinants, close under multiplication with witnesses, translate by the cross comparison and divide the total count equally among attained triples.

This yields a graph oracle reduction of cost $q^{O(h)}\operatorname{poly}(N)$ for the joint determinant problem on these tensors. Under the short check assumption it is polynomial regardless of $h$. The uniform-code estimate in Section 3 applies to tensors formed from those codes (discard zero coordinates, which does not change the hull dimension). It makes no assertion about tensors sampled uniformly from the full tensor space.

## 5. Reverse comparison for arbitrary fixed fields

To see the scope of the two-base promise, start from any monomial equivalence instance. Remove zero coordinates after comparing their counts. From a generator matrix with independent rows take its nonzero columns as the forms on $X$ for a diagonal tensor. Ordinary comparison is exactly monomial equivalence by (3). For a special-linear target take the direct sum on **all three modes** of $q-1$ identical copies, with the same bases per copy. A comparison repeated identically has all determinants one.

Conversely ordinary isomorphism of the sums yields monomial equivalence of the repeated codes. Such repetition cancels. For detail, partition the coordinate columns of a full-row-rank generator by the equivalence relation generated by lying in a common minimal linear dependence. Their component spans are in direct sum, since a union of independent bases chosen in the respective components cannot contain a minimal dependence. Every monomial comparison matches components and gives an individual equivalence on each span. Conversely matching these equivalence types suffices by direct sum. Repetition just multiplies their multiplicities. The empty boundary can be decided directly.

This identifies an obstacle to extending the graph algorithm from three bounded bases to two without further conditions. It would also give a graph oracle algorithm for general monomial code equivalence. See [Code equivalence, point set equivalence, and polynomial isomorphism](https://link.springer.com/article/10.1007/s10623-026-01952-5) for the projective viewpoint. The unrestricted reduction from special-linear TI to ordinary TI remains open.
