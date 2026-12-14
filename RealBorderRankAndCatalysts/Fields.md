# Tensor restrictions that hold over every completion and require exponential catalysts over the rationals

For every $n\ge 2$ there are three-factor tensors $S,T$ with **entries in $\{-1,0,1\}$ and all mode dimensions $O(n^2)$** and the following properties. We group corresponding factors when taking powers. A restriction is an application of one linear map in each mode. The support dimensions are the three flattening ranks.

* There is a restriction $S\to T$ over $\mathbb R$, over $\mathbb Z_p$ and $\mathbb Q_p$ for every prime $p$, and over every finite commutative ring with identity.
* Over $\mathbb Q$, for every $a\ge 1$, the simultaneous minimum support dimensions of a nonzero tensor $C$ satisfying
  $$
      S^{\otimes a}\otimes C\longrightarrow T^{\otimes a}\otimes C
  $$
  are $(D,D,D)$, where **$D=2^{2n-3}$**. One $C$ works for all powers. In particular no uncatalysed positive power converts.
* The source is diagonal of some size $r$. Over every completion the rank of $T^{\otimes a}$ is exactly $r^a$. Over $\mathbb Q$ it exceeds $r^a$ for every positive $a$, and for $a=1$ it is exactly $r+1$. Its asymptotic rank over $\mathbb Q$ is nevertheless $r$.

These are unconditional existence statements. The construction uses all $2n$ positive integers at distances $1,\ldots,n$ on both sides of an integer $N>n$. For every $n$ an entire arithmetic progression of centers works if arbitrary integer entries are allowed, and a representative can be chosen to give the stated three-entry alphabet. The adjacent case of effective abc specified below also gives the canonical choice $N=n!$ for all $n>20\,971\,520+L$. Only this last choice uses abc.

The proof below is mathematical. The accompanying Lean proofs establish the progression construction unconditionally, and the private primes and weighted power criterion at factorial centers under the stated input.

## The arithmetic

Write $m=2n$ and list the integers as $x_1,\ldots,x_m$. We require each $x_i$ to have a prime factor of multiplicity one exceeding $2n$. Such a prime cannot divide any other $x_j$ because their nonzero difference has absolute value at most $2n$. Given distinct primes $p_i>2n$, impose $x_i\equiv p_i\bmod p_i^2$. These are compatible congruences on $N$ by the Chinese remainder theorem. Taking sufficiently large representatives gives the asserted progression.

For the factorial choice put $R(a)=\prod_{p\mid a}p$, over primes. Assume that for positive adjacent $a,b$,
$$
 \max(a,b)^3\le 2^L (R(a)R(b))^4.
$$
This follows mathematically from [OpenAI, *The abc conjecture*, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/paper.pdf) at $\varepsilon=1/3$, taking $2^L$ at least the cube of the stated threshold. The Lean proof takes the displayed bound as a hypothesis.

In fact one can avoid the prime factors of any specified $1\le d\le 2^n$. Write $x=n!\pm h=hb$, $a=n!/h$ with $1\le h\le n$. Let $P(t)$ be the product of the primes up to $t$. We have $P(t)\le4^t$. For completeness, induct on $t$. For even $t=2u>2$ use $P(t)=P(t-1)$. For $t=2u+1$ with $u\ge1$, primes above $u+1$ up to $t$ divide $\binom{2u+1}{u}\le 2^{2u}$ since the two central coefficients coincide. Multiply by the induction bound at $u+1$. The cases $t\le2$ are immediate.

If no desired prime exists then $R(b)^2\mid bP(2n)d$. Indeed every prime occurring just once in $b$ either divides $P(2n)d$ or persists with that multiplicity in $x$ and gives the required prime. Write $M=\max(a,b)$. Since $R(a)\le P(n)$, cancellation of $M^2$ in the abc bound gives
$$
 n!=ha\le h\,2^L4^{4n}(P(2n)d)^2\le 2^{19n+L}.
$$
But $n!\ge(2^{20})^{n-2^{20}}>2^{19n+L}$ under the stated cutoff. This proves the private-prime assertion. Consequently, for arbitrary nonnegative exponents, the valuation of $\prod_i x_i^{e_i}$ at the private prime for $i$ is $e_i$. The product is a $k$th power for $k\ge1$ exactly when all these exponents are divisible by $k$.

