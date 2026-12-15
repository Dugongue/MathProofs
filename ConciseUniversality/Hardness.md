# Minimum border rank with a supplied rank-one basis of the radical

**Theorem.** The following input restrictions hold simultaneously.

* The tensor is binary of format $q\times q\times q$. Its first slice is $I_q$. All other slices are independent rank-one matrices supported in a common strictly upper rectangular corner. Their products, including squares, are zero.
* Each nonidentity slice has at most 16 nonzero entries. The tensor is concise and has $O(q)$ nonzero entries.
* The one-copy border rank is promised to be either $q$ or $q+1$.

Over the reals, deciding whether Euclidean border rank is $q$ is $\exists\mathbb R$-complete under deterministic polynomial-time many-one reductions. One may additionally promise complex border rank $q$ in both cases. The construction supplies a Gaussian-rational point certifying the complex answer via the proof below. In this real reduction the asymptotic tensor rank over each of the rationals, reals and complex numbers is exactly $q$ in both cases.

Over the algebraic closure of **each** field, deciding whether border rank is $q$ is NP-hard. This statement uses the same binary reduction for all characteristics. Here border cactus rank has the very same gap. In both the real and algebraically closed versions the positive case reaches $q^a$ after every positive grouped power $a$, and the negative case strictly exceeds $q^a$ at every such power.

The key distinction is that a rank-one basis of the radical is given even in the negative case. Passing from the radical to the unital slice space changes the decision problem.

## 1. A general projective feasibility test

Let $A$ be an $s$-dimensional space of $b\times b$ matrices with a basis $M_1,\dots,M_s$. Use the [bounded-support lift](Corner.md) with $H=b$ and $p>2b$ a prime different from five. Here we use the factorization $M_j=M_j I_b^{\mathsf T}$ with $b$ columns, even for a basis element of small rank. Let $\ell=5p$, $m=2\ell^2 s$ and $q=m+1$. Lift **every** basis element and put the resulting $m$ independent rank-one matrices in an upper corner. There is space since $2(b+3\ell s)<q$. Adjoin $I_q$.

If $A$ contains a nonzero rank-one matrix, the tensor reaches border rank $q$. Indeed for a generic basis of $A$ all coordinates of that rank-one matrix are nonzero. The signed sums of the lifts therefore express it using every lifted point, giving a circuit. [Lemma 1](Corner.md) applies. Now specialize to the specified basis. The lift factors are polynomial in the basis entries because the right factor was fixed to be $I_b$. Generic bases are dense both in the real Euclidean case and over an algebraically closed field in its Zariski topology. Thus the same conclusion holds for every basis. This argument does not require a generic choice in the reduction itself.

If $A$ contains a matrix of rank exactly two, the same argument gives border rank at most $q+1$. When no rank-one matrix exists, split the rank-two matrix into two nonzero rank-one summands. Neither is in $A$ and hence neither is in the lifted span, by the original-block intersection property. For a generic basis their sum has a full-support expansion. The $m$ lifts and both pieces thus form a circuit in dimension $m+1$. Apply Lemma 1 in order $q+1$ and project away the extra generator and the extra middle coordinate of the identity. Specialize as above.

If $A$ contains no rank-one point over the field in question, the projective rank-one section of the unital slice space has exactly $m=q-1$ rational points, all isolated with zero tangent, by [the corner and lift lemmas](Corner.md). Over an algebraically closed field this gives the desired obstruction at all powers by the Hilbert and product arguments of Lemma 2. Over the reals only the real points matter. The product proof works verbatim on real points and real tangent vectors. It gives $(q-1)^a$ real points with zero tangent at power $a$.

For completeness, a real limit of tensors of rank at most $Q=q^a$ with $Q$ independent slices at the limit would have slice spaces approaching the limiting slice space, each eventually spanned by $Q$ independent real rank-one matrices. Pass to limits of the $Q$ projective basis points by compactness. Two must coincide. Normalize both approaching matrices at the same pivot and divide their difference by its norm. A subsequence tends to a unit vector in the limiting slice space, with pivot entry zero. Subtract the minor equations and divide by the same norm. The limiting vector kills every minor differential, contradicting zero projective tangent. This proves the strict real obstruction even when additional nonreal components exist.

## 2. A sparse binary presentation of homogeneous quadrics

Suppose the homogeneous equations in $x_1,\ldots,x_d$ are sums of distinct quadratic monomials, all coefficients one. For a symmetric matrix $S$ on these indices let $L_j(S)$ replace each monomial $x_i x_h$ of the $j$th equation by $S_{ih}$. Define the matrix space

$$
A=\left\{\operatorname{diag}(S,L_1(S),\ldots,L_f(S)):\ S=S^{\mathsf T}\right\}.
$$

A nonzero member has rank one exactly when $S$ is proportional to a nonzero square $xx^{\mathsf T}$ and $x$ solves every equation. This works over arbitrary fields, since any nonzero symmetric rank-one matrix has proportional factors. Use the basis given by single diagonal entries and symmetric off-diagonal pairs of $S$. The resulting graph basis matrices are binary with at most one nonzero in each column, regardless of the number of equations. In the lift, the rows of $U$ have disjoint supports and so do those of $V$. Each column of $M_jU$ therefore has at most one nonzero and the same holds for $I_b V$. The private parts add three ones to each factor, so each lifted slice actually has at most **16** ones. No cancellation or division is needed in a binary slice.

