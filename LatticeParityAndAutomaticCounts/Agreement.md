# From a small prediction advantage to randomized unambiguous verification

Put $C=\mathsf{UP}\cap\mathsf{coUP}$. A **signed verifier** is a uniform polynomial-time verifier with polynomial certificate length. It has a unique successful pair (answer bit, certificate) on every input. Thus it computes a bit in $C$. Polynomially many adaptive calls to such verifiers preserve this property by certifying the full transcript in order. Write $\mathsf{BP}\cdot C$ for languages decided with success at least $2/3$ using uniform polynomially many random bits and a signed verifier on the input and the random tape. Every fixed tape must give a uniquely certified reply, even on an error.

We give a worst-case equivalence for an explicitly specified average-case test. Its output is one ordinary lattice parity bit. A separate consequence replaces exact parity in a [joint hardness theorem](../CountingOrbitsAndInterpolation/Isolation.md) by prediction with an inverse-polynomial advantage.

## A distribution of bounded polytopes

Fix an integer $k\ge1$. For $n\ge2$ put $\epsilon=n^{-k}$ and take $q$ the least power of two at least $2^{20}n^{4k+4}$. Work over $\mathbb F_q$ with fixed binary coordinates. The field is constructible in polynomial time in $n$ by trying binary monic polynomials of the required degree and testing divisibility through half the degree. Use the first irreducible polynomial in a fixed order.

List all clauses $c$ of at most three literals on $n$ Boolean variables, and also the constant true clause. Use one field coordinate $a_{jc}$ for each clause and $1\le j\le 2n$. Write $m$ for the total number of coordinates and define the degree-at-most-$2n$ polynomial

$$
F_n(a)=\sum_{w\in\{0,1\}^n}
\prod_{j=1}^{2n}\left(\sum_c a_{jc}\,[c(w)]\right).
$$

Draw $a\in\mathbb F_q^m$ and $u\in\mathbb F_q$ independently and uniformly. The target bit is the binary inner product

$$
B_n(a,u)=\langle u,F_n(a)\rangle_{\mathbb F_2}.
$$

For each $w$ compute that inner product with the single summand indexed by $w$. The resulting Boolean circuit on $w$ has polynomial size. Translate it into a bounded polytope using the [gate construction](Halving.md). Linearity in characteristic two makes the parity of its lattice count exactly $B_n(a,u)$. We give the predictor the generating data $(1^n,a,u)$, so it may construct the polytope as well.

**Prediction condition.** There is a signed verifier $g(1^n,a,u,r)$, with an additional independent uniform polynomial-length string $r$, such that for every sufficiently large $n$

$$
\Pr_{a,u,r}[g(1^n,a,u,r)=B_n(a,u)]\ge \tfrac{1}{2}+\epsilon .
$$

**Theorem.** For every fixed $k$, this condition is equivalent to $\oplus\mathsf P\subseteq\mathsf{BP}\cdot C$. In particular the randomized conclusion holds on every bounded lattice instance. A predictor without the extra random string suffices for the forward direction.

