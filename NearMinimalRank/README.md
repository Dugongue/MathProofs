# Near-minimal tensor rank and the cost of rectangular matrix multiplication

**Research manuscript for independent review**

## 1. Results

Write $R(n,k,n)$ for the rank of the tensor multiplying an $n\times k$ matrix by a $k\times n$ matrix over a field. This counts products of a linear form in the first input with a linear form in the second input. Linear operations on inputs and outputs are free.

**Theorem 1.** Uniformly over the indicated positive integer inner dimensions,

$$
n^2\le R(n,k,n)\le n^2+O(n^{2-\delta})
$$

for some absolute $\delta>0$ in each of the following two ranges.

* Over every field, $k\le n^{1/10}$. The formulas use only integer linear combinations and ordered products and work over arbitrary associative rings.
* Over every infinite field, $k\le n^{1/5}$. In characteristic zero the formulas can be taken rational.

The constructions are deterministic and polynomial in the dimensions, with access to a fixed finite list of distinct interpolation nodes in the second case. The lower bound is the dimension of the span of the independent output forms. It also holds for geometric border rank by closedness of the flattening rank bound. Thus the leading coefficient for both ranks is one.

A count of $n^{2+o(1)}$ alone would allow an unbounded multiplicative overhead. Here the excess over the output count has a power saving. We give no comparable estimate for the cost of additions. For context on rectangular exponents see [Le Gall](https://arxiv.org/abs/1204.1111), and on leading constants for arithmetic algorithms see [Alman and Yu](https://doi.org/10.1137/1.9781611978322.61). Grouping outputs with relatively few distinct cross terms is related to [Alon, Moitra and Sudakov on induced matchings](https://doi.org/10.4171/JEMS/398). Our groups can have repeated row or column indices. We count all products needed to handle these repetitions.

**Motivation.** The problem that led to this construction asks for hardness of distinguishing ordinary complex rank equal to the largest flattening rank $r$ from complex border rank at least $(1+\epsilon)r$ on binary tensors. [Ganz](https://hexagonmath.org/2612.02001v1) gives threshold hardness. The constant-factor problem with the additional flattening condition remains open. We prove two limitations on approaches to that problem.

* Section 4 shows that a construction using separated binary labels to replicate local matrix constraints has rank asymptotically equal to the slice count, even if the intended rank-one witnesses do not exist.
* Section 5 gives an algorithm extracting a vertex cover from any proposed tensor of minimum rank with a supplied restriction or one-parameter degeneration to the graph tensor defined there. It works in all three choices of largest flattening and tolerates inverse-polynomial entry errors.

No priority claim is made.

## 2. Computing many dot products modulo cross terms

For $L$ labels $s$ consider formal variables $x_{sj}$ and $y_{js}$ for $1\le j\le k$. We want the $L$ forms

$$
D_s=\sum_{j=1}^k x_{sj}y_{js}
$$

in the quotient by the span of all cross terms $x_{sj}y_{lt}$ for $s\ne t$. For now we can discard those terms. Section 3 pays for them.

**Lemma 2.** Fix $0<\xi<1/2$ over any field, or $0<\xi<1$ over an infinite field. For $k\le L^\xi$, the forms in the quotient can be obtained with $L+O_\xi(L^{1-\delta_0})$ bilinear products for some $\delta_0>0$ depending only on $\xi$. All labels use the same list of products. In the first range the formulas are integral and division-free.

### Reducing to equal size batches

We give two constructions with a fixed alphabet size $Q\ge2$. In each case choose $\xi'>\xi$ still below the corresponding threshold, and fix a rational $\lambda$ with $\xi/\xi'<\lambda<1$. Take $d=\lfloor\lambda\log_Q L\rfloor$. From $Q^d$ available indices we will have $T\ge Q^d(1-O(\exp(-c d)))$ usable labels, for a fixed $c>0$. A batch of up to $T$ labels with $k\le Q^{d\xi'}$ costs $Q^d$ products. The inequality on $k$ holds for all sufficiently large $L$. Use $\lceil L/T\rceil$ batches, leaving unused indices empty. The total is at most

$$
L(1+O(\exp(-c d)))+Q^d=L+O(L^{1-\delta_0})
$$

for some $\delta_0>0$. All fixed parameters can be chosen rational where appropriate, and the floor can be found by integer comparisons. Bounded exceptional sizes are handled by separate products.

### A binary construction over any field

Take $Q=2$. Identify an index with a subset $S$ of $[d]$. Fix a small rational $\eta>0$ and retain all sets with $\big||S|-d/2\big|\le\eta d$. The omitted fraction is exponentially small by the binomial tail bound. For each retained $S$ choose $k$ subsets $P_j(S)\subseteq S$ of size $\lfloor |S|/2\rfloor$ with mutual symmetric differences of size at least $6\eta d$.

To see that there are enough choices, start with at least $2^{|S|}/(d+1)$ subsets and greedily delete a Hamming ball of radius less than $6\eta d$ after every choice. Each ball has size at most $2^{d h_2(6\eta)}$ for $6\eta<1/2$, by the usual binomial bound, where $h_2$ is binary entropy. Choose $\eta$ so that $1/2-\eta-h_2(6\eta)>\xi'$. The resulting number exceeds $2^{d\xi'}$ for large $d$.

In a batch assign distinct retained sets $S_s$ to the labels. Use formal commuting idempotent variables $Z_i$, writing $Z^P$ for the product on $P$. Evaluate the product

$$
\left(\sum_{s,j}Z^{P_j(S_s)}x_{sj}\right)
\left(\sum_{s,l}Z^{S_s\setminus P_l(S_s)}y_{ls}\right)
$$

at all $2^d$ Boolean points. By inclusion-exclusion these values give all coefficients after multilinear reduction. Modulo cross terms, the terms with $j=l$ have support $S_s$. A term with $j\ne l$ has support of size

$$
|S_s|-|P_l(S_s)\setminus P_j(S_s)|\le d/2-2\eta d,
$$

since the chosen sets have equal size. Such a support is never a retained set. Extracting the coefficients at the $S_s$ gives the required dot products. All operations keep the two inputs in their original order.

### An interpolation construction over infinite fields

Choose large odd integers $b,p$ and a small rational $\eta>0$ with

$$
(1-3/b-\eta)\log p-\log 2>\xi'\log(bp).
$$

This is possible by choosing $b,\eta$ first and then $p$. Set $Q=bp$, $c_0=(Q-1)/2$ and $\mu=(Q^2-1)/12$. Use indices $a\in\{0,\ldots,Q-1\}^d$ and write $N(a)=\sum_i(a_i-c_0)^2$. Call a coordinate usable if $p\le a_i\le Q-1-p$. Retain the indices with

$$
|N(a)-d\mu|\le\eta d/4,\qquad
\#\{\text{usable coordinates}\}\ge(1-3/b)d .
$$

The mean squared centered digit is $\mu$ and the expected fraction of unusable coordinates is $2/b$. The omitted fraction is exponentially small by Hoeffding's inequality for independent bounded variables with $Q$ fixed.

For each retained $a$ choose vectors $v_j$ with entries from $\{0,\ldots,p-1\}$ on usable coordinates and zero elsewhere. Require equal integer dot products with $a-c_0\mathbf1$ and mutual Hamming distances at least $\eta d$. There are at least $p^{(1-3/b)d}$ initial choices and $O_{Q,p}(d)$ possible dot products. On a largest level greedily delete balls of radius less than $\eta d$. Each deletion removes at most $2^d p^{\eta d}$ words by counting sets of changed positions. The strict parameter inequality leaves at least $Q^{d\xi'}$ choices for large $d$.

For $j\ne l$ all digits of $a+v_j-v_l$ remain in range, and

$$
N(a+v_j-v_l)=N(a)+\sum_i(v_{ji}-v_{li})^2
\ge d\mu+3\eta d/4.
$$

The new index therefore lies outside the retained set. Assign distinct retained indices $a(s)$ and use the corresponding vectors $v_j(s)$. For ordinary commuting indeterminates $Z=(Z_1,\ldots,Z_d)$ evaluate

$$
\left(\sum_{s,j}Z^{v_j(s)}x_{sj}\right)
\left(\sum_{s,l}Z^{a(s)-v_l(s)}y_{ls}\right)
$$

on the product of $d$ copies of a set of $Q$ distinct field elements. The exponents are nonnegative. After discarding cross terms, all individual degrees are below $Q$, so coordinatewise interpolation recovers every coefficient in the quotient. The coefficient at $a(s)$ is exactly $D_s$, as the off-diagonal inner indices give only omitted exponents. The degree bound is needed only after discarding cross terms.

In both constructions the indices and candidate words are enumerable in time polynomial in $L$ for fixed parameters. Over the rationals one can use nodes $0,\ldots,Q-1$. The products of the univariate Lagrange coefficients have polynomial bit length since $Q$ is fixed and $d=O(\log L)$. This proves Lemma 2. $\square$

## 3. Proof of Theorem 1

### Choosing subsets

For even $m\ge0$ and positive $b$, choose $b$ subsets $A_i$ of $[m]$ of size $m/2$, allowing repetitions, so that

$$
\sum_{i\ne j} 2^{-|A_i\setminus A_j|}
\le b(b-1)(m+1)\rho^m,\qquad
\rho=\frac{1+1/\sqrt2}{2}.
$$

Indeed fix such an $A$. For a uniformly random subset $B$ of $[m]$ without the size restriction, the expectation of $2^{-|A\triangle B|/2}$ is $\rho^m$ by independence. The event $|B|=m/2$ has probability at least $1/(m+1)$ by the central binomial coefficient bound. On this event $|A\triangle B|/2=|A\setminus B|=|B\setminus A|$. Choose each next set to minimize the sum of its contributions against all earlier sets. This does at least as well as conditional averaging and gives the ordered-pair bound. Enumerating at most $2^m$ sets per step and comparing dyadic costs exactly takes time polynomial in $2^m,b$.

### Organizing the output entries

In this section the symbols $d$ and $q$ are parameters of the outer construction. First take $n=2^d$. Choose even $q$ between zero and $2d$. Write $L=2^q$, $a=2d-q$, and $Z=2^a=n^2/L$. Use $L$ labels $s\in\{0,1\}^q$ and $Z$ strings $z\in\{0,1\}^a$. Take subsets $P_s$ of $[a]$ of size $a/2$ by the preceding lemma. Complements are taken in the relevant ground set. For a bit string $w$, write $w|_P$ for its restriction in increasing order. Let $s_L,s_R$ be the two halves of $s$, and define indices by concatenation,

$$
r_s(z)=(s_L,z|_{P_s}),\qquad
c_s(z)=(s_R,z|_{P_s^c}).
$$

These are $d$-bit indices. The map $(s,z)\mapsto(r_s(z),c_s(z))$ is bijective since the index prefixes recover $s$ and the suffixes then recover $z$. For $s\ne t$ the number of distinct pairs $(r_s(z),c_t(z))$ as $z$ varies is

$$
2^{|P_s\cup P_t^c|}= Z\,2^{-|P_t\setminus P_s|}.
$$

We pay for these pairs once and reuse their products across all occurrences.

### Paying for all cross terms

Apply Lemma 2 with one common choice of formulas for every $z$, writing $J$ for its number of products. Substitute $x_{sj}=X_{r_s(z),j}$ and $y_{js}=Y_{j,c_s(z)}$, for the two input matrices $X,Y$. Thus $D_s$ gives the desired entry at $(r_s(z),c_s(z))$. For one product in the lemma write its linear factors as sums over labels of $a_s(x_s)$ and $b_t(y_t)$, respectively, where the subscript denotes the input vector at the given label. Use the whole product and subtract

$$
\sum_{s\ne t}a_s(X_{r_s(z),*})\,b_t(Y_{*,c_t(z)}).
$$

The result is exactly the representative keeping only same-label monomials. Hence the linear output recipes of Lemma 2 give the true entries. This reasoning first separates the formal monomials and only then substitutes the matrix variables. It remains valid when two of the resulting rows or columns coincide.

For each ordered $s\ne t$ and each of the $J$ products, compute the indicated correction once for each distinct pair $(r_s(z),c_t(z))$. The coefficients depend on the label and product but are independent of $z$. This sharing is essential. We obtain the finite estimate

$$
R(n,k,n)\le J Z\left(1+L(L-1)(a+1)\rho^a\right).
$$

### Exponents and rounding

Put $q=2\lfloor 51d/500\rfloor$, so $q=0.204d+O(1)$. Write $c=-\log_2\rho$. Then $c>0.228$ by the rational comparisons $\rho<853554/10^6$ and $853554^{250}2^{57}<10^{1500}$. The exponent saving in $L^2\rho^a$ is positive since

$$
1.796\cdot0.228-0.408=0.001488>0.
$$

This absorbs the factor $a+1$. For powers of two we may allow $k\le n^{0.101}$ over all fields or $k\le n^{0.202}$ over infinite fields. Indeed choose the exponent $\xi$ of Lemma 2 strictly between $0.101/0.204$ and $1/2$ or between $0.202/0.204$ and $1$, respectively. For large $n$ this gives $k\le L^\xi$, so $J/L=1+O(L^{-\delta_0})$. Since $ZL=n^2$, we obtain the claimed power saving.

For general $n$ put $N=2^{\lfloor 0.995\log_2 n\rfloor}$. Pad the output axes to multiples of $N$ and tile by $N$-squares, retaining the same $k$. For large $n$ the exponent slack gives $n^{0.1}\le N^{0.101}$ and $n^{0.2}\le N^{0.202}$. Padding costs a relative $O(n^{-0.005})$, and the power saving at size $N$ is still a power saving in $n$. The masks can be chosen by exhaustive search over at most $n^2$ candidates per step in the greedy procedure. This completes Theorem 1. $\square$

### What the estimate uses

The two ingredients are independent. The inner construction groups many dot products into almost one product per output after different-label terms are removed. The outer construction permits that removal at low total cost because many groups need the same correction. The asymptotic constants can be very large. The proof gives no crossover size for practical matrix multiplication.

## 4. A near-minimal rank bound for arbitrary local constraints

A natural way to combine several matrix constraints into one tensor is to give each block many auxiliary labels and arrange their indexing so different blocks have few cross terms. A second use of label separation gives an upper bound even if no nonzero vector satisfies all the local rank-one conditions.

### Construction

Let $U$ be an $r$-dimensional complex linear subspace of

$$
\bigoplus_{i=1}^n \mathbb C^{a_i\times b_i}.
$$

Suppose $U$ has a basis whose individual blocks have rank at most $R$. This holds unconditionally with $R=\max_i\min(a_i,b_i)$. Let $A_i\subseteq[d]$ all have size $w$, let $B_i=[d]\setminus A_i$, and put $H=2^d$. The rows of block $i$ now have an additional index in $\{0,1\}^{A_i}$, and its columns an additional index in $\{0,1\}^{B_i}$. For $h\in U$ and $x\in\{0,1\}^d$, write $D(h,x)$ for the block diagonal matrix with $h_i$ in row group $x|_{A_i}$ and column group $x|_{B_i}$ of block $i$ and zeros elsewhere. These give a space of dimension $rH$.

For $i\ne j$ allow as fillers the matrix units of block $(i,j)$ whose row and column labels agree on $A_i\cap B_j$. Their number is

$$
F=H\sum_{i\ne j}a_i b_j 2^{-|A_j\setminus A_i|}.
$$

Indeed a pair of consistent labels uses the bits of $A_i\cup B_j$. Write $\mathcal S$ for the direct sum of the diagonal space and the filler space. This also describes the version with character vectors $( (-1)^{\langle a,x\rangle})_a$ in place of label basis vectors, after invertible Walsh changes of basis. The tensor of any basis of $\mathcal S$ as slices has flattening rank $rH+F$ in the slice direction. Its ordinary rank equals the least number of rank-one matrices whose span contains $\mathcal S$, by expanding the slices in such a span in one direction and taking the first two factors of each tensor term in the other.

If $R=1$ then this tensor has rank exactly $rH+F$. For each $h$ in the chosen basis and each $x$, concatenate its tagged row factors and concatenate its tagged column factors. The outer product gives $D(h,x)$ modulo fillers, so the flattening bound is attained. The following estimate explains why even much larger $R$ may not give a substantial gap.

### Theorem 3

For $r\ge1$ and every integer $1\le q<d$ put $L=2^q$, $W=w(1-w/d)$ and $M=(\sum_i a_i)(\sum_i b_i)$. The tensor of $\mathcal S$ has ordinary rank at most

$$
rH+F+
rH R(R-1)(3/4)^q+
H M L \exp((q-W)/2).
$$

We give a direct finite bound here, using the same separation of cross terms as in Lemma 2 with a Walsh transform in place of interpolation. The proof uses two independent choices. The first splits the labels into groups of $L$, with control of products involving different labels in one group. The second uses characters on the group of $L$ labels to combine $R$ rank-one matrices.

### Products at distinct labels

Write $x_s(z)=(s,\pi_s z)$ for $s\in\{0,1\}^q$, $z\in\{0,1\}^{d-q}$, with $\pi_s$ independent uniform coordinate permutations of the last $d-q$ bits. For each fixed $z$ take the group of labels $x_s(z)$ as $s$ varies. These groups partition the label set for any choices of the permutations.

Reserve as additional generators all matrix units required for products at distinct labels in the same group, including those inside the diagonal blocks. For fixed $i,j,s,t$ with $s\ne t$, the pair of labels

$$
(x_s(z)|_{A_i},x_t(z)|_{B_j})
$$

as $z$ varies has $2^{d-q-Z}$ possibilities, where $Z$ is the number of coordinates of $z$ absent from both restrictions. Write $h=d-q$, $\alpha=|A_i\setminus[q]|$, $\beta=|A_j\setminus[q]|$. Then $Z$ has the law of the number of elements of a uniform $\beta$-subset of $[h]$ outside a fixed $\alpha$-subset. Consequently

$$
\mathbb E\,2^{-Z}\le
\left(1-\frac{h-\alpha}{2h}\right)^\beta
\le \exp\left(-\frac{\beta(h-\alpha)}{2h}\right)
\le\exp((q-W)/2).
$$

The first inequality compares the mean product of $\beta$ distinct entries sampled from $\alpha$ ones and $h-\alpha$ halves with the power of their arithmetic mean. Averaging any two entries with their sum held fixed can only increase the elementary symmetric sum, proving the inequality by successive averaging. For the last bound, $\beta\ge w-q$ and $h-\alpha\ge d-w-q$. Clipping these two lower bounds at zero decreases the product $w(d-w)$ by at most $q(d-w)+qw=qd$, and $h\le d$.

Summing over $i,j,s,t$ and over the untagged matrix coordinates gives expected cost at most $H M L\exp((q-W)/2)$, since $2^{d-q}L(L-1)\le HL$. Fix permutations achieving this bound. These additional generators are shared over the entire basis of $U$ and all groups of labels.

### Products at a common label

All further equalities of matrices are taken modulo the span of the fillers and the additional generators just reserved. For a fixed basis element $h\in U$ write

$$
h_i=\sum_{j=1}^R u_{ij}v_{ij}^{\,t}
$$

with zero terms allowed. Work with one group $x_s(z)$, keeping $z$ fixed. Use $[u]_{i,s}$ for the vector inserted in the row space of block $i$ with label $x_s(z)|_{A_i}$, and similarly $[v]_{i,s}$ in the column space with label $x_s(z)|_{B_i}$.

For masks $P_j\subseteq[q]$ write $P_j s$ for the string equal to $s$ on $P_j$ and zero elsewhere, and put $\overline P_j=[q]\setminus P_j$. Let $\chi_a(p)=(-1)^{\langle a,p\rangle}$ with the pairing over $\mathbb F_2$. For each $p\in\{0,1\}^q$ take the outer product of the two vectors

$$
\sum_{s,i,j}\chi_{P_j s}(p)[u_{ij}]_{i,s},
\qquad
\sum_{s,i,j}\chi_{\overline P_j s}(p)[v_{ij}]_{i,s}.
$$

In the expansion, terms from different $s$ are already covered by the additional generators. Terms from different blocks at the same $s$ are covered by the fillers. Thus the terms with matching summand indices give

$$
\sum_s\chi_s(p)D(h,x_s(z)).
$$

For an ordered pair $j\ne l$, the unwanted terms have coefficients $\chi_{P_j s+\overline P_l s}(p)$ at label $s$, with binary addition. As $s$ varies, the index $P_j s+\overline P_l s$ takes exactly $2^{q-|P_j\triangle P_l|}$ values, since it vanishes on the symmetric difference and equals $s$ elsewhere. For each such value, take the outer product of the sum of the $[u_{ij}]_{i,s}$ with the sum of the $[v_{il}]_{i,s}$ over all blocks and the labels $s$ giving that value. Modulo the reserved spaces this single generator gives exactly the required coefficient matrix. These generators allow subtraction of the unwanted terms for every $p$. The Walsh matrix is invertible, so we recover every $D(h,x_s(z))$.

With independent uniform masks the expected number of extra generators for each ordered pair is $L(3/4)^q$, by independence at the $q$ bit positions. Choose masks with total at most $L R(R-1)(3/4)^q$. The $L$ original products plus these corrections suffice for one basis element and one group. Multiplying by $rH/L$ proves the stated bound.

### Consequence for separated labels

Suppose $n$ tends to infinity, $a_i,b_i$ are uniformly bounded, $r\ge1$, and $|A_j\setminus A_i|\ge3\log_2 n$ for all distinct $i,j$. Put $t_\ell=|\{i\mid \ell\in A_i\}|$. Summing the differences over ordered pairs gives

$$
3n(n-1)\log_2 n\le\sum_{\ell=1}^d t_\ell(n-t_\ell)\le n^2w(1-w/d),
$$

where the last inequality uses $\sum_\ell t_\ell=nw$ and Cauchy–Schwarz. Thus $W\ge3(1-1/n)\log_2 n$. Take $q=\lfloor(\log_2 n)/16\rfloor$. Then $R(R-1)(3/4)^q=o(1)$ and

$$
M L\exp((q-W)/2)
\le n^{\,2+1/16-(3-1/16)/(2\ln 2)+o(1)}=o(1).
$$

Consequently the ratio of ordinary rank to the slice flattening rank tends to one uniformly in $U$. The same is true of border rank by sandwiching. This rules out a constant gap for this construction, regardless of the feasibility of the original local constraints. More generally, the same calculation works if $M/r=O(n^2)$ and $R\le n^{1/100}$, since $2/100+\log_2(3/4)/16<0$.

For a concrete example take $U$ to be the line generated by a tuple of two by two identities, and use separated labels. Every nonzero element has rank two in every block. Yet the rank ratio tends to one. Separating families exist for $d=O(\log n)$ by taking independent random bits in each coordinate for each set, then appending their complements to give constant weight. The difference size is the original Hamming distance, which exceeds $3\log_2 n$ simultaneously with positive probability by the binomial tail bound for a sufficiently large constant in the length. The conclusion concerns the specified way of adding labels and fillers. It does not bound arbitrary tensors encoding the same starting constraints.

## 5. Recovering vertex covers from tensors of minimum rank

### Why this is a candidate reduction

The companion argument *Constant-factor hardness of complex tensor border rank* uses a graph tensor with both ordinary and border rank $m+\tau(G)$, where $m$ counts edges and $\tau$ denotes the vertex-cover number. The rank threshold supplied in the reduction can exceed the largest flattening rank. One might try to enlarge the tensor to make the two numbers agree, retaining the graph tensor as a restriction or degeneration for the lower bound. We prove a limitation on this strategy. The algorithm below does not need the rank formula.

### Statement

Let $G$ be a simple graph on $n$ vertices with $m\ge 1$ edges. Write $a_i,b_i$ for the endpoints in either order. The graph tensor has first-mode contractions

$$
T_G(y)=
\begin{pmatrix}
\operatorname{diag}(g_i(y))\\
(h_i(y))_i
\end{pmatrix},
\qquad g_i(y)=y_{a_i}+y_{b_i},\quad h_i(y)=y_{b_i}.
$$

We call the three modes the variable, row and column modes, in that order. A mode flattening rank is the dimension of the space of slices obtained by contracting that mode.

**Theorem 4.** Given a rational tensor $U$, put $r=m+k$ equal to its largest flattening rank, where $k\ge 0$. Suppose three supplied linear maps over $\mathbb Q(z)$, applied to the respective modes of $U$, produce a tensor $T(z)$ regular at $z=0$ with $T(0)=T_G$. There is a deterministic algorithm with the following guarantee. If the ordinary complex rank of $U$ is $r$, it recovers a vertex cover of $G$ of size at most $k$. On arbitrary inputs it returns a verified cover or reports failure. The algorithm is polynomial in the explicit input size, using dense coefficient lists for univariate rational functions and including the bit lengths of their rational coefficients. In particular this covers ordinary restrictions by constant maps.

No decomposition of $U$ is supplied. The maps may have poles. The hypothesis concerns **ordinary rank** at the flattening bound. There is no corresponding assumption on the flattenings of the limiting tensor.

### The available space of matrices

The case $k\ge n$ is immediate. Choose any mode of $U$ with flattening rank $r$. Apply the other two maps and let $W$ be the slice space in the chosen mode before applying its map. This is an explicitly computable space over $\mathbb Q(z)$ containing all corresponding slices of $T(z)$. Write $d=\dim W\le r$. Under the rank hypothesis, $W$ has a basis of rank-one matrices over $\mathbb C(z)$. Indeed, in a decomposition of $U$ into $r$ terms the factors in the chosen mode must be independent. The slices after applying the other maps therefore span exactly the projected rank-one matrices. Discard zero and dependent matrices to obtain a basis. Only existence of this basis is used. In particular the proof does not divide by a projected factor that vanished identically.

Write $B(y)$ for the first $m$ rows of $T(z)(y)$ and $b(y)$ for the bottom row. The argument uses constant positive rational vectors $u$ from a finite list. Normalize by the row operations

$$
M(y)=B(u)^{-1}B(y),\qquad w(y)=b(y)-b(u)M(y).
$$

The inverse exists and is regular at zero since in the exact case the specialization of $B(u)$ is diagonal with strictly positive entries. Thus $M(u)=1_m$ and $w(u)=0$, where $1_m$ denotes the identity matrix. In the variable and column cases apply the same row operations to all matrices in $W$. In the row case these operations just recombine slices in $W$.

We will construct a linear subspace $L\subseteq\mathbb Q(z)^n$ of codimension at most $k$ satisfying, for $y,t\in L$,

$$
w_{\ast}(y)M(t)=w_{\ast}(t)M(y),\qquad w_{\ast}(y)=w(y)+v M(y)
$$

for a constant rational row $v$. In two cases $v=0$. Any polynomial-size list of trials can be used as long as one succeeds under the rank hypothesis. A trial with an inconsistent linear system or an incorrect dimension is skipped. Identities can always be checked on a basis of $L$.

### Variable mode

Take $u=(1,\ldots,1)$. The normalized $W$ consists of $(m+1)\times m$ matrices. For $Z\in W$ write $M_Z$ for its top block and $w_{\ast,Z}$ for its bottom row plus $v M_Z$. Solve for a linear map $Y$ from rows of length $m$ to $W$ with

$$
w_{\ast,Y(x)}=x,\qquad xM_{Y(t)}=tM_{Y(x)}
$$

for all rows $x,t$. Testing on standard basis rows gives linear equations in $Y$. A solution is injective. Take $L$ to be the inverse image of $\operatorname{im}Y$ under the map sending $y$ to its normalized contraction. Its codimension is at most $d-m\le k$, and the desired identity follows by substitution.

To see solvability in some trial, write each rank-one basis matrix as a column with top part $p_j$ and bottom scalar $c_j$, times a row $q_j$. Express the normalized contraction at $u$ in that basis with coefficients $\alpha_j$. Then $\sum_j\alpha_j p_j q_j=1_m$. Choose $v$ so that all $\gamma_j=c_j+v p_j$ are nonzero. This is possible by trying $v=(s,s^2,\ldots,s^m)$ for $s=i/(rm+2)$, $1\le i\le rm+1$. Each excluded condition is a nonzero polynomial of degree at most $m$ over $\mathbb C(z)$ because the column is nonzero. Define $Y(x)$ by the basis coefficients $\alpha_j(xp_j)/\gamma_j$. Its modified row is $x$, and $xM_{Y(t)}$ is symmetric in $x,t$ by the formula. Consistency over $\mathbb C(z)$ implies consistency over $\mathbb Q(z)$ by equality of matrix ranks under field extension.

### Row mode

Here $W$ consists of rows of length $m$ depending linearly on $y$. Try $u=(1+s,1+s^2,\ldots,1+s^n)$ for $s=i/(rn+2)$, $1\le i\le rn+1$. Evaluation of $W$ at $u$ is onto since the normalized top rows evaluate to the standard rows. Compute a basis $F_1,\ldots,F_{d-m}$ for the kernel of evaluation. Solve for scalar linear forms $X_j$ in $y$ satisfying

$$
w(t)M(y)-w(y)M(t)
 =\sum_j\big(X_j(y)F_j(t)-X_j(t)F_j(y)\big).
$$

Again this is a linear system, tested on pairs of basis vectors. The simultaneous kernel of the $X_j$ is the required $L$ with $v=0$.

Indeed a rank-one basis of $W$ has the form $\ell_j(y)q_j$, with each $\ell_j$ a nonzero linear form. The space is unchanged by row normalization, so this basis can be fixed before choosing $u$. The trial list ensures a choice where every $\ell_j(u)$ is nonzero by the polynomial root bound. Indeed the coefficient of $s^i$ in $\ell_j(u)$ is coordinate $i$ of $\ell_j$, so no excluded polynomial vanishes identically. Normalize by these values to write

$$
M(y)=P D(y) Q,\qquad w(y)=pD(y)Q,\qquad
D(u)=1_d,\quad PQ=1_m,\quad pQ=0,
$$

where $D(y)$ is diagonal with entries $\ell_j(y)/\ell_j(u)$, and the rows of $Q$ are $q_j$. In particular $F_j(t)=p_jD(t)Q$ with the $p_j$ a basis of the left kernel of $Q$, by uniqueness of expansion in the rank-one basis. Put $K=1_d-QP$. Each $pD(y)K$ annihilates $Q$ and can be expanded as $\sum_j X_j(y)p_j$. Commutativity of the diagonal matrices now gives the displayed system, since

$$
w(y)M(t)=pD(y)D(t)Q-pD(y)K D(t)Q .
$$

As in the variable case, a solution descends by linear algebra.

### Column mode

Try the row-mode list of $u$. Before normalization fix a rank-one basis $\ell_j(y)c_j$ of $W$ over $\mathbb C(z)$. As in the row mode one trial makes every $\ell_j(u)$ nonzero. The normalizing row operations are invertible and act only on the $c_j$. Each element $Z$ of normalized $W$ is a column depending linearly on $y$. Write $Z_{\rm top}(y)$ and $Z_{\rm bot}(y)$ for its top part and bottom entry. Impose on $y$ the linear equations

$$
Z_{\rm bot}(y)=w(y)Z_{\rm top}(u)\qquad (Z\in W).
$$

They suffice on a basis. As a function of $Z$ the difference vanishes identically on the $m$ normalized tensor columns, independent since their tops at $u$ form the identity. Hence the solution space $L$ has codimension at most $d-m\le k$. In the successful trial normalize each basis column as $Z(y)=\ell(y)c$ with $\ell(u)=1$. For $y,t\in L$,

$$
w(y) Z_{\rm top}(t)=\ell(t)\ell(y)c_{\rm bot}
=w(t)Z_{\rm top}(y).
$$

Indeed multiply the defining equation for $y$ by $\ell(t)$ and that for $t$ by $\ell(y)$. By linearity this symmetry holds on every column in $W$, in particular the normalized tensor columns. This proves the identity with $v=0$.

### Specialization and extraction

From a basis matrix for $L$ with $h$ columns choose $h$ rows with minimum order of vanishing at zero of their nonzero determinant, allowing negative orders for poles. Normalize those rows to the identity by a basis change. Every entry is regular at zero by the single-row replacement formula for determinants. The basis thus specializes to an $h$-dimensional subspace $L_0$ on which the skew identity holds at $z=0$. The term involving $v$ cancels since the limiting matrices $M(y)$ are diagonal. In coordinate $i$ the remaining identity is

$$
0=\frac{h_i(y)g_i(t)-h_i(t)g_i(y)}{g_i(u)}
  =\frac{y_{b_i}t_{a_i}-y_{a_i}t_{b_i}}{g_i(u)}
\qquad(y,t\in L_0).
$$

Adjacent vertex coordinates are therefore linearly dependent on $L_0$. The selected rows form an independent set of vertices since their restrictions are the coordinate basis. The complement is a vertex cover of size $n-h\le k$.

The minimum-order minor is computable without enumerating minors. At each column choose a remaining row whose entry has least order among nonzero entries in that column after eliminating the earlier columns. Each remaining entry in the column is then a regular multiple of the pivot, so the row subtractions and their inverses are regular at zero. By the minors formula for products these operations preserve the minimum order of maximal minors. The resulting echelon matrix has exactly one nonzero maximal minor. Its determinant up to sign equals the original minor on the selected rows, by triangular elimination.

All operations use a constant number of stages of polynomial-size linear algebra over $\mathbb Q(z)$. Clearing denominators and using minors to solve linear systems and choose bases gives polynomial bounds on degrees and coefficient bit sizes at each stage. Indeed determinants have degree at most matrix size times the maximum cleared entry degree, and coefficient sizes are bounded by the determinant expansion. Polynomial-time evaluation and interpolation suffice. Echelon entries during pivot selection are ratios of minors by the Schur complement formula, so that stage has the same bounds. The numbers of trials are polynomial. Verify each extracted cover directly. Under the rank hypothesis some trial succeeds, proving the theorem. $\square$

### Robust extraction

The theorem remains true if $T(0)$ differs from $T_G$ in each entry by at most $1/(1000nm^2)$. The graph is still supplied. Retain the trial lists above and verify the returned covers. We give the details since both conditioning and the running time of pivot selection matter.

Write primes for contractions and normalized blocks of the perturbed limit and use unprimed symbols for the graph. Use maximum absolute row sum for square matrices and maximum absolute entry for rows. Set $\eta=1/(1000m)$. For any $y$ with $\|y\|_\infty\le2$, the errors in $B(y)$ and $b(y)$ are respectively at most $2\eta$ and $2\eta$. All probes $u$ fall in this range and have coordinates at least one. Thus $B'(u)$ has inverse norm at most $1/(2-2\eta)$, by the geometric series for the inverse. This also ensures all normalizations in the rational function field remain regular at zero.

For $\|y\|_\infty\le1$ the two input errors are at most $\eta$. The graph matrix $M(y)$ is diagonal of norm at most one. Subtracting the defining equations after multiplication by $B'(u)$ gives

$$
\|M'(y)-M(y)\|\le\frac{3\eta}{2-2\eta}\le2\eta .
$$

Use $w_{\ast}(y)=b(y)+(v-b(u))M(y)$, with $\|v\|_\infty\le1$ in every trial. Since $\|b(u)\|_\infty\le2$, the unperturbed modified row has norm at most four. Each entry of a product of a row and an arbitrary matrix costs at most $m$ times the product of the indicated norms. For a diagonal matrix the factor $m$ is unnecessary. Therefore

$$
\|w'_{\ast}(y)-w_{\ast}(y)\|_\infty\le\eta+2\eta+4m(2\eta)\le11m\eta.
$$

The perturbed row norm is at most five. In the product $w'_{\ast}(y)M'(t)$ charge the row error against the diagonal $M(t)$ and the matrix error against the perturbed row. The resulting skew expression changes by at most $2(11m\eta+10m\eta)=42m\eta$ on unit inputs.

Specialize $L$ as before. Starting with a rational basis matrix for $L_0$, improve the selected row minor by swapping a row whenever the absolute determinant increases by a factor greater than two. At termination, after normalizing those rows to the identity, every entry has absolute value at most two by the row replacement formula. This takes polynomial time. Indeed all minors of the original rational matrix have polynomial bit length, so only polynomially many doublings are possible. Each step tests a polynomial number of swaps on the original matrix.

If the selected vertices contained an edge, take the two basis columns corresponding to its endpoints and divide each by two. The graph skew expression on that edge would have magnitude $1/(4g_i(u))\ge1/16$. The perturbed expression vanishes by specialization but the change is at most $42/1000<1/16$. This contradiction proves robustness. $\square$

### Consequence for proposed reductions

In particular suppose a polynomial-time construction on a hard promise gap for vertex cover produces $U$ and such maps, with polynomial-size dense descriptions, $r=m+k$ and ordinary rank $r$ in the case $\tau(G)\le k$. Then the construction itself yields a polynomial-time decision procedure for that gap. Run the extraction and accept exactly when a cover of size at most $k$ is returned. A negative instance has no such cover, regardless of the rank of $U$. For a concrete NP-hard source one can use bounded-degree vertex-cover gaps as in [Chlebík and Chlebíková, Theorem 17 and Corollary 18](https://doi.org/10.1016/j.tcs.2005.11.029). Thus this route to proving the stronger hardness promise would imply $\mathrm P=\mathrm{NP}$. The conclusion concerns constructions supplying the indicated restrictions or degenerations, including the perturbed ones above. It requires ordinary rank equal to the flattening bound on the positive side. It leaves the general hardness question open.

[Finite checks and source](Checks.md)
