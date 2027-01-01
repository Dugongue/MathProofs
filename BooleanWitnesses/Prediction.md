# Predicting disjunctions on Walsh blocks

A predictor that sees a whole block of queries can attain absolute correlation $1/\sqrt{k}$ with every possible answer column of a Walsh matrix of order $k=4^a$. It can do so without reading a single formula. We prove that a predictor whose answer depends only on the individual query cannot attain that threshold on all columns of a particular polynomial-size family of blocks for $k\ge64$. This finite statement holds even for arbitrary functions on sign vectors.

For SAT, we ask for correlation only with the **true** column whenever exactly one formula in a tuple is satisfiable. Under this promise, attaining the threshold on the family by a deterministic polynomial-time predictor is equivalent to $\mathrm P=\mathrm{NP}$. We also give a sharp tradeoff for lists of predictions on cyclic shifts when the predictor sees the entire tuple. These results do not decide whether either predictor exists.

## The finite theorem

A Walsh matrix has rows and columns indexed by binary strings of a fixed length and entries $(-1)^{u\cdot v}$. A block may permute columns and multiply columns independently by signs. For a block $M$ of order $k$, write $M_r$ for row $r$ and define

$$
C_j(f,M)=\frac1k\sum_r f(M_r)M_{rj},
\qquad f\colon\{-1,1\}^k\longrightarrow\{-1,1\}.
$$

**Theorem 1.** For every $k=4^a\ge64$ there is a family $\mathcal M_k$ of at most $(k/2)^{25}$ blocks, uniformly enumerable in time polynomial in $k$, such that every $f$ has some $M\in\mathcal M_k$ and $j$ with

$$
|C_j(f,M)|<1/\sqrt{k}.
$$

