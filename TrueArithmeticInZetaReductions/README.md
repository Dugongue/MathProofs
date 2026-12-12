# True arithmetic in every nontrivial finite-characteristic reduction of the multiple zeta algebra

Let $A$ be the integral span of the convergent numerical multiple zeta values, including $1$. Use the ordinary language of rings with no named periods.

**Conditional written theorem.** For every integer $N\ge2$, the first-order theory of $A/NA$ is many-one equivalent to true arithmetic. In fact the standard structure $(\mathbb N,+,\times)$ has a parameter-free interpretation there. The translations are computable uniformly in $N$. In contrast, for fixed $N$ the positive existential theory is NP-complete and agrees with that of $\mathbb Z/N\mathbb Z$.

We assume the [numerical Hoffman basis theorem](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Algebraic-independence-of-odd-zeta-values-December-11-2026/build/main.tex#L121-L156) of OpenAI's December 12 release and [Hirose's Theorem 4](https://arxiv.org/pdf/2610.23719#page=2) through the [integral multiple zeta algebra](../IntegralMultipleZetaAlgebra/README.md). The interpretation below uses finite-dimensional subspaces coded by annihilators. We include the dimension arithmetic explicitly.

## Removing the exceptional variable

Choose any prime divisor $p$ of $N$. The quotient by the definable ideal of $p$-multiples is $A/pA$. For $p=2,3$ this is
$$
R=\mathbb F_p[u_1,u_2,\ldots]/(u_1^p,u_2^p,\ldots).
$$
For $p\ge5$ it is $S=R[t]/(t^h)$ with $h=(p-1)/2$. These are the reductions of the divided power and Tate factors in the integral presentation.

In $S$ the ideal $(t)$ is definable without naming $t$. Use the elements $a$ satisfying
$$
a^h=0,\qquad \operatorname{ann}(a)=(a^{h-1}).
$$
They include $t$, and by the [exact annihilator test](../DefiningTheTateParameter/README.md) their linear part is a nonzero multiple $ct$ of $t$. If $a$ had a nonzero term free of $t$, take one $d u^\alpha$ of smallest total degree. The coefficient of $t^{h-1}u^\alpha$ in $a^h$ would be $h c^{h-1}d\ne0$. Indeed the factor free of $t$ consumes the entire available $u$ degree. This monomial survives the truncation, a contradiction. Thus the multiples of elements passing the test form exactly $(t)$, and we have a definable quotient isomorphic to $R$.

## Detecting the vector space

In $R$ the ideal $\mathfrak m$ of elements with zero constant term consists exactly of nonunits. For $a\in\mathfrak m$ we claim
$$
a\notin\mathfrak m^2\quad\Longleftrightarrow\quad
\operatorname{ann}(a)=(a^{p-1}).
$$
If $a$ has nonzero linear part, restrict first to a finite set of variables containing its support. Complete its linear part to a basis and use $a$ and the other basis elements as images of the variables. All have $p$th power zero. This substitution is an automorphism, since its linear part is invertible and the degree filtration is finite. Extending it by the identity on other variables proves the forward direction from the case of a single variable.

For completeness the reverse implication uses the same Koszul obstruction as the exact annihilator test. Restrict to finitely many variables by sending all others to zero. Lift $a$ to $f$ in the square of the maximal ideal $\mathfrak n$ of $P=\mathbb F_p[u_1,\ldots,u_d]_{(u_1,\ldots,u_d)}$. Then
$$
f^p=\sum_i b_i u_i^p,\qquad b_i\in\mathfrak n
$$
by Frobenius. In the Koszul complex on $(u_i^p,f)$ the only homology is in degrees zero and one, since the first sequence is regular. It is $R_d/(a)$ and $\operatorname{ann}_{R_d}(a)$ respectively for the finite truncated ring $R_d$. If the annihilator equality holds, the second is free of rank one over the first on $a^{p-1}$ by equality of dimensions. Its cycle representative $v=f^{p-1}e_f-\sum b_i e_i$ has all entries in $\mathfrak n$. Adjoining a degree-two divided power variable with $dW^{[j]}=vW^{[j-1]}$ gives a free resolution of $R_d/(a)$. Indeed filtering by $j$ pairs every positive-index copy of degree-zero homology isomorphically with the preceding copy of degree-one homology. All differentials vanish after tensoring with the residue field, so this would give nonzero Tor in arbitrarily high degrees, impossible by the finite Koszul resolution of the residue field over $P$.

Consequently $\mathfrak m^2$ is definable, and so is the vector space $V=\mathfrak m/\mathfrak m^2$ with addition and scalar action by the finite prime field.

## Coding all finite subspaces

Use each nonzero $b\in R$ to code the image $U_b$ in $V$ of $\operatorname{ann}(b)$. This is finite-dimensional. Indeed choose finitely many variables supporting $b$. A putative annihilator with a nonzero linear coefficient on an outside variable has a coefficient at that outside variable, viewed as a polynomial in the outside variables over the finite truncated ring, which is a unit. Multiplication by $b$ cannot annihilate it.

Conversely, given a finite-dimensional subspace, take linear representatives $v_1,\ldots,v_d$ of a basis and use
$$
b=v_1^{p-1}\cdots v_d^{p-1}.
$$
By a finite linear coordinate change this is nonzero and its annihilator is the ideal generated by those linear forms. For the zero subspace take $b=1$. Membership in $U_b$ is definable by lifting a vector to an element annihilating $b$. Equality, inclusion, sums and directness of finite subspaces are therefore first-order relations.

## Arithmetic of dimensions

For disjoint finite subspaces $U,W$ a linear map $U\to W$ is coded by its graph, a subspace of $U+W$ projecting bijectively onto $U$. Evaluating the map is definable by membership of $u+w$ in this graph. Arbitrary finite families of spaces and maps can be handled by taking disjoint copies. In particular an endomorphism is represented using a disjoint copy of its space and an isomorphism to that copy. Equal dimension of two spaces, even if they intersect, means both admit isomorphisms to a common disjoint copy. Such fresh spaces exist by infinite dimension. Thus dimensions form an interpreted sort. Zero is the dimension of the zero subspace, one corresponds to minimal nonzero subspaces, and addition is given by direct sums of copies.

Here is a multiplication test using only a fixed number of spaces and maps. For $a>0$, to test $c=ab$, take spaces $W,E$ of dimensions $a,c$. Ask for pairs of endomorphisms $S,T$ on $W$ and $S',T'$ on $E$ with the following properties.

1. The only common invariant subspaces of $S,T$ are zero and $W$, and $\dim\ker S=1$.
2. No proper subspace of $E$ contains the images of all linear maps $f:W\to E$ satisfying $fS=S'f$ and $fT=T'f$.
3. The kernel of $S'$ has dimension $b$.

For existence when $c=ab$, take the two opposite shifts along an ordered basis of $W$, with zero at the respective ends. They have no common nonzero proper invariant subspace. Applying a suitable power of the backward shift to a nonzero vector gives a nonzero multiple of the first basis vector, and the forward shift then generates the basis. Use $b$ copies of this pair on $E$.

Conversely, every nonzero intertwiner is injective by the first condition. Its image is simple under the two target operators. Starting with the zero space, whenever the sum obtained is proper, the second condition provides another image not contained in it. Its intersection with the sum is invariant, hence zero by simplicity. Finite dimension ends the construction with a direct sum of copies of $W$ on all of $E$. Each copy contributes one dimension to $\ker S'$, so there are $b$ copies. This proves the multiplication test. For $a=0$ require $c=0$.

## Complexity

The interpretation gives the reduction from true arithmetic. Conversely the integral basis provides a computable presentation modulo $N$ by finite lists of monomials with coefficients modulo $N$. The generator counts in each weight are recursive and the multiplication constants are computed by the factorial and Tate formulas. Finite lists, operations and equality can thus be encoded in ordinary arithmetic. Relativizing quantifiers gives the reverse many-one reduction.

Finally the inclusion of $\mathbb Z/N\mathbb Z$ and the constant-term retraction are unital homomorphisms in opposite directions, so positive existential sentences have identical truth values. For fixed $N$ the finite ring gives NP membership. For hardness reduce Boolean satisfiability using idempotents $x^2=x$, negation $1-x$, conjunction by multiplication and disjunction by $x+y-xy$. Require the output to equal $1$. A Boolean solution works over the ring, and reduction modulo any prime divisor gives a Boolean solution in the converse direction. This proves the stated complexity gap.
