# One or two marked degrees in sphere retraction

A **3-full** integer is a nonzero integer in which each prime divisor has exponent at least three. Both signs are allowed, including $1$ and $-1$. A map between oriented spheres will be called admissible when its degree is 3-full.

Fix an even $d\ge 2$. Start with $W=A\vee S_1^d\vee\cdots\vee S_n^d$, where $A=S^d$, and denote the inclusions by $\iota_0,\ldots,\iota_n$. Attach $r$ cells of dimension $2d$ to obtain $X$. Put $L=|\pi_{2d}(S^d)|$, finite by Serre's theorem. The attaching maps are specified by
$$
 L\sum_{0\le i\le k\le n} c_{jik}[\iota_i,\iota_k]\qquad (1\le j\le r).
$$
Use explicit lists of spheres and cells and binary signed coefficients. The input size throughout refers to this presentation.

We seek retractions $F:X\to A$. In the **one-mark** problem require $F\iota_i$ admissible for every $i\ge1$. In the **two-mark** problem also require $F$ composed with a representative of $\iota_i-h_i\iota_0$ admissible for each $i$, where the nonzero signed shifts $h_i$ are given in binary. These conditions depend only on homotopy classes.

## Result

* With one mark per sphere the decision problem is computably enumerable complete, unconditionally.
* With two marks per sphere it is NP-complete. Counting degree vectors is #P-complete under parsimonious reductions. Counting retractions up to homotopy fixing $A$ is in #P and is #P-hard under polynomial-time metric reductions.
* The two-mark hardness results hold even with just **one top cell**, all shifts equal to $7$, and only terms $[\iota_0,\iota_i]$ including the square at $i=0$. In particular the equations on degrees in this subclass are linear.

**Status.** Informal proof. The general two-mark upper bounds and the one-cell sharpening assume OpenAI's [*The abc conjecture*, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/paper.pdf) from the December 12 release. Hardness with a variable number of cells holds independently of that input. No practical running time is inferred from the numerical threshold.

## How degrees count retractions

Put $x_0=1$. For $i\ge1$ let $x_i$ be the degree on the corresponding sphere. On the wedge these integers classify the maps fixing $A$ up to homotopy relative to $A$. Naturality and bilinearity of Whitehead products send the attaching maps to
$$
 L Q_j(x)[\iota,\iota],
 \qquad Q_j(x)=\sum_{i\le k} c_{jik}x_i x_k
