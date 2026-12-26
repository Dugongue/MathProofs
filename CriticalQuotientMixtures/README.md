# Exact mixed direct sums with critical one-dimensional quotients

Let $R=k[x,y]/(x,y)^h$ over any field. Put $D=h+2$, $N=2D-2$, and $S_j=k[x,y]_j$ for binary forms of degree $j$. A matrix will be called critical here if, on every projective direction over the algebraic closure, its nonzero Smith orders modulo $t^h$ are the same list with sum $D$, and its inner rank over $R$ exceeds their number $\rho$. Directions mean $x=\alpha t,y=\beta t$. Inner rank means least free factorization size.

By [critical Smith lifting](../CriticalSmithLifting/README.md), such a matrix has a constant leading row space and an exceptional leading column, or the transposed configuration. Orient each type to have a constant leading row space. We impose the following size condition on the oriented type:
$$
\text{number of rows}=\rho+1.
$$
The number of columns is unrestricted. The condition makes the quotient by the leading column space one-dimensional on each chart.

We permit arbitrary multiplicities of these types **and** their transposes. The result combines the [transversal formula for three-by-three matrices](../HeterogeneousSmithRanks/README.md) with [opposite-orientation lifting](../MixedCriticalSmithSums/README.md). It applies to arbitrary lower-order terms meeting the critical hypotheses, without requiring a displayed monomial form.

## 1. The formula

Index the oriented types by $i$ on a list $A$ and the transposed types by $i$ on a disjoint list $B$. For each use its oriented version to define its data. Write $m_i$ for multiplicity. After constant changes of bases its leading column space consists of $\rho_i-1$ constant coordinate directions and a column
$$
u_i=(P_i,Q_i)^{\mathsf T}
$$
in the two remaining rows, where $P_i,Q_i\in S_D$ have no common projective zero. Let $\ell_i$ be any nonzero functional on $S_N$ vanishing on
$$
P_i S_{D-2}+Q_i S_{D-2}.
$$
This is unique up to scaling since the two spaces have zero intersection by relative primality and total dimension $2D-2$.

For $D\le b\le N$ set
$$
L_i(b)=\{\ell_i(u\,\cdot):u\in S_{N-b}\}\subset S_b^*,\qquad
d_b(I)=\dim_k\sum_{i\in I}L_i(b).
$$
Use $m(I)=\sum_{i\in I}m_i$. All dimensions for the empty set are zero.

**Theorem.** The inner rank of the prescribed direct sum equals
$$
\sum_{i\in A\cup B}\rho_i m_i+
\min\left(c+\sum_{b=D}^N(p_b+q_b)\right), \tag{1}
$$
where the minimum runs over nonnegative integers satisfying
$$
m(I)+m(J)\le cD+
\sum_{b=D}^N\bigl(p_b d_b(I)+q_b d_b(J)\bigr)
\quad(I\subseteq A,\ J\subseteq B). \tag{2}
$$
For an arbitrary fixed mixture, the asymptotic inner rank per repetition is given by the same formula with nonnegative real variables. It is rational and attained by a finite repetition.

An interpretation of the three terms in (2) is useful. Each of the $c$ additional ranks can serve $D$ copies in any allocation between orientations. Each of the $p_b$ ranks can serve independent representatives from the spaces $L_i(b)$ in the first orientation alone, and $q_b$ does the same on the second side. No other allocation improves the result.

## 2. Leading scalar obstructions

We recall the needed chart descriptions. On $x=t,y=tz$ and $x=wt,y=t$ the given matrix diagonalizes over the respective polynomial chart rings modulo $t^h$. This follows by reducing the least coefficient by polynomial row and column operations, using its constant rank over the algebraic closure, then clearing the corresponding powers of $t$ and iterating. The active columns and rows in the inverse operations at $t=0$ give the leading spaces. They are direct summands on the charts. The critical lifting theorem gives the indicated frames from their total degree $D$.

In the oriented version take the first $\rho_i$ columns to be the active core, the others extra. Modulo $t^h$ the extra columns are combinations of the core with coefficients divisible by $t$, since the leading row space consists of the first coordinate directions. A formal lift has these properties after chart diagonalization:
$$
X=\begin{pmatrix}A_0&B_0\\ C_0&E_0\end{pmatrix},\qquad
\Sigma=E_0-C_0 A_0^{-1} B_0.
$$
The active block is the diagonal of the $t^{d_j}$ up to order $h$, and the other three blocks are divisible by $t^h$. Thus the Schur complement $\Sigma$ has order at least $h$. Its coefficient there is a matrix on the leading quotients, meaning after projecting away the leading column and row spaces. Between the charts its entries transform as sections of degree $h$ with these quotient changes. This follows as well from $C_0 A_0^{-1}B_0$ having order greater than $h$. Lifting or varying the ambient coefficient at order $h$ gives exactly the projected variation.

