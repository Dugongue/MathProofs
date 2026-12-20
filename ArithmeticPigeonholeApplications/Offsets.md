# Nonconstant offsets on disjoint rectangles

[Section 12.3 of the one-entry paper](https://hexagonmath.org/pdf/2612.02756v1#page=30) asks about allowing a nonconstant exceptional slice on the disjoint supports of the other slices. There is an unconditional effective reduction from Hilbert's tenth problem over $\mathbb Q$ to equality at the split integral flattening bound in this model. All slices are binary. The ordinary slices are disjoint indicators of single cells and two-cell strips. The exceptional slice may meet many of them. We do not require that exceptional slice itself to have rank two here.

Consequently, using the integer-definability assertion for $\mathbb Q$ of [Burungale and Bhargava](https://arxiv.org/abs/2612.08971), this problem is computably enumerable complete. The field assertion is an external preprint input. The reduction below uses no such assumption.

## The interface

Take a matrix $B$ with pivot $B_{00}=1$ and disjoint rectangle indicators avoiding the pivot. A rational simple matrix with pivot one belongs to their joint span with $B$ precisely when its entries agree with $B$ outside the rectangles and differ from $B$ by a constant on each rectangle. Normalize it to $a b^t$ with $a_0=b_0=1$. A singleton is a free cell. A vertical domino can impose
$$
 (a_i-a_j)b_l=1\quad\text{or}\quad (a_i-a_j)b_l=0
$$
using exceptional values $(1,0)$ or $(0,0)$. Horizontal dominoes work dually. An uncovered cell specifies product zero or one. The flattening splits by reading the pivot and one coordinate per rectangle after subtracting the pivot multiple of $B$. At equality a minimum integral spanning list is an integral basis by applying this left inverse to its coefficient matrix. Some simple member has nonzero pivot and normalizes over $\mathbb Q$.

All arithmetic below uses row and column registers. Duplicate each occurrence using fresh positions. For each row equality between a master and a copy, use a fresh auxiliary column fixed to one in row zero and a zero-difference domino across the two rows. Use the transpose for column copies. Fix row or column constants zero and one at the corresponding pivot-line cells. For a repeated multiplier in one group of differences use a common fresh copy, with disjoint pairs of opposite positions. A prescribed product uses a fresh pair. These instructions use no cell twice: copy tests use dedicated auxiliary lines, whereas arithmetic uses only the ordinary copies. Fill unused cells with singleton indicators and zero exceptional values.

## Addition with locally integral witnesses

For any finite prime set $P$ let $A_P$ consist of rationals with denominators prime to $P$. Each register produced in the forward construction below has a known residue modulo two in $A_{\{2\}}$. This residue is used only to design the gadgets. Soundness works over all of $\mathbb Q$.

To impose $a-b=c-d$ on rows, let $w$ denote their intended common difference. Use $l=2$ if its intended parity is even and $l=3$ if odd. Join $a$ to $b$ and $c$ to $d$ by two chains of $l$ differences. At each step multiply both differences by the same new column and require both products to be one. This forces equality step by step. Conversely if $2\in P$, $w\in A_P$ and its parity is as specified, one can express $w$ as a sum of $l$ units of $A_P$. Modulo two use all ones. Modulo an odd prime any residue is a sum of two nonzero residues by avoiding at most two forbidden values for the first summand. For three summands first use one. Choose the first $l-1$ summands by Chinese remaindering and take the remainder as the last. The chain lifts using their inverses. Transpose for column registers.

This implements addition by $z-a=b-0$, subtraction and comparison with zero. In particular the parity of the difference used in each ordinary addition is known from the summands. Intermediate chain positions never serve as external registers.

## Squaring and multiplication

For an auxiliary row value $z$ with $1\pm z$ units in $A_P$ and $z$ even at 2, take column reciprocals of $1+z,1-z$ by prescribed unit products. Add them and impose twice a new column $b$ equals their sum. Then
$$
 b=\frac12\left(\frac1{1+z}+\frac1{1-z}\right)=\frac1{1-z^2}.
$$
The new column is odd at 2, so the halving equation has the known parity needed by the addition gadget. Invert it by another unit product to obtain a row and subtract from one. The result is $z^2$. The rational equations themselves force these identities irrespective of parities.

To square a row $a$ divisible by 30, take a fresh row $l$ and compute the three squares at $l,a+l,a-l$. Require twice the answer to equal the sum of the last two squares minus twice the first. For any finite $P$ containing 2, 3 and 5 choose $l$ an integer multiple of 30 avoiding $l,a+l,a-l=\pm1$ modulo each other prime of $P$. At most six residues are forbidden, so this is possible. All these squares have integral-at-$P$ lifts and the intended parities are fixed. The answer is $a^2$ and is even. The divisibility condition is used only for choosing a lift. Products of multiples of 30 follow from $2ab=(a+b)^2-a^2-b^2$, with all doubled unknowns of known parity on the intended integral lifts. Each occurrence of a square has an independent shift.

## Obtaining suitable integral lifts from rational points

Given integer polynomial equations over $\mathbb Q$, homogenize them with one common denominator variable $\lambda$. Require
$$
 \lambda=1+z_1^2+z_2^2+z_3^2+z_4^2.
$$
Every rational solution of the new equations dehomogenizes since $\lambda>0$. Every old rational solution has an **integral** lift by choosing a positive common denominator and applying the four-square theorem to $\lambda-1$.

Represent each circuit value $a$ by $30a$. Addition is unchanged, one is represented by 30 and multiplication is imposed by $AB=30C$ on the scaled registers. Synthesize 30 from one by additions with known parities. At integral lifts all external gate registers are multiples of 30. The preceding gadgets therefore realize a rational simple matrix whenever the input is soluble, with both normalized factors in $A_P$ for **any prescribed finite** $P$ containing 2, 3 and 5. Conversely a normalized rational simple matrix gives a solution of the polynomial system. The size is polynomial in an ordinary list of monomials with binary exponents, using repeated squaring and binary addition chains.

## From two local choices to one integral basis

Include one extra free row $f$ and two extra free columns $g_1,g_2$, with every incident cell a singleton. Ignore these positions initially. Choose a rational solution as above and clear its two factors by positive integers $L_1,M_1$ with pivot product $t_1=L_1 M_1$. Choose the next solution avoiding all primes of $t_1$ as well as 2, 3 and 5. Its cleared pivot $t_2$ is coprime to $t_1$.

After clearing, extend the right factor by $(1,0)$ for the first solution and $(0,1)$ for the second. Give the new left coordinate arbitrary integers $a_1,a_2$ respectively. The resulting integral simple matrices belong to the lattice, since the rectangle offsets after subtracting $t_i B$ are integral. Keep all indicator slices except the two units at $(f,g_1),(f,g_2)$. Replace those two and $B$ by the two constructed matrices and the **difference** of those units, which is simple since the row is shared. In the three vacated coordinates the determinant up to sign is
$$
 t_1 a_2-t_2 a_1.
$$
Choose it to be one by Bézout. This proves existence of an integral simple basis. Conversely equality at the flattening bound gives a rational normalized point by the pivot argument. This completes the reduction.

In particular, for this compiled subclass, rational feasibility and integral attainment coincide. No such equivalence for arbitrary offset data is needed. Assuming the cited definability theorem, DPRM supplies hardness and enumeration supplies membership. The construction needs no nonconstant offset on a rectangle larger than a domino.
