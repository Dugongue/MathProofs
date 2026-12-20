# One extra matrix over the integers for all products

For $k$ slots put $N=r^k$. We prove the zero-bit assertions of [the theorem](README.md) directly over the polynomial ring in all private entries, keeping the factors separated. The argument extends the denominator assignment of [Ganz, Section 8](https://hexagonmath.org/pdf/2612.02756v1).

## Local bases

Use the [matrix construction](Construction.md). In one slot write $\mathcal F$ for the simple slices other than $D$. For a prime $p\notin S\cup\{q\}$ use the second arithmetic alternative with $u=1/p$ and $T_1=1/p,T_2=0$. Denote its normalized matrix by $A_p$. Use $A_p^+$ for the variant $T_2=1/p$. All wire values are constant in the private inputs, since both matrices of the selected pair are zero. Each factor has denominators dividing $p^K$ coefficientwise. Replacing $D$ by $A_p$ gives a separated localized basis over $\mathbb Z[1/p]$.

Over $\mathbb Z[1/q]$ choose distinct primes $p,t$ of the preceding type. Use $p^{2K}A_p,t^{2K}A_t^+$, clearing each factor separately. Their entries at the pivot and the two free terminal cells are
$$
 (p^{2K},q^{2K},0),\qquad (t^{2K},q^{2K},q^{2K}).
$$
Replace $D$ and the terminal units by these two matrices and an integer combination of the two units, simple because they share a row. The determinant can be any combination of $q^{2K}(p^{2K}-t^{2K})$ and $q^{2K}p^{2K}$. Their gcd is a unit after inverting $q$. This covers all $U$ containing an outside prime. Tensor the slot bases.

## Making differences constant

Write $L,R$ for the two sets of private labels. Make the following integral polynomial changes to $\mathcal F$, keeping the companion units unchanged.

* For $j\notin\{0,b,H\}\cup R$, replace $E_{Zj}$ by $(f_Z+\sum_{a} x_a f_{L_a})f_j^t$, summing only over free cells $(L_a,j)$.
* For $i\notin\{0,Z\}\cup L$, replace $E_{iH}$ by $f_i(f_H+\sum_a y_a f_{R_a})^t$, summing only over free cells $(i,R_a)$.

The replaced cells are free because row $Z$ and column $H$ are outside the paths. The exclusions prevent interference. All shears are unimodular and preserve separation.

In this basis all differences of the alternative matrices, with either choice of tags, have coordinates independent of the private inputs. At every vertical companion the difference is $x_a$ times the difference at $(Z,j)$ and so the residual coordinate vanishes. The horizontal argument is identical. The excluded intersections have values independent of the choices, including $x_a y_b$ at $(L_a,R_b)$. On paths the only private products vanish because both selected matrices are zero. Slack entries vanish too.

## Making all residues nonzero

Choose an odd reference prime $p_0$ outside the finite exclusions. Write $A_*=A_{p_0}^+$. Restrict to infinitely many other allowed odd primes $p$ for which all constant wires of $A_p$ have common residues modulo 2, by finite pigeonholing simultaneously in the finitely many slots. The differences $A_*-A_p$ in the changed basis have a common numerical residue vector in each slot, nonzero at the terminal root $o=E_{ij'}$. Indeed its value there is $(q/p_0)^{2K}$.

We give a rooted tree of the changed basis in which every parent shares either a common left factor or a common right factor with all its children. This checks that the usual residue adjustment can still be performed with **separated** factors. Denote the reserved slack row and column by $s_*,t_*$. Refer to basis elements by their original cells.

1. From $o$ attach the other free cells and horizontal edges in row $i$ of the terminal root. From $(i,t_*)$ attach all other free cells in column $t_*$. A changed vector in row $Z$ there still shares the right factor.
2. From each newly reached $(u,t_*)$ with $u\ne Z$ attach the still unassigned free cells and horizontal edges in row $u$. Each has left factor $f_u$, even if the right factor at $H$ has changed.
3. For each nonzero column $j$ other than $H,t_*$ attach its vertical edges and remaining free cells to $(s_*,j)$. The parent has right factor $f_j$. This includes any changed row-$Z$ vector there. There are no vertical edges at $H,t_*$.
4. The remaining unit $(Z,H)$ attaches to $(L_1,H)$, which was unchanged. Attach $(Z,0)$ to $(Z,H)$. Row $Z$ has no horizontal edges and $(0,H)$ is exceptional. No other cells remain.

Process parents before their children. If a parent coefficient of the residue vector is nonzero, add to that parent basis vector each child whose coefficient vanishes. Those child coefficients become nonzero by subtraction. The parent and children still have their original factors when processed. This gives an integral unimodular shear, with numerical coefficients and separated factors. Denote the resulting list by $\mathcal F'$. Every coefficient of $A_*-A_p$ in this list is now constant in the private variables and nonzero modulo 2.

## Assigning denominator primes

In each slot take the reference basis $(A_*,\mathcal F')$ over the rationals. Use its product basis, indexed by words $\alpha$ whose level counts $A_*$ positions. For each positive-level word we will assign a distinct prime $p_\alpha$ from the infinite subset. Replace all its $A_*$ letters by $A_{p_\alpha}$ and retain its other letters, obtaining $V_\alpha$. Level zero words are kept unchanged. The transition matrix in decreasing level order is unit lower triangular, with numerical rational entries by the difference calculation. Put $B_*=\bigotimes_\nu A_{\nu,*}$.

In $B_*=\sum b_\alpha V_\alpha$ each coefficient depends only on primes assigned at strictly higher levels. All coefficients are nonzero modulo 2. Indeed after reduction all choices of the alternative $A_p$ in each slot coincide, so the change of basis is the tensor product of the single-slot changes. The coordinates of $A_*$ there are one and the adjusted nonzero residues. Their products are nonzero.

Proceed down the levels. Choose each prime fresh and avoiding the numerator and denominator of its own already determined nonzero rational coefficient. This is possible because the subset is infinite. This step relies on numerical coefficients. Avoiding the zero polynomial alone would not prove that the determinant below is a unit modulo the prime.

## One extra column suffices

Clear the two factors of each $V_\alpha$ separately by powers of its assigned prime, writing the total multiplier as $d_\alpha$. Take $d_\alpha=1$ at level zero. Likewise clear $B_*$ by a power $d_*$ of $p_0$. These are still separated simple matrices of the asserted degrees. In the original product slice basis the first $N$ determinant is $\prod d_\alpha$, since all the intermediate basis changes have determinant one up to sign. Replacing column $\alpha$ by the extra column gives, up to sign,
$$
 d_* b_\alpha \prod_{\beta\ne\alpha}d_\beta.
$$
This is an integer constant nonzero modulo $p_\alpha$. Hence the displayed determinants together have gcd one. The adjugate identity gives a polynomial right inverse for the enlarged column list in slice coordinates. This proves spanning integrally over the entire polynomial base.


