# Full tensor subrank under arbitrary tensor products

An affine equation can be encoded by a rank-one matrix in a linear space. Over the integers a nonzero homogenizing coordinate may leave a denominator. We use paired auxiliary coordinates to force a whole basis of rank-one matrices to reserve exactly one column for the equation. In that column the homogenizing coordinates are units. The construction recovers one-entry integral hardness and gives a product formula for the scheme of all witnesses. The equation remains detectable after tensoring with any other tensor having two equal sides.

## Theorem 1. The witness scheme

Let $R$ be any commutative ring with identity and $X$ any affine $R$-scheme of finite presentation. There is a three-tensor $T$ of format $n\times n\times m$ over $R$ such that

$$
 W(T)\ \simeq\ X\times_R \mathbb G_m^{2n}\times_R \underline{S_n}.
$$

Here $W(T)$ is the affine scheme of **all** triples of linear maps $(A,B,C)$ of sizes $n\times n,n\times n,n\times m$ satisfying

$$
 (A\otimes B\otimes C)T=\Delta_n,\qquad
 \Delta_r=\sum_{i=1}^r e_i\otimes e_i\otimes e_i.
$$

The constant scheme $\underline{S_n}$ is a disjoint union of $n!$ copies of the base. Its points over a disconnected ring can use different permutations on different clopen pieces. The construction commutes with base change and has polynomial size for equations given by arithmetic circuits. No invertibility constraints are added to the tensor problem.

Over any nonzero $R$-algebra $D$, define subrank by the largest $r$ admitting a restriction to $\Delta_r$ over $D$. For these tensors it is $n$ if $X(D)$ is nonempty and $n-1$ otherwise. There is always a degeneration to $\Delta_n$ over the base ring in the explicit Laurent polynomial sense below.

### From equations to a split matrix space

Name the intermediate values of a circuit in evaluation order. The defining equations now have degree at most two, and projection to the original variables is an isomorphism with inverse given by evaluation. Write the new system as $f_1,\ldots,f_s$ in $d$ variables.

Use a set $I$ of $k=2(d+s)$ indices partitioned into pairs. There is one pair per variable and one extra pair per equation. Write $i^*$ for the mate of $i$. Use the same coordinate set on both sides of a matrix,

$$
 \{0\}\sqcup I\sqcup\bar I,\qquad n=1+2k.
$$

The **core** is the submatrix on $\{0\}\sqcup I$. Define a linear space $L$ by the following rules.

* Outside the core only $(i,\bar i)$ and $(\bar i,i)$ are allowed, independently for each $i\in I$.
* The core $M$ is symmetric. Within each pair $\{i,i^*\}$ require $M_{0i}=M_{0i^*}$ and $M_{ii}=M_{ii^*}=M_{i^*i^*}$. For an equation pair also require $M_{0i}=0$.
* For each variable choose its first index $a_j$. Form the linear expression $F_\ell(M)$ by replacing $1,x_j,x_jx_h$ in $f_\ell$ by $M_{00}, M_{0a_j}, M_{a_ja_h}$ respectively. This includes squares. In the equation pair for $\ell$ set the common value of its two-by-two block equal to $F_\ell(M)$.

These rules merely copy entries, set them to zero or compute the equation blocks from other entries. The free entries give coordinates identifying $L$ with a split free summand of the matrix module. Take the slices of $T$ to be the images of their coordinate basis, of size $m$. This avoids kernel computations and is valid even when coefficients are zero divisors.

Write $p(x)$ for the vector with entry $1$ at $0$, the value $x_j$ on both members of the $j$th variable pair, and zero elsewhere. Then $p(x)p(x)^t\in L$ exactly when $x\in X$, using the quadratic presentation.

### From restriction maps to two bases

Let $T_j$ denote the slices. If $(A,B,C)$ is a witness, put $N_t=\sum_j C_{tj}T_j$. Then $A N_t B^t=E_{tt}$. Summing over $t$ and taking determinants shows that $A$ and $B$ are invertible over every test ring. Thus

$$
 N_t=u_t v_t^t,\qquad U=[u_t]=A^{-1},\quad V=[v_t]=B^{-1}.
$$

