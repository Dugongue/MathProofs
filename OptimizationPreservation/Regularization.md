# When finite tests preserve every weighted language

A matrix of graphs describes a channel with an internal state. The product along a word sums over internal paths, taking strong products along each path and disjoint unions over alternatives. One may sum over any set of words, attaching a different auxiliary graph to each word. The resulting graph is optimized without restrictions on its codes. The same operations make sense with direct sums and Kronecker products of tensors.

We characterize preservation of regularized subrank in all such experiments up to bounded factors. For systems with $`a,b`$ states, tests of word length **less than $`a+b`$** suffice, with arbitrary auxiliary factors. They use only growth of unrestricted optima for repeated finite blocks. The number of spectral points or auxiliary factors to check is not bounded. A local sufficient criterion avoids quantifying over either. We also prove a subexponential conversion theorem before regularization.

## Objects and contexts

Use a commutative preordered semiring $`S`$ with a Strassen preorder, in which $`1\le x`$ for every nonzero $`x`$. Thus the order extends that of natural numbers exactly, is compatible with addition and multiplication, and each element is bounded above by a natural number. Write $`Q(x)=\max\{m:m\le x\}`$, $`R(x)=\min\{m:x\le m\}`$ and use a tilde for regularization by taking the limit of $`n`$th roots on powers. Logs are natural. Write $`\Delta`$ for the compact spectrum of unital monotone homomorphisms to the nonnegative reals, and $`D`$ for its pointwise minimal elements.

