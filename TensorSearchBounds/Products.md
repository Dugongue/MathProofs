# Matrix products, context subspaces and a separation for tensor determinants

Fix a finite field $k=\mathbb F_q$. Regard a tensor as a vector in $V$ with the natural action $\rho$ of a product $G$ of three general linear groups. The determinant vector of $g\in G$ is denoted $\delta(g)$. Passing to the convention $hA(x,y)=B(fx,gy)$ inverts the first two determinant coordinates.

We prove three results toward [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135).

1. For arbitrary tensors one can recover all simultaneous determinant vectors and witnesses by multiplying elementary matrices and pruning with linear subspaces of $k\oplus V\oplus V$. The complexity is polynomial in the input and a width specified below. There is an additional version with stronger tests in any fixed degree.
2. Given a circuit for comparisons and their inverses, one can recover the determinants in polynomial time even when independent matrix products are interleaved with independent sums. Every tensor pair admits a polynomial-size product circuit for its comparisons. Finding such a circuit uniformly is a separate problem.
3. Adding products can reduce the required size exponentially. Even to cover a constant fraction of all inverse pairs $(X,X^{-1})$ of order $n$, unions and independent additions require $q^{\Omega(n^2)}$ gates. This applies to arbitrary additive encodings, including those obtained by rearranging the equations before decomposing them.

These are informal proofs. Some choices of circuit have exponential width in the first algorithm. A polynomial-width construction for all inputs remains open. The separation concerns descriptions of the comparisons, not the complexity of deciding special-linear isomorphism.

## 1. A uniform algorithm from the tensors

Use an acyclic circuit of sets in $G$, with singleton leaves, binary union and independent ordered product $S T=\{st:s\in S,t\in T\}$. Independent means that repeated occurrences of a gate can make different choices. Take the root set to be $G$. This requires only polynomial size. For instance take the identity and all elementary row operations on individual factors, then repeatedly multiply the current set by itself. Gaussian elimination bounds the required word length by a polynomial, so a logarithmic number of squarings suffices. An ordered list of sets of optional elementary operations from a fixed Gaussian elimination schedule works too, by allowing every possible pivot row, multiplier and elementary addition at its step. Invert the schedule to express all group elements.

Fix a gate $w$. Choose an occurrence in an expansion at the root and fix the surrounding choices. The root then has the form $L g R$ with the value $g$ at $w$ still free. Associate to this context the vector

$$
 (1,u,v)=(1,\rho(R)A,\rho(L)^{-1}B).
$$

The full equation is precisely $\rho(g)u=v$. Let $W_w$ be the linear span of the context vectors over all occurrences and surrounding choices. This is a small linear space even when the number of contexts is large.

**Computing the spaces.** First propagate upwards the spans of $(1,\rho(g),\rho(g)^{-1})$ at all gates. At a union take the sum of spans. At a product the rule on triples is bilinear, multiplying the first scalars, multiplying the forward matrices in order and the inverse matrices in reverse order. Thus products of basis elements suffice. Now propagate context spans downwards, starting with the span of $(1,A,B)$ at the root. At a union send the same span to both children. At a product $g h$, send to the left and right respectively the spans of

$$
 (1,\rho(h)u,v),\qquad
 (1,u,\rho(g)^{-1}v).
$$

Use the appropriate sibling span, scaling the unchanged coordinates by the sibling's first scalar. This gives a bilinear calculation on the two spans. Add contributions from all parents. Independence makes these spans exact.

**Width.** For each actual value $g$ at $w$ form

$$
 K_w(g)=\{(c,u,v)\in W_w \mid \rho(g)u=v\}.
$$

Discard a kernel lying entirely in $c=0$. For each determinant vector retain the distinct inclusion-maximal remaining kernels. Define $b$ to be the maximum over gates of the sum of their counts over determinant vectors. This uses all actual gate values in the definition. The algorithm never needs to list them first.

**Theorem 1.** The joint determinant set and an actual comparison for every member can be recovered in deterministic time polynomial in the circuit size, the input length and $b$.

**Proof.** Store a representative for every retained kernel. At a union pool the child representatives. At a product take every ordered product of representatives. Calculate the kernels at the new gate and prune as in the definition.