Conversely any two invertible matrices $U,V$ with these paired outer products in $L$ determine a unique witness. The rows of $C$ are read off from the free entries. These operations are regular on the indicated schemes.

### Why the columns are forced

Work first over a nonzero local test ring. Each row of either basis matrix has some unit entry. For each $i$ choose a column $t$ with $u_{\bar i,t}$ a unit. The support of row $\bar i$ in $L$ forces $v_t$ to be a multiple of $e_i$, necessarily by a unit since it is a basis column. Thus $u_t$ is supported on the core and $\bar i$. Symmetry of the core forces its core part to be supported at $i$ alone. The equality $M_{ii}=M_{ii^*}$ then kills that last core entry. We have found precisely a pair

$$
 (u_t,v_t)=(\alpha_t e_{\bar i},\beta_t e_i)
$$

with $\alpha_t,\beta_t$ units. Exchanging the two sides gives one column of the opposite type $(\alpha_t e_i,\beta_t e_{\bar i})$ per $i$. All $2k$ positions are distinct because their left basis directions are distinct.

There is one column left. Both its zeroth entries are units by expansion of the two determinants. The forbidden positions $(0,\bar i),(\bar i,0)$ kill the auxiliary entries. Divide each vector by its own zeroth entry. Symmetry along row zero now identifies the two normalized vectors. The pair equations make them $p(x)$, and the equation blocks say precisely $x\in X$.

Conversely these $2k$ prescribed pairs and the pair $(\alpha p(x),\beta p(x))$ always give two bases, in any common order and with independent unit scalings. The data are unique. More explicitly, for each order take the open set in the witness scheme where the indicated two pivot entries in every column are units. The local argument at every point proves these opens cover and are pairwise disjoint. On each open the same divisions by units and support equalities give a regular inverse, including over nonreduced bases. This proves the scheme isomorphism.

### The last unit of subrank

Keeping just the $2k$ auxiliary slices and relabeling their two sets of basis directions gives $\Delta_{n-1}$. Reduction to any residue field bounds subrank by $n$ via the first flattening. For a degeneration, also retain the slice associated to $M_{00}$, with that free entry set to $1$ and all other free entries zero. This slice is $E_{00}$ plus terms on $I\times I$. On the first two factors weight coordinates $0,I,\bar I$ by $1,z,z^{-1}$ respectively. The auxiliary slices stay fixed and the extra terms acquire $z^2$. After the same relabeling, extended at zero, the output lies in $R[z]$ with constant term $\Delta_n$, using maps over $R[z,z^{-1}]$. This proves all assertions of Theorem 1.

## Theorem 2. Tensor products and powers

Take $T=T(X)$ as constructed above. Let $S$ be **any** tensor of format $b\times b\times c$ with $b,c\ge 1$, and use the modewise tensor product. For every nonzero test algebra $D$,

$$
 Q_D(T\otimes S)=nb
 \quad\Longleftrightarrow\quad
 X(D)\ne\varnothing\ \text{ and }\ Q_D(S)=b,
$$

where $Q$ denotes subrank. This conclusion does not require any independence of the slices of $S$.

In fact let $K_S$ be the affine kernel scheme of the slice map $D^c\to\operatorname{Mat}_b(D)$, defined by its linear equations. Let $\mathcal P$ be the constant scheme of ordered partitions of $nb$ positions into $n$ labeled classes of size $b$. Then

$$
 W(T\otimes S)\simeq
 \mathcal P\times X^b\times W(S)^n\times K_S^{(m-1)nb}.
 \tag{1}
$$

All products here are over the base. In particular if the slices of $S$ are split independent, the kernel factor is a point.

**Proof.** In the two-bases description of a witness each vector now has blocks $u_i,v_i$ of length $b$, with the column number suppressed. Its outer product has blocks $u_i v_j^t$. Each free block lies in the slice image of $S$, and all the rules defining $L$ hold as block equalities. In particular symmetry interchanges the two **outer** indices without transposing the blocks. These conditions follow by expanding in the basis slices of $T$. We retain the actual coefficients in the third map below.