In fact the upper bound is $(\sqrt{k}-2)/k$ by parity. The same $f$ must be used on repeated occurrences of a row. Orthogonality gives $\sum_j C_j(f,M)^2=1$, so the only way to evade the conclusion is equality in magnitude for every column of every block. This is the flat Walsh spectrum of a bent function in the row index, in the terminology of [Rothaus](https://doi.org/10.1016/0097-3165(76)90024-8).

### A quadratic map

Put $m=k/2=2^s$, and view $V=\mathbb F_m$ as an $s$-dimensional vector space over $\mathbb F_2$. Unless otherwise indicated, vector spaces and exterior powers below are over $\mathbb F_2$. Define

$$
Q(x)=(x^{1+2^r})_{r=1}^7,\qquad
W=V\oplus V^7,\qquad L(x)=(x,Q(x)).
$$

The polar form of $Q$ induces a linear map $\beta\colon\bigwedge^2 V\to V^7$ by

$$
\beta(x\wedge y)=Q(x+y)+Q(x)+Q(y).
$$

**Lemma 2.** No nonzero sum of at most four simple wedges lies in the kernel of $\beta$. In particular, $\beta$ distinguishes any two different sums of at most two simple wedges each.

**Proof.** Choose a basis $e_1,\ldots,e_l$ of the span of the factors in a proposed kernel element, so $l\le8$. Write the element as $\sum_{i<j}a_{ij}e_i\wedge e_j$, extend $a_{ij}$ symmetrically, and put $a_{ii}=0$. Its vanishing image gives

$$
\sum_j\left(\sum_i e_i a_{ij}\right)e_j^{2^r}=0
\quad (1\le r\le7).
$$

The same equation holds for $r=0$ by symmetry in characteristic two. For $l>0$ the square matrix with rows $r=0,\ldots,l-1$ and entries $e_j^{2^r}$ is invertible over $\mathbb F_m$. A nonzero dependence of its rows would give a nonzero additive polynomial of degree at most $2^{l-1}$ vanishing on the entire span of size $2^l$. Thus every $\sum_i e_i a_{ij}$ vanishes, and independence over $\mathbb F_2$ gives the claim. $\square$

### Permuting the labels

Let $\pi_0\colon W\to V$ be projection onto the first component. Take all maps

$$
\pi(w)=\pi_0(w)+c\,\ell(w),
\qquad c\in V,\quad\ell\in W^*,
$$

for which $\pi L$ permutes $V$. In particular we retain $\pi_0$. Let

$$
D=\{L(x)+L(y):x\ne y\}
 =\{(d,Q(d)+\beta(d\wedge b)):d\ne0,\ b\in V\}.
$$

**Lemma 3.** The union of the kernels of the retained maps is $W\setminus D$.

**Proof.** A map is retained exactly when its kernel misses $D$. For the reverse inclusion, let $w\notin D$. If $\pi_0(w)=0$, use $\pi_0$. Otherwise set $c=\pi_0(w)$. The slice $D_c$ of $D$ over $c$ is an affine subspace, and its linear span meets the fiber over $c$ exactly in $D_c$, since a sum above $c$ uses an odd number of terms. Choose $\ell$ vanishing on that span with $\ell(w)=1$. Then $\pi$ kills $w$, and the only points of $D$ it could kill lie over $c$, where $\ell$ vanishes. $\square$

### The blocks and their Fourier consequences

Index columns by $(x,t)\in V\times\mathbb F_2$ and rows by $(u,b)\in V^*\times\mathbb F_2$. For each retained $\pi$ and independent choices $P,R\in W^*$ take the block

$$
\begin{aligned}
M_{(u,0),(x,t)}&=(-1)^{P(L(x))+u(\pi L(x))},\\
M_{(u,1),(x,t)}&=(-1)^{R(L(x))+t+u(\pi L(x))}.
\end{aligned}
$$

Indeed, use Walsh column labels $(\pi L(x),t+(P+R)(L(x)))$ and column signs $(-1)^{P(L(x))}$. There are at most $m^9$ map choices and $m^{16}$ choices of $P,R$. All operations have polynomial cost in $m$. For instance, a binary field presentation can be obtained by trying monic polynomials of degree $s$ and testing divisibility by monic factors of degrees up to $s/2$.

Suppose all the correlations have magnitude $1/\sqrt{k}$. Define sign functions on $W^*$ by

$$
g(P)=f\big(((-1)^{P(L(x))})_{x,t}\big),\qquad
h(P)=f\big(((-1)^{P(L(x))+t})_{x,t}\big).
$$

For each retained map let

$$
G_z(P)=\sum_{u\in V^*}(-1)^{u(z)}g(P+u\circ\pi)
$$

and define $H_z$ using $h$. For $z=\pi L(x)$ the two unnormalized column sums are

$$
(-1)^{P(L(x))}G_z(P)\ \pm\ (-1)^{R(L(x))}H_z(R).
$$

Both have magnitude $\sqrt{k}$. Squaring and subtracting gives $G_z(P)H_z(R)=0$ for every independent pair $P,R$. Consequently one of the two functions is identically zero and the other always has magnitude $\sqrt{k}$. For each fixed $P$, orthogonality gives $\sum_z G_z(P)^2=m^2$. Hence exactly $m/2$ labels have nonzero $G_z$, with the other half assigned to $H_z$.

Expand $g(P)=\sum_{a\in W}\widehat g(a)(-1)^{P(a)}$ and similarly for $h$. Then

$$
G_z(P)=m\sum_{\pi(a)=z}\widehat g(a)(-1)^{P(a)}.
$$

Thus the Fourier supports $A,B\subseteq W$ of $g,h$ satisfy

$$
\pi A\cap\pi B=\varnothing,\qquad |\pi A|=|\pi B|=m/2
$$

for every retained map. Lemma 3 now gives $A+B\subseteq D$.

### How many common neighbors are possible?

**Lemma 4.** For $w\ne0$ outside $D$, the projection $\pi_0(D\cap(D+w))$ has size at most eight.

**Proof.** Write $w=(d,Q(d)+r)$. If $y$ is in the projection, the two points over $y,y+d$ differing by $w$ give

$$
r=\beta\big(y\wedge a+(y+d)\wedge b+y\wedge d\big)
 =\beta\big(y\wedge(a+b+d)+d\wedge b\big)
$$

for some $a,b$. By Lemma 2, the element $T$ inside the last $\beta$ is independent of $y$. Its image in $\bigwedge^2(V/\langle d\rangle)$ is nonzero. Otherwise $T=d\wedge e$ for some $e$, forcing $w\in D$ if $d\ne0$, and $w=0$ if $d=0$.

This image is a fixed nonzero simple wedge with one factor the image of $y$. Its factors lie in a fixed two-dimensional plane, since the vectors wedging to zero with a nonzero simple wedge are exactly the span of its factors. Lifting that plane through a quotient by at most one dimension gives at most eight possibilities. $\square$

For distinct $a,a'\in A$, the set $a+B$ lies in $D\cap(D+a+a')$ and projects onto $m/2>8$ labels. Thus $a+a'\in D$. The same argument applies to $B$. It follows that every pair of distinct elements of $C=A\cup B$ sums into $D$. Their projections are therefore distinct and together exhaust $V$.

### The contradiction

We claim that four distinct elements of $C$ cannot sum to zero. Suppose they do, and translate $C$ by one of them. Pairwise sums are unchanged, the four still sum to zero, and the point over zero is now zero. For $x\ne0$ write the point over $x$ as

$$
C_x=(x,Q(x)+\beta(x\wedge a_x)).
$$

For distinct nonzero $x,y$, membership of $C_x+C_y$ in $D$ and Lemma 2 give

$$
x\wedge a_x+y\wedge a_y+x\wedge y=(x+y)\wedge b
$$

for some $b$. Here the left side is a sum of two simple wedges after combining the terms with $x$. Reducing modulo $x$ and modulo $y$ in turn gives $a_y+b,a_x+b\in\langle x,y\rangle$. In particular in the quotient by $y$ we have

$$
\bar x\wedge\bar a_x=\bar x\wedge\bar a_y.
$$

The three other points in the proposed zero sum project to $u,v,u+v$ for linearly independent $u,v$. Their second components and Lemma 2 yield

$$
u\wedge a_u+v\wedge a_v+(u+v)\wedge a_{u+v}+u\wedge v=0.
$$