For one oriented output and a constant complementary input direction, the quotient is a line. Taking the determinant with $u_i$ in the two remaining rows identifies the leading quotient section of degree $h$ with a form in $S_{h+D}=S_N$. Indeed on each chart the two entries of $u_i$ are relatively prime, so the determinant map on the quotient is an isomorphism there. The transition multiplies the degree by adding $D$. Ambient corrections of degree $h$ give exactly $P_i S_{D-2}+Q_i S_{D-2}$. Thus $\ell_i$ measures the entire obstruction in that entry. Transposition gives the corresponding row description.

Some extra column has nonzero obstruction on each oriented matrix. Otherwise the degree-$h$ corrections would remove it everywhere, and the critical lifting theorem would give inner rank $\rho_i$. By constant combinations and rescaling, choose one extra with obstruction one and give the others obstruction zero. For transposes use the analogous choice of row. In a direct sum the selected obstruction matrices in the two diagonal orientations are therefore identity matrices of the respective total multiplicities. An arbitrary formal lift of the whole direct sum preserves these scalar data since the higher coefficients change them only by the displayed correction spaces.


## 3. Necessity of the dimension inequalities

A formal lift of rank $\sum_i \rho_i m_i+e$ has residual rank $e$ in the Schur complement on the charts, by block elimination. Dividing by $t^h$ and reducing at $t=0$ cannot increase this rank. Select one quotient row and one quotient column per copy as follows. For an oriented copy use its determinant map on the output line and its chosen extra on the input side. For a transposed copy reverse these choices. The resulting square matrix $F$ has polynomial entries of degrees
$$
h+\epsilon_i+\eta_j,\qquad
(\epsilon_i,\eta_i)=
\begin{cases}
(D,0)&\text{on an oriented copy},\\
(0,D)&\text{on a transposed copy}.
\end{cases}
$$
The degrees follow by gluing the chart polynomials after applying these determinant maps. The rank over $k(x,y)$ is at most $e$.

Decompose $F$ into at most $e$ homogeneous outer products as in Section 2 of [opposite-orientation lifting](../MixedCriticalSmithSums/README.md). For each product the output entries have degrees $a+\epsilon_i$ and the input entries have degrees $b+\eta_j$, where $a+b=h$. Negative degrees give zero entries. To see the decomposition, grade the ambient polynomial column module by giving the basis vectors degrees $-\epsilon_i$. The intersection with the rational column span has a homogeneous free basis. Indeed $xf=yg$ in the intersection implies $f/y=g/x$ lies in it by polynomial divisibility. Reduction modulo $y$ is torsion-free over $k[x]$, and lifting a homogeneous basis gives freeness by degree induction. Expanding the columns in that basis proves the assertion.

Apply the obstruction functionals to the two diagonal blocks of one product. On the oriented side apply $\ell_i$ by output type, on the transposed side by input type. Take principal submatrices on all copies of any $I\subseteq A$ and $J\subseteq B$.

* If $a,b\ge-1$, the first scalar matrix has rank at most $b+1$ by the common input form space and the second at most $a+1$ by the common output form space. Their sum is at most $D$.
* If $b\ge D$, then $a<-1$ and the transposed diagonal block vanishes. The oriented scalar rows on $I$ factor through functionals in the spaces $L_i(b)$, giving rank at most $d_b(I)$. A nonzero product here requires $b\le N$.
* If $a\ge D$, the same argument with roles interchanged gives the bound $d_a(J)$.

The three cases exhaust the possibilities. Count them as $c,p_b,q_a$ respectively. Summing the two rank bounds and using the identity obstructions proves (2). The minimum fraction-field lift rank equals inner rank over the truncated plane, as proved in Section 1 of [the completion formula](../SmithRankCompletion/README.md). Thus (1) is a lower bound.

## 4. Allocating copies

Given feasible integers, put
$$
e_A=\max_{I\subseteq A}\left(m(I)-\sum_b p_b d_b(I)\right),
\qquad
e_B=\max_{J\subseteq B}\left(m(J)-\sum_b q_b d_b(J)\right).
$$
Both are nonnegative and $e_A+e_B\le cD$ by independence of the two choices in (2).