The easy direction uses the fact that the target is in $\oplus\mathsf P$. A worst-case success probability of $2/3$ meets the displayed bound eventually. We prove the reverse direction below using polynomial interpolation. The ingredients are related to [Sudan's interpolation method](https://doi.org/10.1006/jcom.1997.0439) and [local recovery along lines](https://people.seas.harvard.edu/~madhusudan/MIT/FT02/slides/lect15slx4.pdf). Details are included to track uniformity and uniqueness.

## Lists on a line

Put $\eta=\epsilon/2$, $s=1/\eta^2$, $v=\lceil 8s/\eta\rceil$. Suppose at each $t\in\mathbb F_q$ we have a list of at most $s$ possible symbols. We can deterministically find **all** polynomials $P$ of degree at most $2n$ taking a listed value on at least $\eta q/2$ points. There are at most $v$.

Indeed let $A=\lfloor\eta q/4\rfloor$. Find a nonzero $Q(T,Y)$ of $T$-degree below $A$ and $Y$-degree at most $v$, vanishing on every listed pair. This is homogeneous linear algebra since $A(v+1)>qs$. For a qualifying $P$, the polynomial $Q(T,P(T))$ has degree at most $A-1+2vn<\eta q/2$, so it vanishes identically. Both inequalities follow from the choice of $q$ and $v=64n^{3k}$. Each distinct $P$ gives a distinct linear factor over $\mathbb F_q(T)$, proving the bound.

For an explicit polynomial-time enumeration, divide away the highest common power of $T$ in the coefficients of $Q$ as a polynomial in $Y$. Try each root $c$ of the resulting nonzero $Q(0,Y)$ by scanning the field. Substitute $Y=c+TZ$ and again divide away the largest power of $T$. If $c$ had multiplicity $j$, the new specialization at $T=0$ has degree at most $j$ in $Z$. Indeed the $Z^j$ coefficient has lowest $T$-degree exactly $j$, and higher powers of $Z$ carry strictly more factors of $T$. Hence the sum of the specialized degrees at each level is at most $v$. Repeating for $2n+1$ coefficients covers every polynomial root and takes polynomial time, since the $T$-degree grows by at most $v$ per level. Keep exactly the candidates meeting the agreement test. Fix deterministic choices in all linear algebra and sort the resulting lists.

## Recovering a candidate accurate on most inputs

With probability at least $\epsilon$ over $r$ the agreement over $a,u$ is at least $1/2+\epsilon/2$, by averaging. Fix such an $r$. At each $a$ form the list of all symbols $z$ for which

$$
\mathbb E_u (-1)^{g(1^n,a,u,r)+\langle u,z\rangle}\ge\eta .
$$

Enumerate $u,z$ over the polynomial-size field. The binary characters are orthonormal, so the sum of the squared correlations is one. This gives at most $s$ symbols per list. The mean correlation of the true symbol is at least $\epsilon=2\eta$. As each correlation is at most one, the true symbol occurs on at least an $\eta$ fraction of inputs $a$.

Choose a random line $L(t)=a_0+tb$ with $a_0,b$ independent and uniform in $\mathbb F_q^m$. Distinct parameter values give pairwise independent uniform points. The probability that fewer than $\eta q/2$ of their lists contain the true symbol is at most $4/(q\eta^2)$ by the variance bound. Thus except with this probability the line list includes $h=F_n\circ L$.

For each candidate $h$ define a deterministic function $D_{L,h}(x)$. For each $u\in\mathbb F_q$ set $y=L(u)$ and form the polynomial list on the line $t\mapsto x+t(y-x)$. If $x\ne y$ and exactly one polynomial in the list takes value $h(u)$ at 1, take its value at zero. Use a default zero otherwise. Return the strict majority over $u$, again using zero if none exists.

For analysis take $h=F_n\circ L$ whether or not it was listed. With uniform $x,L,u$, the points $x,y$ are independent and uniform. The line misses the true polynomial with probability at most $4/(q\eta^2)$. Conditional on its underlying affine line and on $x\ne y$, the pair is uniform over distinct points of that line. The list as functions on the line is independent of the parametrization, because we kept exactly all qualifying polynomials. Each false candidate agrees with the true one on at most $2n$ points. Thus the chance of a false candidate matching at $y$ is at most $2vn/(q-1)$. Allowing for $x=y$, and since a failed majority requires at least half the individual answers to fail, we obtain

$$
\mathbb E_L\Pr_x[D_{L,F_n\circ L}(x)\ne F_n(x)]
\le 2\left(\frac{4}{q\eta^2}+\frac{2vn}{q-1}+\frac{1}{q}\right).
$$

For the stated parameters this is below $1/1000$. By Markov's inequality and the earlier bound on missing $h$, with probability at least $3/4$ the anchor list contains a candidate having error at most $1/100$ on the whole space.

## Getting a globally correct candidate

Fix a listed candidate whose function $D$ has error at most $1/100$. For any fixed $x$, choose uniform $b'$ and read $D(x+tb')$ for all field elements $t$. The expected fraction of errors is at most $1/100+1/q$, since all points except possibly $t=0$ are uniform. With probability above $9/10$ there are at most $q/4$ errors. Recover the unique polynomial of degree at most $2n$ agreeing in at least $3q/4$ positions by the previous list algorithm on singleton lists followed by filtering. Two such polynomials would agree at more than $2n$ positions. Use its value at zero, or the fixed default when there is no such polynomial.

