# Finding low-rank slices without a supplied basis

Let $k=\mathbf F_q$. Consider $T\in X\otimes Y\otimes Z$ with all dimensions $n$. The three general linear groups act independently. Write $M_T:X^*\to Y\otimes Z$ for contraction in the first position, treating $Y\otimes Z$ as matrices. A label is a vector of $X^*$.

Fix $1\le a\le n$. For the visible label coordinates $z_1,\ldots,z_n$ introduce a homogenizing variable $t$. Take the standard graded algebra
$$
 A=k[z_1,\ldots,z_n,t]\big/
 \left( z_i^q-z_i t^{q-1},\ \text{all }(a+1)\text{-minors of }M_T(z)\right).
$$
The minors are omitted for $a=n$. Put $D=n(q-1)+a+1$ and let $W$ bound $\dim_k A_d$ for $0\le d\le D+1$.

**Theorem.** One can enumerate all labels over $k$ with slice rank at most $a$ in deterministic time polynomial in $n,q,W,\binom n{a+1}$. There are at most $W$ such labels.

For each such label take the column and row spaces of its matrix as subspaces of $Y,Z$. Suppose the spans of the labels, the column spaces and the row spaces have codimensions at most $e$ in $X^*,Y,Z$ respectively. Then against **every** target, ordinary three-tensor isomorphism decision queries over $k$ suffice to recover a transporter when one exists and generators of the whole source stabilizer. The deterministic overhead, number of queries and query lengths are polynomial in
$$
              n,\ q,\ W,\ \binom n{a+1},\ q^a,\ q^e .
$$
In particular one can decide special linear isomorphism at this cost. The bounds may be checked during the computation. An implementation with preset caps can return inconclusive if a cap is exceeded on the source.

## Computing the graded pieces

Put $V=\langle z_1,\ldots,z_n,t\rangle$. Present $A$ as a quotient of the tensor algebra on $V$, including all commutators of generators as relations. Represent the field equations and the minors by homogeneous words or sums of words, in fixed multiplication orders. Write $\mathcal R_j$ for the list of relations of degree $j$. Starting with $A_0=k$, compute
$$
 A_d=(V\otimes A_{d-1})\big/
       \sum_{j\le d}\operatorname{image}(\mathcal R_j\otimes A_{d-j}),
$$
where a relation multiplied by a suffix is expanded to leave its first letter separate, multiplying all remaining letters onto the suffix using the previously computed left multiplication tables. Here tensoring a list means using its linear span. Indeed every defining relation occurring after the first letter has already been killed in the suffix. Occurrences at the start are precisely the displayed images. This proves the formula by induction and gives the multiplication tables from $A_{d-1}$ to $A_d$ as the quotient projection restricted to each letter.

There is no need to expand large determinants into words. For a fixed minor of size $a+1$ and a fixed suffix, use first-row expansion with the remaining column subsets as states. Values for smaller minors are taken in the already computed pieces. Only the top expansion leaves its first letter separate. The cost per minor and suffix is polynomial in $n,W,2^a$. In fact $2^a\le W$. In degree $a$ no minor contributes and the $2^a$ squarefree products of the first $a$ variables, padded with powers of $t$, are independent by evaluation at $t=1$ over $k$. Thus the recursion, including all $\binom n{a+1}^2$ minors and all $D+1$ steps, has the claimed polynomial cost.

## Extracting the rational points

Modulo just the field equations, each piece of degree $d\ge n(q-1)$ identifies by evaluation at $t=1$ with the space of all $k$-valued functions on $k^n$. Indeed reduced monomials with all exponents below $q$, padded to degree $d$ by powers of $t$, span by reduction and are independent by interpolation. At degree $d\ge D$ the remaining relations comprise each minor times all such functions because $d-(a+1)\ge n(q-1)$. Their span is exactly the functions vanishing on the set $S$ of labels of rank at most $a$. At any point outside $S$, multiply a nonzero minor by a suitable scalar times that point's indicator to obtain the indicator itself.

