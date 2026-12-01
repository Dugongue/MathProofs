# Exact local tests for unit-offset lattice calibration

Consider a two-coordinate integer dot-product calibration with exact observations. A finite nonempty set of offsets \(D\subset\mathbb Z\) specifies tests requiring one common unknown translation \(x\) for which each \(x+d\) is a unit in the calibration ring. This system has an anchored rank-two realization using a constant number of rows and columns per offset. For binary-only observations it can be realized by unit shifts along a chain.

**Theorem.** Let \(\nu_p(D)\) be the number of distinct residues of \(D\) modulo the prime \(p\). The anchored rank-two completion count over \(\mathbb Z/m\), for \(m\ge2\), is
\[
\prod_{p^e\parallel m}p^{e-1}\bigl(p-\nu_p(D)\bigr).
\]
There are compatible completions over every modulus exactly when \(\nu_p(D)<p\) for every prime. The integer feasibility criterion is that \(D\) is contained in a translate of \(\{-1,1\}\). Every finite set of primes can be the exact set of obstructing moduli \(p\), even on instances with no integer completion. If the calibration and shift equations are kept exact while unit tests have weights \(w_d\ge0\), the optimal integer squared loss is exactly
\[
\sum_{d\in D}w_d-\max_{c\in\mathbb Z}\sum_{d\in D\cap\{c-1,c+1\}}w_d .
\]
Thus the optimal loss in this subclass is computable by one pass over the offset set after building a lookup table. The modular condition is precisely the admissibility condition for prime tuples. Here it governs calibration over residue rings. [Maynard, admissible tuples](https://arxiv.org/abs/1311.4600)

## Exact matrix model

Prescribe a leading \(I_2\). Over a commutative ring, vanishing of the \(3\) by \(3\) minors is equivalent to a completed form
\[
\begin{pmatrix}I_2&B\\ A&AB\end{pmatrix}.
\]
Indeed the minors using the anchor rows and columns give each equation for \(AB\). The displayed factorization makes all other \(3\) by \(3\) minors zero. The row and column vectors in this chart are unique, namely the exposed \(A,B\) coordinates and the fixed anchor vectors.

Use a base row \(R=(x,1)\) and a column \(C=(1,t)^{\mathsf T}\) with \(R C=0\), which forces \(t=-x\). For each \(d\in D\) use a row \(R_d=(x_d,1)\) with \(R_d C=d\), and a column \(U_d=(u_d,0)^{\mathsf T}\) with \(R_dU_d=1\). The last two tests give \(x_d=x+d\) and \(u_d=(x+d)^{-1}\). The coordinates displayed as constants are pinned by the anchor. Taking \(R_0=R\) when \(0\in D\) leaves only the same unit test at that row. This gives a bijection from allowed translations \(x\) to completions, since all remaining chart variables and completed entries are determined.

One may translate \(D\) so its minimum is zero. To use only \(0,1\) observations, insert rows \(R_j=(x+j,1)\) for every \(j\) between zero and \(\max D\). For consecutive rows use a new column \(C_j=(1,t_j)^{\mathsf T}\) with \(R_j C_j=0\) and \(R_{j+1}C_j=1\). Only the rows with \(j\in D\) have the unit test \(R_jU_j=1\). This is linear in the offset span. With binary-encoded arbitrary labels, the first construction is linear in the number of offsets and avoids that span. Both constructions also represent prescribed common-origin triangle areas by rotating the column vectors.

## Local counts and exact obstruction sets

Modulo \(p^e\), each acceptable class modulo \(p\) has precisely \(p^{e-1}\) lifts. The forbidden classes are the negatives of the offsets. An inverse exists exactly when the residue is nonzero modulo \(p\). The Chinese remainder theorem gives the stated count and the product criterion. If all primes allow a class, choose one fixed integer representative for each prime and keep its residues through all powers. These choices give compatible translations, and therefore compatible completions, at every modulus. The integer criterion follows because the only integer units are \(1,-1\). Over every infinite field some \(x\) avoids the finitely many forbidden values, so the same data always have a field realization there.

To realize exactly a prescribed finite prime set \(\mathcal P\), let \(k\ge3\) be at least its largest member when nonempty. Choose \(k\) offsets \(d_j\), \(0\le j<k\). For each prime \(p\le k\), prescribe \(d_j\equiv j\pmod p\) if \(p\in\mathcal P\) and \(d_j\equiv0\pmod p\) otherwise. The Chinese remainder theorem gives integers meeting all these prescriptions, and adding suitable multiples of their common period makes them distinct. For \(p>k\) no \(k\)-element set covers all classes. Thus exactly the primes in \(\mathcal P\) obstruct the reduction, and modulo a composite \(m\) feasibility holds exactly when \(m\) has none of those prime factors. The distinct offsets also ensure integer infeasibility because \(k\ge3\).

If the largest obstruction prime is \(p\ge3\), \(p\) is the exact minimum number of offsets needed. A smaller set cannot cover all residues modulo \(p\), and the construction works with \(k=p\). The obstruction set \(\{2\}\) is attained by \(D=\{0,3\}\) with no integer completion. Two offsets are necessary for integer infeasibility in either of the cases \(\mathcal P=\emptyset,\{2\}\).

The two-offset instance \(D=\{0,4\}\) is an explicit small example with no obstruction prime. With the binary chain it uses seven rows and eight columns. Every modulus and every characteristic-zero field admits rank-two completions, but the minimum integral completion rank is three. For the rank-three upper bound, take \(x=-1\), fit the shift observations and the first unit test, and assign the second unit-test column zero. This rank-two matrix misses only one prescribed entry. Changing that entry from zero to one adds a rank-one matrix, yielding rank at most three. The integral unit criterion excludes rank two. For two offsets at distance \(s>0\), all-modulus feasibility holds exactly when \(s\) is even, while integer feasibility holds exactly when \(s=2\). Thus four is the smallest positive span producing this rank gap in the binary shift-chain model.

## Weighted calibration error

Keep the anchor, offset and coordinate pins exact. Give the single prediction \((x+d)u_d\) at the unit test for \(d\) weight \(w_d\) and target \(1\). For fixed integer \(x\) and \(d\), if \(x+d\) is \(1\) or \(-1\) the test has zero optimum loss. Otherwise it is impossible to reach the target, and \(u_d=0\) has squared loss one, optimal because the prediction is an integer. Since the \(u_d\) are independent after the exact shifts, the total loss for a given \(x\) is the weight of offsets outside \(\{-x-1,-x+1\}\). Maximizing the captured weight over \(c=-x\) gives the formula. It suffices to try \(c=d\pm1\) for each offset. This gives an optimum and its integer factor witnesses.

The arithmetic and matrix factorization arguments are written proofs. The arithmetic checker compares modular counts with direct residue enumeration and builds completions of the binary chart. Publication priority for the arbitrary obstruction spectra and the fixed binary rank gap remains unverified. [Replay checker](check-geometry.py)
