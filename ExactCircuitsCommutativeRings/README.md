# Exact circuits over all commutative rings and a simultaneous oracle classification

Fix a nonzero commutative ring $R$ with identity. Write $\mathrm{GLP}_R$ for languages decided by polynomial-time uniform polynomial-size circuits of invertible gates over $R$, using a finite constant-arity library per family. Inputs are basis states with zero ancillas. The final vector must be supported on the correct decision bit. In $\mathrm{AffineP}_R$ gates instead have column sums one. Gate labels are fixed symbols, with no algorithm for arbitrary ring arithmetic assumed. These are algebraic tensor-product models. Background includes de Beaudrap on [cyclic rings, especially Section 5.4](https://arxiv.org/abs/1405.7381) and [LPWPP and exact computation](https://arxiv.org/abs/1509.07789).

Let $T$ be the ideal of elements annihilated by some positive integer. For each prime $p$ define

$$
 s_R(p)=\begin{cases}
 2 & pa=1\text{ for some }a\in R,\\
 1 & pa\ne 1\text{ for all }a\in R,\text{ but }pa-1\in T\text{ for some }a,\\
 0 & \text{otherwise}.
 \end{cases}
$$

Write $c_R=1$ in positive characteristic and $c_R=0$ in characteristic zero. In positive characteristic $s_R(p)$ is one at the prime divisors of the characteristic and two elsewhere.

Let $\mathcal D_M$ consist of languages with $M^{t(n)}\chi_L(x)\in\mathrm{GapP}$ for fixed positive integer $M$ and polynomially bounded nonnegative $t(n)$ computable in polynomial time on unary $n=|x|$. Here GapP means signed counts with weights in $\{-1,0,1\}$ on polynomial-length strings. Thus $\mathcal D_1=\mathrm{SPP}$ and the union over $M$ is LPWPP. Use $\mathrm{Mod}_p\mathrm P$ for nonzero accepting count modulo $p$. Equivalently a signed count equals $\chi_L$ modulo $p$, by taking the $(p-1)$st power in one direction and replacing negative weights by $p-1$ copies in the other.

**Theorem 1.** The invertible, affine and invertible affine classes coincide, even if the last model must return the exact basis answer with input preserved and all work clean. Their common class $\mathcal G(R)$ is

$$
 \left(\bigcap_{s_R(p)<2}\mathrm{Mod}_p\mathrm P\right)
 \cap
 \begin{cases}
 \displaystyle\bigcup_{M \mid \forall p\mid M,\ s_R(p)>0}\mathcal D_M & c_R=0,\\
 \text{all languages} & c_R=1.
 \end{cases}
$$

The intersection ranges over primes and requires no uniformity across primes. Only primes dividing the chosen $M$ need explicit modular witnesses in characteristic zero. Elsewhere the scale is invertible modulo the prime.

**Theorem 2.** If $c_R\le c_S$ and $s_R(p)\le s_S(p)$ for every prime, then $\mathcal G(R)\subseteq\mathcal G(S)$. There is a **single recursive oracle** relative to which these inequalities are also necessary, simultaneously for all rings. Necessity without oracles is left open.

For example, using products with coordinatewise operations,

$$
 \mathcal G\left(\prod_p\mathbb F_p\right)
 =\mathrm{LPWPP}\cap\bigcap_p\mathrm{Mod}_p\mathrm P,\qquad
 \mathcal G\left(\prod_{p,\ j\ge1}\mathbb Z/p^j\mathbb Z\right)
 =\mathrm{SPP},
$$

where $p$ runs over primes. Both products have characteristic zero. In the first, $p$ has an inverse off the single coordinate of characteristic $p$, with the defect killed by $p$. In the second the defect of any attempted inverse is a unit on every $p^j$ coordinate, hence has unbounded additive order there. Thus both models impose all fixed prime tests, yet the second forces a unit gap. They separate relative to the oracle in Theorem 2. More generally for positive finite heights $h(p)$, replacing every $\mathbb F_p$ by $\mathbb Z/p^{h(p)}\mathbb Z$ in the first product leaves its class unchanged, even for noncomputable heights.

## Extracting scales and modular tests

Let $C$ denote a circuit, $P$ the projection onto decision one and $z$ the initial basis vector. In the invertible model $z^{\mathsf T}C^{-1}PCz=\chi_L$. In the affine model summing all coordinates of $PCz$ gives the same identity. Expanding in the fixed list of gate entries $\alpha$, including inverse entries when used, gives

$$
 \chi_L(x)1_R=\sum_{|\beta|\le d(n)} g_\beta(x)\alpha^\beta.
$$

The degree bound is a polynomial. Coefficients are uniformly GapP by guessing intermediate configurations, checking local transitions and tallying the exponents. There are polynomially many monomials since the list of generators is fixed.

For any nonunit $p$ pass to the nonzero algebra $R/pR$ over $\mathbb F_p$. Consider the kernel of evaluation of the polynomial ring in the generators over this field. Use a fixed finite monic Gröbner basis of that proper ideal for a graded lexicographic order. Standard monomials include $1$, so taking its coefficient in the normal forms of the monomials yields a signed count equal to $\chi_L$ modulo $p$. Indeed normal forms up to degree $d$ are obtainable in polynomial time by working in order, replacing each nonstandard monomial by a linear combination of earlier ones using a divisible leading term. The existence and independence assertions follow by choosing finitely many generators of the leading monomial ideal with corresponding monic relations. A nonzero combination of standard monomials cannot belong to the kernel by its leading term.

In characteristic zero pass instead to $A=R/T$, which injects into $A\otimes_{\mathbb Z}\mathbb Q$ since it is additively torsion free. Apply the same normal form argument over $\mathbb Q$ to the images of the generators. Zero divisors and nilpotents cause no difficulty. Let $N$ be the number of monomials of degree at most $d$ and $\Delta$ a fixed positive common denominator for the basis relations. All reduction paths have length at most $N$, so multiplying the normal form columns by $\Delta^N$ gives integer columns of polynomial bit length. Indeed each substitution has bounded branching and fixed coefficients, so absolute values after scaling are at most exponential in $N$. Tabulating the forms takes polynomial time. The basis depends only on the library and can be hardwired.

Let $B$ be the additive group spanned over the integers by the images of the monomials in $A$. The scaled columns embed $B$ faithfully as a lattice. Find integer lattice basis coordinates of all columns by [polynomial-time Smith reduction with transformations](https://doi.org/10.1137/0208040), dividing the transformed columns along the nonzero diagonal axes by the corresponding diagonal entries. Let $h>0$ be the gcd of the coordinates of $1$ in this lattice basis. Then $1=hb$ for some $b\in B$, and $h$ divides $\Delta^N$ by the ambient column of $1$. A Bézout linear form attaining $h$ on the basis coordinates of $1$ takes polynomial-bit integer values on every column, computable in polynomial time. Applying this form to the expansion gives $h\chi_L\in\mathrm{GapP}$ by closure under polynomial sums and polynomial-bit signed integer multipliers.

Take $M$ to be the product of primes dividing $\Delta$ that are units in $A$, with empty product one. This fixed subset can be hardwired. Every prime dividing $h$ is such a unit. Thus $h$ divides $M^{t(n)}$ for a polynomial bit-length bound $t$ on $h$. Multiplying by the integer quotient finishes the upper bound.

## Splitting off exactly the required finite characteristics

Suppose $s_R(p)=1$. Choose $a$ with $p^k u(1-pa)=0$ and $p\nmid u$. Taking $v$ with $uv\equiv1\bmod p$ and replacing $a$ by $(1-uv)/p+uv a$ arranges $p^k(1-pa)=0$, with $k\ge1$. Put

$$
 e=1-(pa)^k .
$$

Then $p^ke=0$ by the geometric sum, and $e$ acts as the identity on everything killed by $p^k$. In particular $e^2=e$. On $(1-e)R$, multiplication by $pa$ is the identity since $1-pa$ is killed by $p^k$. Thus $p$ is invertible on this complementary factor. The idempotents from different primes are orthogonal by coprimality.

In characteristic zero perform this splitting for the finitely many state-one primes dividing the selected $M$. On the remaining factor $M$ is a unit. In positive characteristic split at all prime divisors of the characteristic. The remainder is zero since its characteristic annihilator becomes a unit. On each factor killed by $p^k$, a modular witness $f$ with $f\equiv\chi_L\bmod p$ gives a GapP function equal to $\chi_L$ in the factor. Take $f^{\varphi(p^k)}$, using Euler's theorem on units and $\varphi(p^k)\ge k$ on multiples of $p$.

It remains to implement exact counts with unit scales. For any signed count $g$, put

$$
 L=\begin{pmatrix}1&0\\1&1\end{pmatrix},\qquad U=L^{\mathsf T}.
$$

A clean-to-clean matrix entry of an invertible circuit $V$ is $g(x)$. Use $L$ on each initially zero path bit, reversibly compute the weight, negate negative paths and flag zero weights on a fresh bit. Undo the weight computation while retaining the flag. Apply $U$ on the path bits. The all-zero work coordinate sums the signed weights. Reversible classical computations use fresh wires for intermediate Boolean gates followed by copying and reversal.

Apply $V$ in sector zero of a selector, then $L$ on the selector conditioned on zero work, then $V^{-1}$ in sector zero. This gives the clean map $(a,b)\mapsto(a,b+g(x)a)$ since sector zero is restored and the extra sector-one component has zero work. The zero test uses reversible controls and is uncomputed before undoing $V$. Controlled local gates require only a finite enlarged library. If $g=M^{t(n)}\chi_L$ and $M$ is a unit, scale the second coordinate by $M^{t(n)}$ before this shear and by its inverse afterward using repeated fixed gates. This gives the shear of coefficient $\chi_L$. Following it by the opposite upper shear of coefficient $-\chi_L$ sends $(1,0)$ to $(1-\chi_L^2,\chi_L)$.

A gate on a factor with identity $e$ extends to the whole ring by adding $(1-e)I$ to its matrix, and its inverse extends the same way. Concatenate the finitely many factor circuits with common input and answer. In each factor only its own circuit acts. The result is the exact clean basis answer.

Finally append one shared flag and replace each gate $V$ by the block matrix

$$
 \begin{pmatrix}V&0\\I-V&I\end{pmatrix}.
$$

These are invertible affine gates and the replacement respects multiplication, including after extension by idle wires. Writing $e_j,r_j$ for answer $j$ at flag zero and one respectively, the output on these wires is $e_b+r_0-r_b$ for truth bit $b$. The affine gate $I+(r_1-r_0)e_1^{\mathsf T}$ gives $e_b$ and its inverse uses subtraction. This proves Theorem 1.

## One oracle separating every failed comparison

The inclusion direction follows immediately from Theorem 1. The proof relativizes with a common Boolean oracle. Use reversible bit queries, which are permutation gates, and allow them in path checks. The shared-flag simulation of a query $Q$ can be implemented locally around calls to the oracle. Compute its answer into an ancilla, apply the affine replacement of a controlled bit flip on the target with that answer as control, then uncompute the answer. The address is unchanged. Controlled queries in the shear construction likewise use compute, controlled flip and uncompute.

Construct one recursive oracle with the following independent tagged families of blocks on unary inputs $1^n$, $n\ge1$. Each family defines a language by a bit $b$ for each length, rejecting other inputs. Tags include the family type, prime when applicable, and the input verbatim. Blocks have polynomial-length indices for each fixed tag type and prime.

* A family $A_p$ for each prime has one block $X$ of size $pM-1$ where $M=p^n$, of weight $bM$. Thus $A_p\in\mathcal D_p$.
* A family $B_p$ has the same $X$ and a block $Y$ of size $pM$ with weight $pt+b$ for any $0\le t<M$. Thus $B_p\in\mathcal D_p\cap\mathrm{Mod}_p\mathrm P$.
* A single family $C$ has a block of size $K2^n$, $K=(n+1)!$, of weight $Kt+b$ for any $0\le t<2^n$. Thus $C$ belongs to every fixed $\mathrm{Mod}_q\mathrm P$ for prime $q$, by hardwiring finitely many short inputs.

All placements of marks at the indicated weights are allowed. Counts use a guessed valid index and one query. All memberships here and below are relative to the common oracle.

For a fixed input a polynomially clocked signed machine yields an integer multilinear polynomial $P$ of degree at most its clock in the unfixed block bits. Expand over transcripts with factors for each answer or its complement, reducing repeated powers on Boolean inputs. Two facts will be useful.

1. A polynomial constant on each of more than its degree many weight slices, with the same value throughout, takes that value at the all-zero block. Indeed averaging over weight $z$ in a block of size $N$ replaces a squarefree monomial of degree $j$ there by $\binom zj/\binom Nj$. Interpolate over the rationals.
2. If $P$ has degree less than $M$ in $X$ and is constant modulo $p$ throughout the weight-$M$ slice, its value at zero agrees modulo $p$. The number of subsets $\binom{pM-1}M$ is a unit modulo $p$ and the sum of every nonconstant monomial on the slice vanishes modulo $p$. For $0<j<M$ this follows from
$$
 \binom{pM-1-j}{M-j}\binom{pM-1}j
 =\binom{pM-1}M\binom Mj .
$$
Indeed $(1+z)^M=1+z^M$ modulo $p$, and $(1+z)^{pM-1}$ has alternating unit coefficients by division of $1+z^{pM}$ by $1+z$.

Diagonalize at fresh lengths where the relevant exponential bounds exceed the clock degrees.

* Defeat each candidate modular indicator for $A_p$. Correctness at $X=0$ and all weight-$M$ placements contradicts fact 2. Hence $A_p\notin\mathrm{Mod}_p\mathrm P$.
* Defeat every signed count with prescribed length scale $a(n)$ coprime to $p$ for $B_p$. If correct for all realizations, fix $X$ and apply fact 1 to $Y$ to infer $P(X,0)=a(n)b$. Fact 2 now contradicts the two choices of $b$. It suffices to enumerate scales $m^{t(n)}$ with $p\nmid m$ and polynomially clocked unary exponent generators with polynomial output bounds, using valid defaults on timeout. Thus $B_p$ belongs to no such $\mathcal D_m$.
* Defeat every LPWPP witness for $C$. At the weights for $b=0$, fact 1's polynomial average must be identically zero by interpolation, contradicting the prescribed nonzero scale at the weights for $b=1$.

Enumerate all these requirements together. At each stage choose the length beyond the prior frozen address cutoff. Give all other accessible blocks their default empty realization. A violating realization exists by the arguments above and can be selected by finite exhaustive choice. Freeze all addresses through a strictly increasing cutoff covering the machine's queries and the selected block addresses. Future selected blocks are fresh since their addresses contain the input. All untouched blocks are empty, consistent with truth zero. This yields a recursive oracle. Length scales in the characterization are oracle independent by definition.

If $c_R>c_S$, use $C$. If $s_R(p)=2>s_S(p)$, use $A_p$, whose scale gives every prime test except possibly $p$. If $s_R(p)=1>s_S(p)=0$, use $B_p$, which gives every prime test and has an allowed base in $R$. State zero forces characteristic zero in $S$ and forbids that prime in every admissible base. These cases prove Theorem 2 without any enumeration of rings.

The class formulas and inclusion implications are unconditional. The strict comparisons proved here are relative to an oracle. These are informal proofs, with no claim of priority.
