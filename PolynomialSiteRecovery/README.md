# Polynomial-time simultaneous recovery by nested spans

Let $A$ be a symmetric matrix of order $n$ over an arbitrary field. An explanation is a symmetric ideal $L$ of rank at most $r\ge1$, with at most $p$ corrupted sites, such that the off-diagonal errors away from those sites form a $d$-degenerate graph. Diagonal errors are unrestricted. All three upper bounds are supplied.

**Theorem 1.** A deterministic algorithm polynomial in the input dimensions, with an absolute exponent, returns a symmetric matrix agreeing with every compatible explanation on a principal square missing at most
$$O(r^7(d+1)+r^5p)$$
indices, including the corrupted sites. The exceptional set may depend on the explanation. Only field arithmetic, equality tests and ordinary discrete operations are needed. No field size, minimum support or genericity assumption is made. The polynomial estimate counts operations, without a bit-growth assertion for infinite fields.

The [fixed-parameter recovery theorem](../FieldIndependentRecovery/README.md) gives a smaller deletion bound. Our objective here is a polynomial time bound even when all error and rank parameters grow. Two ingredients replace branching. First, approximate fitting can be done by removing disjoint inconsistent subsystems. Second, one can insert a single pivot from a descending chain of spans without recognizing any individual reliable observation. The fitting step is related to the disjoint trials in [robust principal recovery](../RobustPrincipalRecovery/RobustPivot28.md).

## 1. Two elementary operations

**Approximate fitting.** Given $j$ vectors and a target on a common coordinate set, test for a linear combination matching all but $u$ coordinates. Remove an inconsistent subsystem of at most $j+1$ equations at a time, stopping at consistency or after more than $u$ subsystems. Gaussian elimination supplies such a subsystem by taking independent coefficient rows and a contradicting equation. Failure certifies no fit with $u$ errors since disjoint obstructions require distinct errors. Success gives a combination with at most $(j+1)u$ errors. No exact minimization is required.

**Nested spans.** Suppose a pool contains more than $(H+1)r$ vectors spanning dimension at most $r$, at most $H$ of which are irregular in an unknown classification. Select a basis, remove its indices, take a basis of the remaining pool, and continue through $H+1$ bases. The spans can shrink, even to zero. Take any vector remaining after all removals. It belongs to the span of one entirely regular basis, since the removed index sets are disjoint and the chosen vector belonged to each successive pool. If the basis is empty the chosen vector is zero. This argument gives an algorithmic choice of a vector but need not identify which basis certifies it.

## 2. A single safe pivot

Restrict to any active set $W$ of size
$$m>128(r+1)(p+1).$$
Use
$$T=128(r+1)(d+1),\quad H=\lfloor m/(32(r+1))\rfloor,\quad
u=p+(r+1)T,\quad v=(r+1)u,\quad a=r(v+T).$$

**Lemma 2.** In polynomial time one can choose a vector $y$ on $W$ and an active row $x$ with the following properties.

- The observed row at $x$ is within distance $v$ of $y$ on $W$.
- For every explanation, some full vector in the row space of $L$ agrees with $y$ on the uncorrupted part of $W$ except at at most $a$ positions.

*Proof.* Fix an explanation for the analysis. Call a row regular if uncorrupted and if it makes at most $T$ errors on current uncorrupted columns. At most $H$ rows are irregular. Indeed the number is at most $p+2dm/T$, since more than $T$ errors require at least $T$ off-diagonal discrepancies. This bound is below $m/(32(r+1))$.

Scan the active rows in any order using all active columns. Start with no pivots. Fit each row to the observed pivots by approximate fitting with tolerance $u$. On failure add the row as a pivot. If $r+1$ pivots are reached, remove these indices from the scan pool only, restart with no pivots and process the remaining pool from the beginning. Each removed batch contains an irregular row. Otherwise at the first ideal dependence in the batch the corresponding observed row would have had a fit within $p+(r+1)T$, contradicting failure.

At most $(r+1)H$ indices are removed before a scan finishes with at most $r$ pivots. Assign each row its successful fit, or itself for pivot rows. All fitted vectors lie in a common span of dimension at most $r$, and all observed rows in this pool are within $v$ of their fits. There are more than $(H+1)r$ rows left by the displayed constants.

