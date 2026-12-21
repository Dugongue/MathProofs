# Mixing alternating proofs with global linear consequences along a computation

A long computation can be partly explained by branching proofs and partly by cancellation. Here the two resources may be exchanged at **every time**, even if neither method can explain the output on its own. The expression for a state may depend on which short proofs exist on that input. A second calculation allows arbitrary linear combinations across the entire computation.

Fix $s=n^d$, $d\ge1$, and $\lambda=\lceil\log_2(n+2)\rceil$. There is one deterministic $O(s)$-space language complete for PSPACE under logspace many-one reductions with the following property. Fix any polynomial exponents for the parameters below. Except on a padding set of at most $2^{\sqrt n}$ strings and $O(s)$ additional strings per length, **no sound explanation of the following forms reaches the correct answer**, for all sufficiently large lengths. The additional exceptional set may depend on the fixed rules, program and advice, as specified below.

## 1. Local truth available to both calculations

A logspace-uniform program has $W$ Boolean registers, polynomially many, with polynomially many steps $T$. Each step replaces one register by a NAND, constant or copy, leaving the others unchanged. Inputs may determine initial values and instructions. Use any polynomial degrees, fixed per program. The output is register one at the end. Write $x_t$ for the state at time $t$. The program decides the language, with at most $s$ advice bits. This includes polynomial-time machines by the usual local tableau using fresh registers for gates.

Use any fixed system of sound rules on facts of $b=O(\lambda)$ bits. Each rule has zero, one or two premises. The legality test uses $o(s)$ space, and may inspect the program, input and advice. Every derived fact is true on the actual run. A fact can name a linear identity at any one time, including identities of products of bits, or an arbitrary auxiliary assertion. For instance the rules can contain all valid elementary implications of a gate and allow either propagating its value or deducing that a product vanishes when one factor vanishes. No algorithm for checking soundness of arbitrary rules is assumed.

Make available every fact proved with a cache of $h$ facts over $2^p$ rounds, $p=O(\lambda)$. Each round replaces the cache by facts having proof trees of Strahler rank at most $r$ from the previous cache, initially empty. One final such tree proves the requested fact. Leaves have rank zero, unary nodes inherit rank, binary nodes use the maximum child rank plus one only for equal ranks. Use

$$
 h=r=\lfloor c s/\lambda^2\rfloor
$$

for sufficiently small fixed rational $c>0$ depending on the program bounds. Each requested fact may have an entirely different cache history.

