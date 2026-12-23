# Sharp approximation scale for the least field of tensor isomorphism

Fix a finite field $F$ of order $q$. For two ordinary three-tensors over $F$, let $D$ be the least positive $d$ for which the tensors become isomorphic over the degree-$d$ extension. The three modes are distinguished. For $n\ge 5$ put
$$
 R(n)=(n\log n)^{1/3},\qquad H(n)=(n/(\log n)^2)^{1/3}.
$$

**Theorem.** There is a family of concise, geometrically indecomposable tensors of format $n\times n\times n$ with the following properties. At fixed $n$ all members are geometrically isomorphic. The inputs are two tensors promised to belong to the family, in arbitrary bases. No decomposition or extension is supplied.

1. A deterministic polynomial-time algorithm returns a successful degree at most $D\exp(C R(n))$.
2. For some $c>0$, approximating even the numerical value of $D$ within a two-sided multiplicative factor $\exp(c R(n))$ is NP-hard.
3. The exact minimum can be computed deterministically in time $2^{O(H(n))}$. Under the exponential time hypothesis (ETH), no deterministic $2^{o(H(n))}$ algorithm approximates the minimum within any fixed polynomial factor. Under the bounded-occurrence gap hypothesis stated below the same time lower bound holds even for the factor in part 2.

The same conclusions hold for special-linear isomorphism on an oriented subfamily. There the ordinary and special-linear degrees agree at every extension. These statements also hold for the simpler problem of finding the least common exponent making two permutations of $n$ points conjugate after powering. In the permutation statement only ordinary conjugacy is intended.

The question concerns selection of the field. Testing any specified binary degree on these families is polynomial-time. The upper bounds are restricted to these families. The hardness transfers to unrestricted inputs. The proof uses the finite étale tensor construction and edge cycles from *The smallest extension for tensor isomorphism is NP-complete*, and the determinant observation for étale tables in *Minimum field degree for tensor transporters*. We give the needed arguments below. The quantitative issue is how many primes can interact within a given tensor dimension.

## 1. Separating the prime choices

Consider two permutations on $m$ points, given by cycle lists. A cycle of length $s$ becomes $\gcd(s,d)$ cycles of length $s/\gcd(s,d)$ under powering by $d$. Let $L$ be the lcm of all lengths on both lists. Replacing $d$ by $\gcd(d,L)$ changes neither resulting list. Also, any multiple of a successful degree succeeds.

For sufficiently large $m$, take an integer $r$ of order $(m\log m)^{1/3}$, for example the ceiling of the cube root of $m\lceil\log_2 m\rceil$. Include in a set $S$ all primes of $L$ at most $r$. Also include every prime greater than $r$ occurring in a length divisible by at least two distinct primes greater than $r$. There are at most $2m/r^2$ such lengths counting repetitions. Each contains at most two distinct large primes since $r^3>m$. Thus
$$
 |S|=O(r/\log r + m/r^2)=O(H(m))
$$
by the prime number theorem. All factorizations here involve individual lengths at most $m$.

Fix the exponents of primes in $S$ in the candidate divisor of $L$, and power both lists by this part first. Each remaining cycle length has the form $b$ or $bp^a$, where $b$ is supported on $S$, $p\notin S$ and $a>0$. For each $b$ compare the total number of points on cycles with this $S$-part. These totals cannot change in the remaining steps. If they disagree, discard the assignment.

For each outside prime $p$ independently try each exponent from zero to $v_p(L)$. Require equality between the two resulting lists at every length $bp^j$ with $j>0$. Only this prime's choice affects those counts. Take the smallest exponent passing the test, which always exists since the maximal exponent eliminates those lengths. Once these tests pass, equality at all lengths $b$ follows by subtracting the matched point totals for nontrivial outside parts from the compared totals for $b$ and dividing by $b$. This proves exact minimization in polynomial time for the fixed assignment.

Taking all exponents in $S$ maximal costs at most $\prod_{p\in S}p^{v_p(L)}\le m^{|S|}=\exp(O(R(m)))$. Indeed adjoining these powers by lcm to an optimum gives a successful candidate in this branch. This proves the approximation bound.

To optimize exactly, enumerate all assignments on $S$. For $p>\sqrt r$ the number of choices is bounded by an absolute constant since $p^{v_p(L)}\le m$. The remaining primes contribute at most $(1+\log_2 m)^{\sqrt r}=2^{o(H(m))}$ possibilities. This proves the running time. Small sizes can be handled directly.

## 2. Why the scale is attained

