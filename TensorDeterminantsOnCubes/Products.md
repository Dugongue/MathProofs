# From three determinants to one product in fixed characteristic

Use three independent changes of variables in trilinear forms over $k=\mathbb F_q$. The field and arrays are explicit. Ordinary comparison is denoted by $G$, and $S$ requires all three determinants to be one. In a cube write $(x,y,z)$ for the determinants of a comparison and put $Z=xyz$. Consider the two tests

* $P$ asks for $Z=1$.
* $R$ asks for $Z=1$ and $x=1$.

These are existential tests on a single comparison in each instance. An output below is a conjunction of polynomially many instances, constructed without seeing any answers. Each cube produced is concise with scalar pair adjoints over all extensions, and every contraction in each mode is singular.

**Theorem.** Let the input dimensions be $n_1,n_2,n_3$ and $M=q-1$. Set
$$
 a=\gcd(n_1,n_2,n_3),\qquad
 b=\frac{\gcd(n_1n_2,n_1n_3,n_2n_3)}{a},\qquad
 d=\gcd(b,M).
$$

1. Over arbitrary finite fields, $S$ reduces deterministically in polynomial time to a conjunction of $R$ tests. On each output the $R$ and $S$ answers coincide. If $d=1$ just **one** $P$ test suffices.
2. Over fields of any fixed characteristic, $S$ reduces deterministically in polynomial time to a conjunction of $P$ tests. Again $P$ and $S$ coincide on each output. The characteristic is fixed but the extension degree is arbitrary.
3. The same conclusion as in 2 holds in unrestricted characteristic when for every prime $\ell$ dividing $d$ the largest power of $\ell$ dividing $M$ is polynomially bounded in the input length. No hypothesis on the other prime powers is needed.

In all cases the number of tests is at most
$$
 1+\sum_{\ell\mid d\ {\rm prime}}(1+v_\ell(M))\,
         \ell^{v_\ell(\gcd(a,M))+v_\ell(d)} .
$$
No factorization of the large cofactor of $q-1$ is used. The statements include joint prescriptions other than one by changing bases on the target.

Compare the [fixed-field character tests](../OneDeterminantTensorTransport/OneMode.md), [abstract profile covers](../DeterminantCharacterReductions/Profiles.md) and [Frobenius construction for ordinary TI](../FixedCharacteristicTensorIsomorphism/Proof.md). The issue with a growing field is that a naive list of all characters and a separate tensor copy for each unit of exponent can both be exponentially expensive.

## Separating the possible determinant cosets

Use the matrix of [the six-cycle construction](Cycles.md), called $U$ here. Apply it to the input determinant triples and denote the resulting coordinates by $x,y,z$. This is just a change of notation by monomials of polynomially bounded weights. Their product $Z$ has weights $(l/n_i)_i$ where $l=\operatorname{lcm}(n_1,n_2,n_3)$. We use $(x,y,Z)$ as three independent multiplicative coordinates. The transformation is unimodular.

Every nonempty determinant profile is a translate of a subgroup, and this subgroup contains the determinants of the universal scalar changes. In original coordinates the latter are the image of the matrix
$$
 B=\begin{pmatrix}
 n_1&0\\
 0&n_2\\
 -n_3&-n_3
 \end{pmatrix}
$$
acting on two copies of $k^\times$. In the new coordinates the bottom row becomes zero. The top two rows comprise a square matrix of Smith factors $a,b$, by the gcds of the entries and two-row minors and invariance under unimodular operations.

Thus the scalar quotient in the first two coordinates has invariant factors $\gcd(a,M),d$ and the last coordinate is unrestricted. In particular any character trivial on the scalar image is a power of $Z$ times a character on the first two coordinates killed by $d$.

Include the test for $Z=1$. For each prime $\ell\mid d$ put $e=v_\ell(M)$ and $s=\ell^{v_\ell(d)}$. List
$$
 Y=(x^u y^v)^{M/s},\qquad 0\le u,v<s,
$$
retaining only those characters trivial on the scalar image. This test is a pair of integer congruences modulo $M$. The list is exactly the $\ell$-primary dual of the two-coordinate quotient and has size $\ell^{v_\ell(\gcd(a,M))}s$. Indeed the characters of order dividing $s$ on the two-coordinate group are precisely those displayed, and the Smith factors count the ones descending to the quotient. For each retained $Y$ require a comparison with
$$
 Z^\alpha Y=1,\qquad
 \alpha\in\{0\}\cup\{(M/\ell^e)\ell^j:0\le j<e\}, \tag{1}
$$
one existential test for each choice of $\alpha$.

If the profile contains the identity every test succeeds. Conversely the $Z$ test forces a nonempty coset. If it misses the identity there exists a prime-power-order character trivial on its subgroup and nontrivial on that coset. Indeed the quotient has exponent dividing $M$, and projection to a cyclic primary factor detects the nonzero coset class and embeds into $k^\times$. A pure power of $Z$ cannot separate by the first test. So the prime divides $d$. Its exponent on $Z$ is zero or $(M/\ell^e)\ell^j$ times a unit modulo $\ell^e$. Raise the character to an inverse unit power to normalize that exponent. Its two-coordinate part stays in the list. This gives a failed test in (1), proving the claim. Separate tests may use different transporters.

