# Which larger fields inherit the four-element determinant problem?

For a fixed finite field $E$ and $m\mid |E|-1$ let $P_m(E)$ ask for an ordinary comparison of explicit three-tensors whose three determinants are $m$-th powers in $E^\times$. Thus $P_1$ is TI and $P_{|E|-1}$ is special-linear TI. A product of problems below takes independent inputs and requires every answer to be positive. All equivalences are deterministic polynomial-time many-one equivalences. Field sizes in a given assertion are fixed constants.

## 1. Transport between fields

Suppose $k=\mathbf F_s\subseteq E=\mathbf F_{s^d}$ and $r=(s^d-1)/(s-1)$. Then
$$
 P_m(E)\le_m^p P_m(k)\quad(m\mid s-1),
 \qquad
 P_j(k)\le_m^p P_{rj}(E)\quad(j\mid s-1).
 \tag{1}
$$
If $m\mid s-1$ and $\gcd(m,r)=1$, then $P_m(E)$ and $P_m(k)$ are equivalent.

**Downwards.** Use the underlying $k$-spaces with the action of $E$ fixed by marking the multiplication operators for a $k$-basis of $E$. Regard the tensor as a bilinear map on the first two dual spaces with output the third space, over $E$. Record this map over $k$. Precisely the original comparisons occur, dualized on the two inputs. The determinant over $k$ of each $E$-linear map is the norm to $k$ of its $E$-determinant. This follows on elementary matrices and diagonal matrices, or by the product of all conjugate actions after extending scalars. The norm of a generator generates $k^\times$. Hence being an $m$-th power is detected exactly when $m\mid s-1$. Apply [One three-tensor carrying three arbitrary determinant characters](../DeterminantCharacterReductions/ThreeCharacters.md) over $k$ to retain the three determinants, inverting the first two. This proves the first reduction.

**Upwards.** Extend the arrays to $E$, and force each comparison matrix to equal its entrywise $s$-th power. Build successive symmetric powers by the surjective multiplication maps, ending in degree $s$. The matrix on the span of the pure basis powers in degree $s$ is precisely the entrywise $s$-th power. Identify this subspace with the original space via the displayed bases. These conditions use only bounded-order tensors of polynomial dimensions. The same three-character theorem over $E$ thus gives as output determinants the original $k$-values embedded into $E$. If $z$ generates $E^\times$, then $z^r$ generates $k^\times$, so an element $(z^r)^a$ is an $(rj)$-th power over $E$ exactly when $j\mid a$. If $\gcd(m,r)=1$, it is an $m$-th power over $E$ exactly when $m\mid a$. This proves (1) and the equivalence.

## 2. Exact splitting

If $a,b$ are coprime and $ab\mid |E|-1$, then
$$
 P_{ab}(E)\equiv_m^p P_a(E)\ \land\ P_b(E).
 \tag{2}
$$
For one input pair, the determinant profile is either empty or a coset of one subgroup of $(E^\times)^3$. If the two tests pass, let $u,v$ in the profile pass the $a$ and $b$ tests, respectively. Take $t=1\bmod a$, $t=0\bmod b$. Then $u^t v^{1-t}$ is in the same coset, and passes both. This is a single realizable triple even if the original tests used different maps. Conversely, to combine independent instances use disjoint names and report the three products of corresponding determinants with exponents $t,1-t$ by the three-character construction. Testing $ab$-th powers gives exactly the required verdicts. Also $P_a(E)\le_m^p P_{ab}(E)$, by reporting each determinant raised to $b$ even when $a,b$ have a common factor.

For $E=\mathbf F_{p^n}$, factor $p^n-1$ into exact prime powers $l^a$. For each let $c_l$ be the multiplicative order of $p$ modulo $l^a$. Then
$$
 \mathrm{TI}_{\mathrm{SL}}(E)
 \equiv_m^p \bigwedge_{l^a\parallel p^n-1} P_{l^a}(\mathbf F_{p^{c_l}})
 \quad (|E|>2).
 \tag{3}
$$
Indeed $c_l\mid n$ and the exact $l$-part of $p^{c_l}-1$ is already $l^a$. Thus the remaining field index factor $r$ in (1) is prime to $l$. Apply (2) and (1) in both directions. These fields are the smallest subfields with multiplicative order divisible by the required prime power. We make no minimality claim for arbitrary reductions.

## 3. Quadratic towers in characteristic two

Put $E=\mathbf F_{s^2}$, $k=\mathbf F_s$, $s$ even. The unitary problem over $E/k$ with determinant one in the three modes satisfies
$$
 \mathrm{TI}_{\mathrm{SU}}(E/k)\equiv_m^p P_{s+1}(E).
