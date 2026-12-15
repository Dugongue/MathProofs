# Exact search for maximal sign determinants with a subquadratic exponent

For a positive integer $n$, write $D(n)$ for the largest absolute determinant of a sign matrix of order $n$. The question is [ProofAtlas 379, edition 36](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). See [Browne, Egan, Hegarty and Ó Catháin](https://arxiv.org/abs/2104.06756) for the classical extremal problem.

**Theorem 1.** A deterministic algorithm computes $D(n)$ and a maximizing matrix in polynomial space and

$$
\exp\left(O\left(\frac{n^2\log\log n}{\log n}\,3^{\log^*n}\right)\right)
=\exp(o(n^2))
$$

bit operations. Within the same bounds it can list **all labelled maximizers**, counting output time and using a write-only output stream. Here $\log^*n$ counts base-two logarithms until the result is at most two. Other logarithms are natural unless indicated.

This is an algorithmic result. The count covers many different Gram matrices and all heights of the search tree. It gives no general classification of the maximizing designs and leaves the Hadamard conjecture open. The runtime bound is asymptotic. Its proof uses a recent Hadamard order theorem, while the correctness of the exact calculation is elementary. All proofs here are for independent review.

## 1. A finite expression from two-row completions

Let $n\ge 2$ and let $P$ have $n-2$ sign rows of length $n$. For $1\le i<j\le n$ put

$$
w_{ij}=(-1)^{i+j+1}\det P_{\widehat i,\widehat j},
\qquad w_{ji}=-w_{ij},\qquad w_{ii}=0,
$$

where the hats delete columns and the empty determinant is one. Laplace expansion gives

$$
\det\begin{pmatrix}P\\x^\top\\ y^\top\end{pmatrix}
=x^\top W y,\qquad W=(w_{ij}).
$$

For full row rank this alternating form has radical equal to the span of the rows of $P$. Indeed any $x$ outside that span extends the rows to an independent set which can be completed to a basis. On the resulting two-dimensional quotient the form is a multiple of area.

Choose an order of the columns as follows. Represent $w_{ij}=\det(z_i,z_j)$ using vectors in the plane. For instance, given $w_{pq}\ne0$, take $z_i=(w_{iq},w_{pi}/w_{pq})$ by the two-dimensional determinant identity. Reverse individual vectors to put their directions in $[0,\pi)$, sort by angle, and put zero vectors last. Break ties by index. This needs only rational sign and determinant tests. Simultaneous sign changes and permutations of the coordinates in $x,y$ preserve the optimization. In the new coordinates all entries above the diagonal are nonnegative, equal to the corresponding $|w_{ij}|$.

For any interval $I$ in that order, including the empty interval, write

$$
C_P(I)=\sum_{i\in I,\ j\notin I}|w_{ij}|.
$$

**Lemma 2.** The largest completion determinant in absolute value is twice the largest interval cut weight.

**Proof.** Work in the new coordinates. To realize $2C_P(I)$ take the successive pairs $(x_i,y_i)$ equal to $(1,-1)$ before the interval, $(1,1)$ inside it and $(-1,1)$ after it. All terms across the cut have coefficient two and all others vanish.

Conversely maximize the signed determinant, which has the same optimum by negating a row. Holding $y$ fixed, choose the signs of $x$ according to the coefficients $\det(z_i,\sum_j y_jz_j)$. A linear functional on a half-circle changes sign at most once. Zeros may be assigned to preserve that property, including the zero vectors at the end. Next hold the new $x$ fixed and do the same for $y$. Both choices preserve optimality. Thus the signs $x_i y_i$ change at most twice. One of the two sign classes is an interval. Only terms crossing this cut contribute, each by at most $2|w_{ij}|$. This proves the claim. For rank-deficient $P$ all weights and determinants are zero and any order works. $\square$

In fact one may try just $n$ possibilities for $x$ up to negation, using a single sign change in the sorted order and taking $\|W^\top x\|_1$ in the corresponding coordinates. The interval formulation also yields an exact loss identity. Let $b$ be the zero-one cut vector on unordered pairs, $a=(|w_{ij}|)_{i<j}$ and $s=|I|(n-|I|)>0$. By Cauchy–Binet and projection onto $b$,

$$
\frac{4C_P(I)^2}{n^n}
=\frac{4s}{n^2}
\frac{\det(PP^\top)-\|a-(C_P(I)/s)b\|_2^2}{n^{n-2}}.
$$

Thus reaching the Hadamard bound requires all three equalities simultaneously. The prefix has orthogonal rows, the cut is balanced and the absolute minors are constant on the crossing pairs and zero elsewhere. Conversely these conditions suffice for a full-rank prefix.

## 2. Formula and stopping rule

Set $D(1)=1$. For $n\ge2$ use the successive integers $m=0,1,2,4,8,\ldots$. Define the polynomial

$$
F_{n,m}(X)=
\sum_{\substack{P\in\{\pm1\}^{(n-2)\times n}\\
2^m\det(PP^\top)\ge n^{n-2}}}
\ \sum_{I} X^{2C_P(I)}.
$$

Take $d_m=\deg F_{n,m}$ with value zero for an empty sum. Then

$$
D(n)=d_m \quad\text{at the first stage with}\quad 2^m d_m^2\ge n^n.
$$

Indeed for any $t$-row prefix $A$ of a full matrix $H$, successive orthogonal projections give

$$
(\det H)^2\le n^{n-t}\det(AA^\top).
$$

At a successful stage every maximizer therefore has a prefix in the sum, while every term is attained by Lemma 2. A successful stage exists since sign vectors span the space, so $D(n)\ge1$. A stage with $m\ge n\log_2 n$ always succeeds.

Compute the degree directly, retaining just the best term and its attaining rows. Starting from the empty prefix, append each sign row in turn, descending only when

$$
2^m\det(AA^\top)\ge n^t. \tag{1}
$$

The same projection argument shows that every prefix in the polynomial survives all earlier tests. Use depth-first traversal. The integer determinants and the comparison with $2^m$ have polynomial bit cost by fraction-free elimination and the determinant bound on minors. The interval step also takes polynomial time and space. To list all maximizers after finding $D(n)$, repeat the traversal with the successful $m$, extending to height $n$ and printing precisely the matrices attaining the recorded value.

This calculation still searches prefixes. The content of Theorem 1 is that even **before** any symmetry reduction the number of surviving prefixes is subexponential in the number of matrix entries. We next prove the counting estimate.

## 3. Counting when the Gram entries vary

For $t\le n$ and sign rows $a_i$ of length $n$ put

$$
E_i=\sum_{j\ne i}\langle a_i,a_j\rangle^2,
\qquad E=\sum_i E_i.
$$

**Lemma 3.** Uniformly in $t\le n$ and $B\ge1$, the number of labelled arrays with $E\le n^2B^2$ is at most

$$
\exp\left(O\left(n^2\frac{\log\log n}{\log n}\log(2+B)\right)\right)
$$

for sufficiently large $n$.

The distinction from a fixed Gram bound matters here. We adapt the determinant potential of [Benedek Blackthorn, §3, especially the proof of Theorem 3.1](https://hexagonmath.org/pdf/2612.00850v1). We use one scale and process rows in increasing order of $E_i$. This permits recording selected inner products at low total cost. For clarity we give the lattice argument, with a smaller threshold for a drop in dimension so that Minkowski's second theorem suffices for one part of the estimate.

### 3.1. Recording a small number of rows

Write $L(V)=V\cap\mathbb Z^n$ for rational subspaces $V$, using $\det$ of a lattice for Euclidean covolume in its span and covolume one in dimension zero. Set

$$
R=(\log n)^2,\qquad
p(V)=\log\det L(V)-(\dim V)\log R.
$$

Let $W$ be the orthogonal complement of the rows so far recorded in full, called anchors. Initially $W=\mathbb R^n$. Among rational $V\subset W$ let $\Phi(W)$ be the minimum of $p(V)$ and $U(W)$ the largest minimizer.

Here are details ensuring these choices work. Covolumes are at least one since the exterior product of an integral basis has integer coordinates and is nonzero. Only finitely many subspaces satisfy $p(V)\le0$ since these products have norm at most $R^n$ and determine the subspace. Furthermore

$$
p(V_1\cap V_2)+p(V_1+V_2)\le p(V_1)+p(V_2).
$$

Extend a basis of the intersection lattice to bases on each side, possible by primitivity. The combined basis spans the sum lattice, of covolume at least that of its saturation. Projecting away the intersection, the volume of the combined lists is at most the product of their separate volumes, giving the inequality. This proves closure of minimizers under sums. Applying the same inequality to the largest minimizers for $W'\subset W$ gives $U(W')\subset U(W)$ by minimality on their intersection and maximality on their sum.

Process the rows in nondecreasing order of $E_i$, recording the permutation and a bit at each step. For the current row $a$ let $W'=W\cap a^\perp$, $U=U(W)$, $U'=U(W')$. Write

$$
d=\Phi(W')-\Phi(W),\qquad k=\dim U-\dim U'.
$$

Both are nonnegative. Make $a$ an anchor and replace $W$ by $W'$ if

$$
d\ge(\log n)/10 \quad\text{or}\quad
k\ge(\log n)/(20\log\log n).
$$

Otherwise keep $W$ unchanged. Since $-n\log R\le\Phi(W)\le0$ and $\dim U$ can drop by at most $n$ in total, there are $O(n\log\log n/\log n)$ anchors.

For an anchor with $l$ rows still to come, store its $n$ signs and the $l$ inner products with those later rows. Its energy is at most $n^2B^2/(l+1)$ by the chosen order. The list of inner products therefore has $\ell_1$ norm at most $nB$ by Cauchy–Schwarz. There are at most

$$
2^n\binom{n+\lfloor nB\rfloor}{n}
$$

such lists by padding with zeros and counting absolute values. Each anchor and its list thus cost $O(n\log(2+B))$ in log count. The permutation and bits cost $O(n\log n)$ in total. Crucially no inner products between two nonanchors need be recorded.

### 3.2. Counting the other rows

We use the [reverse Minkowski theorem of Regev and Stephens-Davidowitz](https://annals.math.princeton.edu/2024/199-1/p01). Call a lattice stable for this proof if all its nonzero sublattices have covolume at least one. For such a lattice of rank at most $n$, the log count of its points of norm at most $r$ is $O(1+r^2\log^2 n)$. Indeed each contributes at least $\exp(-\pi[10(\log n+2)]^2r^2)$ to the Gaussian sum bounded by $3/2$. The same order of bound holds for a translated lattice by subtracting one point in the ball and doubling $r$.

For a nonanchor $a$ the anchor data already determine its projection onto $W^\perp$. Consider the two remaining orthogonal components.

**The component in $W\cap U^\perp$.** Let $Q$ be the projection of $L(W)$ there. The component belongs to a fixed translate of $Q$ since differences of admissible integral rows lie in $L(W)$. The lattice $Q/R$ is stable. Indeed for a subspace $Z$ spanned by vectors of $Q$, the logarithm of the covolume of $(Q/R)\cap Z$ equals $p(U+Z)-p(U)\ge0$. This follows by extending a basis of $L(U)$ to one of $L(U+Z)$ and projecting the added vectors away from $U$. A proper finite-index sublattice only increases covolume. After scaling, the component has norm at most $\sqrt n/R$, giving log count $O(n/\log^2 n)$.

**The component in $U$.** Let $\Lambda=R L(U)^*$, where the dual is taken in $U$. For a subspace $Y\subset U$ spanned by vectors of $\Lambda$,

$$
\log\det(\Lambda\cap Y)=p(U\cap Y^\perp)-p(U)\ge0.
$$

Indeed $L(U)^*\cap Y$ is the dual of the projection of $L(U)$ onto $Y$. Use the same basis extension with $L(U\cap Y^\perp)$ and invert the projected covolume. These subspaces are rational since the unscaled dual has a rational basis. Hence $\Lambda$ too is stable. The identity also holds for any rational $Y\subset U$ by the same argument.

Now $v=R\operatorname{proj}_U a$ lies in $\Lambda$ by integrality, with norm at most $R\sqrt n$. It is perpendicular to $U'$ since $U'\subset W'$. Thus $v$ lies in a sublattice of rank $k$ and covolume $\exp(d)<n^{1/10}$, obtained by taking $Y=U\cap(U')^\perp$ above. The point is to bound the possibilities even though this subspace is unknown.

For $k=0$ the component vanishes. For $k>0$, Minkowski's second theorem supplies $k$ independent lattice vectors with product of lengths at most

$$
\frac{2^k n^{1/10}}{\operatorname{vol}(\mathbb B^k)}
\le k^{k/2} n^{1/10}\le n^{1/8}
$$

for sufficiently large $n$. Here $\mathbb B^k$ is the Euclidean unit ball, containing the cube of side $2/\sqrt k$, and $k<(\log n)/(20\log\log n)$. Each length is at least one, hence each is at most $n^{1/8}$. The reverse Minkowski estimate for $\Lambda$ bounds the log count of possible lists by $O(k n^{1/4}\log^2 n)$ for each $k$. For each resulting span, unit separation and disjoint balls of radius $1/2$ give at most $(1+2R\sqrt n)^k$ possibilities for $v$. Summing over $k$ leaves a log count of $o(n/\log^2 n)$.

Combining the components, each nonanchor has log count $O(n/\log^2 n)$ given the recorded data. Together with §3.1 this proves Lemma 3. The lattice choices are used only for counting. The algorithm has no lattice minimization step.

## 4. From determinant deficit to running time

Let $\lambda_i$ be the eigenvalues of $AA^\top/n$ for a prefix passing (1). They are positive and sum to $t$, so

$$
\sum_i(\lambda_i-1-\log\lambda_i)\le m\log 2.
$$

For $x>0$, integration of $1-1/x$ gives $x-1-\log x\ge (x-1)^2/(2\max(1,x))$. Thus each $\lambda_i$ is $O(1+m)$, and summing the squared deviations gives

$$
E/n^2=\|AA^\top/n-I_t\|_F^2
=\sum_i(\lambda_i-1)^2=O((1+m)^2).
$$

Lemma 3 with $B$ a sufficiently large multiple of $1+m$ bounds every level of the tree. Each surviving prefix requires at most $2^n$ child tests and polynomial work per test. Including all stages up to the successful $m$, the time is therefore

$$
\exp\left(O\left(n^2\frac{\log\log n}{\log n}\log(2+m)\right)\right). \tag{2}
$$

In particular (2) applies directly to listing all sign matrices satisfying a specified deficit bound (1) at full height, for $m=O(n\log n)$.

To control the stopping stage we use [Alexander Kolpakov, *Hadamard orders in short intervals*, Theorem 1](https://hexagonmath.org/pdf/2612.00445v2). Writing $e=\lceil C3^{\log^* n}\rceil$ for a sufficiently large absolute $C$, every positive multiple of $2^e$ up to $n$ is a Hadamard order by applying that theorem to the odd part. Thus for large $n$ the largest Hadamard order $h\le n$ has gap $g=n-h<2^e$.

[Brent, Osborn and Smith](https://arxiv.org/abs/1501.06235) give strong lower bounds by random bordering. Here is a direct argument sufficient for (2). Assume $g>0$ and $g\le h/2$, as holds for large $n$ when the gap is positive. Let $H$ be Hadamard of order $h$. Take independent uniform sign columns $b_i$ of length $h$, let $u_i=H^{-1}b_i$ and let $v_i$ be their coordinate signs, with either convention at zero. Write $U_0,V_0$ for the two matrices of $g$ columns $u_i,v_i$. Border $H$ by the columns $b_i$, the rows $v_i^\top$ and an independent uniform $g$-square sign block. By the Schur complement, averaging over that last block gives determinant $\det H\cdot(-1)^g\det(V_0^\top U_0)$, since the determinant is separately affine in each entry.

Put $\mu=\mathbb E|\sum_{j=1}^h\epsilon_j|$ for independent fair signs. Then

$$
\mathbb E[u_i v_i^\top]=(\mu/h)I_h.
$$

Indeed for any column $c$ of $H$, symmetry of the signs $c_j b_{ij}$ gives $\mathbb E[b_i\operatorname{sign}(c^\top b_i)]=(\mu/h)c$, with $b_{ij}$ denoting coordinate $j$ of $b_i$. Multiply by $H^{-1}$. Cauchy–Binet now gives

$$
\mathbb E\det(V_0^\top U_0)=\binom{h}{g}g!(\mu/h)^g.
$$

For each selected set of $g$ coordinates the two determinant expansions have zero expectation for unequal permutations by independence across column pairs and the diagonal moment identity. Equal permutations contribute $(\mu/h)^g$ each.

The second and fourth moments of the sign sum are $h$ and $3h^2-2h$, so interpolation gives $\mu\ge\sqrt{h/3}$. Since $h-g+1\ge h/2$, some bordering satisfies

$$
D(n)\ge h^{h/2}\left(\frac{\sqrt h}{2\sqrt3}\right)^g
\ge n^{n/2}\exp(-O(g)).
$$

The last inequality uses $n\log(n/h)=O(g)$. The case $g=0$ attains $n^{n/2}$. Hence the first successful $m$ in the doubling sequence is $O(1+g)$, and $\log(2+m)=O(3^{\log^* n})$. Substitution in (2) proves Theorem 1 since $3^{\log^* n}=(\log n)^{o(1)}$. $\square$

## 5. Small exact checks

For a finite-domain implementation of Lemma 2, number the sorted positions from zero and choose endpoints $0\le l\le r\le n$. For each nonzero edge weight use a bit indicating whether exactly one endpoint of the edge belongs to $[l,r)$. Its allowed triples with $l,r$ impose that truth table. Charge $|w_{ij}|$ for a zero bit and zero for a one. Eliminating the bits first, then the endpoints, gives the minimum uncut weight. Subtract from the total edge weight and double. A minimizing assignment supplies the two rows by Lemma 2.

The finite checks compared this elimination with direct completion on 1,242 prefixes. For orders 2 through 5 they covered every prefix with first row fixed to all ones when present, checking all pairs of final rows. For orders 6 through 9 they used 50 sampled prefixes each and checked every penultimate row, optimizing the final signs directly. All values agreed.

Running the search through order 8 gives the following known values. For this table, column signs fix the first row to all ones when present. At each later prefix row we use its sign to make the first entry positive and sort its entries with positive signs first within each class of identical preceding columns. These operations preserve the earlier rows, the determinant tests and attainable absolute values. No such normalization is needed in the proof of the time bound.

| Order | First successful $m$ | $D(n)$ |
|---:|---:|---:|
| 2 | 0 | 2 |
| 3 | 1 | 4 |
| 4 | 0 | 16 |
| 5 | 1 | 48 |
| 6 | 1 | 160 |
| 7 | 2 | 576 |
| 8 | 0 | 4096 |

These computations check examples only. The uniform statements rely on the arguments above.
