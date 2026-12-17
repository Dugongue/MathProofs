# Sign constraints, moments, rank one and linked tensors

[Project index](README.md)

We use Theorem 1 and the determinant image formula of the accompanying note *Prescribed determinants for diagram isometries in odd characteristic* (D). Work over an explicit finite field $k$ of fixed odd characteristic. Only selected vertices carry prescriptions. All decision and counting consequences below are independent of the conditional corollary of D.

## 1. The arity threshold for sums of signs

Select determinant coordinates required to be signs. Ordinary individual prescriptions on other coordinates are allowed. A homogeneous row of width $w$ is a $k$-linear equation on at most $w$ sign coordinates.

### Theorem 1

For width at most three, feasibility and exact comparison counts are computable in deterministic polynomial time. Width four gives NP-complete feasibility even over each fixed odd field, on identical independent quadratic lines, with all coefficients one.

*Proof.* First compute the attainable signs. For generality, in the coset $t_0[M]\left(z\right)(-1)^{Sy}$ of D, allow any integer matrix $A$ of binary exponents and require

$$
[A]\left(t\right)=b(-1)^{Fx},
$$

where $x$ is a binary vector, $F$ is binary, $b$ has nonzero entries and brackets denote monomial evaluation. Use identity rows for selected signs with $b_i=1$ and a distinct bit each, and zero bit rows for exact prescriptions. Smith reduction of $AM$ as in D, Section 5, uses target $b/[A]\left(t_0\right)$ and sign matrix $(AS\mid F)$ modulo two. It gives linear equations in $(y,x)$ or infeasibility. Project onto $x$ by elimination. Every feasible bit vector for the selected signs has the same number of comparisons, obtained by fixing one feasible vector and applying D. Indeed these are fibers of a translated homomorphism.

Combine repeated variables and remove zero coefficients. A nonempty row on one variable fails. On two or three variables any two solutions are equal up to simultaneous negation. Otherwise one could negate the second solution if needed to get two solutions differing at one position, contradicting odd characteristic by subtraction. Enumerate the constant-size table. Each surviving pair imposes binary affine equations on relative signs. Intersect with the projected system and multiply the common fiber size by the number of surviving bit vectors.

## 1 continued. Four signs encode a clause

On a line with form $t^2$ the automorphisms are signs. For each not-all-equal clause on $a,b,c$ introduce a private sign $s$. Then

$$
a+b+c+s=0
$$

has a unique completion exactly for a mixed triple. The other totals are $\pm2,\pm4$, nonzero in every odd characteristic. For completeness reduce 3-SAT on distinct variables per clause by introducing a shared false sign $f$. Each clause becomes a not-all-equal test on its three literals and $f$, interpreting the sign opposite to $f$ as true. Replace a four-input test on $a,b,c,f$ by the two triples $(a,b,u)$ and $(-u,c,f)$ with fresh $u$. The first forces $u=-a$ only when $a=b$, the second forces $u=c$ only when $c=f$. Conflict occurs exactly for a constant quadruple. Opposite signs are implemented by $x+x'=0$. This proves hardness with unit coefficients. Comparison matrices are polynomial-size certificates, proving membership.

A stronger obstruction to simulating a clause by individual prescriptions is unconditional. A projected determinant relation after prescriptions is empty or a coset. A coset contained in $\{\pm1\}^3$ has size dividing eight, whereas the mixed triples number six.

## 2. Which sign distributions preserve moments?

A uniform comparison induces a uniform distribution on its sign coset by equal fibers. Conversely every binary affine code $a+C\subseteq\mathbb{F}_2^n$ occurs. Take independent quadratic lines, and for each parity check prescribe a sign on their direct sum with all ordered coordinate inclusions. The sum map is forced diagonal, so every feasible word has one lift. Write $\varepsilon_i=(-1)^{a_i+c_i}$ for uniform $c\in C$.

### Theorem 2