We use [Strassen duality in semiring form](https://arxiv.org/pdf/1807.00169#page=4). In particular,

```math
\widetilde Q(x)=\min_{f\in\Delta}f(x),\qquad
\widetilde R(x)=\max_{f\in\Delta}f(x).
```

If $`f(x)\le f(y)`$ at all points then $`x^n\le d_n y^n`$ for integers $`d_n\ge1`$ with $`\log d_n=o(n)`$. The examples are [graphs under cohomomorphism](https://arxiv.org/abs/1807.00169), where $`Q=\alpha`$ and $`\widetilde Q=\Theta`$, and [tensors of fixed order at least two over a fixed field under restriction](https://arxiv.org/pdf/2611.34664#page=20). In the tensor example $`x\le y`$ means that $`x`$ can be obtained from $`y`$ by local linear maps.

We use this consequence of [the context theorem](Contexts.md). For continuous nondecreasing functions $`P,P'`$ on $`\Delta`$,

```math
\min_f\{\log f(Z)+P(f)\}=\min_f\{\log f(Z)+P'(f)\}
\quad\text{for every }Z\ne0
\quad\Longleftrightarrow\quad
P|_D=P'|_D.
\tag{1}
```

Every nondecreasing continuous objective has the same infimum on $`D`$ as on $`\Delta`$. Indeed a minimal point lies below each point by compactness and Zorn's lemma.

## The tests

Fix a finite alphabet and square matrices $`A_i`$ over $`S`$ indexed by letters. Require that $`A=\sum_i A_i`$ have primitive support, meaning some power has all entries nonzero. Write $`A_w=A_{i_1}\cdots A_{i_n}`$ for a word $`w`$, $`A_\varnothing=I`$ and $`X_A(w)=\sum_{j,k}(A_w)_{jk}`$. Write $`|M|`$ for the sum of entries of a matrix over $`S`$. Let $`B_i`$ satisfy the same hypotheses. Put $`d=a+b`$ for the sum of the matrix sizes.

An experiment at length $`n`$ takes arbitrary coefficients $`C_w\in S`$ and produces

```math
Y_A(C)=\sum_{|w|=n} C_w X_A(w).
```

Coefficients may vanish, depend on $`n`$, and contain other systems correlated with the word.

**Theorem 1.** The following three properties are equivalent.

**Universal comparison.** A single $`K\ge1`$ gives $`K^{-1}\widetilde Q(Y_B(C))\le\widetilde Q(Y_A(C))\le K\widetilde Q(Y_B(C))`$ for every length and experiment.

**Block tests.** For every $`Z\ne0`$, the unrestricted rates

```math
\lim_{N\to\infty}Q\!\left(Z^N |M^N|\right)^{1/N}
\tag{2}
```

agree for the two systems in the following tests. Take $`M=A`$ and then $`M=A^\ell+tA_w`$ for $`1\le\ell=|w|<d`$ and integers $`1\le t\le 2d^2+1`$. Use the corresponding $`B`$ matrices on the other side.

**Moment tests.** At each $`f\in D`$ use positive left and right Perron vectors $`l_A,r_A`$ of $`f(A)`$ normalized by $`l_A r_A=1`$, and likewise for $`B`$. Evaluation is entrywise. Then

```math
l_A f(A_w)r_A=l_B f(B_w)r_B
\qquad(0\le |w|<d).
\tag{3}
```

Universal comparison can even be weakened to uniform factors $`\exp(o(n))`$. Conversely the same bounded factor works for finite mixtures of different lengths. If (3) holds on **all** of $`\Delta`$, bounded comparison also holds for regularized rank.

## Proof

For a matrix $`M`$ with primitive support the rate (2) exists and is

```math
\min_{f\in\Delta} f(Z)\rho(f(M)),
\tag{4}
```

where $`\rho`$ is spectral radius. The same formula with a maximum holds for $`R`$. Both formulas remain true with tildes. Include $`Z`$ in the matrix and put $`T=ZM`$. Perron theory gives constants $`c,C>0`$ independent of $`f`$ such that for all sufficiently large $`N`$,

```math
c\,\rho(f(T))^N\le f((T^N)_{11})\le f(|T^N|)\le C\,\rho(f(T))^N.
```

Indeed positive normalized Perron vectors vary continuously on a compact set. The upper bound follows by applying $`f(T)^N`$ to a right vector. For the lower bound sandwich a power between two fixed strictly positive powers, using the uniform lower bound on their entries, the fact that entry sum dominates spectral radius and the uniform upper bound on $`\rho`$. Duality proves the tilde formulas and the upper bound for raw $`Q`$. For fixed large $`m`$ and $`N=km+j`$ with $`0\le j<m`$, $`|T^N|`$ dominates $`((T^m)_{11})^k`$ by concatenating closed paths and appending any available path of length $`j`$ starting at state one. The weight of that tail is at least one. Taking lower limits and then sending $`m`$ to infinity proves the raw $`Q`$ formula.

For raw $`R`$, the tilde formula gives the lower bound. We have $`|T^N|\le |T^m|^k|T^j|`$. For fixed $`m`$ the bounded remainder costs only a constant in rank, so taking upper limits gives at most $`\widetilde R(|T^m|)^{1/m}`$. Let $`m`$ grow.

Each test output expands as an experiment at length $`N`$ or $`\ell N`$, with identical coefficients on the two sides. Thus even weakened comparison implies the block tests using the tilde formula. The matrices of the tests have primitive support since every positive power of a primitive matrix is primitive.

By (1) and (4), the block tests give equality of the Perron roots at each minimal point. Fix $`w`$ and suppress $`f`$ from notation. In fact

```math
\rho(A^\ell+t A_w)=\rho(B^\ell+t B_w)\qquad(t\ge0).
```

To see why the finite list suffices, take the product of the two characteristic polynomials in $`x`$ and discard repeated irreducible factors in $`\mathbb R[t,x]`$. The resulting square-free polynomial can be taken monic in $`x`$, since the product is monic, and has total degree at most $`d`$. Its resultant in $`x`$ with its $`x`$ derivative is nonzero by square-freeness and monicity, and has degree at most $`2d^2`$ in $`t`$ by the determinant formula. At one tested parameter the common root is therefore simple in the square-free polynomial. The two continuous Perron roots must follow that same local branch. They are real analytic for $`t>0`$ by simplicity for their respective matrices, so coincide everywhere and extend to zero. Differentiating at zero gives (3), since the normalized Perron vectors for the powers are unchanged. Indeed differentiate the right eigenvector equation and multiply by the left eigenvector to cancel the derivative of the right eigenvector.

For each $`f`$ satisfying (3), equality extends to all words. Use block diagonal matrices with blocks $`f(A_i),f(B_i)`$, the row $`(l_A,-l_B)`$ and the column obtained by stacking $`r_A,r_B`$. The spans of rows reachable from the given row by words of length at most $`j`$ stabilize by $`j=d-1`$, since any equality of successive spans gives invariance under all letters. The common column annihilates that span by (3).

Choose right vectors with coordinate sum one. Every product of a left entry and a right entry is bounded above and bounded away from zero uniformly over $`\Delta`$ by compactness. For a nonnegative matrix the boundary moment thus compares to the sum of entries by uniform constants. Hence $`f(X_A(w))`$ and $`f(X_B(w))`$ agree up to a single constant factor at all minimal points, for every word. Multiply by $`f(C_w)`$, sum and take infima to get universal comparison. The same argument takes maxima if (3) holds everywhere.

## Before regularization

**Theorem 2.** Suppose (3) holds on all of $`\Delta`$. Assume for some fixed $`k\ge1`$ that **every** length-$`k`$ word has both matrix products entrywise nonzero. Then there are integers $`s_n\ge1`$ with $`\log s_n=o(n)`$ such that simultaneously for every length-$`n`$ experiment,

```math
Y_A(C)\le s_nY_B(C),\qquad Y_B(C)\le s_nY_A(C).
\tag{5}
```

Thus raw rank in either setting and raw independence number for graphs agree up to subexponential factors, even with unrestricted word-dependent auxiliary objects. Rank is subadditive and graph independence number is additive on disjoint unions. No additivity of tensor subrank is used. For repeated primitive tests the raw subrank comparison of exponential rates already follows from Theorem 1.

**Proof.** Fix an integer $`L\ge k`$ and split a word into $`m`$ blocks $`u_j`$ of length $`L`$ followed by a shorter tail. For either system $`H=A,B`$, every length-$`L`$ product satisfies

```math
X_H(u)\le F (H_u)_{11}\qquad(L\ge 2k)
```

with a fixed positive integer $`F`$ independent of $`L`$. Indeed split off $`k`$ letters from both ends. The middle entry sum is at most $`(H_u)_{11}`$ because both end products have every entry at least one. The total entry sum is at most this middle sum times the bounded product of the two end sums. All single letters have no zero rows, since they can start a length-$`k`$ word. Consequently appending a tail cannot reduce the contribution of the closed paths. Choose $`F_L`$ bounding both systems' entry sums for every tail of length below $`L`$. For $`L\ge2k`$,

```math
X_A(w)\le F_L\prod_j X_A(u_j),\qquad
\prod_j X_B(u_j)\le F^m X_B(w).
```

By the proof of Theorem 1 there is an integer $`K\ge1`$ independent of $`L`$ with $`f(X_A(u))\le K f(X_B(u))`$ for every $`f`$ and $`u`$. For each fixed block $`u`$, Strassen duality gives

```math
X_A(u)^r\le d_{u,r} K^r X_B(u)^r,\qquad \log d_{u,r}=o(r).
```

Group the blocks by equal words using semiring commutativity, and take $`d_{u,0}=1`$. For fixed $`L`$ the product of these overheads is $`\exp(o_L(m))`$ uniformly in the string. Indeed there are finitely many blocks and for any $`\epsilon>0`$ each log overhead is at most $`\epsilon r`$ plus a constant depending on $`L,\epsilon`$. We obtain the word conversion with factor $`F_L(FK)^m\exp(o_L(m))`$. The same works in reverse. The least common integer bound across length-$`n`$ words and both directions therefore has normalized log limsup at most $`\log(FK)/L`$ for every $`L\ge2k`$. Sending $`L`$ to infinity proves the word assertion. Multiplication by the coefficients and summation prove (5).

## A finite local certificate

There is a useful test involving no auxiliary factors, no search over spectra and no positivity assumption on individual letter products. Suppose a nonzero rectangular matrix $`U`$ over $`S`$ satisfies

```math
A_i U=U B_i
```

for every letter. Then (5) holds with **bounded** $`s_n`$. Indeed $`U`$ has no zero rows or columns. In $`A^m U=U B^m`$ take $`m`$ large enough for both powers to be strictly positive. The left side has no zero rows and the right side has no zero columns. Taking entry sums of $`A_w U=U B_w`$ now shows

```math
X_A(w)\le |A_w U|=|U B_w|\le |U|X_B(w)
```

and the reverse bound follows the same way. Bound $`|U|`$ by an integer.

One can weaken the local equations to equality after evaluation at every spectral point. It suffices, for example, to have witnessed conversions of each pair of corresponding entries on powers in both directions with subexponential multiplicity overhead. The same argument then gives pointwise comparison by a uniform constant, hence Theorem 1 and, under the additional positivity hypothesis of Theorem 2, Theorem 2.

As an application take a rectangular matrix $`P`$ and a family $`V_i`$ of matrices of the opposite shape, with the two aggregate products primitive. The systems $`P V_i`$ and $`V_i P`$ allow arbitrary state dimensions and arbitrary objects in their entries. The certificate $`U=P`$ gives bounded losses for every word and every auxiliary assignment. More generally any finite sequence of such changes preserves all the rates. For instance the graph operation can move a common transition layer across a letter-dependent layer inside a channel, even when a different channel is attached to each possible observed word and the optimizer can use all the alternatives jointly.

These comparisons preserve asymptotic values. They do not assert that the languages, matrices or coefficients can themselves be removed from an optimization problem and replaced by powers of a single object.