Use the nested spans operation on the fitted vectors, with regularity inherited from the observed indices. Choose $y$ as a remaining fitted vector and $x$ as its index. In the analysis write $y$ as a combination of at most $r$ regular fitted vectors and take the same combination of their full ideal rows. Each summand costs at most $v+T$ discrepancies off the corrupted sites. This proves the lemma simultaneously, because every algorithmic step was independent of the explanation. $\square$

## 3. No more than $r$ insertions

Start with all sites active and no stored vectors. Restrict stored vectors as the active set shrinks. Stop when at most $128(r+1)(p+1)$ sites remain. Otherwise apply approximate fitting to each active observed row against the stored vectors with tolerance
$$P=p+ra+a+v.$$
If any tests succeed, peel all successful sites at once, recording the fits on the current domain. If none succeeds insert $y$ from Lemma 2 and retain the same active set. Abort outside the promise if an $(r+1)$st insertion would be needed.

Fix an explanation. For each insertion choose a full ideal combination given by Lemma 2. These full vectors are independent. Indeed if the next one were dependent after $j\le r$ insertions, its expression in earlier full vectors would express the new $y$ by the stored vectors except at the corrupted sites and at most $(j+1)a$ further coordinates. The observed row $x$ would have a fit within $P$, so it could not have failed. This proves the induction and rules out abort under the promise. The argument still applies when a stored vector becomes redundant or zero upon restriction, because independence is asserted on the full original domain.

Consequently there are at most $n+r$ steps. At termination put zero on entries touching leftovers. For a pair of peeled sites read the fit of the earlier endpoint at the other, using a fixed ordering for ties. Reflect the answer symmetrically, including the predicted diagonal.

## 4. Why the larger fitting tolerance is harmless outside a small set

Put $c=2d+1$ and $D=(r+1)P+4c+1$. Fix one explanation. In the full coordinate space take the span of the ideal rows and the inserted vectors extended by zeros. It has dimension at most $2r$. In reverse order of disappearance process the uncorrupted coordinates, placing the final leftovers first. Each uncorrupted active set is a prefix. Maintain $D$ lists, each linearly independent as coordinate functionals restricted to this span. Append a coordinate to the first list in which it increases rank, or skip it. The union $S$ has size at most $2rD$. Any skipped functional lies in the span of each list already at its own turn. Thus a vector nonzero there is nonzero at $D$ distinct sampled coordinates in every prefix containing it.

At most $|S|/3$ uncorrupted rows have more than $4c$ errors on $S$. Indeed on any uncorrupted rectangle $X\times S$ there are at most $c(|X|+|S|)$ errors by counting induced edges twice and allowing diagonal discrepancies. Remove these bad rows, $S$, the corruptions and the leftovers. For any remaining peeled row the recorded fit differs from the observed row in at most $(r+1)P$ places. The difference of the fit and the ideal extends to a vector of the span above with fewer than $D$ nonzero sampled entries on the active domain. Hence it vanishes at every surviving active coordinate. This proves the simultaneous recovery assertion.

Since $T=O(r(d+1))$, we have $v=O(rp+r^3(d+1))$ and $P=O(r^3p+r^5(d+1))$. The cost in sites is at most $p+128(r+1)(p+1)+8rD/3$, as claimed. The lists in this last argument need not be constructed. Ranks, dimensions and error parameters can be capped at $n$ when appropriate, and inconsistent-subsystem tests exhaust the available coordinates even if the tolerance is very large. Thus all searches take polynomially many operations. $\square$

**Corollary 3.** The same order of deletion holds in polynomially many operations for arbitrarily large bilinear blocks acted on by independent local basis changes, with no control on the rank of any individual error.

*Proof.* Use [the scalar lifting principle](../TensorFieldRecovery/README.md) with two slots. The cross rectangle after separate scalar contractions is doubled to a symmetric matrix of rank bound $2r$, degeneracy bound $d+1$ and at most $2p$ corrupted indices, as in Corollary 2 there. Theorem 1 works over every extension field and makes only the allowed field queries. The lifting multiplies the deletion bound by an absolute constant and the operation count by a polynomial. Restore symmetry by reflection. The result is simultaneous recovery and does not require the chosen output to commute with basis changes. $\square$