Let $p\ge2$ be a real moment exponent. Suppose the independent-sign comparison

$$
\mathbb{E}\big\|\textstyle\sum_i\varepsilon_i f_i\big\|_p^p
 \ \le\ \mathbb{E}\big|\textstyle\sum_i\varepsilon_i\|f_i\|_p\big|^p \tag{1}
$$

holds in the chosen length and function class, which includes scalars. Then (1) holds on *every* translate of $C$ for all inputs exactly when $C^\perp$ contains no nonzero even word of weight at most $p$ for even integer $p$, or no nonzero even word of any weight for all other $p$.

Here an even word has even Hamming weight. The function class is scalar or Hilbert-valued $L^p$. The hypothesis isolates the analytic estimate from the sign distribution.

## Proof of Theorem 2

For a set $S$ the sign product indexed by $S$ has expectation zero unless its indicator belongs to $C^\perp$, when its expectation is $(-1)^{\sum_{i\in S}a_i}$. The Walsh expansion of any function invariant under simultaneous sign reversal uses only even sets. For $p=2m$ both integrands in (1) are polynomials of degree at most $2m$ in the signs, by expanding the $m$th power of a squared Hilbert norm. Thus the stated conditions give the independent means. For even $p$ the independent estimate also follows directly by expanding, discarding odd multiplicities and applying Cauchy–Schwarz and Hölder term by term.

Conversely, fix positive amplitudes $b_i$ and set $G(\varepsilon)=|\sum b_i\varepsilon_i|^p$. For scalar inputs $f_i=\eta_i b_i$, where $\eta$ is any sign vector, the left side on a given coset is the mean of $G$ on an arbitrary translated coset. If (1) holds on all cosets, all these means must coincide. Averaging $G$ over $C$ therefore kills every nonconstant Walsh coefficient indexed by $C^\perp$.

Let $S$ be a forbidden support. For even $p$ the coefficient at $S$ is strictly positive by the multinomial expansion, using each index in $S$ once and assigning leftover degree in pairs. For other $p$, consider this coefficient as a function of $b$ on the positive orthant. Choose a mixed sign vector $\tau$ and a positive point on $\tau\cdot b=0$ off all other sign hyperplanes except its opposite. Such points exist because the mixed hyperplane meets the open orthant and finitely many proper intersections cannot cover that patch. In the Walsh sum only the terms for $\pm\tau$ are nonanalytic there. They add to a nonzero multiple of $|\tau\cdot b|^p$ because $|S|$ is even. A transverse restriction is not real analytic at zero for any $p$ other than an even integer. Hence the coefficient cannot vanish identically. This contradicts equality of all means and proves necessity.

### A four-sign obstruction.

Take three quadratic lines and their direct sum with coordinate inclusions. Negate one target inclusion. The four determinants are uniform with product $-1$, so any three signs are independent. For scalar inputs $(-1,1,1,1)$ the left side is $4^p/4$ and the right side is $2^p$. Thus (1) fails for every $p>2$. The criterion concerns all translates and does not assert failure on each translate. It applies directly wherever an independent-sign bound is available, including any verified five- or six-sign endpoint.

## 3. Rank one and the cost of unknown support

### Theorem 3

For rank-one completion on a fixed nonempty rectangle of active rows and columns, feasibility and exact counts remain polynomial with arbitrary binary Laurent monomial prescriptions on active entries. Without specified support, exact counting is $\#\mathrm P$-complete under polynomial-time Turing reductions over each fixed odd field, even with only zeros specified.

**Proof.** Reject observed entries inconsistent with the support. On the rectangle write $X_{ij}=r_i c_j$ with all factors nonzero. Each entry condition is a monomial equation on these scalars. Equivalently use the determinant coordinates of independent lines. Apply the Smith calculation in Section 1 with no sign bits. Divide the factor count by $q-1$ since every matrix has exactly that many factorizations, by reciprocal rescaling. A witness needs only the root oracle of D. Binary exponents preclude the bounded-minor argument based solely on the number of prescriptions.

