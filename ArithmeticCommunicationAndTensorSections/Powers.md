# One additional separated matrix at every power

Take $k$ copies of the [exchange tensor](Exchange.md) with independent private inputs $x_\nu,y_\nu$ and fixed public indices. Put $N=r^k$. There is a list of $N+1$ simple matrices spanning all grouped slices over $\mathbb Z[\mathbf x,\mathbf y]$ with left factors depending only on $\mathbf x$ and right factors only on $\mathbf y$. Each factor has degree at most one in each of its private variables. Moreover $N$ such matrices suffice over $\mathbb Z[1/p]$ with the same polynomial separation for every prime $p$.

The main issue is separation. A polynomial shear involving both parties' variables might preserve rank but destroy a zero-communication implementation. We first arrange that the **differences** of all alternative simple matrices have constant coordinates in a separated basis. The remaining changes of basis can then use only numerical coefficients.

## Local bases

Use the [construction](Construction.md). In a slot let $\mathcal F$ be the simple slices other than $D$. For odd prime $p$ use the alternative switch solution there and let $A_p$ be its normalized matrix. It is separated. Only the left coordinate $L$ depends on $x$ and only the right coordinate $R$ depends on $y$. The other coordinates are constant in the private inputs. Both factors have denominators dividing $p^K$ coefficientwise. Replacing $D$ by $A_p$ gives the localized basis.

For 2 use $C_p=p^{2K}A_p$ for $p=3,5$, assigning $p^K$ to each factor. On the pivot and the two terminal free cells their coordinates are $(p^{2K},2^{2K},p\,2^{2K-1})$. Replace the corresponding three basis elements by $C_3,C_5$ and an integer combination of the two terminal units. That combination is simple since they share a row. The determinant can be any combination of
$$
 2^{2K}(5^{2K}-3^{2K}),\qquad
 15\cdot 2^{2K-1}(5^{2K-1}-3^{2K-1}).
$$
Their gcd is a power of two. The first difference is coprime to 15, and subtracting five times the second difference leaves twice a power of three. Bézout therefore gives a localized basis. Tensor the slot bases to obtain the local assertion for all powers.

## Constant coordinates for differences

Write $f_i$ for coordinate vectors. Make the following integral polynomial basis changes in $\mathcal F$, always keeping the companion unit unchanged.

* For $j\notin\{0,b,R,H\}$ with $(L,j)$ free, replace $E_{Zj}$ by $(f_Z+x f_L)f_j^t$.
* For $i\notin\{0,L,Z\}$ with $(i,R)$ free, replace $E_{iH}$ by $f_i(f_H+y f_R)^t$.

The cells being replaced are free because row $Z$ and column $H$ are outside the paths. The exclusions prevent interference. All shears are unimodular and preserve separation.

For primes $p,q$ the coordinates of $A_p-A_q$ now depend on neither private input. For each changed vertical pair, the difference at $(L,j)$ is $x$ times the difference at $(Z,j)$, so the residual coefficient at the companion is zero. The horizontal argument is identical. The omitted intersections carry fixed values independent of the switch, including $xy$ at $(L,R)$. Along paths the only private products are zero since $s=1$, and slack entries vanish. Thus path coordinates are constant as well. The same argument in the original basis would leave some free coordinates variable.

## Making all residues nonzero

Restrict to infinitely many primes $p\ge7$ congruent to 1 modulo 3. Pass to an infinite subset on which the finitely many switch coordinates have common residues modulo 3, using denominators prime to 3. The differences $A_5-A_p$ in the changed basis have a common constant residue vector. Its coordinate at the terminal root $o=E_{ij'}$ is nonzero since the terminal value is $Y^{2K-1}$ with $Y_5=2/5$ and $Y_p=(p-1)/p$. For several slots take a common infinite subset by finite refinement.

We give a rooted tree of the changed basis in which every parent shares either a common left factor or a common right factor with all its children. This checks that the usual residue adjustment can still be performed with **separated** factors. Denote the reserved slack row and column by $s_*,t_*$. Refer to basis elements by their original cells.

1. From $o$ attach the other free cells and horizontal edges in row $i$ of the terminal root. From $(i,t_*)$ attach all other free cells in column $t_*$. A changed vector in row $Z$ there still shares the right factor.
2. From each newly reached $(u,t_*)$ with $u\ne Z$ attach the still unassigned free cells and horizontal edges in row $u$. Each has left factor $f_u$, even if the right factor at $H$ has changed.
3. For each nonzero column $j$ other than $H,t_*$ attach its vertical edges and remaining free cells to $(s_*,j)$. The parent has right factor $f_j$. This includes any changed row-$Z$ vector there. There are no vertical edges at $H,t_*$.
4. The remaining unit $(Z,H)$ attaches to $(L,H)$, which was unchanged. Attach $(Z,0)$ to $(Z,H)$. Row $Z$ has no horizontal edges and $(0,H)$ is exceptional. No other cells remain.

Process parents before their children. If a parent coefficient of the residue vector is nonzero, add to that parent basis vector each child whose coefficient vanishes. Those child coefficients become nonzero by subtraction. The parent and children still have their original factors when processed. This gives an integral unimodular shear, with numerical coefficients and separated factors. Denote the resulting list by $\mathcal F'$. Every coefficient of $A_5-A_p$ in this list is now constant in the private variables and nonzero modulo 3.

## Assigning denominator primes

In each slot take the reference basis $(A_5,\mathcal F')$ over the rationals. Use its product basis, indexed by words $\alpha$ whose level counts $A_5$ positions. For each positive-level word we will assign a distinct prime $p_\alpha$ from the infinite subset. Replace all its $A_5$ letters by $A_{p_\alpha}$ and retain its other letters, obtaining $V_\alpha$. Level zero words are kept unchanged. The transition matrix in decreasing level order is unit lower triangular, with numerical rational entries by the difference calculation. Put $B_*=\bigotimes_\nu A_{\nu,5}$.

In $B_*=\sum b_\alpha V_\alpha$ each coefficient depends only on primes assigned at strictly higher levels. All coefficients are nonzero modulo 3. Indeed after reduction all choices of the alternative $A_p$ in each slot coincide, so the change of basis is the tensor product of the single-slot changes. The coordinates of $A_5$ there are one and the adjusted nonzero residues. Their products are nonzero.

Proceed down the levels. Choose each prime fresh and avoiding the numerator and denominator of its own already determined nonzero rational coefficient. This is possible because the subset is infinite. This step relies on numerical coefficients. Avoiding the zero polynomial alone would not prove that the determinant below is a unit modulo the prime.

## One extra column suffices

Clear the two factors of each $V_\alpha$ separately by powers of its assigned prime, writing the total multiplier as $d_\alpha$. Take $d_\alpha=1$ at level zero. Likewise clear $B_*$ by a power $d_*$ of 5. These are still separated simple matrices of the asserted degrees. In the original product slice basis the first $N$ determinant is $\prod d_\alpha$, since all the intermediate basis changes have determinant one up to sign. Replacing column $\alpha$ by the extra column gives, up to sign,
$$
 d_* b_\alpha \prod_{\beta\ne\alpha}d_\beta.
$$
This is an integer constant nonzero modulo $p_\alpha$. Hence the displayed determinants together have gcd one. The adjugate identity gives a polynomial right inverse for the enlarged column list in slice coordinates. This proves spanning integrally over the entire polynomial base.

The denominator assignment builds on [Section 8 of the one-entry preprint](https://hexagonmath.org/pdf/2612.02756v1). The essential additional requirement here is that every resulting left and right factor be computable without seeing the other side's input.