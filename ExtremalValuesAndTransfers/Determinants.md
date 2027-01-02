# Maximal sign determinants from a binary valuation

For each positive integer $n$ let $D(n)$ be the maximum absolute determinant of a sign matrix of order $n$, as in [Browne, Egan, Hegarty and Ó Catháin](https://arxiv.org/abs/2104.06756). We give an arithmetic formula in the order $n$. A stronger version recovers every labelled maximizer in normalized form from the same valuation. The formula uses a determinant of a specified rational matrix with entries in $(0,1)$, finite geometric sums in quotient form, and one binary valuation of a factorial ratio. There is no optimization or recursively unknown determinant maximum on the right.

The size of the **expression** is small. Its integers can be exceptionally large. This gives an exact evaluation formula, with no assertion of an efficient bit algorithm, a simple classification by congruence class or universal attainment at orders divisible by four.

The [earlier enumeration formula](../SignDeterminantFormula/Volume.md) also recovers extremizers. Here a single valuation encodes all thresholds simultaneously. Its expression length and the bit cost of enumeration are different measures.

## 1. Formula in the order alone

Take $D(1)=1$. For $n\ge2$ put
$$
 m=n-1,\quad h=m^2,\quad H=2^h,\quad t=h+2,\quad P=2^t,\quad Q=4P .
$$
Let $B=H+1$. Label the entries of an $m$ by $m$ square by $i=0,\ldots,h-1$ in row order. For the value formula use $b_i=1$ for all $i$. To recover the extremal designs at the same time use instead
$$
 b_i=2^{2^i},\qquad B=2^H .
$$
Either convention gives the same $D(n)$.

Put $L_i=\prod_{a<i}(1+b_a)$ for $0\le i\le h$, using empty product one. Define
$$
 A_i=\frac{Q^{L_{i+1}}-1}{Q^{L_i}-1},\qquad
 U=\frac{Q^{L_h}-1}{Q-1},\qquad
 Z=U\det\left[1-\frac1{A_i}\right]_{m\times m}.
$$
For the second group of quantities use $R=Q^{L_h}$,
$$
 J_j=\prod_{a<j}(1+B^{2^a})\quad(0\le j\le h),\qquad
 C_j=\frac{R^{J_{j+1}}-1}{R^{J_j}-1},\qquad
 V=\frac{R^{J_h}-1}{R-1},\qquad
 T=\sum_{j=0}^{h-1}2^j(V-V/C_j).
$$
Use three integers
$$
 X=(HU+Z)V,\quad
 Y=U\big((P-1-H)V-T\big),\quad
 X'=X+PUV.
$$
For a nonzero rational $w$ denote the exponent of two in it by $\nu_2(w)$. Our value is
$$
 \boxed{\displaystyle
 D(n)=2^m\left(1+\left\lfloor\log_B W\right\rfloor\right),\qquad
 W=\nu_2\left(\frac{(X'+Y)!\, X!}{X'!\,(X+Y)!}\right).}
$$
Here $W$ is a positive integer. All sums and products defining the inputs have only $O(n^2)$ terms apiece. In the second convention write $j_*=\lfloor\log_B W\rfloor$. The most significant base-$B$ digit $\lfloor W/B^{j_*}\rfloor$ specifies the entire family of normalized extremizers from positive binary determinants by its binary expansion, as described below.

## 2. Two projections in disjoint digit positions

For each binary matrix $M$ in the $m$ by $m$ square put
$$
 \operatorname{code}(M)=\sum_i 2^i M_i,\qquad w(M)=\prod_{i:M_i=1} b_i .
$$
The identity underlying the formula is
$$
 W=\sum_{j=0}^{H-1}B^j
 \sum_{\det M>j} w(M). \tag{1}
$$
The inner sum is over binary matrices. It appears in the proof only. In particular (1) retains the whole upper tail of the determinant distribution.

To prove it, first regard $Q$ as an indeterminate. In the expansion
$$
 U=\prod_{i=0}^{h-1} A_i,\qquad
 A_i=\sum_{\ell=0}^{b_i}Q^{\ell L_i},
$$
each power $Q^a$ for $0\le a<L_h$ occurs once, by the mixed radix expansion of $a$. Mark $M_i(a)=1$ when the $i$th digit $\ell$ is nonzero, and zero otherwise. A fixed matrix has $w(M)$ preimages. The coefficient of $Q^a$ in $Z$ is exactly $\det M(a)$. Indeed, each permutation term replaces $A_i$ at its chosen positions by $A_i-1$, thereby requiring those digits to be nonzero. Summing with permutation signs gives the determinant. This is also the general multilinear interpolation identity for a polynomial evaluated at entries $1-1/A_i$.

In the expansion of $V$ in powers of $R$, each exponent $0\le c<J_h$ again occurs once. Let $j(c)$ be the integer whose $a$th binary digit indicates that the $a$th mixed digit of $c$ is nonzero. Then $V-V/C_a$ selects exactly those exponents for which this binary digit is one. Thus the coefficient of $R^c$ in $T$ is $j(c)$, and each $j$ in $[0,H-1]$ appears $\prod_{a: \,\mathrm{bit}_a(j)=1} B^{2^a}=B^j$ times.

Combining the two expansions, the coefficient of $Q^{a+L_h c}$ in $X$ is $H+\det M(a)$ and that in $Y$ is $P-1-H-j(c)$. For $X'$ the first number increases by $P$. These coefficients are nonnegative integers. Indeed $|\det M|\le m!\le H$ by the determinant expansion and $m\le 2^m$. Both coefficients for $X,Y$ are less than $P$.

## 3. A carry counts a strict inequality

Specialize $Q$ to the indicated integer. Each coefficient above fits in its own block of $t+2$ bits. In adding $X$ to $Y$, a carry from the first $t$ bits of that block occurs exactly if
$$
 (H+\det M(a))+(P-1-H-j(c))\ge P,
$$
which is the strict inequality $\det M(a)>j(c)$. When adding $X'$ to $Y$, all carries within the first $t$ bits are unchanged. The next bit of $X'$ is one instead of zero. The new sum therefore has exactly **one extra carry** in this block if the inequality holds, and none extra otherwise. The last bit absorbs any such carry and there is no passage between blocks.

By [Kummer's carry theorem](https://math.colgate.edu/~integers/y46/y46.pdf), the number of binary carries in adding $x$ and $y$ is $\nu_2\binom{x+y}{x}$. Directly, $\nu_2(s!)=\sum_{k\ge1}\lfloor s/2^k\rfloor=s-\operatorname{popcount}(s)$ by binary expansion, and each carry decreases the total number of ones by one. The difference of carry counts is therefore the valuation in §1. The repetition counts in §2 give (1).

## 4. Extraction of the sharp value and the designs

In the first convention each inner sum of (1) is at most $2^h=H<B$. In the second, $w(M)=2^{\operatorname{code}(M)}$ and the sum over all matrices is $2^H-1=B-1$. Thus these are literally the digits of $W$ in both cases.

The identity matrix ensures $W>0$. The largest determinant of a binary matrix equals the largest absolute determinant, by a row interchange when $m\ge2$ and directly for $m=1$. It is at most $H$. Hence exactly one plus the index of the leading digit of $W$ gives this largest absolute determinant.

Each sign matrix of order $n$ can be normalized by row and column sign changes to first row and first column all positive. In that form it is uniquely
$$
 \begin{pmatrix}
 1&\mathbf 1^{\mathsf T}\\
 \mathbf 1&\mathbf 1\mathbf 1^{\mathsf T}-2M
 \end{pmatrix}.
$$
Subtracting the first row from each other row gives determinant $(-2)^m\det M$. This proves the boxed formula.

In the second convention, each set bit in the leading digit at position $a$, starting at zero, gives the positive binary maximizer with entry $i$ equal to bit $i$ of $a$. Together with the row interchanges for negative determinants these give all the normalized sign maximizers in absolute value. Undoing the sign changes gives all the original designs. In the first convention the leading digit alone counts the positive binary maximizers. For $n\ge3$ multiplying it by $2^{2n}$ counts all labelled sign maximizers in absolute value, since both determinant signs occur equally often and each normalized sign matrix has $2^{2n-1}$ sign lifts.

## 5. Shorter threshold tests and a transfer

For the first convention one can remove the entire second group of quantities for a single threshold $s\in[0,H-1]$. Take
$$
 X=HU+Z,\qquad X'=X+PU,\qquad Y=(P-1-H-s)U.
$$
Then the same factorial valuation is exactly the number of binary matrices with determinant greater than $s$. Equivalently, if $s_2$ counts binary ones, it is
$$
 s_2(X')-s_2(X)+s_2(X+Y)-s_2(X'+Y).
$$
In particular the valuation need never be expanded as a factorial. In this single-threshold version all four integers have at most $(h+4)2^h$ bits. The large size still precludes interpreting expression length as running time.

The same projection works for any integer multiaffine polynomial on a finite product of two-point sets, after identifying the sets with $\{0,1\}$. Replace the determinant in $Z$ with the polynomial, retaining the prefactor $U$. Use a power of two $H$ bounding all absolute values and at least two, and use $\log_2 H$ positions for the second group with $P=4H$. Take $B$ strictly larger than the sum of the multiplicities. For arbitrary signed values use an additive shift to make all of them positive and adjust $H$ before applying the formula. In fact the same distribution is recovered even when several formal variables denote one coordinate, provided the polynomial is first reduced by the relations $x_i^2=x_i$ to its multiaffine representative. Without this reduction the evaluation at $1-1/A_i$ need not give the right coefficients.