Consequently $A_D$ and $A_{D+1}$ both identify with the functions on $S$, and multiplication by $t$ identifies these two spaces. Compose multiplication by each $z_i$ with the inverse of multiplication by $t$. These commuting operators are diagonal on the point indicators, with eigenvalues the point coordinates. Split successively by kernels of each operator minus each field scalar. Every joint eigenspace at the end is a line and gives one label. This uses no enumeration of the ambient functions. It proves the first part of the theorem.

## From lists to transporter search

Test ordinary isomorphism first. If it fails, still compute the stabilizer of the source. On a yes answer both pencils have the same Hilbert function. Indeed label changes preserve the field ideal and transform the minors by linear combinations, invertibly at the level of their span. Enumerate on both inputs. Make three lists consisting of the low-rank labels, all vectors in the column spaces of their slices, and all vectors in their row spaces, respectively. Each list has size at most $W q^a$ before removing duplicates. Any transporter takes these lists onto the corresponding lists by its actions on $X^*,Y,Z$, using the inverse dual on the first space.

We use ordinary decision queries with marks. We may specify images of individual vectors, images of named subspaces, and images of individual vectors modulo matched subspaces. For these marks add respectively vectors, inclusions, and quotient projections with vectors on the quotients, all as tensors of order at most three on named spaces with duals. The quotient projections use kernels equal to the named subspaces, so exactly the desired constraints are imposed.

