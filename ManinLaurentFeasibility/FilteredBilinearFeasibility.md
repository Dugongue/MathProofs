# An exact feasibility classification for observed Laurent bilinear systems

The Laurent-matrix trichotomy and the finite-image form of Manin's theorem are two parts of the same classification. The relevant coefficient object is the value module seen by an observer applied at a Laurent coefficient of order at least two. This applies to arbitrary fixed bilinear maps, including vector-valued and torsion-valued maps.

## The constraint language

Fix a finitely generated commutative \(\mathbb Z\)-algebra \(A\), finite \(A\)-modules \(U,V,W\), and a nonzero \(A\)-bilinear map \(B:U\times V\to W\). Here finite module means finitely generated. Fix \(p\in U,q\in V\) with \(m=B(p,q)\ne0\). Fix a coefficient depth \(K\ge1\) and, for \(1\le r\le K\), a finite \(A\)-module \(D_r\) and an \(A\)-linear observation \(P_r:W\to D_r\). The zero observation is allowed. Put
\[
I=\langle B(U,V)\rangle_A,\qquad I_r=\langle P_r B(U,V)\rangle_A.
\]

An instance specifies an array indexed by \(0\le i\le n,0\le j\le l\). An entry has highest term \(m t^{h_{ij}}\) and normalized expression
\[
t^{-h_{ij}}F_{ij}=m+\sum_{r\ge1} f_{ij,r}t^{-r}.
\]
The input can impose ordinary difference constraints on the integer heights, with \(h_{00}=0\) as an anchor. It can also impose arbitrary affine-linear equations over \(A\) in the observed entries \(P_r f_{ij,r}\), separately for each fixed order \(r\). There are two versions of the witness condition.

- **Independent entries.** Every \(F_{ij}\) is an arbitrary finite Laurent polynomial with lower coefficients in \(I\) and with the indicated highest coefficient.
- **Shared bilinear factors.** There are Laurent vectors
  \[
  u_i=t^{a_i}\Bigl(p+\sum_{s\ge1}x_{i,s}t^{-s}\Bigr),\qquad
  v_j=t^{b_j}\Bigl(q+\sum_{s\ge1}y_{j,s}t^{-s}\Bigr)
  \]
  with finitely many nonzero lower coefficients, and \(F_{ij}=B(u_i,v_j)\).

In the second case the same Laurent factors are used in all entries of their row or column. All variables and tests live in fixed effective presentations. For complexity bounds over an additively finite-rank ring, use integer coordinates in fixed finitely generated abelian-group presentations, with binary integers.

## Classification

**Theorem.** If \(A\) is finitely generated as an abelian group, feasibility has the following classification. The same bound holds when only the scalar actions in the input are presented by fixed-rank integer coordinates and all the modules in the theorem are finitely generated as abelian groups.

| Witness condition | Coefficient observations | Complexity |
| --- | --- | --- |
| Independent entries | Any fixed \(P_1,\ldots,P_K\) | \(\mathrm P\) |
| Shared bilinear factors | Every \(I_r\) for \(2\le r\le K\) is finite | \(\mathrm{NP}\)-complete |
| Shared bilinear factors | Some \(I_r\) for \(2\le r\le K\) is infinite | \(\Sigma^0_1\)-complete |

For arbitrary finitely generated \(\mathbb Z\)-algebras, the third line still holds. The two finite-observation cases remain effectively decidable by finitely many module linear systems and the integer height problem. The test for which \(I_r\) are finite is effective from finite presentations. Thus there is also an exact decidability boundary in the wider coefficient category. The \(\Sigma^0_1\) classification uses the finite-image version of Manin's theorem for finitely generated coefficient rings.

## Separate heights and normalized coefficients

The nonzero highest coefficient \(m\) gives
\[
h_{ij}=a_i+b_j,\qquad
f_{ij,r}=\sum_{s=0}^r B(x_{i,s},y_{j,r-s}),\qquad
x_{i,0}=p,\quad y_{j,0}=q .
\]
Neither formula requires a domain assumption on \(A\) or \(W\). Every solution of the height problem and of the finite coefficient problem lifts simultaneously to the given Laurent system, by using the chosen heights and omitting tails after order \(K\). Conversely every Laurent witness supplies these finite data. Thus separation is exact for feasibility even though the two observables belong to the same bilinear products.

