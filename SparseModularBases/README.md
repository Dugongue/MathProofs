# Sparse relations among orthogonal bases and polynomial-size rational Shannon capacities

**Theorem 1.** Let $b>1$ be odd. Suppose there is a real sign Hadamard matrix of order $d$ divisible by $4b$. For every residue $a$ modulo $b$ there is a multiset of at most
$$
(b-1)(1+96d^3)
$$
orthogonal bases of rational rays in dimension $d$ such that every ray occurs a multiple of $b$ times, while the number of bases is congruent to $a$ modulo $b$.

The proof uses a finite system of basis exchanges forcing the values on selected sign rays to agree with a quadratic polynomial. Only polynomially many exchanges are needed even though the ambient sign cube is exponential. The relation works modulo composite odd integers as well as primes.

**Theorem 2.** There is an absolute polynomial bound on the threshold and graph size in the following realization statement. For every positive integer $b$, every sufficiently large rational $r$ of reduced denominator $b$ is realized by a finite simple graph $G$ with
$$
\Theta(G)=\vartheta(G)=\xi_f(\overline G)=\mathcal H_f(G;\mathbb Q)=r .
$$
The fractional witnesses are attained, and one may require a connected graph of diameter two. Quantitatively the threshold can be taken $O(b^{16})$ and the graph order $O(r+b^{32})$. For a fixed denominator the construction is explicit. The method is concerned with simultaneously matching the Lovász, projective and rational fitting certificates. It does not seek a best bound for capacity alone.

## 1. A modular relation for third differences

Work formally over $\mathbb Z/b\mathbb Z$. Use symbols $x_L$ for rational rays $L$ in $\mathbb R^d$ and one symbol $u$. For each orthogonal basis $\mathcal B$ of rays we may use a relation
$$
\sum_{L\in\mathcal B}x_L=u. \tag{1}
$$
We will derive $u=0$ using at most $1+96d^3$ distinct relations. This means $u$ is a linear combination over $\mathbb Z/b\mathbb Z$ of the corresponding basis relations, viewed as elements of the free module on the symbols. We keep count of relations, with no enumeration of all rays.

For $S\subseteq[d]$, let $v_S$ be the sign vector negative exactly on $S$ and put $F(S)=x_{[v_S]}$ where brackets denote the ray. Write $\tau_A F(S)=F(S\triangle A)$ and $\Delta_A=\tau_A-I$. For singleton subscripts suppress braces.

If $A$ has size $d/2$, then $v_S$ and $v_{S\triangle A}$ are orthogonal. Their plane also has the orthogonal basis given by the two restrictions of $v_S$ to $A$ and $A^c$, padded by zeros. Complete both pairs by the same orthogonal basis of the complementary space. This uses only rational rays by ordinary orthogonalization. Subtracting the two relations (1) gives
$$
(I+\tau_A)F(S)=x_{[v_S|_A]}+x_{[v_S|_{A^c}]}. \tag{2}
$$
In particular the right side is a sum of functions on two disjoint coordinate sets.

Take two distinct indices $i,j$ and a nonempty set $T$ avoiding them with $|T|\le d/4$. Partition the labels into four equal quarters, with $i,j,T$ contained in three different quarters. Denote the quarters by $Q_1,Q_2,Q_3,Q_4$ in that order. Put
$$
A=Q_1\cup Q_2,\quad B=Q_1\cup Q_3,\quad C=Q_2\cup Q_3.
$$
For each of these halves the three changing sets $\{i\},\{j\},T$ lie individually on one side or the other and meet both sides collectively. Thus for $g=\Delta_i\Delta_j\Delta_T F$, equation (2) gives $g(S)+g(S\triangle A)=0$ and the analogous statements for $B,C$. Each use requires at most eight instances of (2), hence at most sixteen basis relations.

Use the $A$ relation at $S$, the $B$ relation at $S\triangle A$, and the $C$ relation at $S$. Since $A\triangle B=C$, they imply $2g(S)=0$. The scalar two is invertible, so
$$
\Delta_i\Delta_j\Delta_T F(S)=0 \tag{3}
$$
at a cost of at most 48 basis relations for this particular choice of $S,i,j,T$.

## 2. Sparse interpolation and the Hadamard sum

For any $U$ avoiding $i,j$, partition $U$ into at most four disjoint chunks of size at most $d/4$. Toggle the chunks successively starting from the empty set. Equation (3) shows that
$$
\Delta_i\Delta_j F(U)=\Delta_i\Delta_j F(\varnothing)
$$
using at most 192 relations. Now fix one target set $S$. Add its elements in order. Each first difference at a prefix equals its value at the empty set plus the sum of its second differences with the preceding elements, by telescoping through that prefix. Each such second difference may be taken at the empty set by the preceding comparison. Therefore
$$
F(S)=F(\varnothing)+\sum_{i\in S}\Delta_i F(\varnothing)
+\sum_{\{i,j\}\subseteq S}\Delta_i\Delta_j F(\varnothing). \tag{4}
$$
Only one comparison per unordered pair of $S$ was needed, giving at most $192\binom d2$ relations.

