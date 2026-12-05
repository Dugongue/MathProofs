# Special-linear tensor isomorphism through two congruences

Special-linear three-tensor isomorphism over explicitly presented finite fields reduces by a deterministic polynomial-time many-one reduction to ordinary free three-tensor isomorphism over the fixed ring \(\mathbb Z[t]\). The same construction applies to suitably presented finite monogenic commutative rings. The reduction uses the relation between two residues of one global determinant. The unrestricted same-field reduction remains open. [Open Question 1.9](https://arxiv.org/html/2306.03135v2)

The tensor and complexity arguments below are written proofs. The Lean appendix verifies a determinant identity for the polynomial-ring variant.

## One fixed target ring

Let \(R=\mathbb Z[t]\). Let a finite commutative ring \(S\) with identity be presented as \(R/I\), with generators \(f_1,\ldots,f_s\) for \(I\), a known positive characteristic \(c\ge 2\), and explicit polynomial lifts for the input tensor entries. Assume dense polynomial encodings or bounds that make the displayed arithmetic polynomial in the input. Put \(J=(2c+1,t)\). The ideals are comaximal since \(c\in I\) and \(2c+1\in J\). The units of \(R\) are \(\pm 1\), and exactly \(1\) reduces to \(1\) modulo \(J\). In particular this covers a usual finite-field presentation \(\mathbb F_q=\mathbb Z[t]/(p,f(t))\) for monic \(f\) irreducible modulo \(p\). In fixed characteristic \(p\), the same argument works over the fixed ring \(\mathbb F_p[t]\) for all extension degrees, with a degree-one anchor ideal coprime to the payload irreducible.

Represent an input tensor as a bilinear map, dualizing its first two legs. Let \(U_i=R^{n_i}\), \(X=U_1\otimes_R U_2\), and let \(\widetilde T:X\to U_3\) be a coefficient lift. Keep the canonical bilinear arrow \(U_1\times U_2\to X\), tying the action on \(X\) to \(g_1\otimes g_2\). Present the congruence graph as the image of a map between **free** modules:
\[
(x,z_1,\ldots,z_s)\longmapsto
\bigl(x,\widetilde T x+\textstyle\sum_j f_j z_j\bigr)
\quad\text{in }X\oplus U_3.
\]
Mark the two summand inclusions. On each leg include a rigid reference module \(R^{n_i}\). Mark its forward nilpotent shift and the first basis vector, so the reference map fixes the whole basis. A second graph arrow using the generators of \(J\) compares the leg to that reference modulo \(J\).

For the payload arrow, put \(a=g_1\otimes g_2\) and \(b=g_3\). Any diagram isomorphism preserves the image of the arrow, so \(b\widetilde T-\widetilde T' a\) has entries in \(I\). Conversely write this difference as \(\sum_j f_j B_j\). On the free source of the arrow use the invertible block triangular map
\[
(x,z_1,\ldots,z_s)\longmapsto (ax,bz_1+B_1x,\ldots,bz_s+B_sx).
\]
It commutes with the arrow and the specified map on its codomain. The same argument gives the exact anchor condition \(g_i\equiv I_{n_i}\pmod J\). Therefore each diagram isomorphism supplies a payload transporter whose three determinants reduce from the global unit \(1\).

Conversely any special-linear witness modulo \(I\) lifts to invertible matrices over \(R\) with the anchor residue \(I_{n_i}\). The CRT identifies \(R/(I\cap J)\) with \(S\times\mathbb Z/(2c+1)\). Over a finite commutative ring every special-linear matrix is a product of elementary transvections. Decompose the ring into finite local factors. In each factor an invertible column has a unit entry, so elementary row and column operations diagonalize. Row exchanges with the correcting sign and diagonal matrices \(\operatorname{diag}(u,u^{-1})\) are products of elementary matrices. A determinant-one diagonal is a product of such diagonals. In rank one the special linear group is trivial. Lift the elementary parameters of the specified pair of residue matrices by CRT. The reduction builds the diagrams directly from the inputs. It need not compute these witness lifts.

Here is the conversion to one ordinary tensor. A constant collection of named linear and bilinear maps on free modules can be encoded in a three-tensor with a named decomposition on each leg. Regard it as one bilinear map from the first and second legs to the third. Include singleton blocks on all legs and the multiplication tile between them. If the first and second singleton maps are \(\alpha,\beta\), the output singleton map is \(\alpha\beta\). For each sort \(V\), put copies of \(V\) on all three legs. Include the two identity tiles that multiply a copy of \(V\) by the singleton block on the other input side. The three maps on the copies of \(V\) must be \(\alpha g_V,\beta g_V,\alpha\beta g_V\). Put each named map in its respective tile, using a singleton argument for a linear map. Use distinct private copies tied by identity tiles if several arrows would occupy the same tile. A marked vector is a map from one extra rank-one sort whose own multiplication forces \(g=1\). All scalar factors cancel from the arrow equations. The free ring tensor partition gadget applies over domains. Apply it to each of the three legs in succession, carrying each unprocessed partition forward with a single new block for that leg's padding. In the gadget proof the reverse map takes the invertible principal blocks on the original spaces. The forward map extends by keeping the original spaces separate from the padding. Thus each application preserves the partitions still being carried. The number of named blocks is constant, and all sizes are polynomial. [Grochow, Qiao, Stange and Sun, Part V, §3.3 and Theorem 3.12](https://arxiv.org/html/2611.00735v1#S3.SS3)

More generally for two comaximal residue ideals with field quotients, a pair of invertible residue matrices lifts exactly when its pair of determinants is the image of a common global unit. Necessity is the determinant map. For sufficiency divide out a diagonal matrix formed from that unit and lift the two special-linear matrices by transvections. This gives an exact criterion for what information the construction retains. In the corresponding \(F[t]\) construction the two evaluations of a unit agree and forcing one of them suffices. Over \(\mathbb Z[t]\) the finite anchor eliminates the unit \(-1\), even as the payload ranges over arbitrary explicitly presented finite fields.

## Why these two simulations fail over finite fields

In a finite quotient retaining both residue ideals, the two components split by CRT. A finite commutative ring is a product of local rings, so invertible matrices can be lifted with arbitrary specified residues independently over those components. The identity anchor then puts no determinant constraint on the payload. Passing to the fraction field erases the two congruences by making their generators invertible. Both failures concern the two-congruence diagram.

A second attempted simulation would use a bounded-degree group of polynomial lifts over \(\mathbb F_q\) with identity residue at the anchor. Such a group is finite. In characteristic \(p\), write a nonidentity anchored lift in the form \(I+(t-1)^a A\) modulo \((t-1)^{a+1}\) with \(a>0\), \(A\ne0\). Its \(r\)-th power for \(p\nmid r\) has leading term \(r(t-1)^a A\), so it cannot have order \(r\). Every finite subgroup of the anchored group is therefore a \(p\)-group. It cannot project onto \(\mathrm{SL}_n(\mathbb F_q)\) when that group has a nontrivial element of order prime to \(p\). Individual witnesses can still have uniformly bounded degree, by elementary factorization and lifting each factor along a linear polynomial path. A finite multiplicatively closed group of lifts is a stronger requirement.

## Lean appendix

```lean
import Mathlib.Algebra.Polynomial.Degree.Units
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

namespace PolynomialDeterminantPin
open Polynomial

theorem det_eq_one_of_eval_eq_one {K ι : Type*} [Field K] [Fintype ι] [DecidableEq ι]
    (a : K) (g : Matrix ι ι K[X]) (hg : IsUnit g) (h : g.det.eval a = 1) :
    g.det = 1 := by
  obtain ⟨c, _, hc⟩ := Polynomial.isUnit_iff.mp ((Matrix.isUnit_iff_isUnit_det g).mp hg)
  have hce : c = 1 := by simpa [← hc] using h
  simpa [← hc, hce]

end PolynomialDeterminantPin
```