For any fixed sibling the corresponding displayed context map from the parent to the child is linear and preserves the first coordinate. The parent kernel is the inverse image of the child kernel. This holds on the entire context span by linearity. It follows that discarding a child kernel in $c=0$ loses no parent value with a surviving kernel. Replacing a child by another with the same determinant and a larger kernel enlarges the parent kernel with the same determinant. At a product first replace the left value and then the right. The same assertions hold under a union by the identity context map. Hence every maximal surviving kernel really occurs among the candidate representatives at its gate. At the root the context span is a line, so survival is exactly the tensor equation. The root representatives give the claimed answer. $\square$

One may use higher moments by replacing $\rho$ by the direct sum of its tensor powers of degrees $1,\ldots,d$ and replacing $A,B$ by the corresponding tuples of powers. The comparison condition is unchanged. The same proof works in time polynomial for fixed $d$ and polynomial width. At a cut with just one side of the context varying, the first test asks for membership in the affine span of the possible opposite images. Higher moments then enforce all polynomial equations up to degree $d$ on those images.

**An important choice of circuit.** Suppose a product at the root has two children both producing all of $G$ and an ordinary comparison exists. At its left child the context vectors are $(1,\rho(h)A,B)$ for all $h$. The normalized section of the kernel of $g$ is the single point $(1,\rho(g)^{-1}B,B)$. These points all occur and distinct points give incomparable kernels. The width at this cut is at least the size of the orbit of $B$, even with higher moments. For example a nonsingular square matrix regarded as a tensor with the remaining dimension one has at least $|\mathrm{GL}_n(k)|$ distinct images. This gives a reason to stop squaring as soon as the schedule covers the group.

### Prefixes and an ordinary TI quotient

There is a useful stronger version for a product written as a sequence of polynomial-length explicit lists $S_i$. The ambient candidates are $s_m\cdots s_1$ with $s_i\in S_i$. Let $P_i$ be the affine span of the images of $A$ by the first $i$ choices, and $Q_i$ the affine span of the images of $B$ by inverses of the remaining words. Compute these two sequences by taking affine hulls of unions of linear images, from opposite ends.

At step $i$ keep reachable images $y=s_i\cdots s_1 A$ in $Q_i$ together with their accumulated determinant vectors and actual words. Without further pruning this costs polynomial time in the input and
$$
  \max_i |P_i\cap Q_i|.
$$
Indeed, discarding an image outside $Q_i$ never removes a viable completion, and equal images with the same determinant vector can be merged. The bound includes the case of logarithmically bounded intersection dimensions.

A quotient variant can be substantially smaller. Let $K_i\le G$ be subgroups with $K_m$ fixing $B$ and having trivial determinant image. Require
$$
 S_{i+1} K_i \subseteq K_{i+1} S_{i+1}
 \qquad(0\le i<m).
$$
Take the orbits on decorated vectors by the action $h(y,d)=(\rho(h)y,\delta(h)d)$. Keep just one survivor per orbit. The bound now counts orbits **meeting** $(P_i\cap Q_i)\times(k^\times)^3$, allowing either affine space to be large. Given polynomial-time orbit tests this bound suffices. For a direct ordinary TI application, the $K_i$ can be groups of automorphisms of explicit auxiliary linear and bilinear data on the three spaces and auxiliary spaces, with determinant maps exposed on three auxiliary lines. Match the vectors by a tensor pin and the three scalars by the corresponding line pins, using [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135) for a bounded number of tensors. When all $K_i$ are individually of determinant one no line data are needed. For example one may use pointwise trivial actions on the successive quotients of fixed full flags, represented by a chain of inclusions and quotient pins.

To bundle polynomially many such auxiliary spaces and maps, assign separate slots to all spaces and argument and output occurrences. On their direct sum include the projection action of a coordinate space indexed by slots, fixed pointwise by its first basis vector and a forward shift. One linear map adding the occurrence copies into their underlying slots forces equality of the maps on repeated copies. On the occurrence slots use one combined linear map and one combined bilinear map for the auxiliary data, zero on unintended blocks. A single vector combines all vector pins on separate occurrence slots. Keep the three original spaces separately with their inclusions and the one tensor comparison. This uses a bounded number of tensors of order at most three.

To prove the variant, move a correcting element $h\in K_i$ through each remaining factor using the displayed inclusion. At the end its image is in $K_m$, so it fixes the required tensor and does not change the desired determinant. Applying the argument also to $h^{-1}$ shows that orbit-equivalent decorated vectors have exactly the same feasible final determinant sets. Every viable representative therefore survives the affine test on a suitable continuation. This argument never requires finding the correcting element. Each stored representative comes from an actual word.

