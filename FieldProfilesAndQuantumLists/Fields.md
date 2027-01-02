# One graph determines the existential theory of its field

Use the fixed connected cubic graph $X$ and constants $Q,L,d$ of [the universal graph theorem](Universal.md), with any prescribed minimum girth. The two binary decision languages are
$$
 \mathcal A=\{m\ge1:Qm-p(m)=1\},\qquad
 \mathcal B=\{r\ge1:QD(r)-(Qn+1)r=1\}.
$$
The first asks whether the rank sum reaches one below the cap. The second uses the fitting rank or common-rank projection dimension of that theorem. The two limiting values are the same known numbers in every model considered here.

## 1. Complexity and field order

For arbitrary idempotents over a field $K$ of characteristic different from two, both languages are polynomial-time many-one equivalent to the succinct equation problem of the universal graph theorem over $K$. For orthogonal packings the corresponding equivalences hold with bounded scalar variables in the indicated real subfield. In particular both languages are

* $\mathrm{succ}\exists\mathbb R$-complete for real or complex orthogonal projections,
* NEXP-complete over each fixed finite field of odd characteristic in the idempotent model,
* computably many-one equivalent to Hilbert's tenth problem over $\mathbb Q$ for rational or Gaussian rational orthogonal projections, and also for unrestricted rational idempotents.

For the idempotent model let $\operatorname{Ex}(K)$ be the parameter-free existential theory in the language of rings. For any two allowed fields $K,F$,
$$
 \operatorname{Ex}(K)\subseteq\operatorname{Ex}(F)
 \quad\Longleftrightarrow\quad
 p_K(m)\le p_F(m)\ \text{for all }m
 \quad\Longleftrightarrow\quad
 D_K(r)\ge D_F(r)\ \text{for all }r .
$$
In either comparison “for all” may be replaced by “for all sufficiently large”. One sequence even modulo finite changes determines the entire existential theory, including the characteristic.

**Proof.** On the distinguished inputs $m_x,r_x$ both tests give the encoded truth bit. They have bit length linear in the instance size. Conversely write $m=Lu+j$ with $0\le j<L$. Below $L$ use the explicit formula. Otherwise the first test succeeds only at $j=0$ and $u=t(x)^d$ for an accepted instance. To test $\mathcal B$ take $m=(r+1)/Q$, rejecting nonintegral results. Since $p(m)\le Qm-1$ and all earlier capacities are below $Qm-1$, this is exactly the test $m\in\mathcal A$. Perfect powers and decoding take polynomial time on binary integers. Constant cases can be sent to fixed true and false instances.

Any existential ring sentence becomes an ordinary system of equations by disjunctive normal form, replacing inequations by inverse witnesses and disjunctions by selector bits. A selector $e^2=e$ guards the first list by $e$ and the second by $1-e$. Constants, additions and multiplications suffice using auxiliary variables. An ordinary list has a succinct description, with arbitrarily many different encodings obtained by adding dummy equations and enlarging address lengths. Conversely a succinct system can be expanded effectively. These facts and the exact profile prove both directions of the field order assertion. In particular one distinguishing sentence gives infinitely many violations of the corresponding comparison for both sequences.

Over a finite field, guessing the expanded assignment takes nondeterministic exponential time. For hardness use Boolean equations, forcing bits by $v^2=v$, with multiplication for AND and $1-v$ for NOT. A nondeterministic machine with time $2^{p(n)}$ has a tableau with exponentially many cells and rows, each indexed with $O(p(n)+n)$ bits. Use constant-size Boolean constraints on the initial row, on a cell and its two neighbours and the output cell directly below it, and on the accepting last row. Put a single common nondeterministic choice per row, with illegal choices rejecting. A halting machine may return to the first cell and stay there, increasing the exponent by a constant. The head state is part of the cell symbol. A constraint address gives its type and location. Neighbouring indices follow by binary increments, decrements and boundary tests. Initial symbols use the hardwired input. Thus polynomial-size circuits describe the equations constructibly in polynomial time.

