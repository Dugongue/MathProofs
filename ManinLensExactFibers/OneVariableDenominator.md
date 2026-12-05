# One-variable transfer from a number field to all its full-fraction subrings

For every $N\ge 1$ there is one explicit monic $G_N\in\mathbb Z[X]$ of degree at most $4N+1$, such that every positive integer divides an integer value of $G_N$ and $G_N$ has no zero in any number field of degree at most $N$.

These properties give an effective transformation of polynomial systems over $\mathbb Z$ with $n$ existential variables to systems with $n+1$ existential variables and the same number of equations. It preserves the entire projection onto the free parameter tuple. For every number field $K$ of degree at most $N$, unital subring $R\subseteq K$ with fraction field $K$, and tuple $u$ in $R$, the original system at $u$ has a $K$-solution exactly when the transformed system at $u$ has an $R$-solution. The transformation depends only on $N$ and the input system, including when $R$ has no given presentation.

Let $p$ be the least prime greater than $N+1$ and choose any prime $a\equiv 1\pmod{p^3}$. Use
$$
G_N(X)=(X^p-a)\Phi_p(X),\qquad \Phi_p(X)=1+X+\cdots+X^{p-1}.
$$
Dirichlet's theorem and primality testing make the choice of $a$ effective. Bertrand's postulate gives $p<2(N+1)$, so $\deg G_N=2p-1\le 4N+1$. Eisenstein at $a$ proves irreducibility of $X^p-a$, and Eisenstein at $p$ applied to $\Phi_p(X+1)$ proves irreducibility of $\Phi_p$. Their degrees are $p$ and $p-1$, both greater than $N$. A zero in $K$ would generate a subfield of $K$ of one of these degrees.

For a prime $\ell\equiv1\pmod p$, a nonidentity $p$-th root of unity in $\mathbb F_\ell^\times$ is a simple root of $\Phi_p$. Indeed it is a simple root of $X^p-1=(X-1)\Phi_p(X)$ with $X-1\ne0$. This case includes $\ell=a$. For $\ell\ne p$ and $\ell\not\equiv1\pmod p$, the $p$-th power map of $\mathbb F_\ell^\times$ is bijective, and $a\bmod \ell$ is nonzero. Its unique $p$-th root is simple as a root of $X^p-a$. Hensel lifting handles all prime-power moduli in these two cases. At $\ell=p$, apply the strong form of Hensel's lemma to $X^p-a$ at $1$, using $v_p(1-a)\ge3>2v_p(p)$. Thus $G_N$ has a root modulo every prime power. The Chinese remainder theorem gives a root modulo every positive integer.

The rational span of $R$ in $K$ is a finite-dimensional domain over $\mathbb Q$. Multiplication by each nonzero element is injective and therefore surjective, so this span is a subfield which contains $R$ and is consequently all of $K$. Given a candidate field witness $y=(y_i)$, choose a positive integer $d$ with $d y_i\in R$ for each $i$. Choose $x\in\mathbb Z$ with $d\mid G_N(x)$, and set $v_i=G_N(x)y_i\in R$.

For an input row $F(u,Y)=\sum_\alpha c_\alpha(u)Y^\alpha$ of existential degree $e$, output the row
$$
F^\sharp(u,V,X)=\sum_\alpha c_\alpha(u)V^\alpha G_N(X)^{\,e-|\alpha|}=0.
$$
A zero input row remains zero. The scaled witness solves the transformed system. Conversely, any solution $(v,x)$ over $R$ gives $G_N(x)\ne0$, even when $x$ is not rational. Division by $G_N(x)$ recovers a field witness. Every transformed row has degree at most $e\deg G_N$ in its existential variables and no increase in the degree in its free variables. Alternatively, retain $T=G_N(X)$ as one shared row of degree $\deg G_N$ and homogenize in $T,V$. That variant adds two variables and preserves the existential degree of the original rows. Both reductions preserve $\operatorname{HTP}(K)\le_m\operatorname{HTP}(R)$ for the finite-system language, regardless of any integer-definability result over $K$.

## The degree scale is optimal for monic guards of this type

A monic polynomial with these two properties must contain at least two distinct irreducible factors over $\mathbb Q$. Otherwise its squarefree part is irreducible of degree greater than $N$, and its Galois action on the roots is transitive of degree greater than one. That action has a derangement. To see this, the mean fixed-point count is one by orbit counting, while the identity fixes more than one point. The corresponding conjugacy class has positive Chebotarev density. Outside the finitely many primes of bad reduction, a prime with this Frobenius has no root of the polynomial, a contradiction. Each irreducible factor has degree at least $N+1$, since a root belongs to its own number field. Every such guard therefore has degree at least $2(N+1)$. By the prime number theorem the least prime greater than $N+1$ is $(1+o(1))N$, so the upper degree $2p-1$ has the optimal leading coefficient two. This lower bound concerns monic value guards. It places no restriction on general existential encodings of denominators.