With independent entries the heights solve a system of integer difference constraints, which is a shortest-path problem, and the coefficients solve an \(A\)-module linear system in copies of \(I\). In the finitely generated abelian setting, write coordinates for free and torsion parts. The constraints lift to integer linear equations with one slack multiple for each torsion modulus. Smith or Hermite normal form gives a polynomial-bit algorithm. In the general effective setting the same system asks whether the right side belongs to the image of a homomorphism of finitely presented \(A\)-modules, which is decidable by effective module ideal arithmetic. [Kannan and Bachem, polynomial Smith and Hermite normal forms](https://doi.org/10.1137/0208040).

With shared factors the height problem is integer linear feasibility in the potentials \(a_i,b_j\), after substituting \(h_{ij}=a_i+b_j\). Feasible systems have a polynomial-bit integer witness, so this part is in NP. It is NP-hard already using difference constraints alone. Give each literal a row and column, require equal row and column potentials by equating their entry heights against the pivot row and column, and bound each normalized literal potential between 0 and 1. The entry corresponding to complementary literals is required to be 1. For a clause with literals \(i,j,k\), use a fresh row \(c\) and impose \(h_{c0}=h_{ij}\) and \(h_{ck}\ge1\), with the inequalities measured against the zero pivot. These force the sum of the three Boolean values to be at least 1. A satisfying assignment conversely sets the fresh row potential to the first two literal values' sum. All gates use integer differences, and no coefficient constraints need be included. [Papadimitriou, integer programming is in NP](https://hdl.handle.net/1721.1/148979).

## Finite observations of higher coefficients

For each \(r\ge2\) with \(I_r\) finite, quotient \(U\) and \(V\) by the radicals of \(P_rB\). The left quotient embeds in a finite power of \(I_r\) by pairing against an \(A\)-generating list for \(V\). The same argument applies to the right quotient. Taking the intersections of the radicals gives submodules \(U_f,V_f\) with finite quotients. If every higher \(I_r\) is finite, one may guess a class modulo \(U_f\) or \(V_f\) for every normalized coefficient variable. All observations at higher orders are then determined by finite tables, including the terms that involve \(p,q\). Terms of order one are different. They are
\[
P_1 f_{ij,1}=P_1 B(x_{i,1},q)+P_1 B(p,y_{j,1}).
\]
These are linear in the unknown representatives, without any finiteness assumption on \(I_1\).

Having guessed the finite classes, represent each remaining variable as its chosen representative plus an element of the appropriate radical intersection. This yields a single module linear system for order one. In the finitely generated abelian setting, the radical intersections are fixed subgroups with fixed finite lists of abelian generators. The linear system over those generators can be decided in polynomial bit time. Combined with the height certificate this gives membership in NP. The finite tables are fixed by the language and are independent of the input.

For arbitrary finitely generated \(A\), the same procedure enumerates the finite choices and uses effective module membership on each remaining linear system. Radical kernels are computed by testing against generator tuples, and finite quotients can be tabulated by closure under addition and the fixed scalar generators. Whether \(I_r\) is finite is decidable: compute its annihilator and test finiteness of the faithful finite-type ring \(A/\operatorname{Ann}_A(I_r)\). The ring is finite exactly when \(I_r\) is finite, by the faithful action in one direction and finite generation in the other. In characteristic zero it is infinite. In finite characteristic, split into prime-power factors and test the dimension of the reductions modulo their respective primes by Gröbner bases. Finiteness of such a reduction implies finiteness of the prime-power factor by its filtration by powers of the prime.

## The exact Manin problem in a mixed coefficient

Let \(2\le r\le K\). Form the observed rectangular difference
\[
D_{ij,r}=P_r(f_{ij,r}-f_{i0,r}-f_{0j,r}+f_{00,r}).
\]
Bilinearity gives the identity
\[
D_{ij,r}=
\sum_{s=1}^{r-1}
 P_r B\bigl(x_{i,s}-x_{0,s},\,y_{j,r-s}-y_{0,r-s}\bigr).
\tag{1}
\]
The constant leading terms cancel in the row and column differences. In particular, arbitrary unobserved tails cannot contribute to (1).

Consider the fixed \(A\)-bilinear map
\[
\widehat B_r:U^{r-1}\times V^{r-1}\longrightarrow D_r,
\qquad
\widehat B_r(X,Y)=\sum_{s=1}^{r-1}P_r B(X_s,Y_{r-s}).
\]
Its value module is exactly \(I_r\): every term belongs to \(I_r\), and setting all but one matched pair of coordinates to zero gives every value of \(P_rB\). Equation (1) is an **exact reduction of the raw bilinear equation problem for \(\widehat B_r\)** to the Laurent language with all heights zero and observations just at order \(r\). Replace each pairing value by its rectangular difference. Any Laurent solution gives the raw solution by reading the differences of coefficients. Conversely any raw solution gives Laurent factors by setting the two anchor tails to zero and using its tuples for the other tails. No rank assumptions are placed on the scalar coefficient of a trailing term.

Consequently, if \(I_r\) is infinite, the finite-image form of Manin's theorem gives \(\Sigma^0_1\)-hardness with bounded numbers of factor variables and equations. Laurent witnesses are recursively enumerable and every equation on a witness is effectively checkable, yielding completeness. In the finite nonzero case the same reduction gives the finite-image Manin hardness even with all heights frozen, when that result is applied to \(\widehat B_r\). [Raw finite-image bilinear classification](BilinearComplexityTrichotomy.md) · [Koymans and Pagano, Hilbert's tenth problem for finitely generated rings](https://doi.org/10.1090/jams/1081).

## Recovering the original bridge

At \(r=2\) equation (1) reads
\[
D_{ij,2}=P_2 B(x_{i,1}-x_{0,1},y_{j,1}-y_{0,1}).
\]
Taking \(P_2\) to be the identity recovers **the original pairing \(B\)**, as a matrix of exact observable products. Taking \(A=U=V=W=\mathbb Z\), \(B(x,y)=xy\) and \(p=q=1\) gives the normalized Laurent rank-one matrix. On the two-term factor family the evaluation at \(t=1\) equals the sum of the constant, first and second normalized coefficients. Its rectangular difference equals the same missing product (1). The observed second coefficient therefore recovers the arithmetic mechanism of the evaluation trichotomy with the same witnesses. The use of exact order-two coefficients also applies when the Laurent factors have arbitrary extra tails.

The classification uses real mathematical restrictions: fixed normalized leading terms, height tests consisting of ordinary differences, and affine equations on specified coefficient observations. It gives an exact criterion across all such pairings and finite observation depths. The arguments are informal and publication priority remains provisional.