In particular the $x_i$ are independent modulo rational squares. Thus
$$
 K=\mathbb Q(\sqrt{x_1},\ldots,\sqrt{x_m}),\qquad [K : \mathbb Q]=2^m .
$$
To see this by induction, the intermediate field has the squarefree monomials in the previous roots as a basis with distinct sign characters. A square root of the next integer in this field would be an eigenvector for every sign change, hence a rational multiple of one such monomial. This contradicts independence. Each quadratic step therefore doubles the degree and allows both signs independently.

## Hiding exactly three square classes

Consider the following system with three shared unknowns $B_1,B_2,B_3$. Each row has its own $y_i$ and three bits $e_{ij}$.
$$
 e_{ij}^2=e_{ij},\qquad
 x_i=y_i^2\prod_{j=1}^3\big(1+e_{ij}(B_j-1)\big).
$$

Over $\mathbb R$ take the positive roots with all bits zero. Over $\mathbb Q_p$ the square-class group has dimension at most three over $\mathbb F_2$. Indeed the valuation contributes one bit. For odd $p$, unit residues modulo $p$ contribute one bit, since a nonzero square root lifts one digit at a time using its invertible derivative. For $p=2$, odd units are squares exactly when they are $1$ modulo $8$. Starting with an odd solution modulo $2^s$ for $s\ge3$, changing the root by $2^{s-1}$ toggles the next square digit. The successive choices converge. Thus residue classes modulo $8$ contribute only two bits. Choose the $B_j$ to be $p$ itself and unit representatives for generators of the unit classes, padding by ones. Express each $x_i$ in those classes. The exponent chosen for $p$ is the parity of its valuation, so after division by the chosen product the remaining square has nonnegative valuation. Its square root belongs to $\mathbb Z_p$. Thus the points are integral at each finite place. Reduction modulo prime powers and the Chinese remainder theorem give a point over every $\mathbb Z/q\mathbb Z$ for $q\ge2$, and hence over any commutative ring of positive characteristic by its structure map. The zero ring is immediate.

If a finite extension $F/\mathbb Q$ contains a solution, then $F(\sqrt{B_1},\sqrt{B_2},\sqrt{B_3})$ contains $K$ and has degree at most eight over $F$. Therefore $2^{m-3}\mid [F : \mathbb Q]$. Equality is attained by taking $B_j=x_j$ for $j\le3$ and adjoining the remaining square roots. In the first three rows use the corresponding single bit and $y_i=1$. This proves the sharp degree claim.

More generally, replacing three by $b$ shared classes for $0\le b\le m$ gives exact degree $2^{m-b}$ by the same argument. With $b=0$ the global degree is $4^n$ and all local degrees are at most eight. When $16\mid N$ and $n\ge5$, the shifts by $2,3,5$ exhibit three independent classes over $\mathbb Q_2$ by valuation and odd residues, so the local bound eight is attained.

## A sparse tensor construction

Here are the details of the transfer to tensor restrictions. They also verify the size bound. Present the three-class system by quadratic equations with $O(m)$ variables, equations and nonzero terms, by recording intermediate products as separate variables. Let $I$ index the variables together with a symbol $u$ for one. Homogenize each equation to degree two with $u$, then replace each monomial $z_i z_j$ by a matrix coordinate $H_{ij}$. Add equations $H_{ij}=H_{ji}$ for all unordered distinct pairs in $I$. Write the resulting forms as $\sum_{ij}b_{hij}H_{ij}$ indexed by $h\in J$.

We can keep the coefficients in $\{-1,0,1\}$ without changing these size estimates. First choose the primes of the progression at most $16n^3$. To justify this, set $t=8n^3$. The central binomial coefficient $\binom{2t}{t}=\prod_{j=1}^t(t+j)/j$ is at least $2^t$. The exponent of $p$ in it is the sum over $k\ge1$ of $\lfloor2t/p^k\rfloor-2\lfloor t/p^k\rfloor$, by counting multiples of prime powers in the factorials. Each summand is zero or one, so the full contribution of each prime is at most $2t$. Hence
$$
 \pi(2t)\ge t/\log_2(2t)\ge4n,