Work locally. The $b$ rows indexed by $\bar i$ of the left basis matrix have full row rank modulo the maximal ideal, so there are $b$ columns forming a unit minor there. In each of these columns $u_{\bar i}$ has a unit entry. All $v_j$ vanish except $v_i$, which itself has a unit entry. Thus the left side has no other auxiliary block. The block symmetry and $M_{ii}=M_{ii^*}$ force the entire left core to vanish, exactly as in Theorem 1, since $w v_i^t=0$ implies $w=0$. Exchanging the sides gives $b$ columns of each opposite type. The chosen classes are pairwise disjoint. Each is supported on just one left block and one right block, and both arrays of $b$ vectors in it are bases by reduction to the residue field.

There remain $b$ columns. On each side their zeroth blocks form a basis, by projecting away the blocks spanned by the other classes. In each such column both $u_0$ and $v_0$ have a unit entry. The forbidden blocks kill all auxiliary components. For $i\in I$, symmetry gives

$$
 u_i v_0^t=u_0 v_i^t.
$$

Taking one unit coordinate on each side shows that $u_i=x_i u_0$ and $v_i=x_i v_0$ for a unique common scalar $x_i$. The other core relations are exactly those of Theorem 1 multiplied by $u_0v_0^t$, which contains a unit. Hence each remaining column supplies an independent $X$-point and its outer product is $p(x)p(x)^t\otimes u_0 v_0^t$.

Order the positions within each class increasingly. The two arrays of length-$b$ vectors in each class give the two bases for one $S$-witness. Conversely such bases give invertible full arrays by block triangularity. In one column write the outer product as $P\otimes H$, where $P$ is the designated auxiliary matrix unit or $p(x)p(x)^t$, and $H$ is the paired outer product for $S$. The free coordinates $\lambda_j$ of $P$ have a distinguished $\lambda_{j_0}=1$, at the auxiliary unit or at $00$. The third-map coefficients in that column of the frame are $m$ vectors $c_j$ of length $c$ with slice images $\lambda_j H$. Use $c_{j_0}$ as the corresponding coefficient row of the $S$-witness. Then

$$
 c_j-\lambda_j c_{j_0}\in K_S\qquad(j\ne j_0)
$$

are arbitrary and independent, giving the asserted kernel factor. This also proves the converse at the level of the actual maps.

For clarity about gluing, each ordered partition specifies the open set where both designated block minors in each class are invertible. The residue-field argument shows these opens are disjoint and cover. Within them, unit coordinates chosen to recover $x_i$ may vary locally, but uniqueness makes the resulting regular functions agree on overlaps. This proves (1), including for nonreduced tests. Projecting to $X$ and $W(S)$ proves necessity over every test algebra. For sufficiency choose a fixed partition, repeat the given points and set the kernel coordinates to zero. $\square$

**Consequence for powers.** For $a\ge1$, the slices of $T^{\otimes a}$ are split independent since tensoring their left inverses gives a left inverse. Induction from (1) gives

$$
 W(T^{\otimes a})\simeq
 X^{a n^{a-1}}\times \mathbb G_m^{2n^a}\times \underline{S_{n^a}}.
$$

Indeed the new exponent of $X$ is $n^{a-1}+n(a-1)n^{a-2}$ for $a\ge2$. An ordered partition together with a permutation inside every class gives exactly a permutation of the full set. Every finite power has full subrank exactly when $X$ has a point.

### Full asymptotic subrank even without a single full power

For every nonzero test ring $D$ one has

$$
\frac{3 n^a}{4(4\sqrt a+1)}\ \le\ Q_D(T^{\otimes a})\ \le\ n^a .
$$

Indeed, after selecting and relabeling the slices from the degeneration proof, before applying any Laurent scalings, the tensor is $\Delta_n$ plus terms of total weight two on the first two legs. Each diagonal position has first weight $w\in\{-1,0,1\}$ and second weight $-w$. The first weights are balanced, with $k$ positions of each nonzero sign. In a power keep on **all three** legs just those strings of indices whose sum of first weights is a fixed integer $s$. Every retained first and second index pair has total weight zero. Every term using an error in any factor has strictly positive total weight, so the retained tensor is exactly diagonal. Only coordinate projections and the original slice selection are needed.