For a simple illustration take lower unitriangular actions on the first factor, generated by elementary additions in that factor, and let $A$ have independent rows in that flattening. Use polynomially many repetitions of the list of all elementary lower additions including the identity, enough that either half of the word already covers the whole unitriangular group. Set $B=A$. The middle affine intersection contains $q^{n(n-1)/2}$ points for first dimension $n$, since all strict lower entries vary independently. Take $K_i$ to be the unitriangular group up to the middle and then its successive subgroups obtained by requiring the first few subdiagonals to vanish, one entry at a time in increasing distance from the diagonal. Replace the second half by the corresponding lists of coset representatives $S_{i+1}$ with $K_i=K_{i+1} S_{i+1}$. Each has size $q$, since the next entry is an additive coordinate once the shorter distances vanish. The suffix still covers the whole group at the middle. The orbit tests for these subgroups are linear systems on free entries of the first matrix since its diagonal is fixed and all later subdiagonals remain unrestricted. At every stage the remaining suffix covers $K_i$, so $Q_i$ is its orbit of $A$, already an affine space. There are at most $(q-1)^3$ decorated orbits meeting the intersection. The example describes a restricted candidate group. The unrestricted algorithm may instead start with any schedule covering all of $G$.

## 2. Interleaving products and additions

In this section a gate value is a tuple of pairs $(X_i,Y_i)$ of square matrices. Empty sets are allowed. The operations are union, independent coordinatewise addition and independent product, the latter defined on each pair by

$$
 (X,Y)(U,V)=(XU,VY).
$$

Require inverse pairs at the root and at the two operands of every product. There is no invertibility condition on other intermediate sums. Discard empty branches first. A coset hull means the least translate of a subgroup containing a given nonempty subset of an abelian group.

**Theorem 2.** In polynomial time one can select actual root tuples whose joint determinant vectors generate the coset hull of all root determinant vectors. For the set of all comparisons this gives the exact determinant set with witnesses.

We include details of the algebra that permits sums and products to be nested. In particular a product feeding a later addition cannot in general be replaced by its determinant alone.

Work on a single pair and put

$$
 Z(X,Y)=\begin{pmatrix}0&X\\Y&0\end{pmatrix}.
$$

Block-diagonal matrices are even, off-diagonal ones odd. For a child with its sibling fixed, the parent matrix is a translate of an even conjugate of the child matrix. At a product with fixed right pair $(U,U^{-1})$ the conjugator is $\operatorname{diag}(I,U^{-1})$. With fixed left pair $(X,X^{-1})$ it is $\operatorname{diag}(X,I)$. Thus along any fixed path to the root the effect is $Z\mapsto P Z P^{-1}+Q$ with $P$ even. This observation is the reason for the operand condition.

Choose a base tuple at each live gate $w$, and let $D_w$ consist of differences in $Z$ from that base. Take one surrounding context, complete the base to the root, and conjugate the resulting matrix back by $P^{-1}$ to obtain an odd matrix $J$. We have

$$
 J^2=1,\qquad Jd+dJ=-d^2\quad(d\in D_w).
$$

Let $A_w$ be the unital algebra generated by $D_w$. It is graded, of dimension at most $4n^2$ for pair size $n$. Write $\sigma$ for the sign on odd degree. Then

$$
 \partial(a)=Ja-\sigma(a)J
$$

lies in $A_w$ and is independent of the context. Indeed its values on the generators are prescribed, and $\partial(ab)=\partial(a)b+\sigma(a)\partial(b)$. It reverses parity, $\partial\sigma=-\sigma\partial$ and $\partial^2=0$ by expansion.

Adjoin an odd formal symbol $j$ with $j^2=1$ and $ja=\sigma(a)j+\partial(a)$. The resulting associative algebra has vector space $A_w\oplus A_wj$. The rules give spanning, and independence follows by letting $a$ act by left multiplication in both coordinates of $A_w^2$ and taking

$$
 j(x,y)=(\partial x+\sigma y,\ \sigma x+\partial y).
$$

These operators satisfy the rules and evaluation at $(1,0)$ separates the normal forms. This reasoning works in characteristic two as well, retaining the block grading. Each $(j+d)^2=1$. In the even subalgebra $C_w$ use the units $u_w(d)=(j+d)j$.