On the oriented side take the direct sum $E=\bigoplus_b S_b^{p_b}$. Each copy of type $i$ is assigned a subspace $W_i=\bigoplus_b L_i(b)^{p_b}$ of $E^*$. One can choose independent representatives for all but $e_A$ copies. Indeed enlarge all subspaces by the same new summand of dimension $e_A$. The sum dimension on any nonempty sublist is at least its size by the definition of $e_A$. The independent representatives theorem gives independent choices there. Project back and keep a maximal independent sublist, of size at least the original size minus $e_A$.

For completeness the representative theorem follows by induction. If a nonempty proper sublist has equality between size and span dimension, solve that sublist and pass to the quotient by its span. The remaining inequalities follow from the union inequalities. Otherwise choose any nonzero vector in one subspace and quotient by its line. All strict inequalities on the remaining sublists survive as weak inequalities. The single-element and empty cases are immediate.

Make the same choice on the other side. The omitted copies can be divided into at most $c$ groups of size at most $D$. Each group costs at most one rank beyond its directional sum. This is the mixed construction of Section 4 of [opposite-orientation lifting](../MixedCriticalSmithSums/README.md), which works with distinct exceptional frames in every copy. To clarify the last point, assign degrees $a,b\ge-1$, $a+b=h$, so the oriented count is at most $b+1$ and the transposed count at most $a+1$. Number the copies separately from zero. In the construction use the individual Laurent mismatches $z^{-i-1}u_i$ and $z^{-j-1}v_j$ on the exceptional column and row respectively, where $v_j$ is the exceptional row of the transposed copy. Use $z^i,z^j$ on the respective constant extra directions in the first chart. The unmatched Laurent coefficient at exponent $-1$ on the same orientations is exactly the required identity. In each exceptional cross block the two unmatched coefficients are the coefficient at $i+j+1$ of $v_j$ and minus that coefficient of $u_i$. Transferring the term $u_i z^{-i-j-2}v_j$ between the two overlap expressions removes both. This is a separate identity for each pair, so no equality of frames is required. Section 3 of that proof lifts the resulting one product to all orders for $a,b\ge-1$.

## 5. Lifting the independent representatives

It remains to treat the chosen oriented sublist. The other chosen sublist is handled separately by transposition. Select dual vectors in $E$ to the independent representatives. For each component of degree $b$ in $E$, take its dual-vector entries as polynomial input entries of degree $b$. For each output $i$, express the corresponding component of its representative as $\ell_i(u\,\cdot)$ with $u\in S_{N-b}$. Use these $u$ as output entries. Their products summed over components give an $S_N$ matrix with exactly the required identity after the row functionals. Thus the leading quotient residual can be assigned these values by degree-$h$ corrections. Use zero for any unselected extra direction of an included copy.

We explain why each such product lifts using just one additional rational direction even when $b>h+1$. Lift the core of each copy separately. On a chart its span saturated by powers of $t$ is a direct summand, by dividing the lifted diagonalized columns by their respective pivot powers. It has codimension one. Hence the full formal quotient is a line, with overlap transition an invertible series whose leading transition is the one given by the determinant with $u_i$.

The desired output entry, a form of degree $N-b$, is a leading section of this quotient line in radial order $h-b$, since the determinant adds degree $D$. Negative radial orders are allowed for this auxiliary Laurent direction. It extends through every higher order. Indeed, after matching the lower orders, the mismatch at the next order $h-b+j$ in the quotient line is a Laurent polynomial on the overlap. The leading transition at this step has degree $N-b+j\ge0$, so the mismatch can be removed by splitting it into a polynomial in $z$ and $z^{N-b+j}$ times a polynomial in $1/z$. This gives a compatible formal Laurent column across the chosen copies. Multiplication by the homogeneous input entries of degree $b$ makes the product start at order $h$.

Sum these products to prescribe target quotient images of the extras. To realize them by actual formal columns, the order-$h$ mismatch can be removed by the functional criterion of Section 2. At all higher orders there is no obstruction. Explicitly, on a copy the maps from ambient forms of degree $n$ to the determinant quotient give $P_i S_n+Q_i S_n=S_{n+D}$ for $n\ge D-1=h+1$. This follows by relative primality and the dimension formula for the intersection of the two summands. Correct successively without disturbing earlier degrees. The resulting extra columns modulo the saturated core span at most $\sum_b p_b$ rational directions. This proves the desired rank bound by lifting, and completes (1).

Finally the relaxed covering problem has a rational optimum by ordinary finite-dimensional linear programming, since there is a feasible integer solution and the objective bounds every coordinate on a sublevel set. Clearing denominators realizes the optimum on a finite repetition. Rounding up the scaled optimal variables for arbitrary repetitions costs a bounded number of extra ranks, so the limiting average equals the relaxed value. $\square$