For a uniformly chosen string, the sum has mean zero and variance at most $a$. At least three quarters of the strings have absolute sum at most $2\sqrt a$ by Chebyshev's inequality. Some layer therefore has the stated size. The upper bound follows over a residue field. Taking $a$th roots proves the asymptotic subrank is always $n$, even when no finite power has full subrank.

## Theorem 3. A single integer entry

There are fixed integers $n,m$ and an integral tensor with one variable entry $t$ such that the set of $t\in\mathbb N$ giving integral subrank $n$ is computably enumerable complete under many-one reductions. For **every** $t$ the subrank is $n$ over every nonzero local ring and every nonzero finite commutative ring, and the degeneration above exists over $\mathbb Z$. Even with these promises, distinguishing $n-1$ from $n$ over the integers is undecidable. The very same set of parameters gives full integral subrank in **some** positive tensor power, equivalently in **every** positive tensor power. No negative instance can achieve subrank $nb$ by tensoring with any $b\times b\times c$ tensor.

**Proof.** Choose a computably enumerable complete set $H$. By the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www.scholarpedia.org/article/Matiyasevich_theorem) and Lagrange's four-square theorem there is an integer polynomial $P$ with $t\in H$ exactly when $P(t,y)=0$ for some integer tuple $y$, for nonnegative $t$. Introduce an input variable $h$ and impose

$$
 h-t=0,\qquad P(h,y)(2w-1)(3w-1)=0.
$$

The two extra factors never vanish over the integers. In a local ring at least one of $2,3$ is a unit, so choosing its inverse for $w$ solves the second equation. The same conclusion holds over finite commutative rings by their decomposition into finite products of local rings. In fact the local solutions already exist on the two open sets where $2$ and $3$ respectively are invertible.

Apply Theorem 1 over $\mathbb Z[t]$, leaving $h-t=0$ untouched while converting the second equation to circuits. The parameter appears only as $-tM_{00}$ in the common block of the equation pair $\{b,b^*\}$ for the first equation. Thus the entire variable part of $T$ is

$$
 -t(e_b+e_{b^*})\otimes(e_b+e_{b^*})\otimes e_j,
$$

where $j$ labels the free entry $M_{00}$. A fixed unimodular change on each of the first two factors sends $e_b+e_{b^*}$ to $e_b$ while preserving its $b$th coordinate functional. The constant part at $(b,b,j)$ is zero since the other term of that equation is $M_{0a_h}$. Change the sign of slice $j$. These reversible changes leave exactly the entry $t$ variable and preserve restriction witnesses up to isomorphism. This proves the assertion. The same argument with two separate input equations gives two variable entries realizing the universal relation $t\in W_e$ for an enumeration of the computably enumerable sets. $\square$

## Counting, lifting and a small example

For any nonzero finite local test ring $D$ the raw number of full restrictions is exactly

$$
 n!\,|D^\times|^{2n}\,\#X(D).
$$

In particular counts of Boolean satisfying assignments can be recovered by one division from counts of full restrictions over $\mathbb F_2$. Use a Boolean circuit with AND given by multiplication and NOT by $1-x$, require output $1$, and name each gate. The count of restrictions lies in $\#\mathrm P$ since a triple of binary matrices has polynomial length and is directly checkable.

Across a surjection of test rings with nilpotent kernel, a given witness lifts exactly when its $X$-coordinate lifts. Indeed units lift and clopen decompositions persist uniquely because quotienting by nilpotents preserves the underlying spectrum. For $X$ given by $x^2=0$ over a field $K$, the format has $n=9$. Each normalized solution over $K$ has an entire affine line of lifts $x=a\epsilon$ over $K[\epsilon]/(\epsilon^2)$. Only $a=0$ lifts further to $K[\epsilon]/(\epsilon^3)$, since the coefficient of $\epsilon^2$ is $a^2$. The same obstruction holds for the actual restriction triples in every characteristic.

The direction of the tensor maps matters. Universality results for [tensor rank and its decompositions](https://arxiv.org/abs/1612.04338) concern maps **from** a diagonal tensor. Here the diagonal tensor is the **target**, and the two square maps become invertible as a consequence of the equations. The proof concerns exact restrictions and an explicit degeneration. It makes no claim about the complexity of asymptotic subrank.