Normalize the Hadamard matrix by changing row signs so the first column is positive. Its $d$ rows give $d$ target sets $S$, none containing index one. Each other index occurs $d/2$ times and each pair of other indices occurs $d/4$ times by column orthogonality. Sum (4) over the rows. The coefficients of the constant, linear and quadratic terms are all divisible by $b$. The rows themselves form an orthogonal basis, giving $u=0$ by one final relation. The total number used is at most $1+96d^3$.

In particular the incidence vectors of the bases used admit coefficients modulo $b$ whose weighted sum is zero and whose coefficient sum is one, by comparing ray and $u$ coefficients in the linear combination, changing the global sign if necessary. Multiply by $a$ and choose representatives in $\{0,\ldots,b-1\}$. This proves Theorem 1. $\square$


## 3. From a multiset of bases to a rational capacity

Assume $a\ne0$ modulo $b$ and let $T$ now denote the positive number of basis occurrences supplied by Theorem 1. For a ray occurring $b n_L$ times create $n_L$ vertices, and join distinct vertices just when their rays are nonorthogonal. In particular copies of the same ray are adjacent. The orthogonal projections onto the rays are rational matrices. They give a ratio-$d$ projective certificate for the complement and a rational fitting certificate for the graph.

Choose a uniformly random occurrence of a basis and then choose a uniformly random copy of each of its rays. This gives an independent $d$-set and covers each vertex with probability
$$
\frac{b n_L}{T}\frac1{n_L}=\frac bT .
$$
Put $t=T/b$. The graph has $dt$ vertices by counting total incidences. In particular $t\ge1$.

Set $h=\lceil t/d\rceil$ and let $P$ be $h$ disjoint copies of this graph. Using all copies gives independent sets of size $p=hd$ with the same coverage $1/t$, and $p\ge t$. Orthogonal sums give the rational and orthogonal certificates of ratio $p$. Now take the disjoint union $Y=P+\overline P$.

For clarity, clearing denominators in the distribution gives a list of independent sets covering every vertex the same number of times. Coordinate projections onto the sets containing each vertex give the complementary graph certificates of ratio $t$. Equalizing ranks and taking orthogonal sums gives a projective and rational fitting certificate of ratio $p+t$ on $Y$. The projectors as unit vectors after normalization in the Hilbert–Schmidt inner product, with normalized identity as handle, give the same Lovász upper bound.

The diagonal pairs form an independent set of size $pt$ on $P\boxtimes\overline P$. Thus in $j$ uses of $Y$ one may pair every complementary use with a distinct original use whenever the former are at most half the positions. Different component patterns distinguish their words. Hence
$$
\alpha(Y^{\boxtimes j})\ge
\sum_{i\le j/2}\binom ji p^{j-i}t^i
\ge (p+t)^j/2
$$
by comparing each term with its reflection. This proves the claimed matching values at $p+t$. Its residue modulo one is $a/b$. Since $t\le1+96d^3$ and $p<t+d$, we have $p+t=O(d^3)$ and $|Y|=2pt=O(d^6)$.

## 4. Controlling the order of the Hadamard matrix

For odd $b>1$ choose the least prime $s\equiv-1\pmod{4b}$. The bound with exponent $5.2$ in Xylouris, [On Linnik's constant](https://arxiv.org/abs/0906.2749), gives $s=O(b^{5.2})$. Paley's construction gives the sign matrix of order $d=s+1$. Indeed for the quadratic character $\chi$ extended by zero put $C_{ij}=\chi(i-j)$ over the $s$ indices. This real matrix is skew-symmetric with zero row sums and $CC^{\mathsf T}=sI-J$. For distinct indices the character correlation is $-1$ because $(i-x)/(j-x)$ runs over the field except one as $x\ne j$ varies. Border $C-I$ by a first row and column of ones to obtain the Hadamard matrix.

Thus every nonzero residue modulo the odd denominator is realized at capacity $O(b^{15.6})$ and order $O(b^{31.2})$, with a fixed absolute bound independent of the residue.

## 5. Even factors and padding

For a power $v=2^j$ with $j\ge1$, Sections 1–2 of [Rational Shannon capacities with matching projective and Haemers certificates](../RationalSharpCapacity/README.md) give the capacity
$$
6^j+(7/2)^j
$$
on $2\cdot21^j$ vertices with all the indicated certificates. The construction tensors the seven orthogonal bases on pairs of seven labels from [Lisonek, Badziag, Portillo and Cabello](https://arxiv.org/abs/1308.6012) and uses the same diagonal pairing. The numerator is odd, so at most $v-1$ copies supply any requested residue of denominator $v$. This costs $O(v^{1+\log_2 6})$ in capacity and $O(v^{1+\log_2 21})$ in order.

For general $b$ split off its maximal power of two. The odd part and that power are coprime, so an arbitrary residue modulo one with denominator dividing $b$ is a sum of the two kinds just constructed. Zero components require no graph. The certificate ratios add on disjoint unions. For each fixed list of components the independent-set estimate in Section 3 loses at most a factor of two per component in the multinomial expansion, independent of the power. This gives the matching capacity sum. Supply the remaining integer with isolated vertices. The preceding bounds allow two extra isolated vertices once the target exceeds the construction bound by two. Adding a universal vertex then gives diameter two without changing any values, since one may reuse an old vertex's projection or fitting factors, and the original graph remains induced. This proves Theorem 2. $\square$
