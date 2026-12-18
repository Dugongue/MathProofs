# Why a small list of ordinary comparison tests cannot act as a universal determinant filter

*Research note with an informal proof*

We combine the two results in [the radical cube-zero reduction](RadicalCubeZero.md) and [the arbitrary-kernel dimension bound](ArbitraryKernelMarker.md). One gives a reduction between decision problems. The other limits attempts to enforce a property of **each candidate map**. The distinction persists even when auxiliary groups are unrestricted and a sequence of tests may be chosen adaptively.

## 1. An algebra whose decision and map requirements differ

Over $k=\mathbb F_q$, $q>2$, take the algebra $A=k\oplus U$ with
$$
 (a,x)(b,y)=(ab,ay+bx),\qquad \dim U=n .
$$
Its radical $U$ has square zero. Every automorphism is identity on $k$ and arbitrary invertible on $U$. Its determinant is that of the map on $U$. Thus an auxiliary ordinary tensor system of order at most $r$ permitting precisely the determinant-one automorphisms on $U$ must have dimension $\Omega_{q,r}(\binom n{\lceil n/r\rceil})$ for fixed $r\ge3$. The same conclusion holds if the original algebra is a named space and its radical inclusion is supplied or added: an inclusion is an order-two tensor and adds just $n$ to the dimension if the radical was previously implicit. A quotient can likewise be named by its projection.

This is already an obstruction at radical square zero, although oriented comparison there with bounded split quotient is polynomial. A comparison algorithm can decide existence and forget all candidate maps. At radical cube zero the decision problem already has the full special-linear tensor degree.

## 2. A precise adaptive model

An unknown $g\in\mathrm{GL}_n(k)$ is accessible only by the following binary tests. Specify two finite systems of tensors of order at most $r$, each with a named visible $n$-space and specified coordinates on it. Ask whether some comparison of the systems induces exactly $g$ there. The test systems may use arbitrary auxiliary groups and depend on previous answers and random coins. Require total space dimension on each side strictly below
$$
 B_n=\frac{1}{q-1}\binom n{\lceil n/r\rceil}.
$$
We consider sufficiently large $n$ at fixed $q,r$. The cost is the number of tests, with computation between tests free.

**Claim.** To distinguish a uniform determinant-one matrix from a uniform matrix of any other fixed nonzero determinant, with equal prior probabilities and success at least $2/3$, requires at least $q^{n-1}/3$ tests in the worst case. This includes randomized adaptive procedures.

First, any nontrivial action of $S=\mathrm{SL}_n(k)$ on a finite set has at least $q^{n-1}$ points. In the complex permutation module the first-row unipotent group must act nontrivially, since its conjugates generate $S$. All $q^{n-1}-1$ nontrivial additive characters occur by transitivity of the lower-right special linear group, as well as the constant vector. Hence every proper subgroup of $S$ has index at least $q^{n-1}$ by its action on cosets.

A nonempty test accepts a coset of the visible automorphism image $H$ of its source, by composition. If $H$ contains $S$, the arbitrary-kernel theorem gives $H=\mathrm{GL}_n(k)$, so the answer is constant. Otherwise every determinant fiber meets that coset in either zero or $|H\cap S|$ points. Thus each nonconstant test accepts at most a $q^{1-n}$ fraction of **each** fiber.

Fix the coins and follow the reference path answering constant tests truthfully and every other test negatively. Under either distribution the probability of ever deviating is at most $t q^{1-n}$ for $t$ tests, by the union bound along this one path. This avoids conditioning on an adaptively selected branch. If the reference answer guesses the first distribution, it can be correct under the second only after deviation, and conversely. Hence success is at most $(1+t q^{1-n})/2$, also after averaging the coins. This proves the claim.

A deterministic union of sound tests covering all determinant-one maps likewise needs at least $q^{n-1}$ nonempty tests. The same holds if one first restricts to the square-zero algebra example, retaining the visible radical map.

## 3. Why this is a restricted model

The unknown matrix is not given by its entries. If it were, direct determinant computation would suffice. An ordinary TI oracle on explicitly given tensors does not have to answer questions about one fixed hidden matrix. It can compare wholly new structures, and successful tests need not be witnessed by a common map. The lower bound does not apply to all decision reductions. It shows exactly what remains expensive if a proposed decision method keeps access to a candidate map only through its extendibility to small systems.

The cube-zero construction illustrates the distinction. Its auxiliary leaf groups contribute a known multiplicity to each character count, while an oriented oracle supplies the character condition from outside the construction. Simply dropping that condition makes the ordinary answers independent of the tested character. Neither arbitrary auxiliary torsion nor taking more ordinary counts of those same algebras supplies the missing test.
