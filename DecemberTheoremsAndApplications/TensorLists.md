# When can finitely many tensor isomorphisms cover an infinite family?

**Status.** An informal application of the [fixed torus calculation](Exponents.md) from [OpenAI, effective Zilber–Pink, Theorem 1.2 and §6.3](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/paper.pdf). This continues the project's [work on tensor non-isomorphism refutations](https://github.com/Dugongue/MathProofs/tree/cdab8f1ad6d2ffcc57fc86136ff03505b980c502/SeparatingPolynomialsAndTensorIsomorphismRefutations) and is related to [Galesi, Grochow, Pitassi and She, Theorem 4.1 and Open Question 7.1](https://arxiv.org/pdf/2305.19320). We compute exact degree strata of a given family. The general asymptotic question in terms of tensor rank is left open. No independent verification of the manuscript or priority claim is intended.

## Inputs and conclusions

Let $n$ range over a specified Presburger subset of $\mathbb Z^d$. The entries of two three-tensors $T(n),S(n)$ of the same format are Laurent polynomials with algebraic coefficients in
$$
 x_j(n)=\prod_{i=1}^k\alpha_i^{L_{ij}(n)},\qquad 1\le j\le m,
$$
for algebraic nonzero $\alpha_i$ and integral affine $L_{ij}$. Keep a fixed bound on $m+k$ and the torus data of the cited result. The tensor dimensions and Laurent degrees can vary with the input. The same calculation allows rational function data over the independent constants in [the switching theorem](Schedules.md), including its dependence on Schanuel.

Work over $\mathbb C$. A transporter is a triple of invertible matrices sending $T$ to $S$ by their tensor product. Write the polynomial equations in the matrices and three formal inverse matrices as $f_i(x,Y)=0$, including both orders of the inverse identities.

**Theorem.** The following tasks are effective.

1. Describe all indices admitting a transporter. On the complementary indices compute the minimum degree of a Nullstellensatz refutation and the minimum degree of a polynomial calculus refutation as finitely valued functions with Presburger level sets. On each piece of a computable finite Presburger partition, supply refutations of the minimum degrees with coefficients rational in $x(n)$ and denominators nonzero throughout that piece.
2. Determine whether finitely many **constant** transporters suffice collectively over all positive indices. If so, compute the smallest number, exhibit such a list and describe where each works.
3. On all negative indices solve the analogous minimum-list problem for constant Nullstellensatz multipliers. Here the identities are $1=\sum_i H_i(Y)f_i(x(n),Y)$ and each list entry is a tuple of fixed polynomials $H_i$. There is no a priori degree bound on these polynomials.

## Degree and witness strata

By elimination over algebraically closed fields the existence of a transporter is a Boolean combination of polynomial conditions on $x$, clearing Laurent denominators on the torus. The torus calculation turns this into a Presburger condition on $n$.

For Nullstellensatz degree $D$ require each product $H_i f_i$ to have degree at most $D$ in $Y$. Split according to the actual degrees of the $f_i$ after specialization, ignoring any zero equation. The coefficients of the $H_i$ up to degree $D-\deg_Y f_i$ are unknowns in a linear system obtained by equating coefficients of the identity. A negative degree bound forces a zero multiplier. Pivoting by a fixed rule and splitting on zero pivots gives constructible cases and rational functions for witnesses in every consistent case.

For polynomial calculus we allow linear combinations of previous lines and multiplication of one line by one variable. In the finite vector space of polynomials of degree at most $D$ start with the span $V$ of the input equations of degree at most $D$. Iterate
$$
 V\longmapsto V+\sum_j Y_j\bigl(V\cap\mathbb C[Y]_{\le D-1}\bigr).
$$
At $D=0$ the lower space is zero. Each strict increase raises dimension, so the process terminates. Every generated vector has a derivation within the bound. Conversely the stable space contains every line of such a derivation by induction, since a nonzero polynomial multiplied by a variable gains exactly one degree. Test whether the stable space contains $1$. Keeping the linear combinations used in elimination recovers the derivation. Again all pivot decisions are constructible and the line coefficients are rational in $x$ on each branch.