$$
This is Section 2 of [Classical tensor actions and the remaining determinant question](../ClassicalTensorDeterminants/ClassicalActions.md). Indeed the $(s+1)$-th powers are exactly $k^\times$. A Hermitian double realizes that condition through the determinant $d/\bar d$ on the double, and the norm-one determinant group meets $k^\times$ trivially in characteristic two. Applying (1) and (2) now gives
$$
 \boxed{\mathrm{TI}_{\mathrm{SL}}(E)\equiv_m^p
 \mathrm{TI}_{\mathrm{SL}}(k)\ \land\ \mathrm{TI}_{\mathrm{SU}}(E/k)}.
 \tag{4}
$$
Here $\gcd(s-1,s+1)=1$. In odd characteristic the common factor two prevents this proof.

For $n=2^h u$ with $u$ odd, iterate (4). Unrestricted special-linear TI over $\mathbf F_{2^n}$ is exactly the conjunction of special-linear TI over $\mathbf F_{2^u}$ and the special unitary problems for the $h$ successive quadratic extensions. On a tower starting at $\mathbf F_2$, the base problem is ordinary TI. As ordinary TI transfers in both directions by (1) with the trivial test, and polynomial conjunctions of ordinary comparisons pack using disjoint names, a reduction to ordinary TI at the top is equivalent to those reductions at every unitary step and at the base. Each individual factor reduces to the whole conjunction by fixing positive instances in the other positions.

**The four-element factor.** If $3\nmid v$, then over $\mathbf F_{4^v}$ the full three-primary test is equivalent to special unitary TI over $\mathbf F_4$. Indeed $1+4+\cdots+4^{v-1}\equiv v\bmod 3$. More generally write $v=3^j w$ with $3\nmid w$. Then
$$
 P_{3^{j+1}}(\mathbf F_{4^v})
 \equiv_m^p P_{3^{j+1}}(\mathbf F_{4^{3^j}}).
$$
Each cubing of $x\equiv1\bmod3$ increases the valuation of $x-1$ by exactly one because $x^2+x+1\equiv3\bmod9$. Raising to the power $w$ leaves it unchanged. Apply (1) to the resulting prime-to-three extension factor. This also gives the stated order $c_3=2\cdot3^j$ in (3). When $j>0$ the mod-three test still reduces to the four-element problem by norms. It is weaker as a condition than the full $3^{j+1}$-test. No separation of their computational degrees is implied.

For instance the problem over $\mathbf F_{16}$ splits into the four-element special unitary problem and the $P_5$ problem over $\mathbf F_{16}$. Over $\mathbf F_{64}$ the factors are $P_9$ over $\mathbf F_{64}$ and special-linear TI over $\mathbf F_8$. Thus even a full solution over $\mathbf F_4$ alone would leave specific factors to treat by this method.

## 4. An unconstrained reduction on a subfield class

If both input arrays already have coefficients in $k$, their profile under ordinary $E$-comparisons is stable under $\sigma(z)=z^s$. When $\gcd(d,s-1)=1$ every nonempty such profile meets $(k^\times)^3$. Indeed for any triple $b$ in it, $b^{s-1}$ belongs to its direction subgroup. Take $e$ divisible by $r$ and congruent to one modulo $s-1$. Then $b^e$ is still in the profile and has all coordinates in $k^\times$. Thus $P_r(E)$ on this class reduces to the original ordinary comparison with no additional marks. The same conclusion holds whenever stability of the coset is guaranteed, for example if both arrays admit determinant-one comparisons to their own conjugates.

In particular **two binary arrays compared over any fixed binary extension field** need no extra test for special-linear comparison. This allows arbitrary dimensions and arbitrary stabilizers. It does not require a binary comparison to exist. The difficulty in [descent of a single array](CyclicDescent.md) is different, since even when the target is the conjugate of the source, the two arrays need not already have binary entries.

The coprimality hypothesis is also necessary for universal agreement on subfield inputs. If a prime $l$ divides both $d$ and $s-1$, take a generator $a$ of $k^\times$. Mark a tensor on a line repeated $l$ times, with coefficient $1$ on the source and $a$ on the target. A comparison requires a scalar $x$ with $x^l=a$. This is possible over $E$ because $l$ divides $r$, and impossible over $k$. Report the three determinants $(x,1,1)$ by the three-character construction over $E$. All coefficients of both resulting arrays are in $k$ by the fixed-basis construction of Section 1 of *Special-linear tensor comparison and descent of a single array*. Hence ordinary comparison over $E$ succeeds on a pair of subfield arrays for which $P_r(E)$ fails. For $E=\mathbf F_9$, $k=\mathbf F_3$ the required equation is simply $x^2=-1$.