For the real case use [van der Zander, Bläser and Liśkiewicz, Lemma 6.4](https://arxiv.org/pdf/2305.09508#page=6). Its bounded variables $x_i\in[-1/8,1/8]$ become $v_i=8x_i$ in our box. Use templates $v_i=1$, $v_i+v_j=v_k$ and $v_i v_j=8v_k$. Membership follows by writing the list and interval inequalities as a succinct existential formula, using a balanced conjunction tree with constant local templates and addressing the given circuits at its leaves.

## 2. A rational denominator inside a closed box

For clarity the rational equivalence can be strengthened. Use unrestricted succinct rational equations in the elementary templates $x_i=0,1$, $x_i=x_j$, $x_i+x_j=x_k$ and $x_i x_j=x_k$. Bounded and unbounded versions, allowing our fixed extra templates, are polynomial-time interreducible.

For the forward reduction give **all** variables a common denominator $b$, writing $x_i=a_i/b$. Homogenize the equations, for example $a_i a_j=b a_k$ for multiplication and $a_i=b$ for one. All new variables must lie in $[-1,1]$. Add just one more equation,
$$
 16(u^2+v^2+w^2)=7+b^2 . \tag{3}
$$
Over the rationals $b=0$ is impossible. Indeed 7 is not a sum of three rational squares. Clear a common denominator and remove powers of two using the fact that a sum of three integral squares divisible by four has all entries even. An odd denominator would give seven modulo eight, impossible. Conversely for any finite rational solution choose $b=2^{-k}$ with $k\ge1$ large enough that all $a_i$ lie in the box. The integer $7\cdot4^k+1$ is one or five modulo eight, so Legendre's three-square theorem gives three squares. Dividing their roots by $4\cdot2^k$ gives (3) with entries in the box.

In reverse require $1-a_i^2$ to be a sum of four rational squares for every bounded variable, using Lagrange's theorem after clearing a square denominator. This is equivalent to the interval constraint. Any fixed polynomial template is evaluated by a fixed number of unrestricted auxiliary gates. The succinct transformations use address tags for the added equations and variables, with polynomial-size circuits in both directions. The graph in the theorem uses the union of the finitely many templates above and in §1. We may use ordinary equations in place of the succinct ones for computable reductions, combining a finite conjunction into one sum of squares over $\mathbb Q$. This proves the rational assertion without assuming any answer to the decidability question.

A consequence is that Hilbert's tenth problem over $\mathbb Q$ is decidable if and only if there is a computable bound in $m$ on the entry heights needed for **some optimal rational orthogonal packing of this one graph** at every order. Height here is the maximum of the absolute numerator and positive denominator in reduced form. A bound allows finite search. Conversely decidability gives the optimum by the formula, after which enumeration of rational matrices finds an attaining assignment and hence a bound.

## 3. All computably enumerable degrees at fixed characteristic

Fix an odd prime $p$. Even restricting to computably presented fields algebraic over $\mathbb F_p$, the degrees of $\mathcal A$ in the idempotent model are exactly the computably enumerable degrees. This holds simultaneously for $\mathcal B$ and for the two entire integer sequences $p_K(m),D_K(r)$ on the same graphs. The limiting values stay fixed. More generally the field construction below realizes **all** Turing degrees without the computable presentation restriction.

Enumerate the odd primes $\ell_i$ without repetition in increasing order. For any set $S$ of indices let
$$
 K_S=\bigcup_{a\ge0,\ J\subseteq S\ {\rm finite}}
 \mathbb F_{p^{\,2^a\prod_{i\in J}\ell_i}}
 \ \subseteq\ \overline{\mathbb F}_p .
$$
The family is directed under inclusion. The field contains a root of a specified irreducible polynomial of degree $\ell_i$ over $\mathbb F_p$ exactly when $i\in S$. One can obtain such a polynomial effectively by finite enumeration, using the finite field structure theorem. Thus $S$ reduces to either language by §1. Also $S\subseteq T$ is equivalent to pointwise domination of packing scores for $K_S$ by those for $K_T$, even eventually.

Here is a uniform converse. Given polynomial equations over $\mathbb F_p$, partition their geometric zero set into finitely many disjoint geometrically irreducible locally closed pieces permuted by Frobenius. For existence take the irreducible components, remove their pairwise intersections and repeat on the closed union of those intersections. Dimension decreases. For each orbit of pieces record its length $h$. A point defined over $\mathbb F_{p^n}$ lies on a unique piece which must be fixed by the $n$th power of Frobenius, so $h\mid n$. Conversely the piece descends to $\mathbb F_{p^h}$, by finite-field Galois descent on its closure and closed boundary. It has points over all sufficiently large extensions of that field by [Lang and Weil, Number of Points of Varieties in Finite Fields](https://doi.org/10.2307/2372655), removing the lower-dimensional closed boundary. In dimension zero the geometric point itself is fixed. Thus existence over $K_S$ is equivalent to **some** recorded $h$ dividing an allowed degree. Any allowed multiple can be enlarged by arbitrary powers of two. Checking divisibility requires only factoring these finitely many $h$ and querying membership of their odd prime divisors in the selected list, with repeated odd factors disallowed.

Here are details of effectivity avoiding a computable point-count threshold. One may enumerate partitions over finite extensions, certifying each piece as isomorphic over the algebraic closure to a nonempty open part of an irreducible hypersurface or to a point. Such partitions exist by refining the preceding construction. Over the perfect algebraic closure an irreducible variety of positive dimension has a separating transcendence basis and its function field is finite separable over the corresponding rational function field. A primitive element gives a birational hypersurface, including the degree-one case. Restrict the rational maps to inverse regular maps on nonempty opens. For a component whose Frobenius orbit has length $h$, intersect this open with all its conjugates under the $h$th power of Frobenius. There are finitely many since the coefficients are algebraic over a finite field. This leaves a nonempty open with the same chart restricted, stable under that power. Transport it around the orbit and recurse on the smaller closed remainder. The chart itself need not descend.

To check a proposed finite certificate use equations and inequations over finite extensions for the opens, pieces and rational maps. Absolute irreducibility of one polynomial is tested by excluding all nonconstant factor pairs of degrees bounded by its degree, via coefficient comparison over the algebraic closure. Nonemptiness, inverse identities, nonvanishing denominators, coverage, disjointness and the Frobenius permutation are all decidable by algebraically closed field elimination with the finite field constants. This proves termination of the certificate search. No bound on the size of individual witnesses over $K_S$ is assumed.

Consequently the existential theory, and hence both languages and profiles via (1)–(2) of the universal graph theorem, are computable in $S$. For the full common-rank profile search increasing orders until the capacity is sufficient. If $S$ is computably enumerable, take a computable tower with degrees $2^s$ times the product of the primes seen by stage $s$. Construct the finite fields and embeddings by enumeration, keeping old names and numbering fresh elements consecutively. Since sizes tend to infinity, field operations in this presentation are computable. Conversely over any computably presented field the existential theory is enumerable by searching assignments, giving the asserted upper classification. For computably enumerable $S$ all these results concern computable field operations, even when the graph's optimal rank correction is noncomputable.
