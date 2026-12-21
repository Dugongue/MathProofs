# One bit of shifted partial derivative dimension

Fix a field. For an explicitly listed homogeneous multilinear polynomial $f$ of degree $2k>0$, form the space spanned by

$$
x^\alpha\partial_I f,\qquad |I|=k,\quad |\alpha|=\ell.
$$

Here $I$ ranges over subsets of variables, and $\alpha$ ranges over nonnegative integer exponent vectors. Write $S_\ell(f)$ for the dimension. Write $P_\ell(f)$ for the dimension after deleting every monomial divisible by a variable square. This is a linear projection. Use $S_{\le\ell},P_{\le\ell}$ when shifts of all degrees up to $\ell$ are allowed. Every variable available for shifts must occur in the polynomial.

**Theorem.** For every fixed positive $\ell$, the second least significant binary digit of each of these four dimensions is PSPACE-complete under deterministic logspace many-one reductions. This holds already for sparse homogeneous multilinear forms with coefficients in $\{0,1\}$ that are absolutely irreducible. The hard instances work simultaneously over all fields. For the two bounded-degree measures, one instance gives the answer simultaneously at **every** cutoff from zero through any prescribed unary bound. For exact degrees the reduction can take any prescribed positive unary shift as input.

The decision problem uses only the digit of the integer dimension. This gives no circuit lower bound for the form being measured. In fact its input is already a short sum of monomials.

## Starting point and context