Choose $O(m\log q+1)$ independent directions and use majority, with a large enough constant. By a binomial tail bound and a union bound over $q^m$ points, with probability at least $9/10$ the very same directions now give a correct function at **every** input. The directions are part of the initial random tape. This avoids any independence assumption about later adaptively chosen queries.

A trial chooses $r$, the anchor line, and independent correction directions. It yields at most $v$ deterministic candidate functions given that tape and the signed verifier. With probability at least $\epsilon/2$ one is correct everywhere. Use $\lceil 4/\epsilon\rceil$ independent trials and concatenate their lists. The probability that no candidate is globally correct is at most $e^{-2}<1/3$.

## Selecting the correct parity

Given a Boolean circuit, all its prefix parities can be realized as evaluations of the **same** $F_n$ at different points, for one polynomially bounded $n$. Use AND and NOT gates, variables for the inputs and gates, and clauses of width at most three enforcing gate values, output one, and the specified prefix. A satisfying input has exactly one extension to the gates. Choose $n$ large enough for both variables and clauses at the longest prefix and above the fixed prediction cutoff. Force all extra variables to zero with at most $n$ unit clauses and fill unused slots by the true clause. The coefficient vector selects exactly one clause per row by a 1, with zeros elsewhere. Thus the desired parity is the resulting field element, which is either zero or one.

Convert each candidate function to a bit predictor on prefixes by testing whether its value is one. If two candidates disagree at the root, descend from that disagreement. At an internal node eliminate a candidate violating the XOR of its child replies, if there is one. Otherwise the candidates disagree on some child. At a leaf eliminate a candidate disagreeing with the actual circuit. Restart at the root until all surviving candidates agree there. Use a fixed order and a default for the empty list. A correct predictor can never be eliminated. Each elimination costs at most one root-to-leaf descent and the list has polynomial size.

On every tape this computation uses polynomially many uniquely certified calls to $g$ in deterministic order. It therefore has a unique signed transcript even when the final answer is wrong. On the event that a globally correct candidate exists it gives the right answer. Circuit parity is complete for $\oplus\mathsf P$, proving the theorem.

## Interaction with exponential hardness

Let $H_U$ assert that a language in two-sided unambiguous time $2^{O(m)}$ requires SAT-oracle circuits of size at least $2^{\alpha m}$ for some $\alpha>0$ at every sufficiently large length. Then, with the prediction condition above,

$$
H_U\ \land\ \text{prediction}
\quad\Longleftrightarrow\quad
\mathsf{NP}=\mathsf{UP}=\oplus\mathsf P .
$$

Indeed $H_U$ gives $\mathsf{BP}\cdot C=C$. The per-tape decision belongs to NP, so it has a polynomial-size SAT-oracle test with the instance fixed. Use the [relativized truth-table generator theorem](https://www2.cs.sfu.ca/~kabanets/papers/exp_journal.pdf#page=8) with size budget a sufficiently large polynomial power of two $N$, covering the circuit and tape length, and error at most $1/N<1/6$. Guess the entire hard table on $O(\log N)$ input bits once, with its unique signed exponential-time certificates at every address. This costs polynomial time and has one successful transcript. Enumerate all polynomially many generator seeds and certify each resulting signed reply. Their majority gives the correct answer with a unique transcript. This proves the collapse for randomized signed verification.

The prediction theorem now gives $\oplus\mathsf P=\mathsf{UP}$. Apply the [joint isolation equivalence](../CountingOrbitsAndInterpolation/Isolation.md) to obtain the triple equality. Conversely that equality gives $H_U$ by the same result and gives an exact signed predictor because the target bit is in $\oplus\mathsf P$. The exponential hardness hypothesis enters only this last joint equivalence.