A deterministic simulator answers these fact queries in space $O(s)$. For a fixed cache and rank, follow a path from the goal to an axiom or cached fact. Allow unary descent, and allow binary descent to one child if the other child admits a proof at the next lower rank. For rank zero prohibit binary descent. This is exact by following the larger child and conversely by assembling the path backwards. A simple path uses at most $2^b$ vertices. Split reachability at a midpoint, trying all possible midpoint names recursively, using $O(b^2)$ bits per rank by [Savitch's algorithm](https://www.cl.cam.ac.uk/teaching/0607/Complexity/lecture11.pdf). At the bottom of a path recursion test one arc at a time. Outside this procedure split a path of caches by the same method, checking cache adjacency fact by fact. The total space is

$$
 O((p+1)(hb+1)+(r+1)b^2)+o(s).
$$

Only one rule test runs at a time. In particular the available facts may be enumerated repeatedly without storing the collection.

## 2. Interleaving at full degree scale

Work modulo any $2\le m\le 2^{\lfloor s/\lambda^2\rfloor}$. Put $D=\lfloor c s/\lambda^2\rfloor$. After Boolean multilinear reduction use all monomials in the state registers of degree at most $D$ as coordinates. Include the constant one. At each backward step substitute the actual instruction in each coordinate. Degrees are at most $D+1$ since only one variable changes. For any resulting monomial one may use an available fact replacing its value at that time by a linear combination of coordinates. The meaning of a fact, including the replacement coefficients for the specified modulus, must be retrievable one entry at a time in $o(s)$ space, with soundness for each modulus where applicable. A zero bit can thus erase every product containing it. Use a fixed deterministic selection among applicable replacements, for instance the first in fact order, and retain unreplaced terms. Choose once per time and monomial, independently of coefficients.

Split the resulting linear map into $P_t$ retaining degrees at most $D$ and $E_t$ retaining degree $D+1$. With $e$ the output monomial require

$$
 E_t P_{t+1}\cdots P_T e=0 \quad (1\le t\le T).
$$

The identity is checked **after** aggregation, so many uses of an unresolved monomial may cancel. Only equality at the actual states is needed. Backward induction on the evaluation of the linear forms shows that $P_1\cdots P_T e$ evaluated at the known initial state gives the true answer. Empty lists of local deductions recover ordinary unrestricted-state degree truncation.

All tests and the final evaluation are possible in $O(s)$ space. Compute one matrix product entry by binary recursion on the step interval, summing over intermediate monomials. The $O(\log T+1)$ frames each use $O((D+1)\log(W+2)+\log m+\log(T+2))$ bits. At the base a bounded number of terms per substitution suffices, followed by fact searches for the requested entry. Their workspace is added once. Try all moduli sequentially.

In particular, for an exact solver on the hard inputs, every modulus must leave an uncanceled degree $D+1$ obstruction **even after** the chosen proof substitutions. The fact systems, not individual proofs, must be fixed in advance. This does not quantify over arbitrary input-specific choices of replacement policies.

## 3. Arbitrary global cancellations at a smaller degree scale

Use $\mathbb F_2$ and now put $K=\lfloor c\sqrt{s}/\lambda\rfloor$. Use one coordinate per multilinear monomial of degree at most $K$ in **all** register-time pairs together. Permit the following equations as zero linear forms.

* Initial values and local equations of each update, including untouched wires.
* Any available fact asserting a polynomial identity on the actual trajectory, with coefficients accessible as above.
* Any monomial multiple of these identities that remains of degree at most $K$ after Boolean reduction. Use base identities of degree at most $K$ and multipliers of degree at most $K$.

The explanation succeeds if the final output minus a proposed Boolean value belongs to the span. All combinations are allowed, without a prescribed order or coefficient algorithm. This is a bounded static linear proof, not an iteration that multiplies arbitrary derived equations. Even for a product, each coefficient can be computed by streaming the base monomials and checking the union of supports. Rows exceeding the degree bound can be discarded by streaming coefficients through degree $2K$. Enumeration uses at most $2^{O(K\log((T+1)(W+1))+b)}$ indices.

Here is a deterministic rank test for an implicit rectangular matrix $M$ with dimensions at most $N$. Form the symmetric block matrix with zero diagonal blocks and $M,M^\top$ off diagonal. Multiply on the left by the diagonal with entries $z^i$ in position $i$ starting at one. In the determinant of identity plus $y$ times this matrix the highest $y$ degree is twice the rank of $M$. Indeed the coefficient of $y^{2j}$ sums the squared $j$-minors times $z$ raised to the sum of the selected row and column positions, by principal expansion. At full rank the minimum-weight row basis and column basis are each unique by greedy selection with strictly increasing weights. Their intersection minor is nonsingular by rank factorization, so its term cannot cancel. All larger minors vanish.

Compute this determinant one coefficient at a time in $O(\log^2(N+2))$ bits plus one entry lookup. To see this, peel the first row and column from a matrix $A$ as scalar $a$, off-diagonal vectors $R,C$ and residual block $B$. In characteristic two,

$$
 \det(I+yA)=\det(I+yB)\left(1+ya+\sum_{i\ge0} y^{i+2} R B^i C\right)
$$

as a formal series by block elimination. Apply this to each trailing principal submatrix of the weighted matrix. Multiply the resulting factors by balanced interval recursion, retaining coefficients through $y^{2N}$ and $z^{4N^2}$. To compute a coefficient enumerate its splits between the two children. For individual factors compute power entries by repeated balanced squaring and the same convolution. Both recursion stacks have logarithmic depth and logarithmic-sized frames. This proves the bound. Compare ranks before and after appending the proposed output equation. At most one answer succeeds since the actual trajectory satisfies the rows and assigns one to the constant coordinate.

For context see [Mulmuley's rank algorithm](https://www.cs.cornell.edu/courses/cs6820/2022fa/Handouts/Poly.pdf). Here $\log N=O(\sqrt{s})$, and the local proof simulator is called only during an entry test.

## 4. One fixed language

Both tests, returning a sign on success and abstaining otherwise, can be enumerated as rows described by at most $3s$ bits for all sufficiently large lengths. Include all bounds and choices as parameters. Cap universal work storage at a fixed sufficiently large multiple of $s$, using configuration counters to reject overflows and looping descriptions. For every fixed eligible system sufficiently small $c$ makes the explicit frame costs fit, and all its fixed $o(s)$ testers fit eventually. Include all advice. This enumeration requires no filtering of unsound systems.

Reserve words with zero suffix beyond position $\lfloor\sqrt n\rfloor$ for universal deterministic unary-capped space acceptance on the prefix. A fixed binary tape alphabet and repetition counter give linear space, and padding any universal instance of length $m$ to $m^2$ proves logspace many-one PSPACE completeness.

On all remaining words choose labels disagreeing with every row answering at least $8s$ of them somewhere among its first $8s$ answers. Here are details to make the space cost explicit. In the binary field of degree $16s$, label column $i$ by the binary dot product of $v$ and $u^i$ for uniform independent $u,v$, numbering inputs from zero and using $u^0=1$. Every nonempty XOR has sign bias at most $2^n/2^{16s}$ since averaging over $v$ leaves only roots of a nonzero sum of distinct powers. This is the [Alon–Goldreich–Håstad–Peralta method](https://johanhastad.se/almostindep.pdf). Expanding bit indicators shows that any prescribed pattern of $8s$ answers has probability at most $2^{-8s}+2^{-15s}$. Take a union bound over the rows. Enumerate seeds, rows and columns to find a passing seed in $O(s)$ space by streaming the answers, using trial division to choose the field modulus and binary powering for column access. Define bounded small lengths separately.

Every sound row therefore succeeds on fewer than $8s$ ordinary inputs. The two tests use a fixed finite number of rows per system at the chosen bounds, including the loop over all moduli within one row. This proves the claims. The lower bounds concern combined proof methods. No unrestricted separation of time and space classes follows.