$$
using $\log_2(2t)=4+3\log_2 n\le 3n+1\le2n^2$. At least $2n$ primes in this range exceed $2n$. Take the representative $N$ between $M$ and $2M-1$ for $M=\prod_i p_i^2\le(16n^3)^{4n}\le n^{28n}$. For the factorial alternative we already have $N\le n^n$.

Generate constants $0,1,\ldots,n$ in fresh variables by starting at zero and adding one at each step. Generate the chosen $N$ by Horner evaluation of its $O(n)$ digits in base $n$, each step using a fresh variable for the previous value times the base plus the digit. Express every $x_i$ as that final variable plus or minus one of the generated constants. Use fresh intermediate variables for $y_i^2$, for the factors $1+e_{ij}B_j-e_{ij}$ and for successive products. The resulting equations have coefficients in $\{-1,0,1\}$ with distinct monomials in each equation. They force the intended constants over every ring, including after reduction. For arbitrary larger centers one can instead use $x_i$ directly as an integer coefficient.

Use square matrices on the disjoint indices $\{0\},I,J$. Put $J_{ij}=\{h:b_{hij}\ne0\}$. Use the following list of slices, with $E_{ij}$ the matrix units.

1. $D_0=E_{00}+E_{u0}+E_{0u}$, and $E_{i0},E_{0i}$ for $i\in I\setminus\{u\}$.
2. For every $i,j\in I$ take
   $$
   P_{ij}=\Big(e_i+\sum_{h\in J_{ij}}e_h\Big)
          \Big(e_j-\sum_{h\in J_{ij}}b_{hij}e_h\Big)^{\mathsf T}.
   $$
3. Include once each unit in the support of these $P_{ij}$ touching $J$, except the diagonal units $E_{hh}$.

The list is independent by looking first at $00$, the free entries on its row and column, and $I^2$. Write $r$ for its length and $\mathcal H$ for its span. The symmetry relations contribute at most one occurrence per ordered pair, and the original forms have $O(m)$ occurrences in total. Hence $\sum_{ij}(1+|J_{ij}|)^2=O(m^2)$, bounding the list length. The matrix dimensions are $O(m^2)$ as well. With the small coefficients above, the two vectors defining each $P_{ij}$ have entries in $\{-1,0,1\}$, so all tensor entries do too.

Every $H\in\mathcal H$ satisfies
$$
 H_{u0}=H_{0u}=H_{00},\qquad H_{h0}=H_{0h}=0,\qquad
 H_{hh}=-\sum_{ij}b_{hij}H_{ij}.
$$
For a point of the system, take the vector with entries $1$ at $0,u$, the variable values at their indices and zeros at $J$. Its outer square lies in $\mathcal H$ and has coefficient one at $D_0$. Indeed first match the $I^2$ entries with the $P_{ij}$. All slack diagonals vanish by the equations and the extra units remove the remaining unwanted entries. Replacing $D_0$ by this square gives a rank-one basis.

Let $S$ be the diagonal tensor of size $r$ and let $T$ have the displayed list as third-mode slices. A rank-one basis of the slice space gives a restriction $S\to T$ by mapping each pair of basis vectors to the respective factors, then changing the slice basis on the third mode. These formulas also work over commutative rings since replacing the first slice uses a shear with diagonal one. This proves all the asserted local and finite-ring conversions. Over any field the flattening gives the lower bound $r^a$ for the rank of $T^{\otimes a}$. Since $D_0$ has rank two, $T$ has rank at most $r+1$.

## Why no smaller catalyst works at any power

For the upper bound take the field $F$ of degree $D$ constructed above and its multiplication tensor $M_F\in F\otimes F^*\otimes F^*$ over $\mathbb Q$. All its support dimensions equal $D$ by the unit and faithfulness of multiplication. The restriction exists over $F$ at every power. Replace entries in its three maps by multiplication matrices $L_c$ in the first mode and their transposes in the other two. This gives the required rational restriction with $M_F$ returned intact because
$$
 (L_a\otimes L_b^{\mathsf T}\otimes L_c^{\mathsf T})M_F
   =(L_{abc}\otimes 1\otimes 1)M_F,
