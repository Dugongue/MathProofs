# Sparse completions, tensor algorithms, determinant predicates and moment bounds

[Project index](README.md)

We encode the entire Tutte polynomial of a simple graph in a single count of full-row-rank binary completions. All prescribed entries are ones, at most two per column. With one prescribed entry per column the complete rank distribution is polynomial-time computable. We also give an algorithm for simultaneous comparison of linked tensors of bounded multilinear ranks, classify fixed determinant predicates in the presence of monomial equations, and derive sharp and rigid forms of a sign-moment comparison. The counting and moment arguments are independent of the logarithm hypotheses in the companion notes.

## 1. Extracting the rank distribution from one integer

A mask specifies some entries of an $m\times n$ matrix over $\mathbb{F}_q$. Write $C_s$ for its number of completions of rank $s$. All entries and dimensions are explicit. Counting reductions below allow polynomial-time postprocessing of exact binary integers.

### Theorem 1

From a simple graph $G$ one can construct in polynomial time a binary mask and recover $T_G(x,y)$ in polynomial time from its single full-row-rank completion count. Each column has at most two observations, all equal to one.

We give the proof in three steps. The empty graph on zero vertices is immediate. Throughout the first two steps $q=2$.

### Lemma 2

For any binary mask, adding polynomially many completely blank columns permits recovery of all $C_s$ from one full-row-rank count.

**Proof.** Append $k=mn+m(m+1)+3$ columns and write $B=2^k$. Given span dimension $s$ of the old columns, the new columns must surject onto the quotient of dimension $m-s$. Hence the count is $P(B)$, where

$$
P(X)=\sum_{s=0}^m C_s X^s\prod_{i=0}^{m-s-1}(X-2^i).
$$

Indeed the quotient matrix has independent rows and each column has $2^s$ lifts. Every coefficient is bounded in absolute value by $2^{mn}\prod_{i<m}(1+2^i)<B/2$ (products start at zero). Recover coefficients from low to high by centered residues modulo $B$, subtracting and dividing at each step. The displayed basis has distinct lowest degrees with nonzero coefficients, so triangular elimination gives all $C_s$. All integers have polynomial bit length.

## 2. Encoding the subgraph counts

Write $F_d$ for the number of pairs $X\in\mathbb{F}_q^{m\times d},Y\in\mathbb{F}_q^{d\times n}$ for which $XY$ completes the mask. In any characteristic,

$$
F_d=\sum_{s=0}^{\min(d,m)} C_s\sum_{j=s}^{\min(m,d)}
 \left[\begin{matrix}m-s\\j-s\end{matrix}\right]_q\prod_{i=0}^{j-1}(q^d-q^i)\ q^{(d-j)n}.
\tag{1}
$$

For a given completed matrix choose the $j$-space $\operatorname{im} X$ containing its column span (the Gaussian binomial), a surjection onto it, and independent lifts of the $n$ columns. The diagonal coefficient for $s=d\le m$ is $|\mathrm{GL}_d(q)|$. Thus the rank histogram and $F_0,\ldots,F_m$ determine each other.

### The mask.

Let $G$ have $m$ vertices and $e$ edges. Give each vertex a private column with a single one at its row. For each edge place $t$ columns with ones in its two endpoint rows. All other entries are blank. Put $q=2$ and $d\ge2$. Each row of $X$ chooses one of $Q=2^d-1$ nonzero vectors. A private column has $2^{d-1}$ choices. For each edge column, equal rows give $2^{d-1}$ choices, distinct rows $2^{d-2}$ since they are independent. Consequently

