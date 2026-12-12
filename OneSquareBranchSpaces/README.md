# One square test for every effectively closed path space

One fixed finitely generated additive subgroup $G$ of the reals serves as both alphabet and acceptance test. Fix real $b,t$ and elements $u,v$ of $G$. The only rule is

$$
 x_0=u+ev,\qquad x_i\in G,\qquad (b+x_i+t x_{i+1})^2\in G\quad(i\ge0).
$$

**Theorem.** One choice of these data realizes every effectively closed subset of Baire space as the entire solution space, up to uniform computable homeomorphism as the natural number $e$ varies. Every finite initial segment is soluble for every input. Existence of an infinite solution is lightface $\Sigma^1_1$-complete. The local test on two given symbols is decidable.

The result holds unconditionally using powers of one transcendental number. Three further realizations use values from the December 12 OpenAI manuscripts, each conditional on the indicated independence result. In particular the same integer formulas in logarithms work over the reals and every $p$-adic field. The proof is informal.

Symbols have discrete integer coordinates in a fixed basis of $G$, with the product topology on sequences. The subgroup can be dense. We make no assertion about recovering symbols from approximations.

## Starting with the integer problem

Use the [Manin/Lens exact branch construction](https://github.com/Dugongue/MathProofs/blob/a07b71345e4b24747e5fc3d01aaa249871efec6a/ManinLensExactBranchSpaces/ExactBranchSpaces.md), specifically the integral clock and universal strip before subdivision into two alternatives. Start at its designated start state with register $e$, omitting the forced past. All remaining coordinates are fixed. Steps are a finite disjoint union of systems of affine equations on successive configurations. Control tags separate instructions. The verifier tests successive prefixes against forbidden cylinders enumerated by stage equal to the prefix length. This takes only bounded simulation of the enumeration.

To choose a digit, load an arbitrary integer and emit one unary symbol per step $c=4c'+1$ until exiting at zero. Exactly $(4^k-1)/3$ emits $k$ symbols and exits. No infinite countdown is possible since $3c+1$ would be divisible by every power of four. Initialization writes the index in unary by the same device, checking equality with the input register on exit. Verification terminates deterministically on the initialized tapes. A separate initial choice allows arbitrarily long countdowns without an exit. Finite prefixes therefore always exist. Reading the digits and simulating the machine from a branch are inverse computable operations. There is no choice of timing once a successful branch is given.

Enlarge the symbol at time $i+1$ to contain the configuration, a copy of the preceding configuration and one indicator for each possible incoming instruction. At time zero fill the extra slots with zero. On an edge from $X$ to $Y$ require that the copy in $Y$ equal the configuration in $X$. Require the indicators in $Y$ to be idempotents summing to one. Multiply every affine residual of each instruction on the copied and new configurations by its indicator, and require the product to vanish. Disjoint instruction tags give exactly one decoration of every accepted history. This yields a fixed system $F(X,Y)=0$ on $\mathbb Z^m$ with terms of degree at most two in $Y$ and only affine dependence on $X$ with constant linear coefficients. In particular there are no mixed terms. The initial vector is affine in $e$.

## Using the same group on both sides

Work formally with letters $B,T,Z_1,\ldots,Z_m$. Count degree in $B,Z$ only. Write $U(X)=\sum_j X_j Z_j$. Let $H$ be the free integer module on all monomials of degree two in $B,Z$ multiplied by $1,T,T^2$. There is a rational linear map $D$ on the rational span of $H$ such that

$$
 D\left((B+U(X)+T U(Y))^2\right)=F(X,Y).
$$

Read $1,X_j,Y_j$ from the coefficients of $B^2,BZ_j,TBZ_j$, dividing the last two by two. Read $Y_jY_k$ from $T^2 Z_j Z_k$, dividing by two for unequal indices. Put

$$
 G=U(\mathbb Z^m)\oplus(H\cap\ker D).
$$

A basis of the second summand is obtained by clearing denominators and taking an integer kernel. Set $b=B,t=T$ and apply $U$ to the initial vector to obtain $u+ev$.

One must exclude extra trajectories using the second summand as state. Write $x_i=U(X_i)+q_i$ with $q_i$ in that summand. The degree-four part of the square on an edge is $(q_i+Tq_{i+1})^2$. It vanishes by membership in $G$. The polynomial ring is a domain, so $q_i=-Tq_{i+1}$. Since $q_0=0$, every $q_i$ vanishes even on finite paths. In fact without an initial condition three consecutive edges already force $q_i=0$, since $q_i=-T^3q_{i+3}$ has $T$-degree at most two.

It follows that the test is exactly $F(X_i,X_{i+1})=0$ on paths from the given start. Encoding by $U$ and reading coefficients are inverse computable maps. A violation can be detected by inspecting one edge or the initial symbol. Existence belongs to the lightface analytic class by existential quantification over the sequence. Hardness follows from the recursive-tree characterization of that class by taking the closed set of branches of each input tree.

## Real and local values

Evaluation needs only linear independence over $\mathbb Q$ of the finitely many monomials used in comparing a square with a group element. Each $B,Z$ exponent is at most four and the $T$ exponent at most six. Unconditionally, enumerate the letters from zero and substitute $\pi^{7^j}$ for letter $j$. Base-seven uniqueness and transcendence of $\pi$ give the required independence.

For the following alternatives every generator of $G$ is an integer polynomial of total degree at most four in the displayed values. The integer basis formulas and initial coordinates are identical in every realization.

* **Real logarithms.** Take logarithms of distinct rational primes. Unique factorization gives rational linear independence. Their exponentials are algebraic, so [OpenAI, *Schanuel's conjecture*, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Schanuels-conjecture-December-11-2026/paper.pdf) implies algebraic independence.
* **Local logarithms.** For each prime $p$ take distinct primes $\ell\ne p$ and use $\log_p(\ell^{2(p-1)})$. For odd $p$ the arguments lie in $1+p\mathbb Z_p$, and at two odd squares lie in $1+8\mathbb Z_2$. Thus the logarithms lie in the open exponential disk. Exponentiating an integral relation and using unique factorization proves rational linear independence. The exponential values are rational, so [OpenAI, *The p-adic Schanuel conjecture*, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-p-adic-Schanuel-conjecture-December-11-2026/paper.pdf) implies algebraic independence.
* **Odd zeta values.** Use $\zeta(3),\zeta(5),\ldots$ under [OpenAI, *Algebraic independence of odd zeta values*, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Algebraic-independence-of-odd-zeta-values-December-11-2026/paper.pdf).

These substitutions preserve every finite edge test, including tests on the extra generators. Consequently changing between any two realizations by matching basis coordinates gives the same tree of finite trajectories under the corresponding assumptions.