Choose $y$ outside $\langle u,v\rangle$. Modulo $y$ the first three terms sum to zero by the quotient identity, while $\bar u\wedge\bar v\ne0$. This proves the claim.

In the original support $A$, choose distinct $a,a'$, possible since $|A|\ge m/2$. The only ordered representations of $a+a'$ as a sum from $A$ are the two orders of this pair. Thus the Fourier coefficient of $g^2$ there is $2\widehat g(a)\widehat g(a')\ne0$, although $g^2=1$. This proves Theorem 1. $\square$

## From a single query to SAT

Fix a polynomially bounded $k=k(n)$ computable in polynomial time from $1^n$, with each $k$ a power of four at least $64$. Take ordered tuples of $k$ Boolean formulas of length at most $n$. A row $\rho$ asks whether the disjunction of the formulas in positions $\{j\mid \rho_j=1\}$ is satisfiable. The empty disjunction is false. Write the answers as signs, with yes represented by $+1$. If exactly one position $j$ is satisfiable, the block's true answer vector is column $j$. That formula may have arbitrarily many satisfying assignments.

**Theorem 5.** The following condition is equivalent to $\mathrm P=\mathrm{NP}$. There is a total deterministic polynomial-time sign predictor given $1^n$ and only the selected formulas in their original relative order, with no block or row identifier, such that for every tuple with exactly one satisfiable position and every $M\in\mathcal M_k$ its vector of predictions has absolute normalized correlation at least $1/\sqrt{k}$ with the true answers.

**Proof.** If $\mathrm P=\mathrm{NP}$ the predictor can answer exactly. Conversely, on any tuple the predictor defines a single function $f$ of the row. Enumerate the blocks, evaluating the predictor on each row. By Theorem 1 some column $j$ has absolute correlation below the threshold in a block. Discard position $j$. This cannot erase the only satisfiable position, and whenever several positions are satisfiable any single deletion preserves satisfiability of the disjunction.

For completeness, apply this deletion rule to a breadth-first search over partial assignments of an input formula. Fix $n$ large enough for all restrictions, for example the original length with a syntax allowing variable occurrences to be replaced by single-bit constants. At each level extend each retained assignment both ways on the next variable. While at least $k$ nodes remain, apply the rule to any $k$ restricted formulas and remove the indicated node. The disjunction retains its satisfiability status. Each level has fewer than $2k$ nodes before pruning, and the final assignments are evaluated directly. All costs are polynomial. SAT is NP-complete, giving the result. $\square$

This is the search-tree pruning principle used in work on selective sets, for example by [Thierauf, Toda and Watanabe](https://image.informatik.htw-aalen.de/~thierauf/Papers/reductions-to-P-selective-sets.pdf). The finite theorem supplies the deletion at the inclusive threshold.

## Lists and cyclic shifts with full access

Now give the predictor the entire ordered tuple. Use a single standard Walsh block of order $k=2^d$ with fixed labels and a fixed cyclic order on the positions. The predictor outputs a list of $q$ sign vectors of length $k$. Score each of the $k$ shifts of a tuple separately, always applying the same predictor to the shifted tuple. Count shifts with multiplicity. A shift is a hit if at least one prediction has absolute normalized correlation at least $1/\sqrt{t}$ with the true answers.

**Theorem 6.** Let $t=4^a$ with $a\ge0$, $q\ge1$, and $qt<k$. Take $k,q,t$ polynomially bounded and computable in polynomial time from $1^n$. A total deterministic polynomial-time predictor attaining more than $qt$ hits on every tuple with exactly one satisfiable position exists if and only if $\mathrm P=\mathrm{NP}$. Exactly $qt$ hits can always be attained without inspecting any formulas.

**Proof.** For any predicted vector the squared normalized correlations with all columns sum to one, so at most $t$ columns reach the threshold. For each shift mark the at most $qt$ positions whose columns reach it in at least one vector. Undo the shift on the marked positions. Across all shifts there are at most $kqt$ marks, so some original position has at most $qt$ marks. Under the stated guarantee it cannot be the sole satisfiable position. The deletion argument of Theorem 5 applies. Conversely exact answers give $k$ hits.

To attain equality, write row labels as $(x,u,v)$ with $x$ of length $d-2a$ and $u,v$ of length $a$. Choose $q$ distinct strings $b$ of length $d-2a$ and always output the vectors

$$
w_b(x,u,v)=(-1)^{b\cdot x+u\cdot v}.
$$

Normalized correlation with column $(c,s,r)$ is

$$
\mathbf 1_{b=c}\,2^{-a}(-1)^{s\cdot r},
$$

by summing over $x$ and then $u$. The list covers exactly $qt$ columns. Each possible sole satisfiable position visits every column once under cyclic shifts. $\square$

For $qt=k$ the same construction covers every column at equality. In particular $q=1$ and $t=k=4^a$ give the block-wide prediction mentioned at the start. Even if the block is permuted and signed, that vector works in the displayed row order because absolute correlations ignore the column signs. Theorem 1 shows why a common rule acting on individual rows cannot replicate this guarantee across the family.
