# Integral tensor rank with one variable entry

*Research manuscript for independent review*

A tensor can attain the lower bound from its slices over every strictly larger subring of the rationals and still require an extra term over the integers. We construct a pencil for which deciding when this happens is undecidable.

## 1. Statement

Use three-way rank $R_D$ with factors in a commutative ring $D$ with $1\ne0$. In a grouped product combine corresponding modes into three modes. A split flattening has an integral left inverse.

**Theorem 1.** For any computably enumerable relation $P\subseteq\mathbb Z\times\mathbb Z^k$ there is a fixed format, an integer $r>0$ and a pencil

$$
T(e)=T_0+eE,\qquad e\in\mathbb Z,
$$

where $E$ is a single coordinate unit and $T_0$ is binary with zero in that position. The third flattening is split of rank $r$. All but one of the $r$ slices are fixed binary rank-one matrices with at most sixteen ones each. The remaining slice has three fixed ones and the input entry. Write $P_e=\{b:(e,b)\in P\}$.

**Integral rank.** At one copy,

$$
R_{\mathbb Z}(T(e))=
\begin{cases}
r & P_e\ne\varnothing,\\
r+1 & P_e=\varnothing .
\end{cases}
$$

For arbitrary $e_1,\ldots,e_a$ the grouped product of $T(e_j)$ has integral rank $r^a$ exactly when every $P_{e_j}$ is nonempty. The integral asymptotic rank of each $T(e)$ is $r$.

**Other rings.** Every such product has rank $r^a$ over every nonzero commutative local ring, every nontrivial finite congruence ring and every subring $D$ with $\mathbb Z\subsetneq D\subseteq\mathbb Q$. This includes inverting any single prime. Over fields the geometric border rank is also $r^a$.

**All optimal witnesses at the lower bound.** In every integral decomposition of length $r^a$ precisely one first-two-mode outer product has nonzero entry at a distinguished pivot. That entry is $1$ or $-1$. Normalize its sign to $1$. Reading specified positions of its pivot column and dividing by three gives an element of

$$
P_{e_1}\times\cdots\times P_{e_a}.
$$

Every element occurs, possibly with many completions. Over a local ring the positions can take the images of any integer outputs multiplied by three, without a membership test. Uniqueness of the distinguished term is asserted only over the integers at the lower bound.

Choose the projection of $P$ onto its first coordinate to be computably enumerable complete. The ordinary integral rank decision at the bound is then complete for this class, with no term or factor prescribed. The decision remains undecidable at every fixed positive power.

