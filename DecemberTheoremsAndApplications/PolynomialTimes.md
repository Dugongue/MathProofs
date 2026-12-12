# Products of matrix powers at different polynomial times

**Conditional deduction.** Assume the [effective many-term radical inequality](ManyTermABC.md), derived there from the December [Vojta manuscript, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf). We extend the [single recurrence argument](FullSkolem.md). Compare [Bacik, Ouaknine and Worrell](https://arxiv.org/pdf/2507.11234) on the bounded Skolem problem at fixed order. These are informal consequences with no priority claim.

1. **Binary exponents.** In a number field of degree $D$, decide deterministically whether a sum of $s$ products of powers is zero in time $f(s,D)(B+1)^c$, for computable $f$ and an absolute $c$. There is no parameter for the number of factors. Bases are nonzero field elements and exponents are signed binary integers. Present the field by an irreducible rational polynomial and elements in its power basis. Here and below $B$ is total input bit length.
2. **Different polynomial times.** Let $A_1,\ldots,A_m$ be rational $r\times r$ matrices, let $u,v$ be rational vectors and take polynomials $q_i$ with nonnegative integer coefficients given in unary. Compute **all** $n\ge0$ with
$$
 u^{\mathsf T}A_1^{q_1(n)}\cdots A_m^{q_m(n)}v=0
$$
as a finite list and a finite union of arithmetic progressions, in deterministic time $g(r,m,k)(B+1)^c$, with $k=\max(1,\max_i\deg q_i)$. No commutation is assumed. For example one may use $A^n B_1^{n^2} C^{n^3}$ in this order, including singular matrices and nontrivial Jordan blocks.

The first result allows scanning polynomially many indices for the second without writing out integers with $n^k$ bits. The unary restriction on polynomial coefficients matters for the length of that scan.

## Computing only the ratios that could be needed

Write $x_i$ for a product and $L$ for the sum of absolute logarithmic heights of all input bases, counting occurrences. Write $\delta_K=\log|\operatorname{disc}K|/D$. If a subcollection is a minimal zero sum, then for any two members of that block
$$
 h(x_i/x_j)\le C(s,D)(1+\delta_K+L).
$$
Indeed a block of size two gives ratio $-1$. For longer blocks every prime counted in the radical of the projective tuple lifts to a prime of $K$ where some base has nonzero valuation. Summing the positive and negative parts of valuations and allowing for field normalization gives radical at most $2DL$. The normalized log discriminant of the field of the tuple is at most $\delta_K$ by transitivity of discriminants. Apply the many-term inequality with tolerance one and bound each ratio height by projective height.

One may replace the right side by a computable integer $T=C'(s,D)(1+B)^2$ also dominating $L$. The height of the defining root is bounded by the defining polynomial's coefficient bit lengths plus a degree term. Evaluating power basis expressions bounds each input height by $O_D(1+B)$ effectively. Scaling the defining root by the leading coefficient of its primitive integral polynomial gives an integral generator whose discriminant bounds the field discriminant.

For each pair form the ratio by negating the exponents of the denominator. Use inverse bases for negative exponents. Process binary digits from left to right, padding with leading zeros. The partial product starts at one and each step replaces it by
$$
 z'=z^2\prod_{\text{current bit }1} b .
$$
The height satisfies $h(z')\ge 2h(z)-L$. Thus if the final height is at most $T$, every prefix height is at most $T$.

No real height comparisons are needed. If $h(z)\le T$, every rational coefficient of $z$ in the power basis has reduced numerator and denominator of bit length at most $C_D(1+B+T)$ for computable $C_D$. Solve the Vandermonde system on the $D$ embeddings for the coefficients. Its entries have heights bounded by $D$ times that of the defining root and the right side consists of conjugates of $z$. Expand determinants and use $h(ab)\le h(a)+h(b)$, $h(a+b)\le h(a)+h(b)+\log 2$ and $h(1/a)=h(a)$ for nonzero $a$. A rational number's logarithmic height controls its reduced bit lengths. Within one digit use the larger cap obtained by replacing $T$ by $3T$.

Reduce coefficients after each field operation. Stop computing a ratio as soon as a reduced coefficient exceeds the appropriate cap. Such a pair cannot occur in one minimal block. Arithmetic up to stopping costs a fixed power of these bit bounds with degree-dependent factor, by multiplication modulo the defining equation and rational linear algebra for inverses. Each operation takes inputs within the cap and increases bit lengths by at most a degree-dependent factor plus the cost of the defining polynomial.

Try every partition into blocks of size at least two. In each block divide by its first term and require all resulting ratios to be available and their sum, including one, to vanish exactly. Any passing partition certifies a zero sum. Conversely the partition into minimal blocks of any zero sum must pass by the height bound. The empty sum and a singleton are immediate.

## Matrix expansion and cutoff

Compute constant powers directly and handle $n<r$ directly. For $n\ge r$ each nonconstant exponent is at least $r$, so the zero eigenvalue contributes nothing in those factors. In a common splitting field $K$ expand the expression as
$$
 \sum_{i=1}^s P_i(n)\prod_{j=1}^k \beta_{ij}^{n^j}.
$$
Indeed on the generalized eigenspace for a nonzero eigenvalue $\lambda$, exponent $q$ gives
$$
 \lambda^q\sum_{a=0}^{r-1}\binom qa\lambda^{-a}(A-\lambda I)^a.
$$
Use the generalized eigenspace projectors and multiply the matrices in the specified order. Separate constant exponents into the polynomial coefficients. The number of summands, field degree and polynomial degrees are bounded in terms of $r,m,k$. Omit identically zero terms.

For effective size control take the squarefree part of the product of characteristic polynomials, of degree $b\le mr$. Build its ordered-root algebra by adjoining one root, dividing the monic polynomial by its linear factor and repeating. Over the algebraic closure this is the product on all $b!$ orderings by the Chinese remainder theorem. Find a rational linear combination of the roots separating these orderings by testing for a squarefree characteristic polynomial of multiplication. A grid with more than $\binom{b!}2$ choices per coefficient suffices since each collision excludes one hyperplane. The powers of this element give a basis by Vandermonde. Factoring its polynomial over the rationals and taking any irreducible factor gives the required field with explicit root coordinates. Use [Lenstra, Lenstra and Lovász](https://doi.org/10.1007/BF01457454) for factorization. The coefficient bound for primitive factors gives bit lengths bounded by a degree-dependent multiple of $1+B$ at this step.

The projectors follow by the polynomial Chinese remainder theorem for powers of the distinct linear factors. Apart from exponentiation and factorization the constructions use a parameter-bounded number of arithmetic operations. Constant matrix powers and powers used to form the $\beta_{ij}$ have exponents at most $B$. Their heights are bounded by a parameter-dependent polynomial of absolute degree in $1+B$, by the power height identity or by clearing matrix denominators before multiplication. The power basis estimate above bounds their coordinate sizes as well. Thus one obtains a computable bound $H\ge1$ on $\delta_K$, base heights and polynomial coefficient heights, polynomial in $1+B$ with absolute exponent and parameter-dependent factor. All these computations have the same form of bit bound.

Group two terms together if every corresponding base ratio is a root of unity. At any zero discard terms with $P_i(n)=0$ and split the remaining sum into minimal blocks. For a pair in a block the preceding radical argument, including the factors $P_i(n)$ as bases of exponent one, gives
$$
 h\left(\prod_j(\beta_{ij}/\beta_{i'j})^{n^j}\right)
 \le C_1(H+\log(n+1)).
$$
Removing the polynomial factors costs at most their heights, bounded by the same expression. Constants here depend effectively only on $r,m,k$.

If the terms belong to different groups, let $a$ be the highest index of a nontorsion ratio. The left side is at least
$$
 \eta(D)n^a-2kH n^{a-1}
$$
by the reverse triangle inequality for heights. The effective positive lower bound $\eta(D)$ for nontorsion heights of bounded degree follows by the finite search in [the single recurrence argument](FullSkolem.md). Thus $n\le C_2(H+\log(n+1))$. Using $\log(n+1)\le\sqrt n$ yields a computable cutoff $N\ge r$ of size $O_{r,m,k}(1+H)$. Past $N$ each group must vanish separately. The converse is immediate.

Scan from $r$ through $N$ using item 1 with nonzero $P_i(n)$ included as factors and zero terms dropped. Writing the exponents $n^j$ in binary uses only $O(k\log(n+2))$ bits. For the tail compute $L_0=\operatorname{lcm}(1,\ldots,2D^2)$. This is a multiple of every torsion order in $K$ by $\varphi(w)\ge\sqrt{w/2}$, and testing the $L_0$th power recognizes the groups. On each residue modulo $L_0$ divide a group by the exponential product of its representative. Every remaining exponential multiplier is constant there, leaving one polynomial in $n$ per group. Expand in the rational basis and take the gcd of all resulting nonzero rational polynomials. If there are none, keep the whole tail of that residue. Otherwise use rational factorization to list the integral roots above $N$ in the residue. This accounts also for isolated roots far beyond the scan and completes the deterministic bit bound. $\square$
