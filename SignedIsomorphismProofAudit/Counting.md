# Tensor comparison, Sylow weights and normalizer quotients

Reviewed texts include *Exact signed counting for tensor isomorphism*, §§1–6 and its subgroup, field and defining-characteristic supplements, *Recovering hidden tensor automorphisms by relative subgroup counts*, Theorems A–B, and the later mixed-characteristic matrix argument, §2.

## The common input model

Use a binary prime $p$, a dense monic irreducible polynomial of positive degree defining $k$, and explicit based spaces with dimensions charged to the input. Slots name spaces or their duals, shared names mean shared actions, and corresponding arrays are dense and ordered. For the product $G$ of the general linear groups, allow determinant characters with binary integer powers and nonzero targets. TI imposes no equations and $\mathrm{TI}_{\mathrm{SL}}$ sets each individual determinant to one. A single product-one constraint generally allows more maps. Empty determinants are one, scalar arrays must agree, and the case of total dimension zero is direct.

Let $H$ fix the source and satisfy all homogeneous character equations. The comparison set $X$ is empty or $gH$, since the ratio of any two comparisons fixes the source and lies in every character kernel. Thus $gH$ is a left coset and a right multiplication orbit. The same argument works for either language. Unbounded tensor order is covered by the dense size estimate only when the listed dimensions and arrays pay for the slot expansions.

## Established cancellation

For a finite group $D$, prime $a$ and fixed $a$-subgroup $K$, consider strict flags starting at $K$ with $b$ inclusions, each term normal in the last. Include the singleton, also when $K=1$. Write $J$ for the intersection of the term normalizers. Then

$$
\sum_{\mathcal F}(-1)^b[J:K]
=[K\text{ Sylow in }D]\,[N_D(K):K].
$$