[Shitov](https://arxiv.org/abs/1611.01559) related tensor rank to polynomial solvability over integral domains. Fixed thresholds are discussed in [Several remarks on tensor rank computation](https://msp.org/pjm/2025/334-1/pjm-v334-n1-p06-s.pdf). We study the simultaneous restrictions above. We develop the slice and storage arguments of *Tensor rank above certified border rank over fields and the integers*, *Optimal binary tensor decompositions and Hom incidence on a fixed curve*, and *Simultaneous universality of optimal tensor decompositions*. We include the algebra here. Inverting three will require a basis with two nonunit pivots.

## 2. Equations with controlled rational solutions

By the [Davis–Putnam–Robinson–Matiyasevich theorem](https://math.mit.edu/~poonen/papers/aws2003.pdf#page=5), take a fixed integer polynomial $f(e,b,w)$ whose existential projection in $w$ is $P$. Tuple coding can use sign codes and Cantor pairing with nonnegativity expressed by four squares.

For each unknown $x$ among $b,w$ and an extra variable $t$, use stored coordinates $(X,B,C,D)$ satisfying

$$
B^2+C^2+3D^2=9+6X^2.
$$

They represent three times $(x,b',c',d')$ satisfying

$$
(b')^2+(c')^2+3(d')^2=1+6x^2.
$$

Every integer $x$ lifts. The positive exceptions for the ternary form are $9^j(9l+6)$ with $j,l\ge0$, whereas the target is one modulo three. See [Blackwell, Durham, Thompson and Treece](https://arxiv.org/abs/1508.02694).

Every rational solution of the latter equation is integral at three. For the three-adic valuation $\nu$, the valuation on the left is the minimum of $2\nu(b'),2\nu(c'),1+2\nu(d')$, with infinity allowed, since $-1$ is a nonsquare modulo three. If $\nu(x)<0$, the right side has odd valuation with leading unit two modulo three. An odd minimum on the left has leading unit one. Once $\nu(x)\ge0$ the minimum formula proves the rest. Thus all stored coordinates are in $3\mathbb Z_{(3)}$, where denominators in $\mathbb Z_{(3)}$ are prime to three.

Put

$$
Q(v)=v_1^2+v_2^2+3v_3^2+3v_4^2,\qquad c=(2,2,1,0).
$$

Add a scalar $H$ and a four-vector $Z$ with equations

$$
H^2=3H,\qquad Q(5Z+cH)=3H .
$$

At a rational point $H=0$ or $3$. In the first case $Z=0$ by positivity. In the second, $V=(5Z+3c)/3$ satisfies $Q(V)=1$. The same valuation argument, grouping each pair of squares, shows $V\in\mathbb Z_{(3)}^4$, so $Z\in3\mathbb Z_{(3)}^4$. At an integral point this would make $V$ an integral vector congruent to $c$ modulo five. The only integral norm-one vectors are the signed first two standard basis vectors. Hence every integral point has $H=0$.

Finally impose

$$
(3-H)(2t-1)(5t-1)f(e,b,w)=0
$$

using stored inputs divided by three, clearing fixed powers of three. The parameter $e$ is unscaled. An integral point gives integer inputs and therefore gives $f=0$. Conversely any witness lifts with $H=0,Z=0,t=0$. For fixed $e$ the residues modulo three of all rational stored coordinates, $H,Z$ and all polynomial gate values are determined. Gates are introduced after denominator clearing.

## 3. Solutions after inverting primes

Over $\mathbb Z[1/2]$ take $t=1/2$ with $(b',c',d')=(1/2,3/2,0)$. Over $\mathbb Z[1/5]$ take $t=1/5$ with $(b',c',d')=(2/5,0,3/5)$. Take zero for $w,H,Z$ and lift arbitrary integer outputs as above. These solutions work in every local ring since at least one of two and five is a unit there. Use the Chinese remainder theorem for finite congruence rings.

Let $p$ be any prime other than two, three or five. We claim there exists

$$
V\in\mathbb Z[1/p]^4,\qquad Q(V)=1,\qquad V\equiv c\pmod 5.
$$

Apply [strong approximation, Theorem 2.3 in Rapinchuk's survey](https://library.slmath.org/books/Book61/files/70rapi.pdf#page=13). The quaternion algebra $(-1,-3)$ has reduced norm $Q$. Its norm-one group is simply connected and absolutely almost simple, a form of $\mathrm{SL}_2$. It is split at $p$. Indeed $x^2+y^2=-3$ has a solution modulo $p$ by intersection of two sets of size $(p+1)/2$, and admits a nonsingular lift. This gives a nonzero isotropic norm vector, so the quaternion algebra is a matrix algebra there. Thus the group is noncompact at $p$. At five the residue $c$ has norm eleven, congruent to one, and the first partial derivative is a unit, giving a five-adic lift of norm one. Use strong approximation away from infinity and $p$, prescribing this residue at five and integral coordinates elsewhere. These are nonempty open conditions in the restricted product since the identity works at the other primes and the integral order is maximal at almost all primes. This proves the claim.

Take $H=3$, $Z=3(V-c)/5$, and $t=0$. This supplies a solution over $\mathbb Z[1/p]$. Over $\mathbb Z[1/3]$, every solution of these equations would already be integral by the three-adic constraints. Section 7 constructs a basis directly in that case.

## 4. The only varying entry

Use addition, subtraction, multiplication, copies and zero tests. Build integer constants from one. Introduce a unit wire $v$ by

$$
v-1+zw=0,\qquad w=0,\qquad zv=0
$$

where here and below $z,w$ denote fresh wires, separate from the earlier witness tuple. Thus $v=1$ and $z=w=0$. Use one input wire $\iota$ for the parameter. Its only use in the circuit is a product $\iota v=q$, and use $q$ thereafter. The special equations use the original $v$. All other uses of $v$ can use equal copies, including the product defining $q$.

For Section 7 add powers of the stored coordinate $X_t=3t$ through degree $K$, by successive multiplications, for a fixed $K\ge2$. Choose $K$ at least the maximum total degree of the original cleared circuit's wire polynomials in the stored inputs, $H,Z$ and the parameter. Here degrees refer to calculated values, with the forced constants substituted. Make three extra copies $i,j,j'$ of $X_t^K,X_t^K,X_t^{K-1}$ respectively. They have no uses except linear copy equalities.

Assign fresh copies to occurrences and tie them along chains, so each product has distinct inputs, no ordered product is repeated, and each wire has at most three linear occurrences including copy equations. A wire for a calculation can be followed by a chain of copies with one use each. Keep the special equations as written. The wire $\iota$ needs no copies.

Index rows and columns by the wires, a separate unit index $u$, a pivot index $0$, and two slack indices $h+,h-$ for each form below. On the ordinary block consisting of the wires and $u$, define forms $B_h$ as follows.

- Include $M_{lu}-M_{ul}$ for each wire $l$.
- Translate each circuit equation using $M_{lk}$ for a product, $M_{uu}$ for one and $M_{lu}$ or $M_{ul}$ for a linear term. Distribute linear occurrences at most twice in either orientation. The terms $zw,zv$ use $M_{zw},M_{zv}$.

Each ordinary position occurs in at most three forms with coefficients $\pm1$. Define the matrix module $W(e)$ by

$$
\tau=M_{00},\quad M_{u0}=M_{0u}=\tau,\quad M_{\iota 0}=e\tau,\quad M_{s0}=M_{0s}=0\quad(s\text{ slack}),
$$

$$
M_{h+,h+}-M_{h-,h-}=B_h(M).
$$

A split basis starts with

$$
D_e=E_{00}+E_{u0}+E_{0u}+e E_{\iota 0},
$$

where $E_{lk}$ is a matrix unit. Complete it with the following fixed simple matrices.

- Take all free units in row and column zero, and all units away from row and column zero having a slack index, except the slack diagonal.
- For every slack pair take the outer square of $e_{h+}+e_{h-}$, with $e_l$ a coordinate vector.
- For every ordered ordinary pair $l,k$ take $(e_l+p_{lk})(e_k+p_{lk})^t$, where $p_{lk}$ sums the coordinate vectors for the positive or negative slack indices matching the respective signs of occurrences of $M_{lk}$.

Indeed these matrices satisfy the equations. Eliminate the pivot, then each ordinary entry, then the equal residual diagonals in each slack pair, then the free units. The eliminations are integral linear operations on the original entries, giving a left inverse. The support bound follows from the three occurrences. Use this list as the third slices of $T(e)$, of length $r$. Only the first slice varies. Splitting its first column from its remaining entry gives the upper bound $r+1$.

For an outer product with pivot one, normalize the zeroth entries of its two vectors to one. The $u$ entries are one and slack entries vanish. The ties identify every wire on the two sides. The input entry fixes $\iota=e$ and the remaining forms give precisely the circuit. Conversely each solution gives this matrix, which replaces $D_e$ by a triangular basis change. This calculation works over every commutative ring. In particular the normalized chart is the actual affine scheme of the cleared equations. It can have extra fibres beyond the original equation $f=0$.

## 5. Products and extraction from every minimum basis

The grouped product has slice module $\bigotimes_j W(e_j)$ with a split basis. Splitness gives the rank lower bound by passage to a residue field. At equality, write the flattening as $M=AY$, where $A$ lists the simple matrix factors and $Y$ is square. A left inverse of $M$ gives a left inverse of $Y$, hence an inverse by determinants. Thus the factors form a basis. Conversely expanding in a simple basis gives a decomposition.

In the product, every pivot-one outer product is the grouped product of its slot restrictions at zero in all other indices. To see this write the matrix as $fg^t$ with both all-zero coordinates one. The restrictions are $x_j y_j^t$ in $W(e_j)$, normalized as above. Keep the other column indices zero and fix the other row indices arbitrarily. The result $hy_j^t$ belongs to $W(e_j)$. Thus $h_u=h_0$ and $h_s=0$ for slack indices. The ties give $h_l=h_0(y_j)_l$ for each wire. Consequently $h=h_0 x_j$. Repeating in each slot gives $f=\bigotimes_j x_j$. Transposing the reasoning gives $g=\bigotimes_j y_j$. These are polynomial operations on normalized coordinates, proving the product identity also for scheme-valued tests.

In an integral basis of simple matrices consider those of nonzero pivot. Divide each by its pivot over the rationals. By Section 2 and the product identity, every resulting matrix is integral at three and all have the same reduction modulo three. The unnormalized matrices therefore reduce to multiples of a single vector. They are independent modulo three by splitness, so there is at most one. Since the pivot values of a basis generate the unit ideal there is exactly one and its pivot is a sign. After sign normalization the slot restrictions are integral solutions. The stored output coordinates give three times the requested integers.

Conversely choose any allowed tuple of outputs, lift the solutions and multiply the corresponding triangular bases. The chosen outer products give the required term, and the same construction works over the rings covered in Section 3 with arbitrary prescribed integer outputs. This proves the extraction and integral dichotomy, including at one copy.

## 6. The asymptotic cost

Let $s$ be a formal parameter and set

$$
Y=e_z+s(e_0+e_u+e\,e_{\iota})+s^2e_w,\qquad YY^t=\sum_{j=0}^4 s^j H_j.
$$

Then $H_0,H_1,H_2-D_e$ belong to the pivot-zero part of $W(e)$. Indeed through degree two the term $zw$ cancels the unit constant, the zero test on $w$ begins in degree three, and $zv$ vanishes. The parameter's sole gate multiplies by a wire zero on this path. The ties vanish by symmetry. In particular $M_{\iota0}=e M_{00}$ holds on the path.

Multiply the fixed simple slices by $s^2$ and replace the exceptional slice by

$$
YY^t-H_0-sH_1-s^2(H_2-D_e).
$$

Absorbing the corrections into third factors of the fixed simple matrices gives $r$ simple polynomial terms. The leading tensor coefficient at degree two is $T(e)$. In an $a$-fold product, extracting degree $2a$ distributes that degree among three vector factors in $\binom{2a+2}{2}$ ways. The resulting integral rank upper bound $\binom{2a+2}{2}r^a$ proves the asymptotic assertion. Field rank equality and splitness already imply border equality.

## 7. Inverting three

Write $D=\mathbb Z[1/3]$. Use the two rational solutions of Section 3 with $t=1/p$ for $p=2,5$, zero outputs and zero original auxiliary witnesses. Write their normalized matrices as $x_p x_p^t$. Each $p^K x_p$ is integral since the stored inputs have denominators dividing $p$ and all wire values have degree at most $K$. Put

$$
A_p=(p^K x_p)(p^K x_p)^t .
$$

In the original basis delete $D_e,E_{ij},E_{ij'}$. The last two are ordinary unit matrices because the three extra copies participate in no product with each other. In the three vacated coordinates, read by the pivot and those two ordinary entries, the column of $A_p$ is

$$
(p^{2K},\,3^{2K},\,3^{2K-1}p)^t .
$$

The minors of the two columns on rows one and two, and one and three, are up to signs

$$
3^{2K}(5^{2K}-2^{2K}),\qquad
3^{2K-1}\cdot10(5^{2K-1}-2^{2K-1}).
$$

Their gcd is a power of three. Indeed the first difference is prime to ten, and the gcd of the consecutive differences is three by subtraction and coprimality with two. By Bézout choose integers $a,b$ so that appending $(0,a,b)^t$ makes the determinant a unit of $D$. The corresponding matrix $aE_{ij}+bE_{ij'}$ is simple because the row is shared. Thus the three replacements form a simple basis together with the retained matrices. This explains why inverting three works even when there is no normalized solution over $D$.

Every subring of $\mathbb Q$ strictly containing $\mathbb Z$ contains $1/p$ for some prime $p$, by Bézout applied to a reduced nonintegral fraction. Base change and tensoring the bases finish the proof of Theorem 1.

## 8. Size of the smallest optimal factors

One pencil can force every lower-bound decomposition to be arbitrarily expensive to write. For an integral decomposition take height to be the maximum absolute entry in its three lists of factors. Let $H(N)$ be the maximum, over $0\le e\le N$ with rank $r$, of the smallest such height, with empty maximum zero.

**Corollary.** A single pencil as in Theorem 1 can have $H(N)$ eventually greater than every total computable function of $N$, while its rank decision is computably enumerable complete.

Use the universal partial function on inputs $e=2^i(2j+1)$, with output the nonnegative result of program $i$ on $j$ if it halts. Apply the theorem to its graph. Given a total computable natural-valued function $g$, take a program $i$ returning

$$
1+\max_{0\le n\le (j+1)^2}g(n)^2.
$$

For large $N$ take the largest $j$ with $2^i(2j+1)\le N$. Then $(j+1)^2\ge N$. The forced matrix entry is three times the output and is a product of two factor entries. Thus $H(N)>g(N)$. The quantifier concerns the worst successful input up to $N$. It does not assert a lower bound at every successful input.

[Overview and companion proofs](README.md)