## Exact degree in the elementary abelian two-group class

Let $D=2^r$ be the least power of two greater than $N$. Among monic guards with an elementary abelian two-group as splitting group the least possible degree is $D(D+1)$.

For the lower bound let $G$ be the splitting group and $H_i$ the stabilizer of one root in each distinct irreducible factor. The Frobenius criterion shows that the $H_i$ cover $G$, since $G$ is abelian. Each index is a power of two of size at least $D$. Since $1$ lies in every subgroup, at most $D$ such subgroups cover at most $D(|G|/D-1)+1<|G|$ elements. Thus at least $D+1$ factors are required, each of degree at least $D$.

For the upper bound, choose $2r$ distinct rational primes $q_i\equiv1\pmod8$ such that each is a square modulo every other. At each step choose a prime congruent to 1 modulo 8 and modulo all preceding primes. Quadratic reciprocity supplies the reverse direction. Disjoint prime support gives independent square classes. Then $L=\mathbb Q(\sqrt{q_1},\ldots,\sqrt{q_{2r}})$ has Galois group $\mathbb F_2^{2r}$, acting by the independent sign changes. At an odd prime outside the $q_i$, all $q_i$ are units, and their square classes span a space of dimension at most one in $\mathbb Q_\ell^\times/\mathbb Q_\ell^{\times2}$. At $q_i$, every other $q_j$ has a simple square root already in $\mathbb Q_{q_i}$. All $q_i$ are squares in $\mathbb Q_2$ and positive. Thus each decomposition group has order at most two.

Identify the additive group $\mathbb F_2^{2r}$ with the additive group of $\mathbb F_D^2$. Its $D+1$ one-dimensional $\mathbb F_D$-subspaces $H_i$ partition the nonzero vectors and each has index $D$. For each $i$ take an integral primitive element of $L^{H_i}$, and multiply their monic minimal polynomials over $\mathbb Q$. The fields and their primitive elements can be obtained by exact arithmetic in the multiquadratic basis. Every local decomposition group lies in some $H_i$, because it is trivial or generated by one vector. Hence every finite completion contains the image of some integral primitive element, so the product has a root modulo every prime power and hence every positive integer. The factor degrees are all $D$. Their splitting fields together generate $L$ because their stabilizers have trivial intersection. This gives the upper bound.

## Relation to prior results and PaperLib

Berend and Bilu give the general root-cover criterion and the degree-five example $(X^3-19)(X^2+X+1)$. The construction above uses the binomial-cyclotomic pattern uniformly to force the minimum factor degree above a prescribed field-degree bound. The one-variable transfer uses the entire intersective value set as denominators. The exact bound for the two-group class follows from the finite-field partition. [Berend and Bilu, *Polynomials with roots modulo every integer*](https://doi.org/10.1090/S0002-9939-96-03210-8).

The pinned PaperLib declarations Polynomial.IsEverywhereModSolvable.isIntersective and Polynomial.isIntersective_iff_isEverywhereModSolvable identify the congruence criterion with its recurrence formulation. Polynomial.hasNaturalDensity_modRootPrimeSet_splittingField gives the finite permutation input for the lower bound. The written proof above uses the classical results directly. [Pinned intersective module](https://github.com/google-deepmind/formal-papers/blob/642cfe616ff9cac7357068d0bb3f4043ef4a7be6/PaperLib/NumberTheory/Diophantine/IntersectivePolynomial.lean) · [Pinned Frobenius module](https://github.com/google-deepmind/formal-papers/blob/642cfe616ff9cac7357068d0bb3f4043ef4a7be6/PaperLib/NumberTheory/Chebotarev/Polynomial/FrobeniusDensity.lean)

## Exact field and ring scope

The argument also applies to any characteristic-zero field $K$ whose relative algebraic closure of $\mathbb Q$ has degree at most $N$, provided $K=R[(\mathbb Z\setminus\{0\})^{-1}]$. The first condition rules out zeros of $G_N$, which are algebraic over $\mathbb Q$. The second clears denominators by integers. Over a number field with $K=\operatorname{Frac}(R)$ this second condition follows from the rational-span argument. Over a general finitely generated field it must be checked separately. For example $\operatorname{Frac}(\mathbb Z[t])=\mathbb Q(t)$, but rational integer denominators cannot clear $1/t$.

The guard deliberately has a root in each $\mathbb Q_\ell$, so it is not a nonzero-denominator guard over finite extensions of $\mathbb Q_\ell$, even extensions of local degree one. The degree bound in the theorem is over $\mathbb Q$. Similarly, the guard cannot be uniform over all number fields of unbounded degree, since it acquires a root in the number field generated by any of its roots.
