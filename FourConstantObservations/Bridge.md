# An integral for each walk constant directly from coordinate comparisons

Here is a fixed arithmetic prescription for the two bridge inputs of [Positive analytic integrals](Integral.md). The formula uses no simulation of a general machine, no search for roots and no prefix maximum. It is an exact representation even though the integers are too large for practical enumeration.

Fix $d=2$ or $3$. At input $j\ge0$ put $m=2^{2j+4}$. Let $b_m$ count rooted self-avoiding walks with first coordinate strictly above its initial value after time zero, and ending at a maximum in that coordinate. Use
$$
 l_j=\exp((\log b_m)/m).
$$
Concatenation gives $b_{4m}\ge b_m^4$. Hence $l_j$ increases weakly. The unfolding argument in the integral proof gives $0\le\mu_d-l_j=O(2^{-j})$. In particular $1\le l_j\le6$.

## One integer for every proposed table

Put
$$
 h=m+1,\quad Q=2^{m+2},\quad B=8Q,\quad A=B^{h^2},\quad P=A^{2d},\quad C=2P.
$$
Using $G(x,n)=(x^n-1)/(x-1)$, form
$$
 R=G(C,P),\qquad X=((P-1)C^{P+1}-PC^P+C)\div(C-1)^2 .
$$
Its base-$C$ digits are $0,\ldots,P-1$ in order. A digit consists of $2d$ fields in base $A$ and a zero guard bit. For $0\le i<2d$ extract
$$
 D_i=(X\div A^i)\mathbin{\mathrm{AND}}((A-1)R).
$$
Use the first $d$ fields as row tables and the others as column tables. Each table has $h$ rows and columns of base-$B$ cells with place $B^{rh+c}$ at row $r$, column $c$. A row table is to give the corresponding coordinate at time $r$ plus $m$, and a column table the coordinate at time $c$ plus $m$. Require values below $Q$. In particular every actual walk fits because $2m<Q$.

The following masks have a low bit in the indicated cells of every record.
$$
 U=G(B,h^2)R,\quad D=G(B^{h+1},h)R,\quad
 T=G(B,h)R,\quad L=G(B^h,h)R,\quad J=B^m L .
$$
They select all cells, the diagonal, the top row, the left column and the right column respectively. Start a failure word with the bitwise union of $D_i$ AND $(B-Q)U$ over the fields. This records forbidden high bits. In subsequent comparisons retain only the low bits by masking fields with $M=(Q-1)U$. Denote the masked row and column fields by $x_i,y_i$ for $1\le i\le d$.

## Parallel comparisons

Use the masks
$$
 [x\ge y]=((2QU+x-y)\mathbin{\mathrm{AND}}(2QU))\div(2Q),\qquad
 [x=y]=[x\ge y]\mathbin{\mathrm{AND}}[y\ge x].
$$
Here brackets stand for arithmetic expressions. Cells lie between zero and $Q$ inclusive even after adding one, so comparisons have no borrow or carry across cells. Complements of low-bit masks are taken in $U$.

Add each violation below to the failure word by bitwise OR. Requiring a test on a region means intersecting the region with the complement of its success mask.

* Off the left column require $x_i=(Bx_i)\mathbin{\mathrm{AND}} M$. Off the top row require $y_i=(B^h y_i)\mathbin{\mathrm{AND}} M$. The shifts do not reach the next record. On the top row require $x_i=mU$.
* Form $a_i=[x_i=y_i]$ and $b_i'=[x_i+U=y_i]\mathbin{\mathrm{OR}}[y_i+U=x_i]$. Require the intersection of all $a_i$ to be exactly $D$ by recording their intersection XOR $D$. This enforces both consistency and self-avoidance.
* On the superdiagonal $B(D-B^{m(h+1)}R)$ require the union over $i$ of $b_i'$ intersected with all $a_k$ for $k\ne i$. This enforces one nearest-neighbor step.
* Off the top row require $x_1\ge(m+1)U$. On the right column require $y_1\ge x_1$. These are precisely the strict-start and final-maximum conditions.

Writing $E$ for the failure word, the desired count is
$$
 \boxed{b_m=\left(R-\big(((E+(P-1)R)\mathbin{\mathrm{AND}}(PR))\div P\big)\right)\bmod (C-1)} .
$$
Indeed each failure digit is below $P$. Adding $P-1$ sets the guard bit exactly on positive digits. The surviving flags count each walk once since all table entries are forced by the walk. Their sum is at most $P<C-1$, so reduction gives the count. All unions and intersections have fixed size since $d$ is fixed. The arithmetic expansions of bit operations are in the integral proof.

## Final analytic substitution

Use this list in the integral proof, ending with the displayed logarithm, division and exponential for $l_j$ and subtraction of $1/16$. Guard $b_m$ and $m$ by the same positive regularizer used there. These extra operations satisfy the stability induction. For a preceding error bound $E_0$ at least the smoothing parameter and below $1/12$, regularizing a positive integer changes it by at most $3E_0$ including perturbation. The logarithm then has error at most $6E_0$. Division uses the existing bound, and the final exponential on a unit neighborhood of the exact exponent has derivative at most $6e$. Include these gates when setting the tower height. Thus the same positive, integrand with an exponential tail has integral $\mu_d$.

[Finite checks](bridge_formula.py) use four records per test, including invalid mutations, and run through every step word up to length four. They recover bridge counts $1,3,7,17$ in the plane and $1,5,21,89$ in space.
