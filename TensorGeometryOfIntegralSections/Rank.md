# An integral tensor pencil with no polynomial family of minimum decompositions

Here rank is ordinary three-tensor rank, the least number of outer products over the indicated ring. This application uses an external representation theorem. It does not identify tensor rank with partial completion.

## The specialization gap

Given any total computable $g\colon\mathbb N\to\mathbb N$, there is a fixed integer pencil $T(t)=T_0+tE$ with $E$ a coordinate tensor and a fixed $r$ such that

$$
 \operatorname{rank}_{\mathbb Z} T(n)=r\quad(n\in\mathbb Z),
 \qquad
 \operatorname{rank}_{\mathbb Z[t]} T(t)=r+1.
$$

Every length-$r$ integral decomposition at $n\ne0$ has factor height (maximum absolute coordinate) at least $g(|n|)$ and at least $2^{|n|}$. There is a length-$(r+1)$ decomposition with entries of degree at most one. The polynomial rank gap persists after every nonconstant substitution $t=P(z)$ with $P\in\mathbb Z[z]$.

### External input and the signed parameter

We use [Undecidable integral tensor rank with one variable entry, Theorem 1.1 and Sections 4–6](https://hexagonmath.org/pdf/2612.02756v1). The stated theorem uses **positive** parameters. Its sparse pencil for a computably enumerable relation has a split flattening of rank $r$. At a nonempty fiber the integral rank is $r$. A minimum decomposition recovers an allowed integer output from a signed entry of a first-two-mode outer product divided by two. All slices except the exceptional two-entry slice are constant simple matrices. Its grouped-product conclusion recovers one output per slot at the product bound. These representation and recovery assertions are the external input. The positive-parameter gap below already follows from the theorem as stated.

For the signed extension start the cited construction at its integer polynomial (4.1) with the graph on **all** integers

$$
 b(m)=(g(|m|)+2^{|m|})^2 .
$$

This graph is Diophantine by DPRM. Omit the restriction excluding nonpositive parameters. Here is why this modification works, including where zero needs separate treatment.

* Proposition 4.3 uses the external parameter only in the cleared polynomial in (4.5). The integral lifting of the other variables and their rational two-adic restrictions do not use its sign. The parity of an integral polynomial in the stored variables still depends only on the prescribed integer parameter.
* In the anchor (5.1)–(5.3), cancellation uses $x_a y_b=m$ to infer $y_b\ne0$. This works for every nonzero integer. The circuit, split slice basis of Lemma 5.2, normalized simple matrices and recovery in Section 6 then work unchanged. The rigidity step there requires a nonzerodivisor, which suffices also for products of nonzero inputs.
* At zero only the forward direction is needed. The assignments in (5.3) satisfy the anchor equations also at zero. An integral graph witness therefore supplies a normalized simple matrix with pivot one, replacing the exceptional slice by an integral triangular basis change. The split flattening still gives the lower bound. No recovery claim at zero is used.

### Proof of the gap

At every nonzero integer input, recovery gives an entry of absolute value $2b(n)$ in some matrix outer product. Factor height $H$ thus satisfies $H^2\ge2b(n)$. Suppose there were a length-$r$ decomposition over $\mathbb Z[z]$ after substitution of a nonconstant integer polynomial $P$. Its finitely many coordinates at positive integers $z$ would be bounded by a polynomial in $z$. For large $z$, $P(z)$ is nonzero and $2^{|P(z)|}$ grows faster than every polynomial in $z$, a contradiction. A shorter decomposition is excluded by specialization. The upper bound follows by splitting the exceptional slice into its two coordinate cells and retaining the other $r-1$ simple slices. Taking $P(z)=z$ proves the assertion for the pencil.

### Arbitrary fixed powers

For every fixed $k\ge1$ the grouped power $T(n)^{\otimes k}$ has integral rank $r^k$ at every integer input by tensoring and the split flattening. Every length-$r^k$ decomposition for nonzero $n$ obeys the same height bound by slot recovery. Therefore no such polynomial decomposition exists at any positive power, even after a nonconstant polynomial substitution. This is a strict lower bound over the polynomial ring at powers. The [polynomial basis argument](OneExtra.md) gives the matching upper bound at every power.

### Polynomial sections after localization

For every odd prime $p$ the polynomial rank drops to $r$ over $\mathbb Z[1/p][t]$. Indeed Proposition 4.3(c) in the cited construction permits the switch to take $H=2$, so (4.5) vanishes identically in the parameter. Fix the other stored data as in that proposition. The forward anchor assignment and all circuit wires are polynomial. The resulting normalized simple matrix replaces the exceptional slice by a triangular polynomial basis change, yielding the required decomposition. The split flattening gives equality.

The same conclusion holds at 2 by the two-pivot construction of Proposition 7.1 there. For precision, take its two switch solutions for 3 and 5 as constant data. Clear the input and output factors by the fixed powers of 3 and 5 from that construction. The circuit degree bounds clear the denominators coefficientwise since the parameter is an indeterminate. The three special coordinates of the two resulting columns for $p=3,5$ are $(p^{2K},2^{2K},2^{2K-1}p)$, using the terminal wires in (5.4). Replace the exceptional slice and these two terminal coordinate slices by the two cleared simple matrices and a linear combination of the terminal coordinate slices. The latter is simple since they share a row. The determinant ranges over the ideal generated by

$$
 2^{2K}(5^{2K}-3^{2K}),\qquad
 15\cdot2^{2K-1}(5^{2K-1}-3^{2K-1}).
$$

Their greatest common divisor is a power of two. Indeed the first difference is prime to 15, and subtracting five times the second difference from the first gives twice a power of three. Bézout now gives a constant determinant invertible over $\mathbb Z[1/2]$. This polynomial basis gives rank $r$ there as well. Tensoring gives the localized bound $r^k$ at every power.

Thus the obstruction is invisible both to all integral specializations and to polynomial decompositions after inverting any single prime. The polynomial coefficient ring retains information lost by those two operations.