# A fixed finite alphabet realizes the entire period spectrum of an integer lattice system

Let $F$ be any matrix over $\mathbb Z[x_1^{\pm1},\ldots,x_d^{\pm1}]$, with $n$ columns, acting by shifts on integer vector fields. Height is the supremum of absolute coordinate values. For **every** subgroup $H\le\mathbb Z^d$ let $\mathcal S_H$ consist of the bounded integer solutions of $Fh=0$ invariant under $H$. There is no fixed bound in this definition.

**Theorem.** One can compute a single integer $B=B(F)$ such that every period group of a bounded integer solution occurs already at height at most $B$. This includes all infinite-index period groups. More precisely there is an explicit $h_H\in\mathcal S_H$ of height at most $B$ with period group
$$
\bigcap_{h\in\mathcal S_H}\operatorname{Per}(h).
$$

There is also an integer $C=C(F)$ independent of $H$ with the following property. On any finite set $W$ of site-coordinate pairs, let $r$ be the dimension of the rational span of restrictions of $\mathcal S_H$. The number of distinct restrictions of solutions in $\mathcal S_H$ of height at most $L$ lies between
$$
(2\lfloor L/C\rfloor+1)^r \quad\text{and}\quad (2L+1)^r
$$
for every positive integer $L$. In particular on **every finite quotient** the entire rational solution space has a basis of integer fields of height at most $C$. This is a vector-space basis, without a claim of integral generation.

## A uniform family of tests

Use the [torsion tests and bounded annihilation result](LatticeShattering.md) for $F$. We recall the ingredients. On finitely many torsion cosets covering the torsion points of each rank stratum by tests at rank at most that stratum's rank, take the augmented determinants of a test row $P$ against rows of $F$. Each determinant is linear in $P$ and takes values in
$$
A_i=\mathbb Z[\zeta_i][t_1^{\pm1},\ldots,t_{s_i}^{\pm1}],
\qquad x^v\mapsto\chi_i(v)t^{\pi_i v},
$$
where $\pi_i$ maps onto $\mathbb Z^{s_i}$ and $\chi_i$ has finite image in powers of $\zeta_i$. At a torsion point, vanishing of all the applicable tests implies row membership by using the actual rank. The lists depend on $F$ alone.

On each summand now impose $x^h=1$ for $h\in H$. If $\chi_i$ is nontrivial on $H\cap\ker\pi_i$, discard the summand since the coset has no such complex point. Otherwise $\chi_i(h)^{-1}$ defines a character $\beta$ of $\pi_i H$ by descent. Impose
$$
t^a=\beta(a)\qquad (a\in\pi_i H).
$$
The result is additively free over the cyclotomic ring with one basis monomial per element of $\mathbb Z^{s_i}/\pi_i H$. Indeed choose representatives, including zero, and reduce exponents to them with the corresponding phase. The reduction kills all translates of the defining relations and is identity on the chosen representatives. All operations are effective by integer normal forms. Write $\Theta_H$ for the resulting map on rows.

If $\Theta_H(P)=0$, at every torsion point trivial on $H$ we have row membership for $F$. At every other torsion point the rows imposing invariance under generators of $H$ already span the full space, since some generator has nontrivial value. Applying bounded annihilation to the system augmented by these invariance rows gives $Ph=0$ for every $h\in\mathcal S_H$.

Conversely, every bounded integer assignment on the additive basis (using cyclotomic power bases) extends to a functional $\lambda$ and gives a field
$$
h_j(u)=\lambda(\Theta_H(x^u e_j)).
$$
It solves the equations and is invariant under $H$, since the corresponding rows vanish in the map. Every column $\Theta_H(x^u e_j)$ has coefficient sum in absolute value bounded by a common computable $C\ge1$. Each term of the original determinant on $e_j$ is only moved and multiplied by one of finitely many phases, even after the new reductions. Thus the field has height at most $C$ times the assignment bound.

On a finite window these two directions identify $r$ with the rank of the columns. A column basis gives the upper count, and arbitrary assignments of size at most $\lfloor L/C\rfloor$ on the rows of an invertible rank-sized minor, zero elsewhere, give the lower count. On a finite quotient the individual unit assignments span the rational kernel because rational solutions can be scaled to integral solutions.

## Encoding every period in one field

Use only the unit functionals at the **zero exponent class** on each retained summand, one per cyclotomic basis coordinate. There are at most $D$ such fields, where $D$ is the sum of the original cyclotomic degrees. A translation $v$ fixes them all precisely when
$$
\Theta_H((x^v-1)e_j)=0\qquad(1\le j\le n).
$$
Indeed a nonzero term in any exponent class of a summand can be moved to class zero by a shift, by surjectivity of $\pi_i$. Multiplication by its phase is invertible and different classes stay distinct. Some zero-class functional then detects the difference at that shifted site. The displayed vanishing in turn forces $v$ to fix every field in $\mathcal S_H$ by bounded annihilation.

Combine the unit fields with successive powers starting at zero of the integer $2C+1$. A zero difference in any coordinate implies that each individual difference is zero, by reduction modulo $2C+1$ and induction since each difference has magnitude at most $2C$. The combined field therefore has exactly the common period group and height at most $B=C\sum_{j=0}^{D-1}(2C+1)^j$. If $H$ itself occurs, this common period group equals $H$, proving the theorem. $\square$
