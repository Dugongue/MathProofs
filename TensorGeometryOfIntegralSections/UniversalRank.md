# Undecidability of polynomial tensor rank under two simultaneous promises

Let $S$ be any computably enumerable subset of the naturals, for example the diagonal halting set. There is one fixed format and an array

$$
 T_e(t)=T_*+eE+tE'
$$

where $T_*$ is binary, $E,E'$ are distinct coordinate tensors in the same slice, and $T_*$ vanishes at both positions. There is a fixed split flattening of rank $r$. For every natural $e$ and every $k\ge1$,

$$
 \operatorname{rank}_{\mathbb Z[t]}(T_e(t)^{\otimes k})
 = r^k+\mathbf 1_{e\notin S}
$$

with copies grouped sitewise. Nevertheless the rank is **always** $r^k$ after either of the following operations:

* specialize $t$ to any integer,
* keep $t$ indeterminate and invert any one rational prime.

The same formula holds if the copies have separate indeterminates or if each receives a nonconstant integer polynomial in a common indeterminate. For a complete set $S$, attainment of the flattening bound on this promised family is computably enumerable complete already at one copy. Enumeration of polynomial factors tests the positive answer. Deciding the rank from any fixed positive power is equally hard.

## The selection predicate

Use the two branches of [the polynomial selection construction](Selection.md) **without** the open-set unit tests. The external parameters are $e$ and a signed integer $m$. Internal variables are $s,w,y,z$. Write $F(e,w)=0$ for an integer certificate of $e\in S$ and $H(m,y,z)=0$ for one of $y=2^{m^2}$. Form the sum of squares of

$$
 s(s-1),\qquad s F(e,w),\qquad (1-s) H(m,y,z).
$$

Call it $f$. Integral solutions always exist by the branch $s=0$. If $e\notin S$, every solution has $y=2^{m^2}$. If $e\in S$, put $s=1$ and choose fixed witnesses of $F$, taking $y,z$ zero. The resulting identity $f=0$ holds **as a polynomial in $m$**. All the internal variables on this branch are constant.

## Fitting both parameters in a fixed tensor

Use the sparse construction and external lemmas specified in [the pencil proof](Rank.md), based on [Sections 4–6 of the one-entry preprint](https://hexagonmath.org/pdf/2612.02756v1). The following modification keeps the format independent of $e$. Details are given because compiling each numeral into its own circuit would lose that property.

Use $m$ as the original external parameter and include $e$ as a second external circuit input. Neither external parameter goes through the stored-variable quadratic constraints. Apply those constraints to the outputs and internal witnesses of $f$, with $y$ first. The cleared gate polynomial is $2^h f(e,m,X/2)$ for a fixed sufficiently large $h$. The switch and terminal copies are unchanged. In particular on the alternative local branch the cleared polynomial is multiplied by zero regardless of both parameters.

Here is the slice modification using the notation of (5.1)–(5.6) of that preprint. The exceptional matrix is initially $D_m=E_{00}+mE_{ab}$. A new input wire $\ell$ for $e$ has the usual row-column tie. Reserve its linear cell $(\ell,u)$ and use another linear cell for its first copy, routing all uses through copies. This is possible since the input has no defining gate and four linear cells are available. No product uses this cell because $u$ is an anchor column. No path uses it because it was reserved and inserted cells carry slack indices. Thus it would have been a free unit. Delete just this unit from the slice list and set

$$
 D_{e,m}=E_{00}+mE_{ab}+eE_{\ell u}.
$$

The new constraint is $M_{\ell u}=eM_{00}$. All other slice columns are unchanged. The pivot and the remaining free cells and path recursion still read the basis coefficients by integral linear formulas independently of both parameters. Hence the third flattening is split. On normalized simple matrices for $m\ne0$ the original anchor forces the input column factor $y_u=1$, so the new wire carries exactly $e$. In this sentence $y_u$ denotes a column coordinate, distinct from the output variable $y$. At $m=0$ the forward anchor assignment still works.

For clarity, the recovery argument at nonzero inputs is preserved under this deletion. The old normalized simple matrices of the circuit with **free** second input obey the same anchor and copy rigidity: when one factor is fixed, the anchor identities fix the other anchor coordinates, the slack tests give zero slack coordinates and the row-column ties then determine all wire coordinates. Passing to a smaller slice space preserves uniqueness. Thus freezing all but one slot of a normalized grouped simple matrix still forces factorization by the argument of the cited Lemmas 6.1–6.2. In each slot the additional cell now fixes the second input. The parity argument then applies with both external integers fixed. Every normalized rational point has stored coordinates in $2\mathbb Z_{(2)}$ by the stored-variable and switch equations, where $\mathbb Z_{(2)}$ has odd denominators. Gate residues depend only on the fixed inputs. Therefore every normalized grouped simple matrix has the same residue modulo 2 in the split slice basis.

To spell out the last descent, at length $N=r^k$ the first-two-mode outer products must form an integral basis of the slice module. Indeed the split matrix of slices factors as their column matrix times a square coefficient matrix with integral left inverse, hence the latter is unimodular. Any nonzero pivot in this basis must be odd, since otherwise the normalized matrix being integral at 2 would force the entire original column to vanish modulo 2. Two nonzero pivots would now give identical columns modulo 2. Thus exactly one pivot is nonzero, and it is a sign because the pivot functional is primitive. Normalizing that column recovers integral output witnesses by restriction to each slot, as in the one-entry proof.

## The two costs

At each integer specialization choose the $s=0$ branch in each slot. Replacing the exceptional matrix by the normalized simple matrix supplied by these witnesses is an integral triangular basis change. Tensoring proves rank $r^k$ including at zero.

For $e\in S$ the constant internal witnesses on the other branch admit constant integral lifts for the stored-variable quadratics. Use the zero switch. The remaining wires are polynomials in $t$, so the same triangular change is polynomial. For $e\notin S$ the recovery above forces height at least $2^{m^2/2}$ at nonzero $m$ in every minimum decomposition. This contradicts polynomial growth along any of the stated nonconstant substitutions if the polynomial tensor had rank $r^k$. For separate indeterminates simply specialize to the diagonal.

The localized polynomial constructions in [the pencil proof](Rank.md) persist. The deleted cell is not one of the two terminal cells, and the cleared local simple matrices obey the new equation by assigning the second input its prescribed integer. The degree bound for denominator clearing is chosen for the entire fixed circuit. The two-pivot determinant at 2 is unchanged.

Finally [the polynomial one-extra-term argument](OneExtra.md) applies verbatim to the modified list. The deleted free cell lies outside both reserved slack lines and is not the terminal root. The trees attach only cells still present and use the same reserved lines. All remaining nonexceptional basis elements are simple. The terminal coefficient and its constant residues are unchanged. That argument uses no bound on the rank of the exceptional matrix. It supplies the upper bound $r^k+1$ even at $k=1$, where simply splitting the modified exceptional slice into its three cells would be insufficient.

## What the gap measures

Every power has the same answer to the attainment question. Yet the limit of the $k$-th roots of the polynomial ranks equals $r$ in both cases. Thus neither the asymptotic rank in this sense, the complete set of integral specializations, nor all the singly localized ranks decide exact attainment. These assertions concern the specified coefficient rings. They do not assert an undecidability result for ordinary rank over a field.