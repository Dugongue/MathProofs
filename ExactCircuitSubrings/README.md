# Exact invertible circuits over subrings of the complex numbers

[De Beaudrap, *On exact counting and quasi-quantum complexity*, Section 6](https://arxiv.org/pdf/1509.07789#page=18) asks for a quantum-like interpretation of SPP. We give one, then classify a family of models simultaneously. Only the rational primes that become units affect the answer. The upper bound applies even when the finite gate library has transcendental entries.

## Results

For a unital subring $R\subseteq\mathbb C$, write $\mathcal G(R)$ for languages with polynomial-time uniform polynomial-size exact invertible circuits over $R$. Each family has its own **finite** list of constant-arity gates. Both the gate matrices and their inverses must have entries in $R$. Use basis inputs, zero ancillas and one decision wire. Exactness requires that the final vector be supported on the correct decision subspace. Normalizing nonzero vectors at intermediate steps would not affect this condition. These are algebraic circuits on tensor products in the invertible-gate sense, with no claim of physical unitary implementation.

Write $\chi_L$ for the characteristic function. GapP is the class of differences of two accepting-path counts, equivalently polynomial-time signed sums over polynomial-length words with weights in $\{-1,0,1\}$. SPP requires $\chi_L\in\mathrm{GapP}$. Write $\mathcal D_M$ for the languages satisfying
$$
 M^{t(n)}\chi_L(x)\in\mathrm{GapP},\qquad n=|x|,
$$
for some polynomially bounded nonnegative integer $t$ computable in polynomial time on unary input. Here $M$ is a fixed positive integer. Thus $\mathcal D_1=\mathrm{SPP}$, and the union over $M$ is LPWPP, using the normal-form half-gap convention of [de Beaudrap, Sections 2 and 3](https://arxiv.org/abs/1509.07789). A signed sum can be represented as a half-gap by adding a binary branch with two accepts for weight one, two rejects for weight minus one and one of each for zero.

**Theorem 1.** For every such ring,
$$
 \boxed{\displaystyle\mathcal G(R)=
 \bigcup_{M\ge1,\ 1/M\in R}\mathcal D_M
 =\mathcal G(R\cap\mathbb Q).}
$$
The same class results if circuits must return all ancillas cleanly and preserve the input, with the answer in a fresh bit. In particular

* $\mathcal G(\mathbb Z)=\mathrm{SPP}$, even with a fixed universal list of integer gates of determinant $\pm1$ for the lower inclusion.
* Every ring of algebraic integers, and every polynomial ring over the integers in algebraically independent complex numbers, gives exactly SPP.
* $\mathcal G(\mathbb Z[1/M])=\mathcal D_M$. In particular $\mathcal G(\mathbb Q)=\mathcal G(\mathbb C)=\mathrm{LPWPP}$, recovering the finite-library collapse.
* For any nonempty collection of such rings, even infinite,
$$
 \bigcap_i\mathcal G(R_i)=\mathcal G\left(\bigcap_i R_i\right).
$$

**Theorem 2.** For each prime $p$ let $\mathcal W_p$ be WPP restricted to targets coprime to $p$. The target may depend on the entire input. Then
$$
 \boxed{\displaystyle
 \mathrm{LPWPP}\cap\bigcap_{p\ {\rm prime}}\mathrm P^{\mathcal W_p}
 =\mathrm{SPP}.}
$$
The reductions are adaptive, and no uniformity across $p$ is required. Only primes dividing one particular LPWPP base need to be checked for a given language. We also give a version with only a uniform local condition, dispensing with LPWPP altogether.

These are unconditional characterizations. They do not assert that distinct prime supports necessarily give distinct classes or that SPP equals LPWPP.

## 1. A clean scalar operation

The basic obstacle to using an integer gate set is that the usual unnormalized Hadamard has determinant $-2$, so its inverse is unavailable. Instead use the shears
$$
 L=\begin{pmatrix}1&0\\1&1\end{pmatrix},
 \qquad U=\begin{pmatrix}1&1\\0&1\end{pmatrix}.
$$
For every GapP function $g$ there is a uniform unimodular circuit $V_x$ on a work register, using the input as read-only controls, such that
$$
 \langle 0|V_x|0\rangle=g(x).
$$
Apply $L$ on each path bit to create the all-ones amplitude vector. Reversibly compute the signed weight on each path. Impose a minus sign on negative paths and set a separate flag on weight-zero paths. Uncompute the weight, retaining the flag and phase. Apply $U$ to each path bit. The zero row of $U$ sums the two entries. Projecting in the displayed matrix element onto zero path bits and zero flag gives precisely the signed sum. All the classical work uses reversible Boolean gates, for example computing into fresh wires, copying the required bits and undoing the computation. No actual projection or postselection is used.


Add a selector bit. Apply $V_x$ only in sector zero of that bit. Next apply $L$ to the selector conditioned on all work being zero. Finally undo $V_x$ only in sector zero. On the clean-work subspace the resulting operation is
$$
 (\alpha,\beta)\longmapsto(\alpha,\beta+g(x)\alpha).
$$
Indeed sector zero is unchanged by the middle shear and can be uncomputed, while sector one gained only a clean component. The all-zero test is computed and uncomputed using the work bits as controls, since the middle operation leaves those bits alone. Adding a control to each elementary gate needs only a fixed enlargement of the finite gate list. This realizes a clean shear for an arbitrary signed count.

Suppose now $g(x)=M^{t(n)}\chi_L(x)$ and $1/M\in R$. Conjugating by diagonal scalings gives the lower triangular shear of coefficient $\chi_L(x)$. Scale the selector's second coordinate by $M^{t(n)}$ before the shear and by $M^{-t(n)}$ afterward. Use $t(n)$ copies of each corresponding fixed scaling gate. Swapping sectors and using the inverse gives an upper triangular shear of coefficient $-\chi_L(x)$. Starting from $(1,0)$ the two shears in succession give
$$
 (1-\chi_L(x)^2,\chi_L(x)),
$$
exactly the correct basis state. For $M=1$ all gates including controlled gates and inverses are integral unimodular and the library is independent of the language.

### Column sums can be fixed at one

Theorem 1 also holds for circuits of affine gates over $R$, meaning every column sums to one, with or without invertibility required. In the affine upper bound the total amplitude stays one, so the sum of output amplitudes over decision one equals the characteristic bit. This replaces the inverse matrix element in Section 2. The expansion and extraction are otherwise identical.

For the lower bound start with the clean circuit from Section 1. Add one shared flag bit. Replace each local matrix $V$ by the following operation on the same wires and the flag, with block rows indexed by flag zero and one:
$$
 \begin{pmatrix}V&0\\ I-V&I\end{pmatrix}.
$$
It is affine and its inverse is the same construction for $V^{-1}$. On the full register these replacements compose by the same formula, since the flag is shared. Starting at flag zero, the final vector on the answer and flag, with all other wires clean, is
$$
 e_b+r_0-r_b,
$$
where $b$ is the answer, $e_j$ denotes answer $j$ at flag zero and $r_j$ answer $j$ at flag one. The fixed final matrix $I+(r_1-r_0)e_1^{\mathsf T}$ is affine unimodular, with inverse obtained by subtraction. It maps these two possibilities to $e_b$. This proves the claim even with one fixed affine unimodular library for SPP. Negative entries are essential to the construction. The affine constraint refers to signed or complex amplitudes, with no assertion that intermediate states are probability distributions.

## 2. Recovering the integer coefficient without extraneous denominators

Let $C$ be the circuit matrix and $P$ the diagonal projection onto decision one. Put $z=(x,0,\ldots,0)$. Exactness and invertibility give
$$
 \chi_L(x)=\langle z|C^{-1}PC|z\rangle .
$$
This is why the inverse, rather than the adjoint, matters. For unimodular integer gates the right side is already a GapP path sum. To analyze an arbitrary subring, list the finitely many entries $\alpha_1,\ldots,\alpha_\ell$ of gates and their inverses. For a uniform polynomial degree bound $d=d(n)$ the identity expands as
$$
 \chi_L(x)=\sum_{|\beta|\le d}g_\beta(x)\alpha^\beta.
$$
There are polynomially many monomials because $\ell$ is fixed. Their coefficients are uniformly GapP by guessing successive basis configurations, checking the projection and counting the occurrences of each entry. Zero transitions are dropped. We can include the constant monomial with coefficient zero.

The following elementary extraction argument prevents an auxiliary field representation from introducing new primes. Let $B_d$ be the additive subgroup generated by the displayed monomials, including $1$. We produce an integer-valued additive map $\lambda_d$ on $B_d$ with these properties.

1. $\lambda_d(1)=h_d>0$ and $1/h_d\in B_d$.
2. All $\lambda_d(\alpha^\beta)$ have polynomial bit length and are computable in time polynomial in $d+1$, for the fixed generators.
3. All prime divisors of all $h_d$ belong to a single finite set.

To see this, take a transcendence basis $T$ of $\mathbb Q(\alpha_1,\ldots,\alpha_\ell)$ over $\mathbb Q$, chosen from the generators. The extension over $\mathbb Q(T)$ is finite. Choose a vector space basis beginning with $1$. Multiplication by each generator has a fixed rational-function matrix with common denominator a nonzero polynomial $\Delta\in\mathbb Z[T]$ and integer polynomial numerators. These finitely many matrices are constants in the proof. We do not require an algorithm that discovers algebraic relations from numerical descriptions of arbitrary complex numbers.

Multiply the coordinate vectors of all monomials by $\Delta^d$ and flatten their polynomial coefficients to integer columns. Evaluation is faithful because of algebraic independence and the field basis. This embeds $B_d$ additively as the integer span of the columns. The degrees are $O(d)$ in a fixed number of indeterminates, and coefficient bit lengths are $O(d+1)$ by bounding the sum of absolute coefficients multiplicatively up to a fixed matrix-dimension factor. Repeated polynomial multiplication and padding by the missing denominator powers give the columns in polynomial time.

Take an integer basis of the column span **over the integers**, for example by [Kannan and Bachem's polynomial-time integer normal forms](https://doi.org/10.1137/0208040). In more detail, Smith reduction $UAV=D$ of the column matrix uses unimodular row and column transformations. In the transformed coordinates the nonzero diagonal entries times the corresponding coordinate vectors are a basis of the image. Coordinates of every column are read by exact division along these axes. Rectangular matrices can be padded with zero rows or columns. All data have polynomial bit length.

Set $h_d$ to the positive gcd of the basis coordinates of $1$. Dividing those coordinates by $h_d$ gives $1/h_d$ in $B_d$. A Bézout linear form on the coordinates of $1$ attaining this gcd gives $\lambda_d$. Iterated extended gcd on polynomially many polynomial-bit integers has polynomial-size coefficients, since each step adds at most a polynomial to their bit lengths. This proves the first two assertions. If a prime $p$ divides $h_d$, the column for $1$ is divisible by $p$ in every ambient coordinate. In particular $\Delta^d$ vanishes modulo $p$ as a polynomial. For $d>0$ this forces $\Delta$ itself to vanish modulo $p$, since the polynomial ring over a field is a domain. For $d=0$ the column is primitive. Only primes dividing all coefficients of the fixed nonzero $\Delta$ can therefore occur.


Applying $\lambda_d$ now gives
$$
 h_d\chi_L(x)=\sum_\beta\lambda_d(\alpha^\beta)g_\beta(x)\in\mathrm{GapP}.
$$
Here we use closure under polynomial sums and multiplication by signed polynomial-time computable integers of polynomial bit length, implemented by an extra branch index and sign. Choose $M$ to be the product of the finitely many primes actually occurring in some $h_d$, or one for the empty set. Each $1/p$ belongs to $R$ by property 1. Hence $1/M\in R$. This is a fixed integer for the family. A polynomial upper bound $t(n)$ on the bit length of $h_{d(n)}$ makes $M^{t(n)}/h_{d(n)}$ a polynomial-time computable integer, proving the upper inclusion. In particular even a circuit family over a ring that inverts infinitely many primes needs only finitely many of them.

## 3. Intersection of arbitrary ring models

Take a language in every $\mathcal G(R_i)$. From one ring obtain a base $M$ by the classification. For each prime $p\mid M$ missing an inverse in at least one ring, choose one such ring and one corresponding base. This gives a finite nonempty list of bases including $M$. For each base we have a length-dependent scale, a power of that base, multiplying the same characteristic function into GapP. The gcd of these scales does so as well, by polynomial-time Bézout combination. All its primes are invertible in every ring. A sufficiently large polynomial power of the product of these common primes is divisible by the gcd, as before. Thus the language belongs to the circuit class of the intersection. The opposite inclusion is immediate. The localized-ring assertion follows because only primes dividing $M$ are inverted in $\mathbb Z[1/M]$. Rings of algebraic integers have no nonintegral rational elements, and algebraic independence gives the same property for the stated polynomial rings.

## 4. Adaptive tests with different scales

Recall that WPP requires an FP target $a(y)\ne0$ and a GapP value $a(y)\chi_A(y)$. Allowing input-dependent scales makes full adaptive closure delicate. See [Spakowski, Thakur and Tripathi](https://www.sciencedirect.com/science/article/pii/S0890540105000210) for an oracle obstruction to such closure. We will use simultaneous computations and do not assume that a reduction's next target is known before previous queries are answered.

**Lemma.** Suppose a fixed finite list of deterministic polynomial-time machines each computes the same language using its own WPP oracle. Consider one input and any list of positions on the machines' true transcripts, one pending oracle call per machine. Assume that at every such list of positions on every input the gcd of the pending targets is one. Then the common language belongs to SPP.

Run each machine until its first request or halt. If one has halted, use that bit. Otherwise, for current targets $a_i$, choose integer coefficients $c_i$ satisfying $\sum_i c_i a_i=1$. If no such choice exists on an inconsistent transcript, return zero there. Sum the following weighted branches over $i$ and both possible answers. If machine $i$ requests $y$ with scaled gap $g_i(y)$, weight the yes branch by $c_i g_i(y)$ and the no branch by $c_i(a_i-g_i(y))$. Advance **only machine $i$**, retaining all the other pending calls, and repeat.

Each branch makes polynomially many advances since the sum of the clocks bounds their number. Signed weights multiply by sequential independent path simulation. All branches after a given guessed answer use the same continuation independent of the internal witness for its weight. Consequently any first false answer contributes zero. On true transcripts the total weight of correct continuations at one step is one. Induction on the remaining clocks now gives the common characteristic bit as the gap, without having to list an adaptive query tree. The same argument works for a common integer-valued output computed by a GapP procedure on each machine's final configuration.

For Theorem 2 start with a single oracle test scaled by $M^{t(n)}$ from LPWPP. For each prime $p\mid M$ add one of the assumed reductions avoiding $p$. The simultaneous gcd condition holds because a prime dividing the first target cannot divide the corresponding pending target. The reverse inclusion uses target one throughout. By [de Beaudrap's Proposition 2](https://arxiv.org/pdf/1509.07789#page=5) this applies in particular to exact quantum algorithms over a fixed finite gate set whenever the additional prime-specific reductions exist.

### A uniform local characterization without the LPWPP hypothesis

In fact $L\in\mathrm{SPP}$ if and only if there is one deterministic polynomial-time machine $D(x,p)$ computing $\chi_L(x)$ for every prime $p$ in binary, with WPP calls tagged by $p$ whose targets are all coprime to $p$. This means one WPP witness and target scheme for the entire tagged oracle, with uniform polynomial bounds in the full query length. There is no correctness requirement on composite parameters. Necessity follows from the direct target-one test.

For sufficiency start with the computation $D(x,2)$. At each pending request of that computation, with nonzero target $a$, introduce fresh auxiliary computations $D(x,p)$ for the distinct prime divisors of $a$. In the signed sum one may index this finite list by a unique certificate, the strictly increasing list of primes and positive multiplicities with product of the prime powers equal to $|a|$. Reject all invalid encodings. The certificate is polynomial in the bit length of $a$ and verified deterministically by multiplication and [polynomial-time primality testing](https://doi.org/10.4007/annals.2004.160.781). Unique representation ensures that this indexing contributes no extra factor. For $|a|=1$ use the empty list.

Run the lemma's branching rule on the base computation and these auxiliary ones. Whenever the base advances, discard the auxiliary computations and start a fresh list for its next call. Whenever any machine halts, use its output. While the base target is fixed the pending gcd always equals one on correct transcripts. There are polynomially many phases, and in each phase the number, parameter lengths and total clocks of auxiliary computations are polynomially bounded in the original input length. Thus the same signed-sum induction applies. This argument needs no universal power base for the original language.

### Small prime-power factors are harmless

Both versions allow a relaxed requirement. At a request tagged by $p$, it suffices that $k=p^{v_p(|a|)}$ be bounded by a fixed polynomial in the query length. Replace the gap $g=a\chi_A$ and target $a$ by $\binom{g}{k}$ and $\binom{a}{k}$. For negative upper arguments use the integral generalized binomial coefficients. Over the prime field the formal identity $(1+z)^a=(1+z^k)^{a/k}$ gives coefficient $a/k$ at $z^k$, nonzero modulo $p$. The transformed target is computable in polynomial time by the product formula and has polynomial bit length.

For $g=u-v$ with two nonnegative accepting counts, the coefficient of $z^k$ in $(1+z)^u(1+z)^{-v}$ is a GapP function. Guess the split of $k$, then a strictly ordered list of accepting paths of the first machine and a weakly ordered list of the second, with sign given by the parity of the second list length. These count subsets and multisets, respectively, using uniquely padded path encodings. Thus the new test is valid. For malformed tags or targets violating the polynomial cap outside the specified domain, use the original witness instead. This prime-power relaxation works on input-dependent adaptive calls, without enumerating the possible target values across inputs.

All proofs here are informal. No claim of research priority or unrelativized strict containment between the counting classes is made.





## 5. Length-dependent rational affine gates

The variable-library counterpart of the affine question in [de Beaudrap, p. 18](https://arxiv.org/pdf/1509.07789#page=18) also has an exact answer for rational gates. Allow the uniform polynomial-time generator on unary length to supply the gate matrices as binary fractions of integers, with polynomial total bit length and constant arities. Then exact affine circuits give precisely LWPP, even if the lower-bound circuits must be invertible and end in a clean basis state.

Indeed take the positive product of the denominators over all entries and gate occurrences, counting each occurrence separately. This is a polynomial-bit length-dependent integer computable in polynomial time. Clear each gate by its own product. Sum the resulting signed path weights ending in decision one. This is a GapP computation and yields that integer times the characteristic function. Conversely a witness $g(x)=h(|x|)\chi_L(x)$ with polynomial-time computable nonzero length target gives the clean circuit of Section 1 by using just the two variable scaling factors $h$ and $1/h$. The same flag conversion gives rational affine gates of the stated type. This also works for the convention in which only the total amplitude of the accepting subspace is required to be the characteristic bit.