Run these tests in increasing degree, projecting all branches onto the indices by the same torus calculation. At each stage Presburger emptiness tests whether any negative index is still uncovered. Termination follows already from the fixed-format Nullstellensatz bound for the family. Here is a proof avoiding any choice of numerical bound. Otherwise choose a sequence of coefficient tuples giving inconsistent systems whose minimum degrees tend to infinity. In a nonprincipal ultraproduct of the algebraically closed fields the system remains inconsistent, since absence of a common zero is a first-order condition. The ultraproduct is algebraically closed, so the Nullstellensatz supplies an identity of some finite degree $D$. Existence of such a bounded identity is itself first order by the coefficient test. It must therefore hold on an ultrafilter-large set of indices, contradicting divergence. A Nullstellensatz identity yields a polynomial calculus derivation within the same degree by building its monomial multiples and summing. This proves termination for both tests. Taking the first successful degrees and branches gives the claimed partitions.

## Removing all dependence on the index

For either sign, decompose its Presburger set into finitely many linear sets
$$
 n=a+\sum_{j=1}^s t_j b_j,\qquad t_j\in\mathbb N.
$$
Then $x(n)=x(a)\prod_j g_j^{t_j}$ for fixed torus points $g_j$. The Zariski closure is the translate by $x(a)$ of the subgroup defined by the lattice
$$
 L=\{v\in\mathbb Z^m:g_j^v=1\text{ for every }j\}.
$$
Indeed restricting a Laurent polynomial to the linear set groups its monomials according to the vectors $(g_j^v)_j$. Distinct such characters on $\mathbb N^s$ are independent by successive Vandermonde systems in the $t_j$. Thus vanishing on the set forces vanishing everywhere on the stated translate, and the reverse inclusion follows from the defining equations. Compute $L$ by multiplicative relations as in the torus calculation. In the rational function variant, first impose zero total exponents on coprime nonconstant factors in one variable, then descend to scalar parts in one fewer variable.

Smith normal form gives coordinates in which the subgroup is defined by $z_i^{d_i}=1$ on some coordinates, the others free. Splitting roots of unity lists its irreducible components. This argument includes singleton linear sets. Take the union of the resulting finite lists of translated tori.

A constant transporter works on a Zariski closed subset of the phase torus, since only equality of tensor entries remains. The same holds for a fixed tuple of refutation multipliers, by coefficient comparison in $Y$. Therefore a finite list covering the actual indices must cover their closure. Each irreducible translated torus must then be covered in its entirety by one list entry, since it cannot be a finite union of proper closed subsets. Conversely covering the listed tori suffices.

For each subset of the finite list of tori compute whether one witness works on every member of that subset.

* **Transporters.** Substitute each torus parametrization into the equations and equate all Laurent coefficients in the free coordinates. Solve the resulting finite polynomial system in the common matrices and their inverses over the algebraic closure of the coefficient field. Algebraic elimination gives both the decision and witnesses.
* **Refutations.** Substitute the parametrizations in $\sum_i H_i f_i=1$. Compare the finitely many Laurent coefficients, keeping $Y$ formal. This produces one matrix equation $M(Y)H(Y)=b$ over the polynomial ring in $Y$. The vector $b$ must belong to the module spanned by the columns of $M$. A module Gröbner basis with recorded column operations decides membership and gives the multipliers. For clarity, one reduces leading terms only within matching module coordinates and adds nonzero remainders of pairs in a common coordinate. The leading monomial submodule increases strictly on each addition, so this terminates by the ascending chain condition. The usual leading-term cancellation argument then gives the membership test. Field extension to $\mathbb C$ does not change the result, since the same basis and division work over the larger field.

Minimum set cover on this finite collection now returns the optimum or reports that no finite list exists. The empty index set requires zero witnesses. Testing the resulting fixed witnesses pointwise again gives Presburger formulas. For coefficients algebraic over the rational function field, expand the fixed witness coefficients in a basis of a common finite extension over that field. Equating every basis coefficient to zero brings each test back to the base field without new torus coordinates. $\square$

## Two failures of uniformity

Take scalar tensors, $x=2^n$ and $n\ge1$. From $1$ to $x$ every index has a transporter, while a fixed triple of nonzero scalars works at most once. Thus no finite list suffices. From $x-1$ to zero every index has a refutation. A finite list of constant multipliers would cover the entire phase torus by irreducibility and density, including $x=1$ where the tensors are both zero. This is impossible. Both examples have rank at most one. Neither obstruction concerns the size of an individual certificate.
