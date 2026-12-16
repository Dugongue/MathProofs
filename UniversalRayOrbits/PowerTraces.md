# All integer powers of traces of actual division values

The archimedean motion of the division values has a complementary property at split primes. A bounded number of fresh factors can move the Fourier coefficients of a lower trace independently within fixed residue classes to arbitrary finite local precision, with arbitrarily small change on the entire complex orbit. A single local prescription then handles **all** positive and negative powers at once.

Use the notation and Fourier expansion of [Moving the Fourier multipliers](Deformation.md), from [Howe, Huffman, Kohlmeyer and Kruer](https://hexagonmath.org/2612.02201v1). For a finite abelian extension $T/K$, call $z$ completely normal when the conjugates under each subgroup form a basis over the subgroup's fixed field. Write $z^\vee$ for its normal-basis dual over $K$, characterized by $\operatorname{Tr}_{T/K}(g(z)z^\vee)=\mathbf1_{g=1}$.

## Theorem 1. Simultaneous powers without a cutoff

Start with a marked value $x=\alpha_m$ in $L=L_m$, or more generally with a normal generator
$$
x=\sum_{i=1}^s a_i\alpha_{m_i},\qquad
a_i\in K,\quad a_s\ne0,\quad m_1\mid\cdots\mid m_s,\quad L=L_{m_s}.
$$

Fix any $K\subseteq E\subseteq L_{m_1}$ and any $\varepsilon>0$. By multiplying the moduli by fresh squarefree factors, retaining nesting and the same coefficients, one can obtain a new normal generator $x'$ of the new top field $L'$ such that

$$
\sup_{g\in\operatorname{Gal}(K^{\mathrm{ab}}/K)}|g(x')-g(x)|<\varepsilon .
$$

Simultaneously for **every** $K\subseteq T\subseteq E$, put $y_T=\operatorname{Tr}_{L'/T}x'$. For both $z=y_T,y_T^\vee$ and every $a\in\mathbf Z\setminus\{0\}$,

$$
z^a\quad\text{and}\quad(z^a)^\vee
\quad\text{are completely normal in }T/K.
$$

The result holds equally for normalized traces. All fresh primes can avoid an arbitrary finite list and have arbitrarily large norms. In the single-value case at most $3n(n-1)$ fresh primes suffice, where $n=[E:K]$. The bound is independent of the precision and the number of exponents.

## 1. A finite local interpolation lemma

Let $H=\operatorname{Gal}(E/K)$ and $n=|H|>1$. Choose a sufficiently large rational prime $p$ splitting completely in the normal closure of $E(\mu_n)$ over $\mathbf Q$. Fix a place above $p$, so character values can be read in $\mathbf Z_p$. For $u\in H$ and $t$ a unit modulo $p^b$ avoiding all $\chi(u)$ modulo $p$, put

$$
V_u(t)_\chi=\frac{t-\chi(u)^{-1}}{t-1}
\quad(\chi\in\widehat H).
$$

**Lemma.** Put $D=n\varphi(n)$. Every array of units modulo $p^b$ with trivial entry one and all entries $D$th powers modulo $p$ is a product of at most $3n(n-1)$ such vectors. The lower threshold for $p$ depends only on $n$, independently of $b\ge1$.

**Proof.** First fix $u\ne1$ of order $d$. We show that at cost at most $3n$ we may prescribe arbitrary unit multipliers on the $d-1$ nonidentity values $z=\chi(u)^{-1}$, constant on each fibre. Modulo $p$ consider the distribution on $(\mathbf F_p^\times)^{d-1}$ of
$$
\left((t-z)/(t-1)\right)_{z\in\mu_d\setminus\{1\}}
$$
for uniform $t\in\mathbf F_p^\times\setminus\mu_d$. Each nontrivial multiplicative Fourier coefficient is $O_n(p^{-1/2})$. Indeed, expressing the characters as powers of a generator of order $p-1$ gives a single character evaluated on a monic product of linear factors with roots in $\mu_d$. Reduce the exponents modulo $p-1$, including the exponent at $1$ arising from the denominators. At least one nonidentity root has exponent strictly between zero and $p-1$. The multiplicative Weil bound with at most $d$ distinct roots gives the estimate, accounting for the omitted points by an error $O_n(1)$ before division by the sample size. We use R. Lidl and H. Niederreiter, *Finite Fields*, second edition, Theorem 5.41.

For a product of $2n$ independent samples the sum of absolute values of all nontrivial Fourier coefficients is at most $(p-1)^{d-1}O_n(p^{-n})<1$ for large $p$. Fourier inversion makes every target probability positive.

Reserve another $d-1$ factors. Their logarithmic derivative columns over $\mathbf F_p$ can be chosen independent, since the functions

$$
(t-z)^{-1}-(t-1)^{-1}\qquad(z\in\mu_d\setminus\{1\})
$$

are independent on the allowed set. Indeed after clearing denominators a vanishing combination gives a polynomial of degree at most $d-1$ with more than $d-1$ roots, and taking residues at $z$ gives zero coefficients. Choose these reserved arguments first and use the $2n$ samples to attain the desired product modulo $p$ after allowing for the reserved factors. To lift from $p^k$ to $p^{k+1}$ for $k\ge1$, change each reserved argument by $p^k$ times a digit. The relative changes divided by $p^k$ are the invertible logarithmic derivative matrix times the digit vector modulo $p$. This proves the fibre assertion to every precision.

The integral span of the available indicator functions contains $D$ times every coordinate vector at a nontrivial character. Indeed, for $\chi_0\ne1$, orthogonality followed by the field trace gives

$$
D\,\mathbf1_{\chi=\chi_0}
=\sum_{u\in H}
\operatorname{Tr}_{\mathbf Q(\mu_n)/\mathbf Q}
\big((\chi(u)-1)\chi_0(u)^{-1}\big).
$$

Each summand is integer-valued, constant on the $\chi(u)$ fibres and zero on the identity fibre. Since $p>D$, every unit that is a $D$th power modulo $p$ remains one modulo $p^b$ by Hensel lifting. Taking a $D$th root per coordinate and using the integer formula multiplicatively produces the required array, with prescriptions for each fixed $u$ combined before using the fibre assertion. This proves the lemma. $\square$

## 2. Realizing the multipliers by actual prime ideals

Let $Y$ be the normalized trace of the starting $x$ down to $E$. Write

$$
r_\chi(Y)=\sum_{g\in H}\chi(g)^{-1}g(Y),\qquad S=r_1(Y).
$$

All these resolvents are nonzero, by normality and disjoint coset summation. The case $n=1$ needs no change. Choose $p$ as in the lemma, also splitting completely in the normal closure of the field obtained by adjoining to $E(\mu_n)$ all $D$th roots of the ratios $S/r_\chi(Y)$. Require $p$ unramified in the normal closure of $L$ and away from the divisors of $S$ and all $r_\chi(Y)$. Chebotarev supplies such primes. The ratios now reduce to $D$th powers.

Fix an integer $M>n$. Choose distinct integers $j_g$ strictly between $M$ and $2M$ for $g\ne1$. In the split algebra at $p$ prescribe

$$
Z_g=p^{j_g}\quad(g\ne1),\qquad Z_1=S-\sum_{g\ne1}Z_g.
$$

Use the lemma modulo $p^{2M}$ on the array $r_\chi(Z)/r_\chi(Y)$, where $r_\chi(Z)$ is the same Fourier sum in the vector coordinates. The trivial entry is one and the reductions are precisely the chosen ratios.

For each factor $V_u(t)$ choose a distinct fresh prime ideal $\mathfrak q$ of $K$ with arithmetic Frobenius $u$ in $E$ and norm congruent to $t$ modulo $p^{2M}$. Indeed $K(\mu_{p^{2M}})/K$ has full cyclotomic group and is disjoint from $E$ over $K$, by total ramification at $p$ and the splitting in $E$. Apply Chebotarev to the product and avoid the finite exclusions and all original moduli.

Append every selected prime to **all** moduli. The normalized trace to $E$ has its $\chi$-resolvent multiplied by exactly the product of the corresponding factors, read with $t=N\mathfrak q$ in characteristic zero. Indeed averaging to $E$ keeps precisely the inflated Fourier modes, and these modes are present already at the first level. Formula (37) of [Howe, Huffman, Kohlmeyer and Kruer](https://hexagonmath.org/2612.02201v1) thus inserts the same multiplier in every summand. Fourier inversion at $p$ now gives the normalized trace vector congruent to $Z$ modulo $p^{2M}$, since $p\nmid n$.

The total change on the complex orbit can be made arbitrarily small. The number of primes is bounded. As their norms tend uniformly to infinity, the old multipliers tend uniformly to one, while the new modes come from an absolutely summable tail with bounded multipliers by the estimate in [Deformation](Deformation.md). In particular this applies to all lifts of every old conjugate.

## 3. Normality at the top

For a single value this holds already by the normal-basis input. For a combination, the normalized trace down to $E$ is normal by the local prescription. Thus any vanishing Fourier coefficient at the enlarged top level belongs to a character nontrivial on the subgroup fixing $E$. Append a prime to the last modulus only, splitting in $E$ but with nontrivial character evaluation at the current top level. Chebotarev permits arbitrarily large such primes. The trace down to $E$ is unchanged since the corresponding multipliers equal one. The vanishing coefficient becomes nonzero because the last summand alone changes, by a factor different from one, and this summand has nonzero coefficient. All previously nonzero coefficients stay nonzero for a sufficiently large prime, and all newly introduced characters see only the last summand. Repeating finitely often repairs normality within any remaining error tolerance.

## 4. A single local test for all powers

For any $T\subseteq E$ containing $K$, taking ordinary trace of the prescribed lower vector gives coset sums. The identity coset has valuation zero and every other coset has a distinct valuation strictly between $M$ and $2M$, by taking the minima. Normalized trace divides by a unit. The actual ordinary trace from the top differs from the normalized trace by a nonzero base scalar, which does not affect any normality assertion.

The dual of the normalized vector has the same valuation pattern up to inversion of indices. In fact the dual is obtained by convolution inversion followed by index reversal, by the trace pairing equations. Factoring out the identity unit leaves $1+u$ in the group algebra with coefficients of $u$ of valuation greater than $M$. Its inverse is $1-u$ modulo $p^{2M}$. Thus every nonzero power of either the vector or its dual has a unique coordinate of least valuation.

At the split place corresponding to that coordinate the vector of the powered element, after scalar normalization in the completion, reduces to the identity delta vector. Its dual, with reciprocal normalization, does too by convolution inversion. For every subgroup the embedding matrix indexed by $gh^{-1}$ therefore reduces after normalization to the identity, proving complete normality of both elements by separability. This establishes Theorem 1. $\square$

## Corollary. Eventual control at every finite field

Given a cofinal chain of single marks or normal combinations as in Theorem 1, with the **first** levels cofinal in the sense that every fixed modulus eventually divides them, a subsequence can be modified by fresh squarefree factors to retain cofinal nesting and approximate the original orbit functions on that subsequence to any sequence of positive tolerances. For every fixed finite abelian $T/K$, all the power and dual conclusions for its traces hold from some stage onward, with the stage independent of the exponent.

Indeed enumerate the finite abelian subfields and take their successive composita as $E$. At each stage choose a later first modulus divisible by the preceding modified top and by a ray modulus containing the current $E$, then apply Theorem 1. Alternatively, when the original approximations are available above any given starting modulus, one can construct the chain directly without passing to a subsequence. In particular the uniform closures in [Uniform approximation](Pencil.md) are unchanged by these eventual simultaneous requirements.