Now fix a sibling and let $\alpha$ be the corresponding even conjugation on child differences. For the parent gate $v$ let $t\in D_v$ be the difference of the resulting child base from the parent base. We have $t+\alpha(D_w)\subseteq D_v$. There is a graded algebra map from the child algebra with formal symbol to the parent's sending $a\mapsto\alpha(a)$ and $j_w\mapsto j_v+t$. Indeed the image of $j_w$ squares to one and the commutation rule on each generator follows by subtracting its square from $(j_v+t+\alpha(d))^2=1$. Products and sums give the other rules. On the even parts the map $\phi$ satisfies

$$
 u_v(t+\alpha(d))=\phi(u_w(d))\,u_v(t).
$$

For a tuple record, for each matrix pair and each simple left module of its $C_w$ up to isomorphism, the determinant over $k$ of $u_w(d)$ on that module. On any finite-dimensional module its determinant is a product of these coordinates by a composition series. Hence for every fixed sibling the parent record is a constant times a homomorphism of the child record. This property preserves coset hulls.

Keep actual tuples at every gate. Pool the retained tuples at unions and combine all pairs at independent binary operations. The records of these candidates generate the correct hull, by first fixing the right operand and replacing the left set by its representatives, then reversing roles. Thin each list by retaining one base and then a tuple whenever its ratio of records to the base enlarges the generated subgroup. With $s$ coordinates at most $1+s\log_2 q$ tuples are retained. Membership uses linear congruences modulo $q-1$ in fixed-field logarithms. At the root let $j$ act by the actual base involution. On the first summand the even unit acts by $X X_0^{-1}$, giving exactly the required ratios.

All operations here are polynomial. Difference spans are obtained from the spans of $(1,Z)$ by the bilinear rules. One fixed context per gate suffices to compute $\partial$. Take the even algebra by linear operations and represent it by left multiplication. Compute simple modules as the columns over the extension fields of the matrix factors modulo the radical, by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/abs/1708.03495). Their total dimension over $k$ is at most the algebra dimension. For checking inverse and tensor equations at the required gates, propagate the spans of $(1,s,s^{\otimes 2})$ where $s$ lists the entries. Each operation on such moments is linear for union of spans or bilinear on the two moment vectors, since each coordinate is separately affine in the two inputs. The equations are linear on the resulting spans. This checks soundness. Coverage of a specified transporter needs a separate argument.

Finally, a nonempty transporter is a coset of the source automorphism group. For selected comparisons $g_i$ and one base $g_0$, the self maps $g_0^{-1}g_i$ generate its determinant subgroup on taking determinants. Multiplying the self maps and translating by the base gives witnesses for every triple. This proves Theorem 2.

**Existence for every pair.** Any subgroup of $G$ has a generating set of size at most $\log_2 |G|$, by adding generators until the subgroup stops growing. Unite these generators and the identity. After at most $\lceil\log_2 |G|\rceil$ repeated squarings by independent products the result is the entire subgroup, since any reachable vertex in its finite directed Cayley graph has a simple path from the identity. Apply this to the source automorphism group and multiply on the left by one comparison. The empty case uses the empty set. Thus an exact polynomial-size description always exists. This statement uses generators and a base for existence only. It provides no general polynomial algorithm for constructing them from tensor entries.

## 3. Why independent addition alone can cost exponentially more

**Theorem 3.** Let a circuit of $s$ singleton and binary union or independent addition gates output a subset of

$$
 \mathcal I_n=\{(X,X^{-1}):X\in\mathrm{GL}_n(k)\}.
$$

For all sufficiently large $n$ its output size is at most

$$
  2s\,q^{n^2-\lfloor n^2/4096\rfloor/4}.
$$

In particular, any family of polynomially many polynomial-size such circuits covers an exponentially small fraction. This applies also to affine projections of circuits, by applying the linear part at the leaves and adding the constant once at the root.