For a bipartite graph $G=(L,R;E)$ specify zeros precisely on edges. Supports are independent sets meeting both sides. Each contributes $(q-1)^{|S|-1}$ matrices. With $Z_G(t)=\sum_{S\ {\rm independent}}t^{|S|}$ and count $N_G$,

$$
Z_G(q-1)=(q-1)N_G+q^{|L|}+q^{|R|}-1 .
$$

Replace each vertex by $j$ independent twins, replacing edges by complete bipartite blocks. Each selected vertex contributes total weight $q^j-1$. For $j=1,\ldots,|V(G)|+1$ interpolate at these distinct points to recover $Z_G(1)$. Graph sizes and integer bit lengths are polynomial. Counting bipartite independent sets is equivalent by complementation to counting bipartite vertex covers (Provan and Ball, SIAM J. Comput. 12, 1983, 777–788). Guessing the matrix with unique field encodings proves membership.

### Rank two already breaks the coset encoding.

A fixed identity minor in a rank-two matrix forces the corner entry of the bordered matrix with added row $(x,1)$ and column $(1,y)^T$ to equal $x+y$ by the Schur complement. Setting it to one leaves $q-2$ solutions with $x,y\ne0$. For $q\ge5$, $q-2$ does not divide $(q-1)^2$. These coordinates cannot be a projected determinant coset. This excludes a specific encoding, without classifying rank-two completion.

## 4. Linked tensors with small output spaces

Consider ordered bilinear maps $T_\ell:V_{i_\ell}\times V_{j_\ell}\to W_{s_\ell}$ and targets $T'_\ell$. The input vertices may repeat and carry any additional data of D. Output vertices are separate from the inputs and may be shared. Require

$$
C_{s_\ell} T_\ell(x,y)=T'_\ell(A_{i_\ell}x,A_{j_\ell}y)
$$

and allow arbitrary joint Laurent monomial conditions on all determinants.

### Theorem 4

With $r_s=\dim W_s$, feasibility and exact counts cost at most
$q^{\sum_s r_s^2}\operatorname{poly}(N)$ bit operations, where $N$ is the total explicit input length. The same bound holds for search with a root oracle. For ordinary individual prescriptions on a bounded number of vertices, search is unconditional within this bound.

**Proof.** Enumerate each invertible output tuple once, substituting its known determinants in the conditions. For each output coordinate take the corresponding row of $C_s T_\ell$ as a scalar pairing on the source and the matching coordinate of $T'_\ell$ on the target. These ordered pairing comparisons are precisely the displayed identities. Shared inputs use the same maps in all equations. Apply D with the monomial substitution of page 1. Sum counts over the disjoint output tuples. Search uses the first feasible tuple. With bounded individual prescriptions on inputs use D's fixed-prescription algorithm. Enumeration of all square matrices followed by invertibility tests gives the stated bound.

Thus for fixed $q$ the algorithm is polynomial whenever $\sum_s r_s^2=O(\log N)$, even with many maps and singular slices. This gives no polynomial bound for unrestricted square tensors. The construction uses the finite field explicitly and does not solve the complex orbit problem.

### Limits of transfer to arithmetic problems.

Three elementary tests explain why changing fields loses key information. Over $\mathbb{F}_7$, $\xi=c=3$ and $G=1$ satisfy $\xi^3+\xi=c^2G^6$ although $G\ne0$. Thus the cubic equation alone cannot enforce vanishing uniformly over finite fields. In characteristic $\ell$, adding $\ell$ copies of $ww^T$ leaves any sum unchanged even when $w$ lies outside its range. A positivity argument forcing summands into the range therefore fails. Finally the determinant of two freely varying columns can vanish, whereas the determinant of a comparison is always a unit. These observations limit direct translations of the projective, separability and embedding arguments. They make no claim about the original rational or topological problems.
