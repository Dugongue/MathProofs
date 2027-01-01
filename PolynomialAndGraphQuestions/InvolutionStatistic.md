# A monomial basis and a tableau statistic for involutions with prescribed fixed-point count

Let $\mathcal M_{n,a}$ consist of involutions on $[n]$ with $a$ fixed points and put $p=(n-a)/2$. Assume $0\le a\le n$ and $p$ integral. We give the statistic requested in [Liu, Ma, Rhoades and Zhu, equation (5.98)](https://arxiv.org/pdf/2409.06175#page=31). [Zhu, Problem 6.1](https://arxiv.org/pdf/2507.11747#page=14) suggests using the tableau and horizontal strip produced by insertion and asks how to read the degree. Our rule uses symmetric chains and gives an alternative to the positive expansions in that work. Section 4 also gives a finite formula for a monomial basis. The key is to keep the shape of the tableau **before** inserting the fixed points. Half its row lengths specify one point of a product of integer intervals. The statistic is the starting rank of a specified chain through that point.

## 1. From the involution to a tableau and a strip

Process the transpositions $(i,j)$ with $i<j$ in increasing order of $j$. Starting with an empty tableau, perform ordinary row insertion of $i$, then append $j$ just below the newly created cell. This is the fixed-point-free case of [Beissinger insertion](https://link.springer.com/article/10.1007/s00026-024-00701-6). Before each step the column lengths are even. Thus the column immediately to the left, if present, is tall enough for the appended box, since before insertion it was strictly taller by an even number. The new $j$ is larger than all entries already present. Conversely, from a standard tableau with even columns remove its largest entry $j$ and reverse row insert from the cell above it to recover $i$. That cell is a corner after the removal because the column lengths were even. This inverts the construction.

Transpose the tableau. Its shape $\mu$ now has even rows and size $2p$. Row insert the fixed points in increasing order, obtaining a standard tableau $T$ of shape $\lambda\vdash n$. The new cells form a horizontal strip $\lambda/\mu$, since successive increasing insertions give new boxes in strictly increasing columns. Conversely reverse insertion in decreasing column order of the strip recovers the fixed points in decreasing order, by the row bumping lemma. In this way an involution corresponds bijectively to a pair

$$
(T,\mu),\qquad T\in\operatorname{SYT}(\lambda),\quad
|\mu|=2p,\quad\mu\text{ even},\quad \lambda_i\ge\mu_i\ge\lambda_{i+1}.
$$

We pad partitions with zeros.

## 2. Chains and the statistic

For $\lambda$ with $\ell$ rows define

$$
L_i=\left\lceil\lambda_{i+1}/2\right\rceil,\qquad
U_i=\left\lfloor\lambda_i/2\right\rfloor,\qquad
B_\lambda=\prod_{i=1}^\ell [L_i,U_i]_{\mathbb Z}.
$$

The point $x_i=\mu_i/2$ belongs to this box and has rank $\sum_i x_i=p$. Conversely every rank-$p$ point gives such a $\mu$, since neighboring intervals enforce the weak decrease. Empty boxes can be ignored.

Use the following rule to partition each box into saturated chains. Start with the first interval as one chain. To add a new interval, take each previous chain in turn, indexed from bottom to top by $0,\ldots,u$, and index the interval by $0,\ldots,v$ from its lower end. In this rectangle use one chain for each $0\le h\le\min(u,v)$ as follows.

$$
(0,h),(1,h),\ldots,(u-h,h),(u-h,h+1),\ldots,(u-h,v).
$$

Indeed the chain containing $(i,j)$ has index $\min(j,u-i)$. Its endpoint ranks relative to the rectangle sum to $u+v$. Induction gives chains in $B_\lambda$ with absolute endpoint ranks summing to

$$
D_\lambda=\sum_i(L_i+U_i)=n-\lceil\lambda_1/2\rceil .
$$

For the empty shape use one point of rank zero.

Define $\operatorname{stat}(w)$ as the rank of the bottom of the chain containing the point obtained from $w$. This uses the transpositions and fixed labels of $w$ alone, with no multiplicities to look up.

## 3. Graded interpretation

For each $\lambda$ let $b_j$ count its box points of rank $j$, with $b_{-1}=0$. For $j\le D_\lambda/2$, exactly $b_j-b_{j-1}$ chains start at $j$. No chain has ended before this rank if it was present at the preceding rank. A chain starting at $j$ contributes one point at rank $p$ exactly when

$$
j\le p,\qquad j+p\le D_\lambda .
$$

The second inequality is exactly $\lambda_1\le n-2j+a$. Together the inequalities already imply $j\le D_\lambda/2$.

By the even-row expansion of $h_j[h_2]$ and Pieri's rule, $b_j$ is the coefficient of $s_\lambda$ in $h_j[h_2]h_{n-2j}$. Hence [Theorem 5.21 of Liu, Ma, Rhoades and Zhu](https://arxiv.org/pdf/2409.06175#page=30) says precisely that the multiplicity of $S^\lambda$ in degree $j$ is the number of these chains starting at $j$ and meeting rank $p$. Each such chain yields one involution per standard tableau of shape $\lambda$ by §1. Taking dimensions proves

$$
\operatorname{Hilb}(R(\mathcal M_{n,a});q)=
\sum_{w\in\mathcal M_{n,a}} q^{\operatorname{stat}(w)} .
$$

The chain description also gives a positive Schur expansion. Include $q^j s_\lambda$ once for each chain starting at $j$ and meeting rank $p$. The same chains work simultaneously for every allowed fixed-point count.

## 4. Standard monomials from counts of completions

Here is a separate finite formula for [Zhu, Problem 6.2](https://arxiv.org/pdf/2507.11747#page=14). It selects a monomial basis for all $n,a$ and any prescribed graded term order on the upper off-diagonal entries. This is a signed enumeration rule using principal minors. Its size can be large. It leaves open whether the specific insertion candidates at the end of Zhu's paper always work.

Write $x_M=\prod_{\{i,j\}\in M,\ i<j}x_{ij}$ for an ordinary matching. Include $1$. For each $1\le d\le p$, list the $d$-edge matchings $M_1,\ldots,M_b$ in increasing order of their monomials. Write $\mathcal U_i$ for the union of all $(d-1)$-edge matchings with the first $i$ matchings of the list, including $i=0$. The following formulas use only pairs of partial matchings, with no enumeration of tableaux needed.

For partial matchings $A,B$ put $c(A,B)=0$ if $A\cup B$ is not a matching or has more than $p$ edges. Otherwise, putting $u=|A\cup B|$, set

$$
c(A,B)=\frac{(n-2u)!}{a!\,2^{p-u}(p-u)!}.
$$

For any family $\mathcal U$ define the integers

$$
E_j(\mathcal U)=
\sum_{\substack{\mathcal T\subseteq\mathcal U\\|\mathcal T|=j}}
\ \sum_{\pi\in\mathfrak S(\mathcal T)}
\operatorname{sgn}(\pi)\prod_{A\in\mathcal T}c(A,\pi(A)),
\qquad
b(\mathcal U)=\sum_{j=1}^{|\mathcal U|}
\left\lceil\frac{E_j(\mathcal U)}{1+E_j(\mathcal U)}\right\rceil.
$$

Include $x_{M_i}$ exactly when $b(\mathcal U_i)-b(\mathcal U_{i-1})=1$. All the denominators above are positive. In particular this specifies the monomials directly from factorials, permutations and subsets of matchings in just two consecutive sizes.

To prove the rule, regard involutions in the class as $p$-edge matchings. On the locus $x_M$ indicates containment of $M$. The off-diagonal entries are symmetric and each diagonal entry equals one minus its off-diagonal row sum. Positive powers of an indicator reduce to first powers and incompatible products vanish. Thus functions of degree through $d$ are spanned by the indicated matching functions of sizes at most $d$. In fact size $d$ alone suffices for $d\le p$. For a smaller matching $A$, summing $x_M$ over all size-$d$ extensions gives $\binom{p-|A|}{d-|A|}x_A$. This explains why the single preceding size in $\mathcal U_0$ accounts for all the lower-degree functions.

With counting measure on the locus, the Gram entry for two such functions is the number of completions of their union. Choosing and pairing the remaining moved labels gives exactly $c(A,B)$. Hence $E_j$ is a sum of principal Gram determinants. It is nonnegative, and is positive precisely when the family contains $j$ independent functions. The ceiling contributes exactly one for those $j$ and zero otherwise, so $b$ measures the dimension of the span.

The rule therefore takes just those degree-$d$ monomials which contribute a new dimension modulo lower degrees and earlier monomials. Their classes are exactly the standard monomials in the associated graded ring expressed in the upper off-diagonal entries. Indeed the homogeneous relations there are the combinations representing functions of strictly lower degree, and nonmatching products or repeated edges are already zero. Degrees beyond $p$ vanish because the $p$-edge indicators are point indicators. This proves the basis assertion. Moreover the number selected in each degree is given independently by the chain statistic of §§1–3.