To see that polynomially many marks fit in one ordinary decision query of polynomial size, take the direct sum of all spaces and separate copies for every tensor occurrence of every space. Preserve this decomposition by the action of the split coordinate algebra with one coordinate per summand. Include its multiplication and the linear shift of the ordered coordinate idempotents ending at zero. Every algebra automorphism permutes the idempotents and commuting with the shift makes this permutation trivial. Include the endomorphism of the direct sum with identity blocks from each original space to its copies. This ties their actions to the originals. Sum the constraints on their separate occurrences by tensor order and pattern of duals. The supports are separate ordered blocks, so equality holds componentwise. There remain a constant number of spaces and tensors. Apply [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135#page=14). Rectangular queries can be padded with zeros to equal sides. Indeed padded isomorphisms identify the quotients by the flattening kernels and one can lift the quotient maps back using complements and isomorphisms of the original equal-dimensional kernels. The forward implication follows by extending by identity maps.

Choose from each source list a basis of its span. Mark their images one at a time, trying all vectors from the corresponding target list and retaining a choice only when the accumulated marks admit a transporter. There is always a successful choice. The resulting maps on the three spans are known. Fix complete descending flags in those spans, with their images given by the known maps.

Complete the three bases. For each additional basis vector, try all at most $q^e$ images modulo the corresponding span. Refine the successful image modulo successive members of the flag until the full image is fixed. Each refinement has $q$ possibilities. At the end all three matrices are known.

For stabilizer generators, compare the source to itself along the same chain, prescribing identity on all preceding marks. For every attainable next image complete one witness by the same search. These automorphisms generate the group. At each stage any element fixing the preceding marks can be composed on the left by the inverse of the witness giving its next image, thereby fixing one further mark. This works also for quotient marks since the corresponding subspaces are then preserved. The final pointwise stabilizer is trivial. The number of calls stays polynomial because the chain has polynomial length and each possible next image requires only one completion. Compute the determinant image by closure under the resulting generators in $(k^\times)^3$, which has at most $(q-1)^3$ elements. The determinant triples of all transporters are the translate by any one transporter. This proves the theorem. $\square$

## A hidden triangular block

Suppose that, over some extension field, a subspace of labels of dimension $b=n-r$ admits coordinates $x_1,\ldots,x_b$ and row and column bases in which the leading $b$-square block of the restricted pencil is upper triangular with diagonal $x_1,\ldots,x_b$. Other entries are unrestricted. Then in every degree
$$
 \dim A_d\ \le\ W_0=q^r\sum_{j=0}^{\min(a,b)}\binom bj(q-1)^j .
$$
The algorithm need not be given any of these coordinates, bases or extension data.

Indeed dimensions are unchanged by scalar extension. Extend the hidden label coordinates with $r$ remaining coordinates $y$, so that $y=0$ on the given subspace. Row and column changes preserve the span of the minors by determinant expansion in both directions. For each $(a+1)$-subset $I$ of the first $b$ indices the corresponding principal minor restricts at $y=0$ to $\prod_{i\in I}x_i$. Thus this squarefree product can be replaced by terms with fewer $x$ factors and the same degree in $x,y$ together.

Each new coordinate $u$ satisfies $u^q=t^{q-1}\ell_u(x,y)$ for a linear form $\ell_u$, by raising the change-of-basis formula to the $q$th power and using the original field equations. This replacement lowers the total degree in $x,y$. Induct first on that degree and then on the $x$-degree. It follows that monomials with all $x,y$ exponents below $q$ and at most $a$ distinct $x$ variables span each homogeneous piece. The exponent of $t$ is forced by the degree. Counting gives $W_0$.

If the displayed label basis is rational and each of its original slices has rank at most $a$, we can take $e=r$. For slice $i$ the column through its diagonal one has its last nonzero entry in the leading block at $i$, and the row there has its first nonzero entry at $i$. These columns are independent and so are the rows. Independence after extension implies the same dimension bounds over $k$.

In particular suppose the pencil contains $n-r$ rank-one matrices $u_i v_i^{\mathsf T}$ over $k$, with the $u_i$ independent and the $v_i$ independent. Their labels are independent, and any extension of the two families to bases exhibits the required block. Take $a=1$ and $e=r$. The remaining $r$ slices are arbitrary. More generally for any fixed $a,q$ under the triangular and rational rank hypotheses, $r=O(\log n)$ gives a polynomial reduction. No factorization condition on a determinant is needed.

## Hidden projections and low-rank perturbations

The Hilbert bound survives arbitrary input changes and some large perturbations of the coefficient matrices. The certificates used in this section only prove the bound. The algorithm never has to find their coordinates or the perturbations.

Let $M$ be a pencil in $n$ variables over $k=\mathbf F_q$, and let $a\ge1$ be the rank threshold. Put $l=a+1$. Suppose there is a $b=n-r$ dimensional subspace of the label space, with basis $e_1,\ldots,e_b$, and two fixed linear maps $P,Q$ such that
$$
 P M(e_i) Q=u_i v_i^{\mathsf T}\qquad (1\le i\le b).
$$
Zero vectors are allowed. For each $l$-subset $J$ put
$$
 w_J=\left(\bigwedge_{i\in J}u_i\right)
 \otimes\left(\bigwedge_{i\in J}v_i\right),
 \qquad
 s=\binom bl-\dim\operatorname{span}\{w_J:|J|=l\} .
$$
Use increasing order inside each wedge. The deficiency $s$ measures linear dependencies, with zero columns counted.

**Bound.** The homogeneous quotient by the $l$-minors and homogenized field equations has Hilbert function at most
$$
 q^r\left[
  \sum_{j=0}^{a}\binom bj(q-1)^j+
  \min\left(s,\binom ba\right)(q-1)^a q^{t-a}
 \right] \tag{*}
$$
in every degree, where $t$ is the largest integer at least $a$ with $\binom t{a+1}\le s$. In particular for fixed $q,a$, if $r=O(\log n)$ and $s=O((\log n)^{a+1})$, this is polynomial in $n$.

**Proof.** Take coordinates $x_1,\ldots,x_b$ on the displayed subspace and $r$ complementary coordinates $y$. Use $z$ to homogenize. The field ideal generated by $x_i^q-x_i z^{q-1}$ and the corresponding $y$ equations is unchanged by invertible $k$-linear coordinate changes. Order monomials first by total degree and then by total $x$-degree, breaking ties lexicographically with $z$ last.

The minors of $PMQ$ belong to the span of the corresponding minors of $M$ by Cauchy–Binet. At $y=0$, their array has coefficient vector $w_J$ on the squarefree monomial $\prod_{i\in J}x_i$, with no other monomials, by the same formula applied to the diagonal pencil between the two column matrices. Row reduction therefore supplies $\binom bl-s$ distinct squarefree leading monomials in the original ideal. Call the remaining $s$ subsets edges.

In a monomial surviving these leading terms and those of the field equations, all $x,y$ exponents are below $q$, and the $x$-support is a clique in this $l$-uniform hypergraph. A clique is a set all of whose $l$-subsets are edges. Each possible support $C$ contributes at most $q^r(q-1)^{|C|}$ monomials in a fixed degree since the exponent of $z$ is then forced. These monomials span the quotient by ordinary leading-term reduction. Supports of size at most $a$ account for the first sum.

In every remaining nonempty hypergraph there is an $a$-set in at least one and at most $t-a$ edges. To verify this, if every active $a$-set lies in at least $d$ edges, the graph has at least $\binom{a+d}{a+1}$ edges. This follows by induction starting with $a=0$. There are at least $a+d$ active vertices, and the link of each active vertex satisfies the same hypothesis with $a$ decreased by one. Summing the link bounds counts each edge $a+1$ times. Applying this with $d=t-a+1$ would contradict the definition of $t$.

Choose such an $a$-set and delete all edges containing it. Every clique of size at least $l$ destroyed at this step contains the chosen set and has all other vertices among its at most $t-a$ extensions. The sum of $(q-1)^{|C|}$ over these cliques is at most $(q-1)^a q^{t-a}$. The procedure takes at most $\min(s,\binom ba)$ steps. This gives $(*)$. $\square$

The projected matrices suffice for the Hilbert bound alone. When the recovery step requires many low-rank labels, one also needs a guarantee on the original pencil. The following family supplies both conditions.

### Arbitrary perturbations on fixed rows and columns

Suppose that on a hidden subspace of dimension $b$,
$$
 M(x,0)=\sum_{i=1}^b x_i f_i g_i^{\mathsf T}
          +U B(x)+C(x)V^{\mathsf T},
$$
where $B,C$ are arbitrary linear matrix functions. Write $h=\operatorname{rank}U+\operatorname{rank}V$, and take $a=h+1$. Then the rank-$\le a$ labels include every $e_i$, so their span has codimension at most $r$. The pencil on the complementary directions is unrestricted.

Choose quotient maps $P,Q^{\mathsf T}$ killing the column spaces of $U,V$ respectively. Write $\kappa_1,\kappa_2$ for the Kruskal ranks of the lists $(P f_i)$ and $(Q^{\mathsf T}g_i)$, the largest sizes for which every sublist of that size is independent. If
$$
                  \kappa_1+\kappa_2\ge b+a+1
$$
then $s=0$. In fact fix an $l$-subset $J$. Partition its complement into two parts of sizes at most $\kappa_1-l$ and $\kappa_2-l$. On the first side quotient out the vectors of the first part, and on the second side those of the second part. The images of the two lists indexed by $J$ stay independent by their Kruskal ranks, whereas every other $l$-subset uses a killed vector on at least one side. Applying the two exterior maps therefore isolates $w_J$, proving independence.

For example, on square pencils take $b=n$, set $f_i=g_i$ equal to the coordinate vectors, and let $U$ have a single column of all ones, with $V$ absent. This gives
$$
 M(x)=\operatorname{diag}(x)+\mathbf1 B(x)
$$
for an arbitrary linear row function $B$. The two projected lists have Kruskal ranks $n-1,n$, so $n\ge4$ suffices at $a=2$. All axes have rank at most two. The bound is $1+n(q-1)+\binom n2(q-1)^2$ in every degree. The basis is hidden under arbitrary invertible changes in all three positions.
