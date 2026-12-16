# Fixed asymptotic rank cutoffs and the nilradical

*Research proof for review. The lower bound is elementary. The classification also uses two cited structural theorems.*

## 1. Computational classification

A computable ring here is a countable commutative ring $A$ with identity, effective encodings for its elements, computable arithmetic and decidable equality. Assume $1\ne0$. Write $\mathrm{Nil}(A)$ for the set of elements having a positive power equal to zero. For order $k\ge3$, rank is the least number of simple tensors over $A$. In the power $T^{[n]}$ group corresponding modes. Write

$$
\rho_A(T)=\lim_{n\to\infty}R_A(T^{[n]})^{1/n}=\inf_{n\ge1}R_A(T^{[n]})^{1/n}.
$$

The equality follows by submultiplicativity, including the case of an eventually zero power.

**Theorem.** Fix $k$ and a nonnegative real cutoff $q$. Suppose $A$ contains a field or has finite characteristic. Then the decision problem $\rho_A(T)\le q$ for finite arrays of arbitrary dimensions is truth-table equivalent to membership in $\mathrm{Nil}(A)$. In fact one direction uses a single tensor of side $\lfloor q\rfloor+1$, and the other asks a finite list of nilpotence questions computed before receiving any answers, accepting precisely when all answers are positive. The procedures are nonuniform in the fixed cutoff and characteristic.

Thus for each such fixed ring the decision problem has exactly the Turing degree of its nilradical. In particular it is computably enumerable and is decidable for every reduced computable algebra over a field. We will realize every computably enumerable degree with a fixed computable algebra for that degree, already at the cutoff one.

## 2. A single entry tests nilpotence

This direction works over **every** nonzero commutative ring. Put $d=\lfloor q\rfloor$. Take the order-$k$ diagonal tensor with $d$ unit entries and last entry $x$. If $x$ is not nilpotent there is a prime ideal avoiding $x$. Over the fraction field of the domain modulo that prime the diagonal has full support, so flattening its powers gives the lower bound $(d+1)^n$, matching the obvious upper bound over $A$. If $x^h=0$, only words using the last coordinate fewer than $h$ times survive. For $d\ge1$ the power rank is bounded by

$$
d^n\le R_A(T^{[n]})\le\sum_{j=0}^{\min(n,h-1)}\binom nj d^{n-j}.
$$

Use the unit subarray over any residue field for the lower bound. The roots converge to $d$. For $d=0$ the power is eventually zero. This proves the single-query reduction.

## 3. From tensor tests to coefficient tests

We use [Sheshadri, *Coefficient-space computation and arithmetic tensor complexity*, Theorem 4.6](https://arxiv.org/pdf/2612.00999#page=42), which gives

$$
\rho_A(T)=\max_{\mathfrak p\in\operatorname{Spec} A}
\rho_{\kappa(\mathfrak p)}(T_{\mathfrak p})
$$

under the ring hypotheses of the theorem. Here $\kappa(\mathfrak p)$ denotes the fraction field of $A/\mathfrak p$. The other input is the closed-sublevel theorem of [Christandl, Hoeberechts, Nieuwboer, Vrana and Zuiddam](https://arxiv.org/abs/2411.15789). The [field argument](Fields.md) gives a finite list of equations over the prime field for the sublevel in each fixed format, valid over all extensions of that prime field.

Only finitely many residue characteristics occur here. If $A$ contains a field there is just one. Otherwise the residue characteristics divide the fixed positive characteristic $N$ of $A$. First consider a single characteristic of residue fields. In characteristic zero clear rational denominators in the equations. In positive residue characteristic lift the coefficients to integers. For a ring of finite characteristic with several prime divisors, treat each prime $p$ separately and multiply its equations by an integer equal to one modulo $p$ and zero modulo every other prime divisor of $N$. This gives the correct tests simultaneously in all residue fields.

We explain why dimensions introduce no nonuniformity. Include all minors of size $d+1$ of every mode flattening. Also test the prime-field equations on every coordinate subarray with each side at most $d$ (using all available coordinates on shorter sides is enough). For $d=0$ the entries alone suffice. Over each residue field these conditions are necessary by restriction and the flattening lower bound. Conversely, if the flattening ranks are at most $d$, in each mode select at most $d$ coordinates whose projection is injective on the mode support. The tensor is recovered from the selected subtensor by linear maps in the modes, since each projection has a left inverse on its image. The two tensors therefore have equal asymptotic rank. The choices may vary from prime to prime because all such subtensors were tested.

Consequently membership in the sublevel is equivalent to every evaluated polynomial lying in every prime ideal, exactly nilpotence of each of finitely many computably produced ring elements. No computation of the prime ideals or determination of a field of fractions is required. This proves the theorem.

The same proof describes the sublevel for a fixed format by equations tested modulo the nilradical. For any *fixed finite list of coefficients* in a computable algebra over a field, the subalgebra they generate over the prime field is Noetherian. Its nilradical preimage in a polynomial presentation is a finitely generated ideal, so membership on polynomial expressions in that list is decidable nonuniformly by fixing its generators and using polynomial ideal membership. Nilpotence agrees in the subalgebra and the ambient ring. Thus the undecidable examples below require access to a varying supply of coefficients. They cannot be obtained by substituting an ordinary integer parameter into a fixed polynomial tensor over such an algebra.

## 4. What the classification does not say

The ring of integers satisfies neither hypothesis of the residue-field formula used above. The lower reduction still holds there, but nilpotence of integers is trivial. The argument gives no general upper reduction over the integers. A different elementary argument in the [main construction](Rank.md) suffices for its particular tensors. Neither the classification nor the fixed-threshold field algorithm furnishes a procedure uniform in arbitrary varying cutoffs.

[Overview and companion proofs](README.md)