The proof uses a covering by gate contexts, related to the rectangle method in [monotone circuit lower bounds](https://arxiv.org/abs/1502.01865). Here addition occurs over a finite field, so the counting step must handle cancellation and multiple derivations.

**Step 1. A fixed difference.** Let $S$ be the value set of a live gate and $T$ the translations taking it to the root by a choice of occurrence and surrounding values. Then $S+T\subseteq\mathcal I_n$. For a fixed translation a first matrix determines the second. Let $r$ be the largest rank of a difference of first matrices from $S$. We have

$$
 |S|\le q^{nr}.
$$

For completeness identify $k^n$ with $\mathbb F_{q^n}$. If $r<n$, the maps $x\mapsto\sum_{i=0}^{n-r-1}a_i x^{q^i}$ form a space of size $q^{n(n-r)}$ whose nonzero members have rank at least $r+1$ by the polynomial root bound. Each coset therefore contains at most one of the first matrices. For $r=n$ the bound is immediate. This is the familiar [linearized-polynomial rank-metric construction](https://arxiv.org/abs/1507.07855).

Fix a pair of elements of $S$ achieving $r$, with difference $(D,E)$. A translation gives two root pairs whose first matrices are $X$ and $X+D$, so

$$
 (X+D)^{-1}=X^{-1}+E,\qquad (X+D)EX=-D.
 \tag{1}
$$

Different translations give different $X$. In particular $\operatorname{rank} E=r$. The first identity yields

$$
 X(\ker D)=\ker E,\qquad X(\operatorname{im} E)=\operatorname{im} D.
$$

Indeed $E=-X^{-1}D(X+D)^{-1}$ and $X+D$ equals $X$ on $\ker D$. These two subspace conditions alone have combined linear codimension at least $2r(n-r)-r^2$ in the full matrix space. Each contributes $r(n-r)$. Their equation spaces are the tensor products of the source subspace and the annihilator of the designated target subspace. The overlap of two such tensor products is the tensor product of the two respective intersections, by choosing adapted bases. Each intersection has dimension at most $r$. For $r\le n/4$ it follows that

$$
 |T|\le q^{n^2-5nr/4}.
 \tag{2}
$$

**Step 2. Large differences.** Suppose $r>n/4$. Fix a subspace $U$ of dimension $a=\lfloor n/16\rfloor$. For each $X$ consider the map $EX|_U$ modulo $U$. Its target can be taken as $(\operatorname{im} E+U)/U$ of dimension $h\ge r-a$. If its rank is at least $a/2$, fixing $X|_U$ determines $X$ on at least $a/2$ further independent directions by (1), since $XEX|_U=-D|_U-DEX|_U$. The number of possibilities is at most $q^{n^2-na/2}$.

Otherwise the indicated map has rank less than $a/2$. As $X$ varies over the full matrix space it ranges surjectively and linearly over all $h$ by $a$ matrices. There are at most $q^{(h+a)a/2}$ matrices of rank less than $a/2$, by factoring through a space of dimension $\lfloor a/2\rfloor$. The bound including all fibers is $q^{n^2-a(h-a)/2}$. For $n\ge32$ we have $a\ge n/32$ and $h-a\ge n/8$. Adding the two estimates gives

$$
 |T|\le 2q^{n^2-n^2/512}.
 \tag{3}
$$

**Step 3. Covering the output.** Put $k_0=\lfloor n^2/4096\rfloor$. If the root contains fewer than $q^{k_0}$ values the claim is immediate. For each output choose a derivation. In its expansion take a deepest occurrence whose gate has at least $q^{k_0}$ values. At a sum both selected children have fewer than $q^{k_0}$ values. At a union the one selected child has fewer than $q^{k_0}$ values, even if the unselected child is very large.

For a fixed such gate $S$, let $S'$ be the subset of values obtainable there with these small selected children. At a sum its size is at most $q^{2k_0}$. At a union its size is at most $2q^{k_0}\le q^{2k_0}$. All outputs are covered by these $S'+T$ over the gates. The translations still work on **all** of $S$, by independence of the choices. Thus $nr\ge k_0$. In the small-rank case (2) and $|S'|\le |S|\le q^{nr}$ give $|S'+T|\le q^{n^2-k_0/4}$. In the large-rank case (3) and $|S'|\le q^{2k_0}$ give at most $2q^{n^2-k_0/4}$. Summing over gates proves the theorem.

Since $|\mathrm{GL}_n(k)|=q^{n^2}\prod_{i=1}^n(1-q^{-i})$ with the product bounded below by a positive constant for fixed $q$, this is an exponential separation from Section 2. It already holds for a concise tensor, the perfect pairing $A(x,y)=x^{\mathsf T}y$. Its self-comparisons have the form $(X,\lambda X^{-\mathsf T},\lambda)$ with arbitrary $X$ invertible and $\lambda\ne0$. Projection to the first matrix and its inverse suffices. Every projected value has the same number of lifts, so covering a constant fraction of these self-comparisons also costs exponentially many addition and union gates. In any method building an exact such circuit of size $\operatorname{poly}(N)q^{O(w)}$ for this family, the required $w$ grows at least quadratically in $n$. The argument leaves open methods which need only selected determinant witnesses or which use other operations.