Here is a uniform way to reach the required equation format.

1. Large integer coefficients can first be eliminated in polynomial size. Make scalar multiples of variables by signed linear gates for doubling and addition using binary expansions of the absolute coefficients. Replace a term $cxy$ by the product of the new variable for $cx$ and $y$. An equation $L=0$ for a homogeneous linear gate is imposed by $x_i L=0$ for every variable in that gate. At a field-valued point either one such variable is nonzero or the equation already holds. The new variables are uniquely determined at solutions and vanish when the originals vanish. Treat the small coefficients as repeated signed terms.
2. Replace each signed occurrence of a product by a product using a fresh copy of its first variable, negated for a negative term. To obtain a negative copy $v$ of $u$, impose $u^2+uv=v^2+uv=0$, meaning two equations with right side zero. These force $v=-u$ even when $u=0$. Two successive negations produce a positive copy. Fresh labels ensure that the monomials of each resulting sum are distinct. The copy equations themselves already have this form.

These steps preserve existence of a nonzero solution over every field. Only field-valued feasibility is used here. The presentation is polynomial in the bit length. A suitable prime of linear size may be found deterministically by trial division using Bertrand's postulate, with small cases handled by starting above five.

## 3. Real and algebraic hardness

For the real case start from feasibility of homogeneous integer quadrics with a nonzero real solution. This is $\exists\mathbb R$-complete by [Schaefer, Cardinal and Miltzow, A6](https://arxiv.org/pdf/2407.18006#page=42). After the binary conversion append two otherwise unused variables $y,z$ with $y^2+z^2=0$. This preserves real feasibility. Over $\mathbb C$ the vector with $y=1,z=\mathrm i$ and all other coordinates zero is always a witness. The diagonal basis matrix for $y$ in the graph space has rank two, giving the promised upper bound over the reals. The construction of Section 1 proves hardness and the grouped-power dichotomy. Membership uses [the distance-zero problem A40](https://arxiv.org/pdf/2407.18006#page=50). For the polynomial residual vector $P(w)$ of a sum of $q$ simple tensors minus the input, the distance from its graph to the plane of pairs $(v,0)$ is $\inf_w\|P(w)\|$. Both descriptions have polynomial size, so the distance-zero test gives membership.

For the algebraically closed case reduce [graph three-colorability](https://doi.org/10.1016/0304-3975%2876%2990059-1). With homogenizing variable $t$, assign three unknowns $x_{vi}$ per vertex. Impose

$$
x_{vi}^2=t x_{vi},\qquad x_{vi}x_{vj}=0\ (i\ne j),\qquad
t\sum_{i=1}^3 x_{vi}=t^2,\qquad
x_{vi}x_{wi}=0\quad(vw\text{ an edge}).
$$

At $t=0$ all variables vanish. Otherwise scale $t$ to one. The pairwise products enforce at most one chosen color and the sum enforces exactly one, independently of characteristic. Apply the binary conversion and append a fresh variable with sole equation $y^2=0$. The diagonal generator for $y$ has rank two. This proves all the promised algebraic bounds.

## 4. Asymptotic rank over the rationals

In the real reduction even a negative instance $T$ satisfies

$$
q^a<\underline{\mathrm R}_{\mathbb R}(T^{\otimes a})
\le \mathrm R_{\mathbb Q}(T^{\otimes a})
\le \binom{a+q^3-1}{q^3-1}q^a
\qquad (a\ge1).
$$

Here the underline denotes Euclidean border rank and the right side concerns ordinary tensor rank. The upper bound holds for any rational tensor in this format with complex border rank at most $q$.

Indeed let $V$ be the rational span of $X^{\otimes a}$ for rational tensors $X$ of rational rank at most $q$. Every rational linear form vanishing on $V$ gives a polynomial identity on the rational factor entries of a sum of $q$ simple tensors. Since the rational field is infinite this is a polynomial identity over the complex numbers. By closure the same form vanishes on $T^{\otimes a}$. This tensor is rational, so it belongs to $V$. The dimension of $V$ is at most the displayed binomial coefficient by symmetry in the $a$ copies. Take a basis from the spanning set and expand each basis tensor into at most $q^a$ simple tensors. This proves the inequality.

For fixed $T$ the prefactor is polynomial in $a$. Taking $a$th roots and using the flattening lower bound gives asymptotic rank $q$ over all three fields. The finite-power obstruction is compatible with that exact limit.

## Consequences for commuting matrices

The same reductions apply to the closure of simultaneously diagonalizable tuples of these independent pairwise-annihilating matrices, by the first-slice normalization in [Lemma 1](Corner.md). In the real version this means Euclidean closure of tuples simultaneously diagonalizable over the reals. The algebraic assertion also holds for the variety of reductions over the complex numbers. Over the reals use the Euclidean closure of real split diagonal planes. The real points of the complex variety would include the negative instances of the real reduction. The complex and real distinctions concern the field and topology of degeneration. The ordinary tensor rank need not attain the flattening bound.