Use the bounded-occurrence gap theorem for 3-SAT. For some fixed $\epsilon>0$ and occurrence bound, distinguishing satisfiable instances with $M$ clauses of three literals from those with at most $(1-\epsilon)M$ simultaneously satisfiable clauses is NP-hard. See [Feige, A threshold of ln n for approximating set cover](https://doi.org/10.1145/285055.285059), on Max 3SAT-5. For the conditional time bound we explicitly assume this bounded-occurrence promise problem for some such constants has no deterministic $2^{o(M)}$ algorithm.

Make a vertex for each literal occurrence, join the three occurrences in each clause into a triangle and join opposite occurrences of a variable. The graph has $N=3M$ vertices and $O(N)$ edges. Its independence number equals the maximum number of simultaneously satisfied clauses, by choosing one true occurrence per satisfied clause and conversely assigning consistently to the selected occurrences. Hence the minimum vertex cover has size $2M$ in the first case and at least $(2+\epsilon)M$ in the second.

Choose distinct primes $p_i$ for the vertices in $[P,2P]$ with $P=\Theta(N\log N)$. The prime number theorem and a sieve suffice. For each edge $ij$ use on the first list one cycle of length $p_i p_j$ and $p_i p_j$ fixed points, and on the second list $p_i$ cycles of length $p_j$ and $p_j$ cycles of length $p_i$. Include two additional common fixed points. Each list now has
$$
 m=2+2\sum_{ij\in E}p_i p_j=\Theta(N^3\log^2 N)
$$
points, using the clause triangles for the lower estimate.

When either prime divides $d$, the edge lists agree after powering. Otherwise the first has $p_i p_j$ more fixed points than the second. These differences cannot cancel. Consequently
$$
 D=\min_{C\text{ vertex cover}}\prod_{i\in C}p_i .
$$
The two cases give respectively $D\le (2P)^{2M}$ and $D\ge P^{(2+\epsilon)M}$. The log ratio is $\epsilon M\log P-2M\log 2=\Omega(R(m))$. Taking $c$ sufficiently small separates even two-sided estimates. For example one may compare against $P^{2M+\lfloor\epsilon M/2\rfloor}$ with rational $\epsilon$ chosen below the original gap. Finite exceptional sizes do not affect the reduction. Since $H(m)=\Theta(M)$, the conditional lower bound follows as well.

## 3. Passing to tensors without inflating the scale

For an $m$-dimensional finite étale $F$-algebra $A$, write $L_a$ for multiplication by $a$. Put $V=F^2\otimes F^2$ with standard bases, $e=e_1\otimes f_1+e_2\otimes f_2$, and let $\eta$ extract the first diagonal coordinate. Use the slice map
$$
 M_A(a,B)=
 \begin{pmatrix}
 L_a & B_{12}1_A\eta\\
 B_{12}e\operatorname{Tr}_{A/F}& B\otimes I_2
 \end{pmatrix},
 \qquad (a,B)\in A\oplus\operatorname{Mat}_2(F).
$$
This maps the label space injectively into endomorphisms of $A\oplus V$ and contains the identity, so all modes are concise. The family consists of all independent changes of basis of these tensors, of side $n=m+4$.

Over an algebraic closure, every nonzero $B$ gives rank at least two. At $B=0$ multiplication is diagonal in primitive idempotent coordinates. The rank-one label lines are exactly the $m$ primitive coordinate lines. Any isomorphism over the degree-$d$ extension must match these lines equivariantly for the $d$-th power of Frobenius. Conversely such a matching permutes primitive idempotents to give an algebra isomorphism over the extension. It preserves the unit and trace, so extending it by the identity on the auxiliary spaces gives the required three maps. Frobenius cycle lengths are the field factor degrees. To realize the lists of Section 2 take one field factor per cycle, using [Shoup's deterministic construction](https://www.shoup.net/papers/detirred.pdf) at fixed characteristic.

For geometric indecomposability consider a pair of operators $P,Q$ satisfying $QM_A=M_AP$ for every label. The two complementary projections at $(1,0),(0,I_2)$ imply $P=Q$ is block diagonal. Its blocks commute with all multiplications and all $B\otimes I_2$, respectively, hence have the form $L_c$ and $I_2\otimes J$ by evaluation at the unit and the matrix-unit equations. The upper right block at $B=E_{12}$ forces $c$ scalar, say $\lambda 1_A$. The lower left then gives $(I_2\otimes J)e=\lambda e$ since the split trace is nonzero. Thus $J=\lambda I_2$. A direct sum would supply nonscalar simultaneous projections, which is impossible.

## 4. Reading the cycle lists in arbitrary bases

Let $p$ be the characteristic. In the raw label variables span the quadratic minors of the slice matrix times all monomials of degree $p-2$. Find the linear forms whose $p$-th powers lie in this span by intersecting with the pure power subspace and applying inverse Frobenius on coefficients. Their common kernel is precisely the hidden $A$. Indeed all those forms vanish on the geometric rank-one lines, which span $A$ after splitting. Conversely each $B$ entry squared is a minor up to sign using the repeated copies in $B\otimes I_2$. Its $p$-th power lies in the span. Changes of matrix bases preserve minor spans by Cauchy–Binet, and the label substitution preserves homogeneous polynomial spaces. Fixed $p$ makes this polynomial time.

On that recovered subspace restrict the minors. Their span over the splitting field consists of the mixed coordinate products, by the diagonal form. Pair quadratic polynomials with symmetric matrices by pairing the coefficient of $x_i x_j$, $i\le j$, with entry $ij$ once. This convention works in characteristic two and pairs $vv^t$ with evaluation at $v$. The annihilator $W$ of the restricted minors is therefore the diagonal matrix space in split coordinates, transformed by congruence under basis change. The algebra $\{T:TW\subseteq W\}$ is computed by linear equations and becomes the diagonal algebra under conjugation, with primitive idempotents indexed equivariantly by the rank-one lines.

Finally the $q$-power map on this commutative algebra is linear. The dimension of the fixed space of its $j$-th iterate equals $\sum_s a_s\gcd(s,j)$ for $a_s$ factors of degree $s$. These dimensions for $1\le j\le m$ recover the $a_s$ by the identity $\gcd(s,j)=\sum_{b\mid s, b\mid j}\varphi(b)$, first inverting the divisor sum over $j$ and then the multiple sums over $s$. All dimensions are ordinary integers. This finishes recovery with no splitting field construction.

## 5. Simultaneous determinant-one version

Restrict to $A$ with at least two degree-one factors and with an even Frobenius permutation. In odd characteristic the determinant of the trace pairing is a square. Indeed the matrix of all embeddings in a basis has determinant fixed by Frobenius, and its transpose times itself is the trace Gram matrix. In characteristic two every base-field scalar is a square. Rescale one basis vector so the trace determinant is one, a polynomial-time step for fixed $F$. Use that same basis on all three copies of $A$. Allow arbitrary independent determinant-one basis changes of the resulting tensors.

An algebra isomorphism over any extension now has determinant $\pm1$ by trace preservation. If necessary postcompose with the transposition of two rational factors. Its extension by identity gives a transporter of determinant one in every mode. Thus the ordinary degree test remains exact for special-linear isomorphism on this promise family. The hard lists use odd cycles and two common fixed points, so they satisfy the restrictions.

## 6. Polynomial factors under ordinary ETH

We can preserve the running-time exponent without a gap assumption by ordering the primes carefully. Fix any $a>0$ and an integer $b>6a$. Take a 3-CNF with $v$ variables and $M=O(v)$ clauses of three occurrences each, repeating literals in shorter nonempty clauses if necessary. By the [sparsification lemma of Impagliazzo, Paturi and Zane](https://doi.org/10.1006/jcss.2001.1774), a deterministic subexponential algorithm on these sparse inputs would contradict ETH.

Make one adjacent pair of truth values per variable and one triangle of literal occurrences per clause. Join each occurrence to the truth value falsifying it. Call the pairs and triangles blocks. An independent set can meet each block at most once, and it meets all blocks if and only if the formula is satisfiable, in the sense that such a set exists exactly in the satisfiable case.

Replace each vertex by $b$ independent twins, replacing edges by complete bipartite graphs. The resulting graph has $N=\Theta_b(v)$ vertices and $\Theta_b(v)$ edges. In each enlarged block an independent set can use twins from only one original vertex. In the unsatisfiable case it must completely miss at least one block, by projecting to original vertices.

Use the edge construction of Section 2 with the primes in increasing order, giving each enlarged block a contiguous run. Write $l_i,h_i$ for the smallest and largest primes in block $i$. The key bound is
$$
 \prod_i(h_i/l_i)\le 2
$$
since $h_i<l_{i+1}$ and the entire interval has endpoint ratio two. Write $W$ for the product of all assigned primes and $U=\prod_i l_i^b$. The minimum cover product is $W$ divided by the maximum independent-set product. In the satisfiable case one can take all $b$ twins of one vertex in every block, giving independent-set product at least $U$. In the unsatisfiable case this product is at most
$$
 P^{-b}\prod_i h_i^b\le (2/P)^b U.
$$
Thus the two ranges of $D$ are separated by a factor at least $(P/2)^b$. Since $n=\Theta_b(N^3\log^2 N)$ and $P=\Theta(N\log N)$, this exceeds $n^{2a}$ for all sufficiently large instances. Even a two-sided $n^a$ estimate decides satisfiability by comparison with the geometric mean of the two bounds, using squared quantities for exact comparison. As $H(n)=\Theta_b(v)$, a $2^{o(H(n))}$ algorithm would violate ETH. All primes may again be taken odd, so the same reduction works for the oriented tensors.
