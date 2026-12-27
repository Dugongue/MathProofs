# Parallel restrictions and sparse reconstruction for the first-order covering radius in eleven variables

Write $X=\mathbb F_2^{11}$, let $f:X\to\{-1,1\}$, and put
$$
 W(a)=\sum_{x\in X} f(x)(-1)^{a\cdot x}.
$$
The distance of the binary word with signs $f$ from the first-order Reed–Muller code is $1024-\max|W|/2$, by allowing both signs of each character. The case of nine variables was resolved in [Wang, Lou and Wang](https://arxiv.org/abs/2610.17871) and [another proof](https://arxiv.org/abs/2611.00890). For eleven variables the candidate distance 1000 requires $|W|\le48$. All coefficients are congruent modulo four, by comparing any two characters on their disagreement set. Since $\mathbb E_a W^2=2048>44^2$, such a bound has maximum exactly 48 if the coefficients are multiples of four, or possibly 46 otherwise.

**Theorem.** If $|W|\le48$ then $16\mid W$ everywhere. In particular this eliminates branch B3 in the [IIS spectral cascade, Theorem 3](https://isitsolved.com/journal/2611.00017/a-2-adic-spectral-cascade-for-odd-variable-covering-radii). The argument below is independent of its branch reductions. The key is that a cubic sign bit on one flat extends across the three parallel flats with a shared highest-degree part.

We also give an exact completion test by reduction modulo three. In branch B2 it suffices to supply the signed positions of the coefficients of magnitude 16 outside the exceptional flat, then try at most $2^{16}$ completions. This refers to the cost **after** the signed positions are fixed. We do not settle existence at distance 1000.

## Divisibility and the parallel flats

After invertible affine reindexing of the frequency variables, $W$ is still the transform of a sign function. Its unique multilinear polynomial over the integers has coefficients at degree $j$ divisible by $2^{j+1}$ for $0\le j<11$. Indeed expand each character as a product of $1-2a_i$ over its support. A degree-$j$ coefficient sums $2^{11-j}$ signed terms times $(-2)^j$. At degree eleven divisibility by $2^{11}$ suffices. Also a pointwise integer divisibility holds coefficientwise by finite differences. Thus when dividing out a known power $2^k$, the next bit has Boolean degree at most $k-1$ for $k\le5$. We use this also after subtracting a specified lower-degree integer polynomial, checking only the higher coefficients.

An average of $W$ times an affine sign over a frequency flat of codimension $b$ has absolute value at most $2^b$. This follows by expanding $W$ and orthogonality since only a coset of the annihilator survives.

If $W/2$ is odd, then $(W-2)/4$ modulo two is affine. Choose its affine sign so that the reoriented values are $2$ modulo eight. These range from $-46$ to $42$. For such $v$ the secant inequality $v^2\le1932-4v$ implies mean square at most $1936$, impossible. Hence $4\mid W$.

The bit $W/4\bmod 2$ is affine. It cannot be constantly one since then $|W|\le44$. If nonconstant choose it as a coordinate $a_1$. On its zero half the bit $W/8\bmod 2$ is quadratic or lower. Here and below the bit is taken on the indicated flat. A nonzero Boolean polynomial of degree at most $j$ has relative weight at least $2^{-j}$, since over every fixing of the other coordinates a top-degree monomial gives odd weight on its variables. Thus a nonzero bit would bound the overall mean square by
$$
 (44^2+48^2)/2-(48^2-40^2)/8=2032.
$$
Consequently $g=(W-4a_1)/8\bmod2$ vanishes on the zero half. It has degree at most two, so it is affine on the one half. Reorient there by an affine sign so the allowed maximum magnitude 44 has positive sign, using $44\equiv12\bmod16$. The reoriented values lie in $[-36,44]$, hence $v^2\le1584+8v$. Their mean square is at most $1600$ by the flat average bound. Even combining with $48^2$ on the other half gives less than 2048. This proves $8\mid W$.

Put $w=W/8$, so $\mathbb E w^2=32$ and $|w|\le6$. The quadratic bit $q=w\bmod 2$ has relative weight at most $4/11$ since odd values cost at least 11 from the ceiling 36. If nonzero, it is the indicator of a codimension-two flat. Indeed the square of its sign bias is the average over shifts of the mean sign of the derivative. The derivative is affine, with nonzero mean only on the radical of the polar form. There it is constant in the input and linear in the shift. Thus the absolute bias is zero or $2^{-r/2}$ for even polar rank $r$. A positive bias at least $3/11>1/4$ for a nonconstant quadratic forces rank two, and in coordinates for that rank the polynomial is a product of two affine bits after translation.

Assume therefore $q=a_1a_2$ and use this very integer monomial to define
$$
 p=(w-a_1a_2)/2\bmod2,\qquad e=1+p .
$$
The shared polynomial $e$ has degree at most three. On the three flats $00,01,10$, its ones are exactly the positions with $4\mid w$, costing at least 20 each from 36. On $11$ every position already costs at least 11. Hence the total weight of $e$ on the first three flats is at most
$$
 (4\cdot2048-11\cdot512)/20=128.
$$
A cubic monomial in the remaining nine variables would occur on all three, costing at least $3\cdot64$ ones. So the restrictions have degree at most two. At most one of the three is nonzero, and if present its weight is exactly 128. By the same bias calculation it has polar rank two.

The sum modulo two of all four restrictions is affine in the remaining variables, by taking the two derivatives in the first coordinates. Thus $p$ on $11$ is affine or rank two. Its sign expands in characters with coefficient absolute sum at most two, since an affine sign uses one character and the sign of the product of two independent bits uses four coefficients of magnitude $1/2$. Thus
$$
 |\mathbb E_{11} w(-1)^p|\le 2\cdot4/8=1.
$$
But $v=w(-1)^p$ lies in $\{-3,1,5\}$, so $v^2\le15+2v$. This gives $\mathbb E_{11}w^2\le17$. On the other hand the three remaining flats each contribute at most 36 to the sum of the four means, forcing $\mathbb E_{11} w^2\ge 4\cdot32-3\cdot36=20$. This contradiction proves the theorem.

## Ternary reconstruction

Write $u=W/16$ and let $N_j$ count positions with $|u|=j$. Parseval gives
$$
 9N_0+8N_1+5N_2=2048.
$$
For the following application use the remaining branch description in [IIS, Theorems 2–3](https://isitsolved.com/journal/2611.00017/a-2-adic-spectral-cascade-for-odd-variable-covering-radii), including its use of the small-weight classification. Its two cases after the theorem above are B1 with $u$ everywhere odd and B2 with $u$ even precisely on an affine eight-flat. The reconstruction statements below hold directly under their indicated parity hypotheses, independent of that classification.

In B1 we have $N_1=256$. Supply a signed vector $D$ with support of size 256, intended as $u$ on the positions of magnitude one and zero elsewhere. Write $\mathcal H$ for the unnormalized Walsh transform. Then
$$
 \mathcal H D\equiv\mathcal H u=128 f\equiv -f\pmod3.
$$
A zero residue rejects the data. Otherwise the sign at every input is unique. Transform it back and check the prescribed signed entries and complementary magnitudes. These steps are necessary and sufficient.

In B2 translate and change coordinates so that the exceptional flat is $i=0$ in frequency coordinates $(i,a)\in\mathbb F_2^3\times\mathbb F_2^8$. The counts obey $N_0+N_2=256$ and $N_0+2N_1=192$. Supply only the signed data $D$ at magnitude one, zero on all other positions including the entire exceptional flat. For physical coordinates $(y,x)$ put
$$
 R(y,x)=-(\mathcal H D)(y,x)\bmod3.
$$
At each fixed $x$ the eight signs $f(y,x)$ must equal $R(y,x)+c_x$ modulo three for a common unknown $c_x$, since $u-D$ modulo three is supported on $i=0$.

* If the eight values of $R$ use all three residues, reject.
* If they use two, exactly one translate avoids zero and all eight signs are forced.
* If they use one, all eight signs must coincide, leaving just one independent sign choice at this stage.

Write $J$ for the set of $x$ in the last case. Set $b(x)=\sum_y f(y,x)$. Since $\mathcal H_8 b=16u(0,\cdot)$, Parseval in eight variables gives
$$
 \sum_x b(x)^2=4N_2.
$$
The squared sum is known before the free signs are chosen. In particular
$$
 |J|\le N_2/16=4+N_1/8\le16.
$$
All coefficients off the exceptional flat are likewise already fixed, since constant blocks contribute zero there. Check those coefficients first. For the remaining test let $b_*$ equal the known $b$ off $J$ and zero on $J$. Exactly the required completions are given by choices $\sigma_x\in\{-1,1\}$ on $J$ satisfying the simultaneous tests
$$
 (\mathcal H_8 b_*)(a)+8\sum_{x\in J}\sigma_x(-1)^{a\cdot x}
 \ \in\ \{-32,0,32\}\qquad(a\in\mathbb F_2^8).
$$
This is a converse because the off-flat check imposes all prescribed signs and the remaining odd magnitudes, and the displayed tests impose every even magnitude. In particular, under the B2 parity hypothesis the existence question reduces to at most 96 signed positions in the 1792 off-flat locations and at most sixteen free signs, with most inputs decided before the last tests.

The number of candidate signed supports is still large. The argument excludes B3 and does not exclude B1 or B2. The covering radius for eleven variables, and the unrestricted family of odd dimensions, remain unresolved here.