$$
where $\iota$ denotes the identity of $S^d$. Its Whitehead square has infinite order. Indeed, folding the attaching wedge of $S^d\times S^d$ to $S^d$ identifies the Hopf invariant of the square with the evaluation of the square of the sum of the two degree generators, equal to $2$ up to sign. Consequently extension is equivalent to the simultaneous equations $Q_j(x)=0$. Conversely any system of degree at most two is obtained this way by homogenizing with $x_0$. This is the sphere-extension construction of [Čadek, Krčál, Matoušek, Vokřínek and Wagner](https://arxiv.org/abs/1302.2370) with the common multiplier $L$.

Each solution contributes exactly $L^r$ relative homotopy classes. For completeness, in the path connected space of wedge maps of the prescribed degrees fixing $A$, take the map to the $r$ based mapping spaces from $S^{2d-1}$ to $S^d$ given by the composites with the attaching maps. Extensions give its homotopy fibre at the constant maps, since filling a cell chooses a nullhomotopy. Using reduced cones amounts to collapsing a contractible tree of radial segments at the basepoint and preserves the pair up to homotopy relative to the wedge. The components of that fibre are the cosets of the image on fundamental groups in $\pi_{2d}(S^d)^r$. The unscaled attaching sums already have null composites. Precomposing each with degree $L$ acts by multiplication by $L$ on this fundamental group at the constant maps, by suspension. Transporting basepoints along paths gives zero image for the scaled map, proving the factor. The marks filter only degree vectors.

## One mark still permits arbitrary integers

Every integer $u$ is the sum of exactly $81$ nonzero signed cubes. Write $u=6q+s$ with $0\le s<6$. Use
$$
 6q=(q+1)^3+(q-1)^3+(-q)^3+(-q)^3
$$
and append $s$ ones and $5-s$ zeros. Replace each nonzero cube by itself and four cancelling pairs of unit cubes. Replace each zero by eight ones and $(-2)^3$.

The Davis–Putnam–Robinson–Matiyasevich theorem gives halting-hard integer polynomial solvability, using sums of four squares to represent natural variables. Naming intermediate products reduces to simultaneous quadratics over the integers. Replace **every** unknown, including intermediate ones, by a sum of $81$ fresh variables. The equations remain quadratic. Every integer solution lifts because nonzero cubes are 3-full. Conversely any admissible solution yields an integer solution by summing each block. The sphere realization proves hardness. Enumeration of the signed degrees and trial division give semidecision.

## Two marks give a uniform bit bound

Use Theorem A with $\epsilon=1/11$ and denote its explicit tower threshold for $N=12$ by $T$. The statement needed is that for a primitive positive triple $a+b=c$,
$$
 c\le \max\{T,\operatorname{rad}(abc)^{12/11}\}.
$$
Suppose $x$ and $x-h$ are 3-full with $h\ne0$. Put $g=\gcd(|x|,|h|)$ and $H=\max(|x|,|x-h|,|h|)$. The three absolute values divided by $g$ reorder into a primitive positive triple, since $x=(x-h)+h$ and none of the terms is zero. The radical of its product is at most
$$
 \operatorname{rad}(x)\operatorname{rad}(x-h)\, |h|/g
 \le H^{2/3}|h|/g .
$$
Importantly, the fullness estimate applies before division by $g$. If $H/g>T$, then
$$
 H\le H^{8/11}|h|^{12/11}g^{-1/11},
 \qquad H^3\le |h|^{12}/g .
$$
In all cases
$$
 H\le \max\{T|h|,\ |h|^4\}.
$$
Every admissible degree now has bit length linear in the bit length of its shift plus an absolute constant. This is independent of the number and coefficients of the attaching maps.

To obtain exactly one certificate per degree vector, use fixed-width binary fields with unique sign conventions and supply the ordered prime factorizations of both absolute values for each mark pair. Require strictly increasing primes, exponents at least three, exact products and canonical padding. The empty list represents $1$. Factor counts and exponent sizes are polynomially bounded by bit length. Check primality deterministically by [Agrawal, Kayal and Saxena](https://annals.math.princeton.edu/wp-content/uploads/annals-v160-n2-p12.pdf), rejecting excessive exponents before powering. The equations can be checked by binary arithmetic. This gives the NP and #P upper bounds without a factoring algorithm. For relative homotopy counts, independently choose one of $L$ labels for each cell, giving precisely the required multiplier.

## Hardness and compression to one cell

Use positive-weight subset sum, counting subsets of labelled positions. Recall its parsimonious reduction from counting satisfying assignments of a 3-CNF. Give each variable two items, one per truth value, with a $1$ in its variable digit. In each clause digit put the number of occurrences made true by that item. Give each clause two extra items contributing $1$ and $2$ in its own digit alone. In base ten set variable targets to $1$ and clause targets to $4$. There are no carries since each clause contains at most three occurrences. A clause with one, two or three true occurrences has a unique completion, and a false clause has none. The usual circuit encoding with one forced auxiliary truth value per gate gives parsimonious #P-hardness for 3-CNF.

For weights $p_i$ and target $U$, take shifts $7$ and impose
$$
 (x_i+1)(x_i-8)=0,\qquad \sum_i p_i(x_i+1)=9U .
$$
Both choices pass the marks since the degree pairs are $(-1,-8)$ and $(8,1)$. This proves unrestricted hardness without abc.

For the sharper subclass let $D$ be the set of integers $v$ for which $v,v-7$ are 3-full. The bound above makes $D$ a computable finite set, containing at least $-1,8$. Let $a<b$ be its two smallest members. These are fixed constants, obtainable once by exhaustive search. Introduce two spheres per position with degrees $x_i,y_i\in D$. Use the linear equations
$$
 x_i+y_i=a+b,\qquad \sum_i p_i(x_i-a)=(b-a)U .
$$
The first equations force $(a,b)$ or $(b,a)$ because any entry larger than $b$ would require its partner below $a$. Thus subsets correspond bijectively to solutions.

Write all residuals as $E_j=c_j+\sum_\ell d_{j\ell}v_\ell$ for $j=0,\ldots,m-1$ and all degree variables $v_\ell$. With $R=\max_{v\in D}|v|$ choose
$$
 B=2+\max_j\Big(|c_j|+R\sum_\ell |d_{j\ell}|\Big).
$$
The single equation $\sum_j B^j E_j=0$ is equivalent on $D$ to all the equations. Reduce modulo $B$, use $|E_0|<B$, divide out $B$ and repeat. The binary coefficients have polynomial length. Homogenization uses only the specified Whitehead products with $\iota_0$. The degree count is exactly the subset count, and division of the relative count by the fixed $L$ recovers it in this one-cell family. This proves the stated reductions.