Indeed the orbit size under $N_D(K)$ is $[N_D(K):J]$, so every orbit has the same unsigned mass. Append a Sylow subgroup of $J$ containing the terminal subgroup if the latter is not Sylow in $J$. This is well defined on orbits by conjugacy. Otherwise delete the terminal subgroup on a nonsingleton. It remains Sylow in the prefix normalizer, since a proper overgroup of prime-power order there would enlarge its normalizer inside that overgroup. This makes the two moves inverse. The same normalizer condition identifies the surviving singleton. This specializes [Steinberg, Proposition 3.1](https://arxiv.org/pdf/2303.07882#page=4). Restricted codes must be conjugacy invariant and closed under the required append operation. With abelian Sylows it suffices to include every Sylow, since one containing the terminal term centralizes the flag.

Summing over $|K|=a^j$ gives $A_{a,j}(D)=[j=\nu_a(|D|)]|D|/a^j$ by Sylow conjugacy. In $D=H$, decoration by a right $K$-orbit in nonempty $X$ contributes another $|H|/a^j$. For $R\le N_D(K)$, summing over **one representative per R-orbit** instead uses $[J:R\cap J]$. Indeed multiplying this by $|R|$ gives the sum of $|J|$ over the orbit. The relative sum is therefore $[K\text{ Sylow}][N_D(K):R]$. Using the original weight on representatives loses this identity.

## What the normalizer test proves

Let $n$ be the sum of the dimensions and $\Pi$ the distinct prime divisors of $|G|$ with 2 adjoined. Put $t=|\Pi|$ and $\Lambda=\{\ell\in\Pi:\ell>\max(n,2)\}$. For an $\ell$-subgroup $P$ of $H$ put $N=N_H(P)$ and $Q=N/P$. For $v$ a positive divisor of $|G|$,

$$
\prod_{a\in\Pi} a^{\nu_a(v)} A_{a,\nu_a(v)}(Q)
=[v=|Q|]v^t .
$$

Every valuation must agree. Requiring $\ell\nmid v$ selects Sylows by the normalizer condition. This is a weighted order test. It does not exhibit generators of $N$.

* In cross characteristic the reviewed reduction uses $D=H\cap k[P]^\times$ normal in $N$ and containing $P$. For any such intermediate kernel put $c_0=|D|/|P|$. By orders alone the target count is $(c_0)_{a'} A_{a,j-\nu_a(c_0)}(N/D)$, with negative shifted indices giving zero and subscript denoting the prime-free part. Replacing a group by an image without the shift and factor is unjustified. In the direct count from $N$ the index for $a=\ell$ shifts **up** by $\nu_\ell(|P|)$.
* For $\ell=p$ let $F$ preserve the successive fixed-space flag of $P$ and $U$ be its kernel on the graded spaces. The latter is a $p$-group. A Sylow candidate must satisfy $H\cap U=P$. Under equality $H\cap F=N$ by intrinsicity and normality, and the graded image is $Q$. Equality alone does not rule out a further $p$-part in that image. The mixed version can retain a larger kernel with the preceding order correction.

## Exact integer check

Write $h=|H|$, $r_a=\nu_a(h)$ and $u_a=h/a^{r_a}$. On a positive instance the only nonzero local signed totals $F_a$ are $u_a^2$ at $r_a$ for small primes and, for a large prime, at $(r_\ell,v_\ell)$ with $v_\ell=[N_H(P):P]$,

$$
[H:N_H(P)]u_\ell v_\ell^t
=u_\ell^2 v_\ell^{t-1}\equiv v_\ell^{t+1}\pmod\ell .
$$

The first factor counts Sylows and is one modulo $\ell$. The second counts orbits in $X$. This uses **one** quotient decoration. The earlier two-decoration exponent cannot be mixed with this inverse.

For candidate labels take $0\le j_a\le\nu_a(|G|)$, $d=\prod a^{j_a}$, $z_a=d/a^{j_a}$ and require $v_\ell\mid z_\ell$. The product $S$ of independent local totals vanishes except at the true positive label, where it equals

$$
m=\prod_a z_a^2\prod_{\ell\in\Lambda}v_\ell^{t-1}
=(d^2\prod_{\ell\in\Lambda}v_\ell)^{t-1}.
$$

For $L$ the bit length of $|G|$ take $c=L(1+(2+|\Lambda|)(t-1))$. Every retained $m$ divides $M=\prod a^c$ by valuation bounds. For small $a$ take $Z_a=(\sum_j F_a(j))^{a-1}$. For large $\ell$ sum the local totals weighted by the least positive inverse of $v^{t+1}$ modulo $\ell$. These $Z_a$ vanish on negatives and equal one modulo their respective primes on positives. With CRT idempotents $e_a$ modulo $M$ put

$$
B=\sum_a e_a(1-(1-Z_a)^c).
$$

On positives $B\equiv1\bmod M$. Evaluate the same expression as an explicit integer $B(\lambda)$ by substituting the hypothetical surviving totals from $z_a,v_\ell$. Set $C(\lambda)=(1-B(\lambda))/m$ when integral and zero otherwise. Then $B+\sum_\lambda C(\lambda)S(\lambda)$ equals the decision bit. At the true label the substitution is exact. At false labels the coefficient depends only on the label, preserving cancellation. On negatives every decorated total vanishes. No division of a gap occurs. Only small primes incur the Fermat exponent and the expanded products have polynomially many factors for polynomial-size local witnesses.

## Conditional complexity conclusions

The arithmetic verifies the implication to SPP for both languages given the following uniform inputs to the proof.

1. Unique subgroup, orbit and flag codes, including canonical triangular bases and reduced coset representatives. Sorted, uniquely padded factorization certificates must also accompany negative local answers. Uniqueness does not imply deterministic factorization.
2. Correct simultaneous section tests in products of fields, with aligned base embeddings and all determinant constraints. On graded lifts the displacement spaces need only be prime-field linear. Averaging a projection over a stabilizer in an étale unit group is valid since its order is prime to $p$. Transporting that projection by a coset representative intertwines the whole coset. Prime-field weights require Frobenius twists. Counting arbitrary lifts would introduce extra factors.
3. The general mixed matrix version has separate extension-model and unit-generator assumptions in large characteristic. Tensor structure supplies additional section arguments. Membership in an arbitrary hidden subgroup alone does not justify importing these tests.

For the relative theorem the projective kernel is $C=H\cap Z(G)$, of order prime to $p$. The tests concern equality with an explicit projective list, a unary size bound, or the projective defining-characteristic subgroup condition. Actual scalar completion needs its own hypotheses. The unrestricted order-predicate claim in Theorem B is WPP, with length-dependent restrictions for LWPP. Filtering the decision correction by an order bit leaves the unfiltered term $B$ unexplained. Unrestricted signed recovery remains open here.

[Goenka and Thakkar](https://arxiv.org/abs/2611.29358) treat definable graph canonisation. Their [bibliography](https://arxiv.org/pdf/2611.29358#page=23) lists a companion work on modular counting. Its contents were not independently verified. Neither that citation nor modular nonvanishing certifies the exact integer conclusion.

## A different use of normalizers

In *Adaptive determinant recovery using normalizers* the field is specifically $\mathbb F_3$. Normalizing the intrinsic algebra is necessary for a diagram comparison. Its units need not preserve the diagram. On aligned radical layers a block has the form $P_i\otimes C_{jti}$ over $E_i$, with natural dimension $d_i$ and multiplicity $m_{jti}$. The determinant over the base field is the norm of the determinant over $E_i$. Consequently the exponent of the norm determinant of the common $P_i$ is the **sum** of selected multiplicities, and that of each multiplicity action is $d_i$. Reciprocal scalar changes cancel. Only odd exponents affect the sign. This check assumes compatible layer frames and includes permutation and field-identification signs before taking the aligned product. The manuscript's bound still depends exponentially on the largest dimension carrying a surviving sign, and its repeated projection argument assumes fixed depth. This identity supplies no general reduction from simultaneous special-linear comparison to ordinary TI.