$$
as seen by evaluating multiplication on two inputs.

Conversely let $P$ be the third slice space of a working rational catalyst, and $s$ the minimum rank of a nonzero matrix in $P$. Reusing the returned catalyst gives conversion for every multiple $A$ of the working power. Choose $A\ge s^2$. The first two maps send the source slice space, a direct sum of $r^A$ diagonal copies of $P$, onto $\mathcal H^{\otimes A}\otimes P$. Indeed the image contains this target space by the third map and their dimensions agree.

Take the span $P_0$ of rank-$s$ matrices in $P$. The image of the corresponding diagonal copies of $P_0$ is precisely $\mathcal H^{\otimes A}\otimes P_0$. Each single-block rank-$s$ generator maps to a matrix of rank at most $s$, so each block belongs to $P_0$. Intersect with the target slice space and use equality of dimensions. Projection to the block at the all-zero row and column maps this target subspace onto $P_0$, using $D_0^{\otimes A}$. Thus one generator has image $Y$ with nonzero pivot block $p$, and $\operatorname{rank}Y=\operatorname{rank}p=s$.

Compress all blocks by the same row and column maps taking $p$ to $I_s$, using an invertible minor. Write $P'$ for the compressed slice space, so $\dim P'\le\dim P$. The compressed matrix $Z$ still has rank $s$, so block elimination gives
$$
 Z_{\alpha\beta}=R_\alpha Q_\beta,\qquad
 R_\alpha=Z_{\alpha\mathbf 0},\quad Q_\beta=Z_{\mathbf 0\beta},
 \qquad R_{\mathbf 0}=Q_{\mathbf 0}=I_s .
$$
All blocks belong to $P'$ and obey the displayed linear slice identities in each position with other indices fixed. In the row and column factors, a slack letter forces zero and a letter $u$ may be replaced by $0$. Thus all slack diagonals vanish, and all linear forms, including symmetry, vanish on the blocks.

In a single position $t$, keeping the other indices zero, symmetry between $i$ and $u$ identifies the two factors corresponding to a variable $i$. Denote their common matrix by $X_i^{(t)}$. Symmetry between $i$ and $j$ says these matrices commute at this position. The other forms say they solve the quadratic system with $I_s$ for one. Further, when a row word $\alpha$ contains $i$ at $t$, the block with zero column can be computed by inserting $u$ in the column at $t$, exchanging $i,u$ by symmetry, and erasing the row letter $u$. Thus
$$
 R_\alpha=R_{\alpha\text{ with position }t\text{ reset to }0}\,X_i^{(t)} .
$$

Let $W_j$ span ordered products choosing one variable or the identity at each of the first $j$ positions. The preceding formula puts every $W_j$ in $P'$. Since these spaces increase from dimension one and lie in $s$ by $s$ matrices, $W_{j-1}=W_j$ for some $1\le j\le A$. Hence $W_{j-1}$ contains the commutative unital algebra $B$ generated by the matrices at $j$, by stability under right multiplication.

Each simple factor in a composition series of the $B$-module $\mathbb Q^s$ is a residue field of $B$. The matrices reduce to a solution over this field, whose degree is divisible by $D$ by the arithmetic argument. Consequently $D\mid s$. Also $\dim P\ge\dim B\ge D$ by taking any such residue field. The first two supports both have dimension at least $s$ since they support a matrix of that rank. The third has dimension $\dim P$. This proves all three lower bounds simultaneously.

Taking a scalar catalyst rules out ordinary restriction over $\mathbb Q$ at every positive power. A rank decomposition of length $r^a$ would give exactly such a restriction from the diagonal source power, proving the strict inequalities. Finally, contracting the returned catalyst to a nonzero scalar by three linear forms gives
$$
 r^a\le\operatorname{rank}_{\mathbb Q}(T^{\otimes a})
 \le r^a\operatorname{rank}_{\mathbb Q}(M_F).
$$
The factor on the right is independent of $a$. Taking $a$th roots gives the asserted asymptotic rank.
