# Completeness for monotone witness sums and a conditional answer for nonnegative VNP

[Grochow, Open Question 5.5 and the paragraph following it](https://arxiv.org/pdf/1510.08417#page=10) distinguish two classes over the reals. In $\mathrm{mVNP}$ the polynomial is a Boolean sum of a polynomial-size monotone circuit of polynomial degree. In $\mathrm{VNP}^{\ge 0}$ the sum can use signs and only the final coefficients must be nonnegative. A monotone p-projection substitutes variables or nonnegative constants with polynomially bounded reindexing.

**Theorem 1.** There exists a family complete for $\mathrm{mVNP}$ under monotone p-projections. One can take a set-multilinear family whose nonzero coefficients are powers of two and whose support polynomial, assigning coefficient one to each monomial present, is complete for $\mathrm{mVP}$ under monotone p-projections. The original integer family is also complete for ordinary $\mathrm{VNP}$ under unrestricted p-projections over every field, by reducing its coefficients in that field.

This answers the existence question at the end of the paragraph following Question 5.5. For the numbered question we give a separate conditional result.

**Theorem 2.** There is an explicit set-multilinear family in $\mathrm{VNP}^{\ge 0}$ with positive integer coefficients on every transversal of its variable groups such that even a polynomial-size monotone real circuit family with Hamiltonian cycle and permanent oracles for it would imply

$$
\mathrm{PP}\subseteq \mathrm P^{\mathrm{NP}}/\mathrm{poly},
\qquad
\mathrm{PH}=\Sigma_3^{\mathrm P}.
$$

Constants can be arbitrary nonnegative reals. In particular, if the polynomial hierarchy does not collapse to its third level, the Hamiltonian cycle proposal in Question 5.5 fails. The theorem does not decide the existence of an arbitrary complete family for $\mathrm{VNP}^{\ge0}$. Circuit size charges all oracle input ports. Thus polynomial size allows polynomially many gates of polynomial order, with unrestricted nesting within that size bound.

## 1. A tree polynomial

For an even length $N=2h\ge2$, take full ordered binary trees with $N$ leaves in order. Every node spans an interval of leaves and has a state in $[N]$. Fix the root state to be $1$. Give each leaf a pair of labels $(d,t)\in[N]\times\{0,\ldots,h\}$. Use distinct variables of the following types.

* A leaf at position $i$ in state $a$ contributes $Y_{i,a,d,t}Z_{i,a,d,t}$.
* A node on $[i,j]$ splitting into $[i,k],[k+1,j]$ in state $a$, with children in states $b,c$, contributes $W_{i,k,j,a,b,c}$.

Let $M(T)$ be the product, and $D(T)$ the set of **distinct positive** labels $t$ among the leaves. Define

$$
U_N=\sum_T 2^{h-|D(T)|} M(T),\qquad V_N=\sum_T M(T).
$$

Each gap $k$ between consecutive leaves is used once, at the lowest common ancestor of those leaves. Hence the variables at each gap form a group used once. There are also two groups at each leaf position, one of each type. The products are set-multilinear of degree $3N-1$. They determine the tree, since the variable on the whole interval specifies its split and the information repeats on the two children. The leaf variables specify all remaining data. Thus no two products coincide.

With auxiliary bits $e_1,\ldots,e_h$ and $e_0=1$, insert an extra factor $e_t$ at every leaf, obtaining a polynomial $P_N$ by summing the resulting products once each. Then

$$
U_N=\sum_{e\in\{0,1\}^h}P_N(e),\qquad V_N=P_N(1,\ldots,1).
$$

Indeed the used bits must equal one. For each interval and root state sum over the possible splits and child states the product of the corresponding $W$ and the two smaller sums. For one position use the sum of $YZ e_t$ over its labels. These recurrences give monotone circuits of polynomial size and degree, proving membership.

## 2. Projections

We detail the normal form used for universality, related to [Raz’s universal circuit graphs](https://www.theoryofcomputing.org/articles/v006a007/v006a007.pdf#page=20). Let $g(X,e)$ be a polynomial of degree at most $D$ given by an arithmetic circuit of size $S$, with $l$ witness bits. Include the bits in the degree bound. In the monotone case use a monotone circuit. We first represent $g$ by states of positive integer lengths at most $D'=\max(1,D)$. A length-one state is a linear combination of the variables, bits and $1$. Each longer state of length $d$ is a linear combination of ordered products of two shorter states of lengths summing to $d$. The designated output has length $D'$. All coefficients stay nonnegative in the monotone case.

Indeed take homogeneous components through $D'$ at each gate, treating degree-zero parts as scalars. Truncation at all gates is valid even with cancellation, since higher degrees cannot affect lower ones. At degree one we obtain linear forms. At degree $d>1$, each gate is a scalar linear combination of earlier degree-$d$ components and of products of positive lower degrees summing to $d$, by the product formula for homogeneous components. Substitute the earlier linear combinations in circuit order and collect the coefficient on each ordered pair of smaller states. There are only polynomially many states and pairs in $S,D'$. To include all output degrees, start with the sum of its constant and linear parts as a length-one state. At each subsequent length multiply the running state by a length-one constant $1$ and add the new homogeneous part using its product expansion. This proves the claimed representation.

Choose $h$ polynomially large enough that $h\ge D',l$ and $N=2h$ accommodates the existing states, the input variable count plus one and any extra length-one states needed below. Extend the output to length $N$ by adjoining one leaf at a time on the right. Use the unused witness bits $e_{l+1},\ldots,e_h$ once each and constant ones for the other new leaves. The $N-D'\ge h$ extra positions suffice. State labels may be reused at different lengths, including for the running output of each new length, because the interval specifies the length. A single leaf state per unused bit suffices, so choosing $h$ larger than the initial state count plus two and the other indicated bounds is enough. Reserve state $1$ for the final root at length $N$.

On each interval let $W$ specialize to the coefficient of the indicated ordered product in its parent state, using zero for unavailable choices. The split fixes the two lengths. For each length-one state, reserve distinct labels $(d,0)$ for the ordinary inputs and the constant one, and $(1,t)$ for each bit $e_t$. Put its linear combination coefficients into $Y$, zero for unused choices, and use $Z$ for the corresponding ordinary variable or for one. By induction on interval length this projects $P_N$ to

$$
g(X,e_1,\ldots,e_l)\prod_{t=l+1}^h e_t.
$$

The extra bits have total summation factor one, even in characteristic two. This proves universality for $U_N$ in both settings, since the reduction uses only nonnegative constants when the starting circuit is monotone. With $l=0$, evaluating all the bits at one gives the claimed universality for $V_N$. One can index the families by $h$ throughout.

## 3. Positive coefficients encoding comparison of counts

Use the standard binary gate-list encoding of Boolean circuits, with one record per gate in topological order and explicit input records. Take codes of length $n$ with at most $n$ inputs, padding to $n$ inputs by ignoring unused ones and using the zero function on invalid codes. Write $a(x)$ for the number of accepting assignments for code $x$. Encode a threshold $u$ with $n+1$ bits. Put

$$
g=2(a(x)-u)+1,\qquad b=n+3,
\qquad
A_\pm(x,u)=1+\prod_{j=0}^{b}(g\pm2^j)^{16}.
\tag{1}
$$

The gap $g$ is nonzero and $|g|<2^b$. If $g>0$ take $j$ with $2^j\le g<2^{j+1}$. Then $g+2^j\ge3|g-2^j|$ and all the other plus factors dominate the corresponding absolute minus factors. If the minus product is nonzero, it is at least one, so $A_+/A_-\ge 3^{16}/2$. If it is zero then $A_+/A_-\ge 2^{16}$. When $g<0$ the roles reverse. This use of products across scales is related to the rational approximations of [Beigel, Reingold and Spielman](https://doi.org/10.1006/jcss.1995.1017).

For a bit string $w=(x,u,\sigma)$ with one sign bit, introduce a variable pair $X_{i,0},X_{i,1}$ at each position and define

$$
F_n=\sum_w A_\sigma(x,u)\prod_i X_{i,w_i}.
$$

All the coefficients on these transversals are positive integers bounded by $2^{B(n)}$ for some polynomial $B$, directly from (1). Its support polynomial is simply the product of the sums of the pairs.

To see membership in VNP, each $g\pm2^j$ is a signed count, a Boolean sum of values in $\{-1,0,1\}$ determined by polynomial-size Boolean circuits. The term $2a$ is counted by guessing an accepting assignment with a free bit, $-2u$ by guessing a smaller integer with a free bit and negative sign, and the constant terms by intervals of prescribed lengths. Disjoint tags combine these choices, requiring all unused bits zero. For each of the polynomially many factors, including repetitions, choose independent strings, multiplying their signs. Add a disjoint singleton for the leading one. These signed summands have polynomial-size Boolean tests for each sign. Their arithmetic versions can be given polynomial degree as well by including every internal Boolean wire value as a further guessed bit and multiplying the constant-degree local gate tests of a fan-in-two Boolean circuit. For every Boolean input there is exactly one consistent wire assignment. Multiply the signed output by $\prod_i((1-w_i)X_{i,0}+w_i X_{i,1})$ and sum over the coefficient bits too. This is a VNP description over the integers.

## 4. From monotone circuits to weighted sums

Assume $F_n$ has a circuit as in Theorem 2. For each fixed $n$ and each transversal $w$, its coefficient has a representation

$$
A(w)=\sum_{v\,\mid\,R(w,v)}\ \prod_{i=1}^{p} c_i^{a_i(v)}.
\tag{2}
$$

Here $p$ is polynomial in $n$, the $c_i$ are positive reals common to all $w$, the witness $v$ has polynomial length $L$, and the exponents are nonnegative integers of polynomially bounded sum. The test $R$ and the exponents have polynomial-size Boolean circuits independent of the magnitudes of the $c_i$.

For this representation use a partial expansion tree of the circuit. At a sum choose a port. At a product use both ports. At a permanent gate choose a permutation and use just its entries. At a directed Hamiltonian cycle gate choose a cyclic permutation in its unique permutation notation. Treat repeated ports separately. Each chosen child occurrence either supplies a constant or is expanded to supply positive degree. In the first case stop there, using the entire constant term of the child as a weight. In the second case require at least one variable leaf below it. At a variable input the only possible contribution is that variable. Discard choices of a zero constant term. Positivity flags for constant terms can be included as one bit of advice per node, and the positive terms are the $c_i$ of (2).

Induction by distributivity shows that this yields the exact coefficient, with multiplicities, on requiring the variable leaves to give the monomial for $w$. In particular collapsing constant subtrees has summed their weights. At each depth at most $\deg F_n$ expanded occurrences can have positive degree because they have disjoint nonempty sets of variable leaves. Depth and fan-in are polynomial, hence every tree needed here has polynomial size. Give it a unique binary description by recording ordered choices in preorder, with unused trailing positions set to zero. Using the circuit structure as advice, validity, the monomial and the counts of constant occurrences are all checkable with polynomial-size Boolean circuits. This proves (2), even when oracle calls are nested.

## 5. Removing dependence on the precision of real weights

We show that a sum (2) satisfying $1\le A(w)\le2^B$ with $B$ polynomial has a simultaneous constant-factor estimate on all $w$ using polynomial advice and a counting function with a polynomial-time predicate. Write $\theta_i=\log_2 c_i$ and $T=L+4$. For every exponent vector $a$ occurring in a valid witness, impose one of the following constraints on a real vector $z$.

* If $a\cdot\theta<-T$, require $a\cdot z\le -T$.
* Otherwise put $k=\lfloor a\cdot\theta\rfloor$ and require $k\le a\cdot z\le k+1$.

There are finitely many constraints and $\theta$ is feasible. All entries and right sides are integers of polynomial bit length, since individual positive summands are at most $2^B$. There is a feasible rational $z$ of polynomial bit length. For instance split each coordinate into a difference of two nonnegative variables, minimize their sum, and take an extreme point of the compact optimal face. It is a vertex of the feasible region, so a full-rank subsystem of tight constraints and Cramer's rule give the bound in dimension $2p$. This is an existence argument for advice, requiring no explicit list of constraints.

Supply this $z$ as advice. Put $j(v)=\lfloor a(v)\cdot z\rfloor$ and replace a summand by $2^{j(v)}$ if $j(v)\ge -T$, and by zero otherwise. Let $A'(w)$ denote the result. On the second type of constraints the ratio of the replacement to its original is between $1/2$ and $2$. On the first type both total contributions are at most $2^{L-T}=1/16$ each. Hence

$$
A(w)/4\le A'(w)\le 4A(w).
$$

The integer $C(w)=2^T A'(w)$ now counts a set of polynomial-length strings with an advice-assisted polynomial-time membership test. Use $v$ together with an integer in $[0,2^{T+j(v)})$ when $R(w,v)$ holds and $j(v)\ge -T$. The integer has a fixed width $T+B+2$, sufficient because $j(v)\le B+1$ on valid witnesses. All rational operations to obtain $j(v)$ have polynomial bit length. In particular no original real constant enters the Boolean test.

## 6. The collapse

For completeness we give the constant-factor form of [Stockmeyer’s approximate counting method](https://epubs.siam.org/doi/10.1137/0214060) needed here. Suppose $C\ge1$ strings of length $d$ pass a polynomial-time predicate with advice. For each $s=0,\ldots,d+4$ take a random binary affine map from $d$ bits to $s$ bits and ask the NP question whether a passing string maps to zero. The number of passing strings sent to zero has mean $\mu=C2^{-s}$ and variance at most $\mu$, since any two distinct inputs have independent uniform images. For $\mu\ge4$ a yes answer has probability at least $3/4$ by Chebyshev. For $\mu\le1/4$ it has probability at most $1/4$ by Markov.

Use independent repetitions and majority at each $s$. The exponential tail bound for independent bits shows that polynomially many repetitions suffice for the two guarantees to hold simultaneously for all $s$ and all input strings $w$ of the given length, by a union bound. Fix such maps as further polynomial advice. For the greatest accepted $s$, the estimate $2^s$ is between $C/8$ and $4C$. Indeed $s=0$ always works, every nonnegative $s$ with $2^s\le C/4$ is accepted, and none with $2^s\ge4C$ is accepted.

Apply this to $C(w)$ from §5 and divide by $2^T$. The resulting estimate for $A(w)$ lies between $A(w)/32$ and $16A(w)$. Thus comparing the estimates for the two sign bits decides $a(x)\ge u$ by (1). The threshold problem is PP-hard directly from the definition of PP, by encoding the acceptance test on the random bits as a circuit and adjusting the threshold for any ignored padding bits. The fixed advice and NP questions therefore give $\mathrm{PP}\subseteq\mathrm P^{\mathrm{NP}}/\mathrm{poly}$.

Here is the uniform collapse argument. By binary search the threshold tests give polynomial-size Boolean circuits with SAT gates for exact accepting counts of Boolean circuits. This statement applies with any specified input count by dividing out unused padding factors. For a given length bound, bundle the circuits for every smaller length into one polynomial-size description. Guess such a description and check universally on circuit encodings up to the bound and all partial assignments that its counts obey binary branching and the fully assigned base case. More precisely the bundled evaluator accepts a circuit together with a prefix assignment, and counts extensions. Such evaluators exist by restricting the inputs before applying the preceding exact count procedure, with polynomially larger length bounds as needed. At a prefix short of full length require its output to equal the integer sum of the two one-bit extensions. At full length require the actual Boolean value. These checks force every answer by descending induction. A failing check has an $\mathrm{NP}^{\mathrm{NP}}$ witness, since a guessed check uses only deterministic polynomial time with SAT queries. The guessed descriptions are ordinary finite acyclic circuits with SAT gates, so their well-formedness can also be checked.

By [Toda’s theorem](https://epubs.siam.org/doi/10.1137/0220053), every language in PH has a deterministic polynomial-time reduction to PP, whose queries can be answered by exact circuit counts. Guess the bundled evaluator up to the polynomial bound for all queries, require the universal checks, and run the reduction with the guessed evaluator. The existential guess followed by the $\Pi_2^{\mathrm P}$ verification and deterministic SAT-oracle simulation lies in $\Sigma_3^{\mathrm P}$. Correct descriptions exist and all passing descriptions agree, proving the claimed collapse.
