# Sharp arithmetic costs for concise tensors with a cyclic slice

*Written arguments for review. No claim of priority or machine verification.*

## 1. The scope of the result

[David Ganz, Complex Tensor Border Rank Is NP-Hard, §19.6](https://hexagonmath.org/pdf/2612.02001v1) asks about concise cubic tensors in the diagonal orbit closure and the complexity of positive certificates. We treat the stratum admitting an invertible slice and a cyclic normalized slice. We determine exact local implementation costs, even against witnesses in which **every** factor and slice is allowed to move.

Commutativity and cyclic matrices have a substantial literature. Compare [Jelisiejew, Landsberg and Pal](https://arxiv.org/abs/2205.05713) for minimal border rank and [Ganesh, Koiran and Oliveira, §§2 and 4](https://arxiv.org/abs/2608.10179) for 1-regular matrices and polynomial degeneration bounds. The cost here measures the largest pole of an individual simple summand at prescribed precision, and the Smith factors of its normalized basis matrix. It differs from the degree of the tensor-valued polynomial after summing, and from an unrestricted bit complexity lower bound.

Let $n\ge2$. A cubic tensor is a list of $n$ matrices of size $n$ by $n$. Concise means its three flattening ranks are $n$. A slice means a linear combination of the listed matrices. A matrix $A$ is cyclic when its minimal polynomial has degree $n$, equivalently when each eigenvalue has one Jordan block over an algebraic closure. For a cyclic matrix put

$$
T_A=(I,A,A^2,\ldots,A^{n-1}).
$$

It is concise by the identity slice and the independence of the powers.

**Complex decision.** Suppose a concise complex tensor has slices $E,B$ with $E$ invertible and $A=BE^{-1}$ cyclic. Its border rank is $n$ exactly when the normalized matrices $M_i E^{-1}$ commute with $A$. In that case it is equivalent by invertible basis changes to $T_A$.

Indeed, in a decomposition with $n$ summands an invertible slice forces both lists of matrix factors to be bases and all coefficients in that slice nonzero. Right normalization by the slice makes every matrix diagonal in a common basis. The commutation equations persist in the closure, by clearing denominators on the open set where $E$ is invertible. Conversely a commuting matrix is a polynomial in $A$, because its value on a cyclic vector determines it. Conciseness then makes the normalized space the whole power span. Approximate $A$ by simple-spectrum matrices and take their powers. Spectral projectors yield a decomposition of length $n$. The flattening lower bound completes the proof. In particular this tests the diagonal orbit closure, since length-$n$ sums with all three lists of vectors independent are dense in all length-$n$ sums.

**Finding the slices.** On this promise the decision test is deterministic polynomial bit time for rational inputs, even without supplying $E,B$. Put $M(t)=\sum_{i=0}^{n-1}t^i M_i$. Try $E=M(t)$ at integers from zero through $n(n-1)$, stopping at an invertible choice. For a positive instance the normalized space in the preceding paragraph is a polynomial algebra in one matrix. In a triangularizing basis its determinant is a product of nonzero linear forms in the original slice variables, up to a constant. Each form on the trial curve is a nonzero univariate polynomial of degree at most $n-1$. Thus some trial works. Changing to any other invertible normalizer leaves the same normalized algebra, since it amounts to multiplying by an invertible member with inverse in that algebra.

Try $B=M(t)$ at integers from zero through $(n-1)(\binom n2+n)$. In the polynomial algebra a member $f(A)$ is cyclic if the values on distinct eigenvalues are distinct and $f'$ does not vanish at eigenvalues whose block has size greater than one. Here each eigenvalue has just one block. The derivative condition preserves its size by the nilpotent expansion on that block. The forbidden equalities are at most $\binom n2+n$ proper linear hyperplanes, as witnessed by $f(x)=x$. The same curve argument therefore succeeds on all positive instances of the promise. Test cyclicity by independence of the first $n$ powers and check the commutators. Failure to find the pair rejects only **under the promise**. Off the promise a search miss is inconclusive. There are polynomially many exact linear algebra tests with polynomial bit lengths by determinant bounds and the polynomial degree of the powers. The two trial indices give a short positive certificate requiring no algebraic root data.

## 2. How an arbitrary short witness determines a Vandermonde matrix

Let $\mathcal O$ be a discrete valuation ring with fraction field $F$, uniformizer $\pi$ and valuation $v(\pi)=1$. Take $A$ integral and cyclic after reduction modulo $\pi$. A precision-$h$ witness, $h\ge1$, consists of $n$ simple tensors over $F$ whose **sum** is integral and congruent to $T_A$ modulo $\pi^h$. The cost is the least $D\ge0$ such that multiplying each entire summand by $\pi^D$ makes it integral. Also form the matrix $X$ of the first-mode vectors, scaling each separately to be primitive integral, meaning its entries generate the unit ideal. These scalings are unique up to units.

**Lemma.** The first two slices of the sum, denoted by $E,B$, give $C=BE^{-1}\equiv A\bmod \pi^h$. Its eigenvalues $\lambda_i$ are distinct elements of $\mathcal O$. Up to integral invertible row and column operations, $X$ is the Vandermonde matrix with columns $(1,\lambda_i,\ldots,\lambda_i^{n-1})^{\mathsf{T}}$. The cost is exactly

$$
D=\max_i\sum_{j\ne i} v(\lambda_i-\lambda_j).
$$

**Proof.** Normalization as in §1 diagonalizes $C$ over $F$. Its eigenvalues are integral because its characteristic polynomial is monic integral. Choose a row $\ell$ cyclic for the reduction, so the rows $\ell C^j$, $0\le j<n$, form an invertible matrix over $\mathcal O$. This proves cyclicity over $F$ and hence distinct eigenvalues. Applying the row matrix to each primitive eigenvector gives the asserted Vandermonde column times a unit. In particular $X$ is invertible over $F$.

The contribution of summand $i$ to $E$ equals the $i$-th spectral projector of $C$ times $E$. That projector is

$$
\operatorname{adj}(\lambda_i I-C)\bigg/\prod_{j\ne i}(\lambda_i-\lambda_j).
$$

This identity follows in an eigenbasis. The numerator has a unit entry because the reduction of $\lambda_i I-C$ has rank $n-1$ by cyclicity. Right multiplication by $E$ preserves the minimum entry valuation. Each other slice contribution is an integral multiple of this first one since its ratio is an eigenvalue of the corresponding normalized integral matrix. Hence the first slice already shows the exact pole. $\square$

**Converse.** Any distinct integral $\lambda_i$ whose monic product polynomial agrees with the characteristic polynomial of $A$ modulo $\pi^h$ gives such a witness. In the cyclic row basis for $A$, its matrix is companion with the coefficients in the last row. Replace those coefficients by the new ones and conjugate back. The new matrix $C$ is congruent to $A$, and the spectral decomposition of $T_C$ suffices.

**Smith rule.** Order the nodes greedily, choosing at each step a remaining node that minimizes the sum of valuations of differences from previously chosen nodes. The first choice is arbitrary and its sum is zero. These successive sums are the Smith exponents of $X$ in increasing order. Indeed use the monic Newton polynomials $\prod_{i<j}(x-\lambda_i)$ for the rows. This is an integral triangular change. Row $j$ vanishes before column $j$ and its diagonal entry divides every later entry by the greedy rule. The successive valuations are nondecreasing. Dividing out the row factors leaves an upper triangular matrix with unit diagonal, proving the assertion.

## 3. Optimal formal witnesses

Work over $K[[t]]$ for a characteristic-zero field $K$ and a constant cyclic $A$ over $K$. Write $m_\alpha$ for the multiplicities of the distinct roots of its characteristic polynomial.

**Field requirement.** A length-$n$ witness at precision one exists exactly when the polynomial splits over $K$. Necessity follows by reducing the nodes of §2. For sufficiency replace each root by distinct points $\alpha+t u_i$ with $u_i\in K$ and use the converse. This also gives witnesses at arbitrary precision by replacing $t$ by $t^h$.

For example, the companion of $x^n-x-1$ over the rationals gives a tensor whose entries in the listed powers are zero or one. Indeed powers through $n-1$ reduce only monomials of degree at most $2n-2$ and require at most one application of $x^n=x+1$. Its least common number field for all the ordered Laurent summands has degree $n!$, by the splitting-field theorem of Nart and Vila and independently Osada, as explained by [Keith Conrad](https://kconrad.math.uconn.edu/blurbs/gradnumthy/galoisselmerpoly.pdf). The polynomial is separable, so even an exact decomposition is possible over that field. This requirement applies to an explicit common coefficient field, and does not rule out compressed certificates such as §1.

**Optimal costs.** For a packet of multiplicity $m=m_\alpha$ put

$$
e_m=\lceil h/m\rceil\quad(K=\mathbb C),\qquad
e_m=\lceil h/2\rceil\quad(K\text{ formally real, polynomial split}).
$$

The minimum cost among all precision-$h$ witnesses equals $\max_\alpha (m_\alpha-1)e_{m_\alpha}$. The simultaneously least Smith exponents, component by component after sorting, are the sorted union of the lists

$$
0,e_m,2e_m,\ldots,(m-1)e_m.
$$

First, within each residue packet the monic product in the shifted variable $x-\alpha$ is congruent to $(x-\alpha)^m$ modulo $t^h$. Indeed the distinct packet factors are coprime at zero. If the congruence holds modulo $t^j$, compare the coefficient of $t^j$ in the full product modulo each packet factor. All other first-order changes disappear, and the remaining multiplier is invertible modulo that factor. The correction has degree less than $m$, so it vanishes for $j<h$.

Each shifted root therefore has valuation at least $\lceil h/m\rceil$ by substituting it in the shifted polynomial. In a formally real field the sum of squares of shifted roots is zero modulo $t^h$ by the first two elementary symmetric functions. Lowest square terms cannot cancel. Hence each shifted root has valuation at least $\lceil h/2\rceil$. These bounds imply the lower costs by §2. They also imply the Smith bounds by applying the greedy rule within each packet, since differences across packets are units.

For complex coefficients choose shifts $t^{e_m}$ times all $m$-th roots of unity. Over a formally real field choose $t^{e_m}$ times distinct rational constants of sum zero. Both constructions meet the congruence and all pairwise differences within each nonsingleton packet have valuation exactly $e_m$. This proves simultaneous attainment.

## 4. The exact arithmetic problem at a finite prime

Now let $A$ be the nilpotent Jordan block of size $m\ge2$, $F=\mathbb Q_p$ and $p>m$. The target $T_A$ is binary. The following finite optimization computes both the least pole cost and the best two-site local score of the primitive witness basis $X$ at any prescribed scale. It does not impose a special shape on the approximating factors.

For $e=\lceil h/m\rceil,\ldots,\lceil h/2\rceil$ write $d_e=\lfloor(h-1)/e\rfloor$. Consider nonnegative integer counts $c_z$ indexed by residues $z\in\mathbb F_p$ such that

$$
\sum_z c_z=m,\qquad c_0<m,\qquad
\sum_z c_z z^j=0\ \text{in }\mathbb F_p\quad(1\le j\le d_e).
$$

Stop at the least feasible $e$ and denote this value by $e_*$. Such an $e$ exists by choosing distinct symmetric residues of sum zero, including zero only when needed. For each feasible count vector at $e_*$ let $\rho_1,\ldots,\rho_m$ be the sorted union of the lists $0,\ldots,c_z-1$ for nonempty classes.

**Theorem.** The minimum pole cost is

$$
(m-1)e_*+\min_c(\max_z c_z-1).
$$

The minimum two-site local log loss of $X$ at unit separation and scale $\lambda>0$ is

$$
\log m-\log\left(\max_c\sum_{j=1}^m p^{-\lambda((j-1)e_*+\rho_j)}\right).
$$

The formulas optimize separately, with no claim the same profile optimizes both. Here the local value is given by the matrix direct-sum and integral change-of-basis rules in [Simultaneous adelic comparison and arithmetic tensor geometry, §1](https://github.com/openai/math/blob/main/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/paper.pdf). Explicitly, for a full rank matrix with Smith exponents $s_j$, its geometric value is $\log m$ and its finite-place value is $\log\sum_j p^{-\lambda s_j}$. This is an elementary expression independent of the general adelic inequality. The constructions below can use rational nodes by truncating sufficiently many digits.

**Necessity.** For a witness write $e$ for the least valuation of any node. It is finite since the nodes are distinct. The congruence of the product polynomial to $x^m$ gives $e\ge\lceil h/m\rceil$. Divide all nodes by $p^e$ and let $c_z$ count their residues. Newton's identities give the displayed moment conditions since the original power sums through degree $m$ are divisible by $p^h$. In particular $e\ge e_*$. Every pair costs at least $e$, and pairs in the same class cost at least $e+1$. Thus the maximum individual pole is at least $(m-1)e+\max_z c_z-1$.

In the greedy Smith ordering the $j$-th valuation is $(j-1)e$ plus the minimum extra charge beyond $e$ for each prior difference. These extra charges are nondecreasing by the greedy rule applied to the divided nodes. If the $j$-th extra charge is $b$, among the first $j$ choices at most $b+1$ are in any one residue class. Indeed the last choice from that class costs at least the number already chosen there. Thus $j\le\sum_z\min(c_z,b+1)$, so $b\ge\rho_j$. A later feasible $e>e_*$ cannot improve either bound. For the Smith list use $\rho_j\le j-1$, and for the pole use $\max_z c_z-1\le m-1$.

**Lifting a profile.** Fix a feasible vector, put $d=d_e$ and let $s$ be the number of occupied nonzero residues. Then $s>d$. Otherwise the first $s$ power equations give an invertible Vandermonde system after absorbing a factor of each nonzero residue into its count. This would force its count to vanish modulo $p$, impossible since $0<c_z\le m<p$.

For each occupied class prescribe nodes after division of the form

$$
u_{z,i}=b_z+p i,\quad 0\le i<c_z,\qquad b_z\equiv z\pmod p.
$$

Move the centers $b_z$ at any $d$ occupied nonzero residues so the first $d$ power sums vanish modulo $p^h$. Their Jacobian in these centers has entries $j c_z z^{j-1}$ modulo $p$ and is invertible by Vandermonde and $p>m$. Starting with the given residues, correct from modulus $p^a$ to $p^{a+1}$ by adding $p^a$ times the solution of the corresponding linear system modulo $p$. This proves the lift directly, including the vacuous case $d=0$.

Multiply the nodes by $p^e$. Powers beyond $d$ already vanish modulo $p^h$, so all power sums through degree $m$ vanish there. Newton's identities in the reverse direction give the desired polynomial congruence because $1,\ldots,m$ are units. Within each class differences have valuation exactly $e+1$, and between classes exactly $e$. The greedy rule now charges the number of previous selections in the class as its extra cost, taking the least available such number. This realizes the sorted list $\rho_j$ and attains the pole bound for each profile. Apply the converse of §2. $\square$

**Examples.** For $m=3$ and $p>3$ the optimum is $2\lceil h/3\rceil$ if $p\equiv1\bmod3$, and $2\lceil h/2\rceil$ if $p\equiv2\bmod3$. In the first case three distinct cube roots of unity solve the first two moments. In the second case a nontrivial triple solving both would give a split polynomial $x^3-c$ with $c\ne0$, impossible since cubing is bijective. Distinct residues $0,1,-1$ suffice at the second bound.

**An infinite family with a forced collision.** For every prime $p\ge7$, take $m=p-2$ and $h=3$. Then $e_*=1$ but the optimal pole is $m$, one higher than the complex answer. The least Smith list is $0,1,\ldots,m-2,m$.

Indeed all residues together have zero first and second moments. A subset missing just two residues cannot have that property, since the omitted pair would be additive inverses with vanishing sum of squares, forcing both to be zero. To attain the next bound, remove $1,2,-2/3$ from the whole field and insert an extra copy of their sum $7/3$. The three removed residues are distinct and none is $7/3$ for $p\ge7$. Their pairwise products sum to zero, so their squares sum to the square of their sum. Both moment conditions hold and there is just one double class. This realizes the stated costs by the theorem. Every feasible profile at $e=1$ has a repetition, giving an extra unit on at least the last Smith exponent.

The question answered is restricted to cyclic normalized slices for §1 and the stated valuation regimes thereafter. Nothing here classifies concise tensors having no invertible slice, or even all commutative slice algebras. A pole bound is not a polynomial-size certificate theorem for general border rank.