[García-Marco, Koiran, Pecatte and Thomassé](https://arxiv.org/abs/1607.05494) study the complexity of computing ordinary derivative dimensions. [Huang, §3](https://github.com/kolinhuang0427/open-math-results/blob/d1fa85ff4ff0facb5db49b76e52af41016f9d18d/targets/garcia-marco-1607.05494-partial-deriv-dim/PROOF.md) encodes computation with sparse rule monomials. We use the [one-bit ordinary derivative theorem](../GeometricIPSAndDerivativeBits/RankBits.md) based on this construction. It gives a sparse degree-$2j$ form $F$ with middle derivative dimension $h_j(F)$ whose second digit decides an arbitrary polynomial-space computation. No structural properties of the underlying machine are needed below.

For the use of projected shifted dimensions in lower bounds see [Kumar and Saraf](https://arxiv.org/abs/1404.1950). For related computational experiments on shifted dimensions see [Hudgeons, verification scripts for generic products of linear forms](https://github.com/bhudgeons/shifted-partials-saturation/tree/6d45ba4ffc007dd59958853191724c945f162a52). Neither genericity nor numerical rank estimates enter the proof.

## A congruence for an arbitrary homogeneous multilinear input

Let $F$ be any nonzero homogeneous multilinear form of degree $2j>0$. Choose a power of two $q>4\ell$ with $q\ge4$, and set $k=qj$. Replace each variable $x_i$ by a product of $q$ fresh variables in block $i$. Call the resulting degree-$2k$ form $G$. For the moment allow $t$ additional variables outside these blocks when shifting $G$. For each $0\le a\le\ell$ we claim

$$
 S_a(G)\equiv [X^a](1-X)^{-t}\,h_j(F),\qquad
 P_a(G)\equiv [X^a](1+X)^t\,h_j(F)\pmod4.
$$

To see this, assign to a monomial its vector of exponents in each block modulo the subgroup $\mathbb Z(1,\ldots,1)$, and its actual exponents on the extra variables. This weight grades the polynomial space as a direct sum. Every monomial of $G$ has weight zero. A fixed derivative subtracts a fixed weight from each surviving term and multiplication adds a fixed weight. The squarefree projection also respects weights. Consequently each shifted derivative is homogeneous for this grading and the desired dimension adds over weights.

Independently rotate the variables of every block cyclically. These permutations preserve $G$, the family of rows and the projection, so all weights in an orbit have equal dimension. Orbit sizes are powers of two. Only orbits of size one or two can contribute modulo four. In such an orbit the square of each rotation fixes the weight. A rotation changes an exponent vector by a constant vector only when the constant is zero, by summing integer coordinates. Hence every contributing monomial has period dividing two in each block, so its total degree within the blocks is divisible by $q/2$.

That degree equals $k$ plus the number of shift factors in the blocks. As $a<q/2$, all shift factors must be external. For each external monomial the resulting space is a copy of the unshifted derivative space, also for the projected variant when the external monomial is squarefree. Distinct external monomials have disjoint supports. All weights with internal shifts together contribute zero modulo four.

It remains to compute the unshifted dimension modulo four. Each surviving residual monomial is squarefree. For an orbit of size at most two each block is empty, full or alternating. At most one block can alternate since rotations act independently. One alternating block would force total degree $q/2$ modulo $q$, whereas $k=qj$. Thus only full and empty blocks occur. Any derivative giving a nonzero row of this weight removes whole blocks, and the rows with their full-block columns are precisely those for order $j$ on $F$ after relabeling. This proves both congruences by counting allowed external monomials. The argument uses integer orbit counts, so it also holds in characteristic two.

## Making all variables active

Choose $0\le s\le\ell$. On new variables disjoint from $G$ use the auxiliary form

$$
 A_s=(z_1\cdots z_s)\sum_{i=1}^q C_i,
$$

where the $C_i$ are squarefree monomials of degree $2k-s$ on pairwise disjoint private variable sets disjoint from the $z$'s. Set $f=G+A_s$. Now $t=s+q(2k-s)$ variables outside $G$ actually occur.

An order-$k$ derivative of $A_s$ must use a private variable to be nonzero, so it selects just one summand. Its residual monomial contains at least $k-s>\ell$ variables private to that summand. A shifted row from any other summand or from $G$ uses at most $\ell$ of those variables. Thus their column supports are disjoint. Derivative rows from $G$ and $A_s$ are obtained separately because $k>0$. All $q$ auxiliary contributions have the same dimension by permutation, so together they vanish modulo four, with or without projection.

Modulo $(4,X^{\ell+1})$ both $(1+X)^q$ and $(1-X)^q$ equal 1. Indeed for $1\le b\le\ell$ the identity $b\binom qb=q\binom{q-1}{b-1}$ gives divisibility of $\binom qb$ by four. We can therefore replace $t$ by $s$ in both coefficient formulas.

* Set $s=1$ for ordinary shifts of exact degree $\ell$. The coefficient of $X^\ell$ in $(1-X)^{-1}$ is 1.
* Set $s=\ell$ for projected shifts of exact degree $\ell$. The coefficient of $X^\ell$ in $(1+X)^\ell$ is 1.
* Set $s=0$ for bounded shifts. For both measures the degree-zero coefficient is 1 and all higher coefficients through $\ell$ vanish modulo four. Different shift degrees give distinct homogeneous degrees, so dimensions add at every cutoff.

Each requested dimension therefore agrees with $h_j(F)$ modulo four. Absolute irreducibility follows because any nontrivial factorization of a homogeneous multilinear form over an extension field partitions its variables between positive-degree homogeneous factors. Taking a monomial from $G$ and one from $A_s$ and interchanging one factor between them would force a mixed monomial, impossible since the factors have disjoint variables and no cancellation of such products is possible.

## Resources

The least eligible $q$ is $O(1+\ell)$. Substitution and the auxiliary list use polynomial output length and are generated by logspace counters on the sparse input and unary shift. This proves hardness by composition. For membership, index rows by derivative subsets and shift exponents and columns by monomials of the appropriate total degrees. All indices require polynomial space. Entries are obtained by scanning the input, applying the derivative and shift and testing the projection if needed. Each fixed row maps distinct surviving input monomials to distinct columns. Thus entries remain zero or one. The [polynomial-space rank algorithm, §5](../GeometricIPSAndDerivativeBits/RankBits.md) applies over every fixed field. For bounded shifts one may sum the ranks over the degrees. This completes the proof.

