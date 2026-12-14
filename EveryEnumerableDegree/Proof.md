# Every computably enumerable degree in one hypersurface family

*Written research argument. Independent verification is pending. No priority claim is made.*

**Research note.** This written proof proposal carries no priority claim and has not been independently reviewed or formally verified.

## Theorem

There is one polynomial $F(u,v,s,t,X)\in\mathbb Z[u,v,s,t,X]$ homogeneous in projective coordinates $X$ with the following properties. For every pair of complex constants $u,v$ in
$$
U=\mathbb C\setminus\{0,1728,6912/31\}
$$
it defines a smooth, geometrically integral hypersurface over $\mathbb C(s,t)$ with ample canonical bundle, index one and relative lines over the henselized local rings of all nongeneric points of $\mathbb P^1\times\mathbb P^1$ in its projective closure.

For each computably enumerable Turing degree $\mathbf d$, there is a **dense** set of algebraic constants $v\in U$ for which the decision problem
$$
\text{given algebraic }u\in U,\qquad H_{u,v}(\mathbb C(s,t))\ne\varnothing
$$
has Turing degree exactly $\mathbf d$. For every such selected $v$, the degree remains $\mathbf d$ when the input $u$ is restricted to any nonempty open disk with rational centre coordinates and positive rational radius contained in $U$. Both the positive and negative algebraic inputs are dense. All polynomial degrees are fixed. Input constants are given by exact algebraic numbers with isolating data.

## Recognizing a prime isogeny neighbour

Keep $E$ and $D_u$ from *Prime isogeny degrees as the exact section locus of a single hypersurface family* [P]. For algebraic $u\in U$ there is an algorithm computing the unique prime $p$ for which $E$ admits an isogeny of degree $p$ to $D_u$, or determining that no such prime exists.

First adjoin the full three-torsion of both curves to their common number field of definition, obtaining a computable number field $L$. If the curves are geometrically isogenous, their geometric Hom group is infinite cyclic by the non-CM argument of [P]. A generator $\phi$ cannot kill $E[3]$, since otherwise it factors through $[3]$ and would be divisible by three in this group. Every element of the absolute Galois group of $L$ acts on the generator by sign. Its restriction to $E[3]$ is fixed because both three-torsion groups are rational over $L$. This nonzero restriction rules out the minus sign. Thus a geometric isogeny exists if and only if an $L$-isogeny exists.

Run two searches in parallel. Enumerate positive degrees in increasing order and the finite subgroups of $E$ of each degree, comparing the quotient invariants with $u$ by exact algebraic arithmetic. This uses torsion calculations and Vélu's formulas as in [P]. Also enumerate the primes of simultaneous good reduction of $L$ and compare the two Frobenius traces by finite-field point counts. A disagreement excludes an $L$-isogeny. If no $L$-isogeny exists, such a disagreement must occur by the isogeny theorem of Faltings, in its Frobenius comparison form [A]. Thus exactly one search succeeds. In the positive search the first degree found is the degree of a generator. Any other degree is that degree times a square. Since $u$ excludes the isomorphic case, prime degree is possible exactly when this first degree is prime.

## Encoding the degrees

Let $(W_e)_{e\in\mathbb N}$ be an effective enumeration of the computably enumerable subsets of $\mathbb N$, chosen so each occurs. Set
$$
A_e=\{1\}\cup\{a+2:a\in W_e\}.
$$
This preserves Turing degree and gives a known member and nonmember. Choose a computable bijection between primes and ordered pairs of natural numbers with computable inverse, writing $c(p)$ for the first coordinate. In particular each fibre of $c$ is infinite. The relation
$$
p,q\text{ primes},\qquad c(p)\in A_{c(q)}
\tag{1}
$$
is computably enumerable. It can be imposed by one integer polynomial with auxiliary integer witnesses.

Use the projective construction of [P] with two independent copies of the composition test, one for $E,D_u$ with integer $p$ and one for $E,D_v$ with integer $q$. The arithmetic circuit imposes (1). Both tests use the same integer representatives, with separate root algebras and separate conic witnesses. The prime-degree calculation identifies the condition exactly with $u,v$ being prime isogeny neighbours of their respective degrees $p,q$ satisfying (1). The construction is uniform over the product open. The finite étale descent described in [P] uses only projective bundles on an affine base and finitely many generating sections, so it also works with two parameters. The transfer theorem [T, Section 4] explicitly permits a tuple of constant parameters. Using the same additional quadrics and cubic point proves the geometric assertions exactly as in [P].

## Localizing in any disk

For each nonempty disk $D\subset U$, every sufficiently large prime $p$ admits a subgroup $C\subset E(\mathbb C)$ of order $p$ with $j(E/C)\in D$. Indeed the normalized Hecke measures of prime level at the point of $E$ tend to hyperbolic probability measure on the modular curve by Hecke equidistribution [H]. A nonnegative continuous function compactly supported in the inverse image of $D$ under the modular invariant can be chosen with positive integral. It therefore has positive average for all sufficiently large primes. All the invariants obtained here are algebraic since $E$ is defined over $\mathbb Q$.

Given a first coordinate $a$ and a rational disk as in the theorem, enumerate primes with $c(p)=a$, computing their finite lists of neighbours until finding one in the disk. Exact algebraic comparisons decide disk membership. The preceding paragraph proves termination without any effective equidistribution rate.

Choose $e$ with the prescribed degree and use this search in the $v$ coordinate with $c(q)=e$. For each such $v$, the decision problem in $u$ reduces to $A_e$ by the recognition algorithm, returning a negative answer if $u$ is not a prime neighbour. Conversely the same disk search produces, from any $a$, an algebraic $u$ inside the specified disk with $c(p)=a$. Its answer is exactly membership of $a$ in $A_e$. This proves the degree assertion. Using $a=1$ and $a=0$ proves the two density assertions.

## References

* [A] J. D. Achter, [Detecting complex multiplication](https://www.math.colostate.edu/~achter/math/isog.pdf), on effective isogeny comparison over number fields.
* [H] L. Clozel, H. Oh and E. Ullmo, [Hecke operators and equidistribution of Hecke points](https://doi.org/10.1007/s002220100126), Inventiones Mathematicae 144 (2001), 327–351.
* [P] *Prime isogeny degrees as the exact section locus of a single hypersurface family*, accompanying note.
* [T] *Undecidable rational points on smooth hypersurfaces over real function fields*, accompanying note, Section 4.