## Compiling a mixed character without a field-size factor

We use the construction giving equation (1) of [All three determinants](Cycles.md) on a named system. A line can carry an unknown nonzero scalar. A marked nonzero multiplication between lines forces the product on the output line, so one can impose products, inverses and binary powers by a polynomial list of bilinear constraints. A scalar is fixed to one by a marked vector. When a scalar enters a determinant weight it is simply the determinant of its line.

The first test uses weights $(Z,1,1)$, written multiplicatively. By the construction the output determinant product equals the input character $Z$. Whenever it is one there is a lift with all three determinants one, by taking all three normalizing scalars equal to one.

For (1) put $V=x^u y^v$ and introduce two line multipliers $A,B_0$ with the single ordinary condition
$$
 A^\alpha B_0^{M/s}=1 .
$$
Use the three weights
$$
 (C,\ Z A^{-1} C^{-1},\ 1),\qquad C=V B_0^{-1},
$$
and make the side $N$ divisible by $s$. All weights on the original spaces have polynomial magnitude. The output product is $Z A^{-1}$, so the $R$ test forces $A=Z$. Its first determinant is $t_1^N C$ for a slot scalar $t_1$. If it is one then $C^{M/s}=1$ by $s\mid N$. Hence $B_0^{M/s}=V^{M/s}$ and (1) holds. Conversely take $A=Z$, $B_0=V$ on a successful input comparison and use the lift with no slot scalings. All three determinants are one. This proves part 1.

## Getting down to one product

In fixed characteristic $p$ we can implement any binary-weight character on a polynomial number of spaces using a single $P$ test. Reduce exponents modulo $M$ and expand them in base $p$. For each named map $g$ force its entrywise $p$-th power $g^{[p]}$ on a new space. To do this form the symmetric powers up to degree $p$ by their multiplication maps. They force the induced actions since products span. Mark the **linear** map taking the new basis vectors to the pure powers of the old basis vectors in degree $p$. In these coordinates the induced map is $g^{[p]}$ by the binomial identity. These steps are repeated on spaces of the original dimension to realize all digits. As $\det(g^{[p]})=(\det g)^p$, the character now has weights between zero and $p-1$ on those spaces. Auxiliary weights are zero. The cost is polynomial for fixed $p$, since the powers use dimensions at most $\binom{n+p-1}{p}$ for a space of dimension $n$. Use this character in the first weight, and trivial second and third weights, as for the initial $Z$ test. This proves part 2.

For part 3 set $r=\ell^e$. The equation in (1) is
$$
 (Z^{\alpha'} V^{r/s})^{M/r}=1,\qquad
 \alpha'=0\ \text{or}\ \ell^j.
$$
Introduce a line multiplier $A$ subject to $A^{M/r}=1$ and test the one character $Z^{\alpha'}V^{r/s}A^{-1}$ for equality to one. These weights have polynomial magnitude under the stated hypothesis. This proves part 3.

## Prime sides for all the one-product tests

For any single-character construction just used, we can take the cube side $N$ to be a prime not dividing $M$. In the six-cycle proof, choose the padded center and leaf dimension $d_0$ **even**, the label count $k$ odd, and start with the displayed sizes using $m=1$ and $\eta=0$. The initial side $N_0$ is odd. Any odd $N\ge N_0$ is attainable. Divide $(N-N_0)/2$ by $k$, add the quotient to each cycle length parameter $h_j$, and add the remainder to $h_1$. The separation estimates persist because the perturbation is smaller than $k$ and the common offset only increases.

One can find the desired prime by trial division up to a polynomial bound. For $B\ge3$ the central binomial coefficient $\binom{2B}B$ is at least $2^B$ and each prime contributes a factor at most $2B$ by the factorial valuation formula. Thus there are at least $B/\log_2(2B)$ primes through $2B$. Taking $B=(N_0+\lceil\log_2(M+1)\rceil+5)^3$ leaves a prime larger than $N_0$ not dividing $M$.

On every such cube the product test is equivalent to $S$ even outside our image. Indeed the $N$-th power is a bijection on $k^\times$, so a determinant triple of product one is killed by slot scalings with product one.

In particular, for **each fixed characteristic with unbounded field degree**, a same-field polynomial many-one reduction $S\le_m^p G$ on arbitrary tensors exists if and only if it exists for the single product test on these prime-sided cubes. In the sufficient direction combine the resulting ordinary queries by disjoint named systems, using [the ordinary packing theorem](../DeterminantCharacterReductions/Markers-v2.md). In the other direction just use the equivalence on coprime sides. The analogous reformulation for unrestricted varying fields uses $R$ on the constructed outputs of part 1, where $R$ and $S$ coincide.

These are equivalent restricted targets for [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135#page=10). No step evaluates the remaining product condition using ordinary isomorphism alone.
