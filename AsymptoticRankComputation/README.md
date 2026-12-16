# When asymptotic tensor rank encodes computation

*Research proofs for independent review*

For a finite tensor $T$ over a ring $A$, group corresponding modes in each power and let $R_A$ count unrestricted simple terms. We ask whether the number

$$
\widetilde R_A(T)=\lim_{n\to\infty}R_A(T^{[n]})^{1/n}
$$

can encode halting. We give a positive answer over a fixed computable commutative ring. We also explain why the construction cannot be transferred to a fixed cutoff over a computable field.

## The result in a small format

Over one countable computable algebra over the rationals, take a $2\times2\times2$ array with seven entries one and an eighth entry $1+x_i$, also a unit. The ring is fixed before the input $i$ is given. Addition, multiplication and equality are computable. The one-copy rank is always two. Even the exact finite-power ranks are uniformly computable. Nevertheless the asymptotic rank is one if program $i$ halts on input $i$, and two otherwise.

The key is the time until the first missing term. If $x_i$ first vanishes at exponent $h_i$, then the exact rank at power $n$ is

$$
\sum_{0\le j\le n,\ j<h_i}\binom nj .
$$

For example, if $h_i=4$, the first six ranks are $2,4,8,15,26,42$. When there is no vanishing power they are $2,4,8,16,32,64$. The first sequence grows polynomially and the second exponentially. The vanishing test itself is undecidable in the chosen presentation, although every bounded test is decidable.

## The scope of the answer

The input selects one of infinitely many ring generators. The construction exploits nilpotence, and the ring contains nonzero nilpotents. The result is about the asymptotic rank of actual powers, with no projections or restrictions on the decompositions. It gives no such undecidability theorem over the integers, rationals, real numbers or complex numbers. For the original integral pencil the limit is fixed even after arbitrary nonzero base change.

1. [Asymptotic rank one versus two](Rank.md) gives the construction and the exact rank formula. A second family uses the integral pencil to put two independent computations into the ordinary rank and asymptotic rank of the same tensor. The latter application uses the earlier pencil theorem.
2. [Fixed cutoffs and the nilradical](Classification.md) identifies the computational degree of each fixed weak cutoff over computable algebras over fields and over computable rings of finite characteristic. It uses the cited residue-field and closed-sublevel theorems.
3. [Fields and finite powers](Fields.md) proves a uniform finite-scale approximation result and describes the restrictions on robust encodings over fields. It makes no claim of an effective scale as the accuracy and rank bound vary.
4. [Growth of a graded binary family](Graded.md) gives a complementary construction over ordinary fields with compatible coordinate projections. Its growth rates include all upper semicomputable reals from one to two. This changes the operation on powers.
5. [One tensor beyond a given proof system](Independence.md) collects the integral deductions about simultaneous independence at every finite power, approximation, adjacent inputs and witness recovery.
6. [Two integral blocks](Blocks.md) gives the exact finite defect for a direct sum of two instances, using an estimate over principal ideal domains.
7. [Finite checks](Checks.md) gives executable examples for the truncated ranks, two-block argument and graded language.

The integral applications use *Integral tensor rank with one variable entry* and the simultaneous theorem in *One variable entry and the geometry of optimal tensor witnesses*. The basic rank-one versus rank-two limit calculation does not depend on those manuscripts.