$$
\frac{F_d}{2^{(d-1)m+(d-2)te}}
 =\sum_{\sigma:V\to[Q]} (2^t)^{\#\text{ monochromatic edges}}
 =\sum_{A\subseteq E} Q^{c(A)}(2^t-1)^{|A|}.
$$

Expand each edge weight as $1+(2^t-1){\bf1}_{\sigma(u)=\sigma(v)}$. Here $c(A)$ counts components including isolates.

### Decoding.

Choose $d=e+2$, $t=dm+e+2$, and $V_0=2^t-1$. The coefficient of $V_0^j$ is at most $2^e Q^m<V_0$. Its base-$Q$ digits are exactly $a_{ij}=\#\{A:c(A)=i,\ |A|=j\}$ since $2^e<Q$. Apply Lemma 2 to this mask, then (1), then these two radix expansions. With $c=c(E)$ one obtains

$$
T_G(x,y)=\sum_{i,j:a_{ij}>0}a_{ij}(x-1)^{i-c}(y-1)^{j-m+i}.
$$

All dimensions and bit lengths are polynomial in $m+e$, even when $d>m$. This proves Theorem 1. The proof concerns exact counts and does not give an efficient way to evaluate them.

## 3. One observation versus two

### Theorem 3

With at most one prescribed entry per column the exact rank histogram is computable in deterministic polynomial time over an explicit finite field. Over $\mathbb{F}_2$, already with two prescribed ones allowed per column, counting full-row-rank completions and counting exact rank-two completions are each $\#\mathrm P$-complete under polynomial-time Turing reductions, with one call from counting three-colorings.

**Proof.** Let $b$ count blank columns, $a_i$ the number observed in row $i$, and $J$ the rows having any nonzero observation. To compute $F_d$ for $d\ge1$, a zero row of $X$ is allowed only outside $J$ and leaves its columns free. A nonzero row admits $q^{d-1}$ choices for each of its columns in $Y$. Thus

$$
F_d=q^{db}\prod_{i=1}^m\left((q^d-1)q^{(d-1)a_i}
              +{\bf1}_{i\notin J}q^{da_i}\right).
$$

$F_0$ is one exactly when there is no prescribed nonzero. Invert (1) up to $m$. Integer sizes are polynomial in the dimensions and $\log q$.

Counting proper three-colorings is $\#\mathrm P$-complete [DG]. The rank-two reduction uses the private and edge columns of Section 2 without padding. Use $d=2$, $t=2m+1$, and a nonempty vertex set. Rank zero is impossible and there is exactly one rank-one completion, the all-ones matrix, since every row and column meets a prescribed one. Therefore $F_2$ follows from $C_2$ alone by (1). Reduce $F_2/2^m$ modulo $2^t$. Only proper colorings remain and $3^m<2^t$. Lemma 2 gives the full-rank reduction as well. Guessing all blank entries once proves membership.

### A different mask gives minimum rank.

Orient a simple graph so every vertex has an outgoing edge. Make one column per edge, observing one on its tail and zero on its head. A factorization in dimension $d$ requires nonzero vertex rows with adjacent rows independent, and this suffices by solving two linear equations per column. With $L_d=(q^d-1)/(q-1)$ projective colors we obtain

$$
\min\operatorname{rank}=\lceil\log_q(1+(q-1)\chi(G))\rceil,\qquad
 F_d=(q-1)^m q^{(d-2)e}\chi_G(L_d)\quad(d\ge2).
$$

Here $\chi$ is chromatic number and $\chi_G$ the chromatic polynomial. For a nonempty such graph (1) and interpolation at $L_2,\ldots,L_m,0,1$ give equivalence of the rank histogram and the chromatic polynomial for known $m,e,q$.

## 4. Sparse hardness and a geometric identity

### Theorem 4

Fix $q$ and $r\ge2$. Put $L=(q^r-1)/(q-1)$. For exact rank $r$ and for rank at most $r$, feasibility is NP-complete and counting is $\#\mathrm P$-complete under polynomial-time Turing reductions even with one zero and one one per column and at most $2L-1$ observations per row.

**Proof.** Start with proper $L$-coloring, removing isolates and recording their factor $L$ for counting. Split each vertex into one copy per incidence, keeping the original edges between copies. Between consecutive copies of the same vertex attach a fresh clique of size $L-1$ adjacent to both. This forces equality and gives $(L-1)!$ extensions for each agreeing link. Add a disjoint $K_L$, contributing $L!$. Degrees are at most $1+2(L-1)$, including clique vertices. Every component containing a clique gadget has a cycle since $L\ge3$. A component that is a single edge can instead be joined at one endpoint to a fresh triangle by identifying that endpoint with a triangle vertex, contributing $(L-1)(L-2)$ colorings per old coloring and preserving the degree bound. Orient one cycle per component cyclically and trees toward it, orienting leftover edges freely.

Apply the mask of Section 3. The $K_L$ forces rank at least $r$ since $L_{r-1}<L$. Thus both counts equal $F_r/|\mathrm{GL}_r(q)|$ by (1). All factors relating this to the original coloring count are explicit and nonzero. Apply fixed-color hardness [DG] for counts and ordinary graph coloring for decision. Certificates are the completed matrices.

### The anchored family over any field.

For an isolate-free graph use the $I_r$ anchor and two columns per edge displaying $I_2$ on the endpoints as in [S, Theorem 4]. Let $W$ be its rank-$r$ completion variety. In the Grothendieck ring of varieties over the ground field, with $\mathbb{L}=[\mathbb A^1]$,

$$
[W]=(\mathbb{L}-1)^m\mathbb{L}^{2(r-2)e}
                  \chi_G(1+\mathbb{L}+\cdots+\mathbb{L}^{r-1}).
$$

Indeed the Schur complement gives free row and column blocks subject to the edge equations. Project rows to projective points. Inclusion-exclusion over edge diagonals gives the displayed chromatic evaluation since each intersection is one projective factor per component. Nonzero row lifts form punctured tautological lines. The column choices form locally trivial affine bundles, solving on opens with specified invertible endpoint minors. Multiplication of classes follows by stratification. This yields the point counts over every finite extension and, over $\mathbb C$, the Hodge–Deligne polynomial by substituting $uv$ for $\mathbb{L}$.

## 5. Simultaneous tensors of bounded local ranks

Use the comparison model of [S]. Include its Laurent determinant constraints and any number of ordered dense scalar tensors of arbitrary positive orders, with shared or repeated vertices. The support of an occurrence is the subspace of the dual spanned by contracting every other slot against basis vectors. Its dimension is the corresponding multilinear rank.

### Theorem 5

Over a fixed finite field, for bounded individual multilinear ranks, comparison, exact counting, construction and determination of the joint determinant coset take deterministic polynomial time. No bound on the number of tensors sharing a vertex or on the sum of their support dimensions is required.

**Proof.** Discard matching zeros and reject zero mismatches. For each occurrence name its support separately in the dual, using evaluation to force inverse transpose and inclusion to force the restriction. For source-to-target maps $g$ the resulting action on tensors is by $g^{-T}$ on each slot, a left action. Equality with the target forces the support images, and the tensor lies in the product of these supports by basis extension. Reject unequal dimensions. All added maps are unique.

Temporarily omit tensor equalities, retaining their named supports. This base problem has polynomial decision, counting and construction by [S, Sections 1–2], since the field is fixed. Use a base comparison $u$ and the source automorphism group respecting the homogeneous versions of the Laurent constraints (right sides one). All base comparisons are its translate by $u$. Project that group to the product of the support groups and the desired determinant coordinates, obtaining $H$. The projection need not be faithful. Its fibers have equal cardinality.

### Recovering the image.

Order the support basis vectors and then the determinant coordinates. Pinning the image of a vector is a marked-vector constraint, and pinning a determinant is an individual prescription. At position $i$ fix the prefix pointwise, meaning determinant one for earlier determinant positions. Try every possible image at $i$ using base feasibility. For every success extend greedily through the remaining positions by the same tests. The resulting tuples generate $H$. Indeed an arbitrary tuple can be left-divided successively by a stored representative matching its first moved position and image, eventually reaching the identity. Each step needs at most $q^R$ choices for maximum support dimension $R\ge1$.

### Refining a coset.

Suppose current projected maps are $uH$, reusing notation. For an edge with source tensor $T$ and target $T'$ compute the orbit of $T$ under $H$ by breadth-first search with generators and inverses. Reject if $u^{-1}T'$ is absent. Otherwise choose $h_0$ taking $T$ there. The new coset is $uh_0 H_T$ for the stabilizer $H_T$. Divide the comparison count by the orbit size by equal fibers.

## 5 continued. Keeping the algorithm polynomial

For each reached tensor $P$ store a representative $h_P$ taking $T$ to $P$, with $h_T=1$. The elements $h_{sP}^{-1}s h_P$ for generator steps $s$ generate $H_T$, by telescoping along words returning to $T$. Compress these generators after every edge by the same prefix procedure without an oracle. Sift each tuple against a table of previously stored residuals. At its first moved position left-divide by the entry with matching image if present, and otherwise store this residual and stop. Each division increases the fixed prefix. Each stored residual belongs to the generated group and every processed tuple is a product of stored entries. There are at most $q^R$ entries per position.

An edge with slot dimensions $r_i$ has orbit size at most

$$
(q-1)\prod_{i:r_i\ge2}|\mathrm{GL}_{r_i}(q)|
           \ \le\ (q-1)q^{R^2\log_2 N}.
$$

The scalar slots act through a single product and the number of other slots is at most $\log_2 N$ by dense encoding. Thus the entire computation takes polynomial time for fixed $q,R$. More generally the work is polynomial in $N,q^R$ and the largest actual orbit visited, using polynomial base operations for polynomial $q$. Project the final translate and generators onto the determinant coordinates for the requested coset. Pin all images of its full representative in the base problem to obtain a witness. All lifts satisfy the tensors by construction. This completes Theorem 5.

### Optimizing the alternative bound in [S].

Even without bounded local ranks, the choice of $d-2$ slots per order-$d$ tensor in [S, Section 4] can be found with budget $K$ in $3^K\operatorname{poly}(N)$ time. Measure cost by the sum of squared dimensions of the joint selected source spans at each vertex. Start at zero spans. Call a slot covered when its support is contained in the current span at its vertex. If an edge has three uncovered slots branch on adding one of those supports. Cost increases by at least one, and any admissible selection must choose one of the three. When at most two remain uncovered per edge, select the required number from covered slots. Recompute the actual joint spans. A mismatch on the target rules out any comparison. Run [S] just once with this selection, avoiding duplicate counting.

Finding the minimum budget is NP-hard. For graph edge $uv$ use spaces of dimension two at $u,v$ and a private vertex $e$, with form $x_1y_1z_1+x_2y_2z_2$. Every slot has full support. Selecting one slot per edge costs four per distinct chosen vertex. Replace private choices by endpoints without increasing cost. The optimum is four times the vertex-cover number. A selection is a polynomial certificate. This hardness concerns optimization of the bound, even on identical diagrams.

## 6. A classification of determinant predicates

Fix $k$ finite. Allow arbitrary monomial equations and repeated applications of a fixed finite list of relations on ordered tuples of determinant coordinates. Write the group $A=k^\times$ additively in this section.

### Theorem 6

If every listed relation is empty or a coset of a subgroup of $A^j$ in its arity $j$, decision, counting and witness construction are polynomial in the diagram model, also with the bounded local tensors of Theorem 5. Otherwise decision is NP-complete and counting is $\#\mathrm P$-complete already on independent lines.

**Proof.** The empty relation rejects when used. A coset is cut out by affine linear equations with coefficients modulo $|A|$. Indeed characters of the finite abelian quotient by the subgroup separate points, and its exponent divides $|A|$. Pull these characters back to $A^j$, identifying their values with elements of the cyclic group $A$. All required tables are fixed. These are precisely monomial constraints in multiplicative coordinates.

For the converse consider the finite constraint language of the listed predicates, the graph of addition and every singleton on $A$. A polymorphism is an operation preserving every relation coordinatewise. By addition it is a homomorphism $f:A^s\to A$ and by singletons it is idempotent. If it is weak near-unanimity of arity $s\ge3$, placing one nonzero argument in different positions gives the same value. Thus $f(x)=u\sum_i x_i$ with $su=1\bmod |A|$.

Let $R$ be a nonempty relation preserved by $f$ and translate it by one member to $B$ containing zero. Idempotence ensures preservation of $B$. Plugging in one member and zeros gives $uB\subseteq B$, hence equality by finiteness and invertibility. Plugging in two members and zeros now gives $B+B\subseteq B$. Thus $B$ is a subgroup. A noncoset rules out weak near-unanimity, so the finite CSP hardness theorem [Zhu] applies. A Maltsev polymorphism would likewise have to be $x-y+z$ by its identities and additivity. Closure under that operation also forces a coset. The counting hardness theorem [BD] applies.

Each variable is the determinant of a free line with exactly one map per value. Addition and pins are monomial equations. This preserves the number of assignments exactly. Unique finite encodings of matrices give the upper complexity bounds.

The result classifies the language *with* monomial equations. It does not classify every reduct obtained by omitting them. For example, a noncoset unary relation alone only restricts a list of possible values. The arity results in [C] and [S] give more restrictive hardness constructions for their special languages.

## 7. Exact defect on a single sign coset

Use the sign comparison from [C] with $\varepsilon_i=(-1)^{a_i+c_i}$, $c$ uniform on a binary linear code $C$, and $a$ fixed. For a nonzero Hilbert-valued $L^p$ space and $b_i=\|f_i\|_p$ put

$$
D_p(f)=\mathbb{E}\|\textstyle\sum_i\varepsilon_i f_i\|_p^p
                 -\mathbb{E}|\textstyle\sum_i\varepsilon_i b_i|^p .
$$

For even integer $p\ge2$ and binary vector $S$ write

$$
c_S(b)=\sum_{|\alpha|=p,\ \alpha\bmod 2=S}\binom{p}{\alpha}\prod_i b_i^{\alpha_i}.
$$

### Theorem 7

For any fixed nonnegative amplitudes the exact maximum is

$$
\max_{\|f_i\|_p=b_i} D_p(f)
                =2\sum_{S\in C^\perp,\ a\cdot S=1} c_S(b).
$$

In particular the comparison holds on this coset for all inputs precisely when every even dual word of weight at most $p$ is positive on the offset.

**Proof.** Expand the $p/2$th power of the squared Hilbert norm pointwise, using the real part of the inner product if necessary. A term with index counts $\alpha$ survives averaging exactly when $S=\alpha\bmod 2$ belongs to $C^\perp$, with sign $(-1)^{a\cdot S}$. Cauchy–Schwarz followed by Hölder bounds its absolute integral by $b^\alpha$. There are $\binom{p}{\alpha}$ ordered terms. All surviving bounds are attained positively at once by $f_i=(-1)^{a_i}b_i g$ for any common unit vector $g$ of the function space. Subtracting the scalar expansion proves the formula. Each even word of weight at most $p$ occurs by filling extra indices in pairs.

For a shortest negative even check of weight $w\le p$, take unit amplitudes on its support and zero elsewhere. No other negative even support is contained there. The maximum defect becomes

$$
2p![x^p](\sinh x)^w
            \ \ge\ 2p!/(p-w+1)! .
$$

For $w=p$ it is exactly $2p!$. For an arbitrary sign law, nonnegative expectations of all even sign products through weight $p$ still suffice by the same termwise bound. The code formula uses the stronger fact that all nonzero biases can be aligned by one sign vector. The shear construction [S] realizes these coset laws even in characteristic two.

## 8. Rigidity away from even powers

### Theorem 8

Let $p\ge2$ be other than an even integer. Suppose a law on finitely many signs has zero expectation for every nonempty product of an even number of distinct signs through order $p+3$. If $D_p\le0$ for all real scalar inputs, its symmetrization under global sign reversal is uniform.

**Proof.** If the conclusion fails, Walsh inversion gives an inclusion-minimal nonempty even set with nonzero bias $\beta$. Restrict to these $w>p+3$ signs and symmetrize. Relative to uniform measure the density is $1+\beta\prod_i\varepsilon_i$. For positive amplitudes $b$ define

$$
A(b)=\mathbb{E}_{\rm unif}\left[\prod_i\varepsilon_i
                    \left|\sum_i b_i\varepsilon_i\right|^p\right].
$$

Negating just one scalar input changes the expectation by $-2\beta A(b)$ relative to the positive inputs, so it suffices to get both signs of $A$.

For $f(x)=|x|^p$, take $j$ of the weights equal to $t$. As $t\downarrow0$, $t^{-j}A$ tends to the uniform sign-product average of $f^{(j)}$ at the remaining signed sums provided none is zero. Indeed averaging each small sign gives the central difference $(f(x+t)-f(x-t))/2$, and iterating the fundamental theorem of calculus proves the limit.

If $p$ is nonintegral take $j=w-3$ and the other weights $1,1,2+\delta$ with $0<|\delta|<1$. Here $j$ is odd and $j>p$. The two sums near zero give together $-f^{(j)}(\delta)/4$. All other terms remain bounded as $\delta\to0$. Since the falling factorial is nonzero, the displayed term diverges with opposite signs on the two sides. Choose $\delta$ first and $t$ second.

If $p$ is odd integral take $j=p$. There remain $l=w-p\ge5$ odd weights $(b,1,\ldots,1)$. The derivative is $p!\operatorname{sgn}(x)$. Fix the first sign positive by global symmetry. For $l-3<b<l-1$ only the all-negative choice of the remaining signs gives a negative sum. Its sign product is positive, so the weighted average is negative by comparison with the constant positive function. For $l-5<b<l-3$ the $l-1$ choices with one positive sign also give negative sums, now with negative product, making the average positive. This proves both signs and the contradiction.

In particular matching orders two and four suffices for $2<p<3$. This is a necessity result. Sufficiency under antipodal uniformity requires the independent-sign inequality at that exponent and length.

## 9. Scope, checks and sources

The graph reductions distinguish exact counts from approximate counts. They give no approximation lower bound. At most two observations per column always permit a rank-at-most-$r$ completion for $r\ge2$ if the field has at least $m$ projective points in dimension $r-1$. Assign distinct projective rows and solve for each column. This includes infinite fields and explains the fixed-field condition in Theorem 4.

For $q>2$ the anchored edge construction also permits nonzero edge labels only. Replace $I_2$ on each edge by the invertible block with rows $(1,1),(1,a)$ for $a\ne0,1$. The proof does not change. At rank two, point counts of the anchored family over $m+1$ distinct extensions recover $\chi_G$ by dividing out the row factor and interpolating. This argument uses integer point counts and requires no cancellation in the Grothendieck ring.

Theorem 5 uses [S] for the underlying diagrams, hence Ganz in characteristic two and the argument of [D] in odd characteristic. No logarithm hypothesis is needed at fixed field. The only uses in the project of the conditional results of Anonymous and Zhang concern search over growing extension fields as specified in [S]. Theorems 1–4 and 7–8 do not depend on the diagram comparison algorithms. The analytic results concern the distribution of signs, leaving the independent-sign problem separate.

### Related work and inputs.

These are research arguments. No priority claim, external proof certification or machine verification is intended. Standard graph coloring, finite character duality, polynomial interpolation and elementary matrix rank facts are used throughout.

 [DG] M. Dyer and C. Greenhill, [The complexity of counting graph homomorphisms](https://pages.cs.wisc.edu/ jyc/880/Dyer-Greenhill.pdf), Random Structures & Algorithms 17 (2000), 260–289. The targets here are loopless complete graphs of order at least three.

 [Zhu] D. Zhuk, [A proof of the CSP dichotomy conjecture](https://arxiv.org/abs/1704.01914). We use the hardness implication for finite languages with constants lacking a weak near-unanimity operation.

 [BD] A. Bulatov and V. Dalmau, counting hardness in the absence of a Maltsev operation, as stated in A. Bulatov and A. Hedayaty, [Counting problems and clones of functions](https://www.cs.sfu.ca/ abulatov/papers/counting-clones-journ.pdf), Theorem 6.

 [D] *Prescribed determinants for diagram isometries in odd characteristic*.

 [C] *Four consequences of determinant comparison*.

 [S] *From diagram comparisons to codes, tensors and matrix completion*.

 The last three entries correspond to notes 01, 02 and 03.
