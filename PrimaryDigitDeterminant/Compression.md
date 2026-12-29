# A simultaneous determinant identity for all levels of an odd prime

Let $X,Y$ be a spectral pair of size $m$ in $C_{p^a}\times C_N$, with $p$ odd prime, $a\ge1$, $p\nmid N$ and product pairing. Thus
$$
 H_{xy}=e(x_p y_p/p^a+x_N y_N/N),\qquad e(t)=\exp(2\pi i t)
$$
satisfies $HH^*=mI$. Use digits starting with the least significant. A prefix denotes a residue modulo the corresponding power of $p$.

For $1\le s\le a$ use a pair of prefixes $I,J$ of $x_p,y_p$ of lengths $s-1,a-s$, respectively. At this pair put a separate $p\times p$ matrix of indeterminates $Z_{IJ}$. A digit appended to a prefix is indicated by juxtaposition. Put $x_{Ii}=|X_{Ii}|$, $y_{Jj}=|Y_{Jj}|$ for the numbers of occurrences of the extended prefixes. Define the polynomial matrix
$$
 W_{xy}=e(x_N y_N/N)\prod_{s=1}^a (Z_{IJ})_{ij},
 \tag{1}
$$
where at each level $I i,J j$ are the actual extended prefixes of $x_p,y_p$.

**Theorem.** There are nonnegative integers $c_{IJ},d_{IJij}$ and a nonzero $\lambda\in\mathbf Z[e(1/N)]$ such that, simultaneously for all levels,
$$
 \det W=\lambda\prod_{I,J}\left(
    (\det Z_{IJ})^{c_{IJ}}
    \prod_{i,j}(Z_{IJ})_{ij}^{d_{IJij}}\right),
 \qquad
 \frac{x_{Ii} y_{Jj}}m=d_{IJij}+\frac{c_{IJ}}p.
 \tag{2}
$$
In particular
$$
 \lambda\bar\lambda=\frac{m^m}{p^{p\sum_{I,J}c_{IJ}}},
 \qquad
 p\sum_{I,J}c_{IJ}\le m v_p(m).
 \tag{3}
$$
The bound counts contributions across the entire primary coordinate with just one valuation on the right. In particular if $p$ occurs once in $m$ and some level has $\sum_{I,J}c_{IJ}=m/p$, all other levels have zero contributions. More generally fix any $s$. The level sum is at most $m/p$, by summing (2) over all children and parents. Equality forces every $d$ at that level to be zero, giving equal child sizes on both sides for every occupied parent.

This is a restriction toward the spectral-to-tiling direction of [ProofAtlas 471](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). It does not force equality in (3). The local projection argument builds on [Tan and Zhang, Lemma 2.2 and Theorem 2.3](https://arxiv.org/pdf/2610.02218#page=6) and [the terminal prime argument, Section 4](https://hexagonmath.org/pdf/2612.09341v1#page=5). Compare also [Song and Wang, Section 4](https://arxiv.org/pdf/2611.38476#page=22) on commuting projections. The point here is to change bases through every complementary pair of prefix lengths. This lets us make all the substitutions (1) at once, even when the substituted matrices are singular. All group character facts needed below are elementary. Compare the [finite character orthogonality in GLn](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AnabelianGeometry/AbsoluteGrothendieckConjecture/DiscClasses/FiniteOrderTranslations/CharacterOrthogonality.lean).

## 1. A sequence of bases

Work in the Hilbert space with standard basis indexed by $X$ and second orthonormal basis given by the columns of $H/\sqrt m$. Write $E_I,F_J$ for coordinate projections for the two bases respectively.

If the lengths of $I,J$ sum to at most $a$, then $E_I,F_J$ commute. Indeed take rows with distinct prefixes of length $|I|$ and let the first digit where they differ be $u\le |I|$. Their orthogonality says that the sums of the horizontal phases
$$
 e((x_N-x'_N)y_N/N)
$$
over columns with a given $p$-prefix of length $a-u+1$ are identical across the last digit for each shorter prefix of length $a-u$. This is the relative cyclotomic relation, since the minimal polynomial over $\mathbf Q(e(1/N))$ of the root of order $p^{a-u+1}$ is $\Phi_{p^{a-u+1}}$. Indeed the phase sum polynomial of degree less than $p^{a-u+1}$ is divisible by that polynomial, which has one term at each multiple of $p^{a-u}$ in that range. Thus restricting the original inner product to a prefix of length at most $a-u$ still gives zero. This proves the commutation by the matrix entries of $F_J$.

At cut $s$, $0\le s\le a$, take an orthonormal basis for each joint space of prefixes of lengths $s,a-s$ and concatenate. At the endpoints use the original column and row bases up to ordering. The change of basis from cut $s-1$ to cut $s$ splits over the pairs $I,J$ of (1). On their common range $E_I F_J$ it goes from the splitting by $F_{Jj}$ to that by $E_{Ii}$. Denote this unitary matrix on the common range by $U$, with blocks $U_{ij}$.

Multiplying any block $U_{ij}$ by a scalar multiplies exactly those entries of the total matrix with the indicated pair of extended prefixes by that scalar. Indeed, when multiplying the successive changes of basis, the only intermediate coordinates that contribute to a fixed entry $(x,y)$ are in the joint spaces of the actual prefixes at each cut. The row prefixes are nested from the row end, and the column prefixes from the column end. The assertion holds simultaneously for all scalars, by expansion of the matrix product.

## 2. One change of basis

Put $\omega=e(1/p)$ and $V_{ij}=\omega^{-ij}U_{ij}$. For each column group $j$ let $Q_j$ be the range projection of the stacked blocks $V_{ij}$, which together form an isometry. These projections have a common off-diagonal part $B$ relative to the row groups. In fact for $i\ne k$, the block before removing phases is the compression of
$$
 E_{Ii}F_{Jj}E_{Ik}
$$
to the common range. In the full row basis its possibly nonzero entries are on row pairs having first difference at $s$. Their horizontal sums are independent of $j$ by the relative cyclotomic relation in Section 1. The remaining phase depends on $j$ by precisely the factor $\omega^{(i-k)j}$, which we have removed. Thus $Q_j=D_j+B$ with $D_j$ block diagonal, and $\sum_j D_j=1$ by unitarity of $U$.

Taking the off-diagonal parts of $Q_j^2=Q_j$ and averaging gives
$$
 (B^2)_{\rm off}=(1-2/p)B.
$$
Subtracting the same equations for two columns gives
$$
 (D_j-D_l) B=-B(D_j-D_l).
$$
So $D_j-D_l$ commutes with $B^2$ and hence also with its off-diagonal part, by block diagonality. Since $p$ is odd it both commutes and anticommutes with $B$, and therefore annihilates its range.

The kernel of $B$ is the kernel of the block diagonal part of $B^2$. One inclusion follows from the displayed identity for its off-diagonal part. For the other, if a vector is in the kernel of the diagonal part, the sum of the squared norms of $B$ applied to its row components is zero. Thus $\operatorname{ran} B$ splits over the rows. There each $D_j$ acts as $1/p$, by the sum identity and the preceding annihilation. Hence this space reduces every $Q_j$ and they all give the same projection $Q$ there.

Let $c$ be the rank of $Q$. On the range of $B$ the diagonal blocks of $Q$ are $1/p$ times the identities. Thus each row component has dimension at most $c$, and their total dimension is $pc$ by trace. All therefore have dimension $c$. Projection from $\operatorname{ran}Q$ onto each row component is $1/\sqrt p$ times a unitary. On $\ker B$ the $Q_j$ are block diagonal projections summing to one and so are mutually orthogonal. Let $d_{ij}$ be the rank of $Q_j$ on its $i$-th row component there.

By independent unitary choices within each row and column group, the columns of $V$ in each group can now be taken to give the same orthonormal basis of $\operatorname{ran}Q$, together with bases of the corresponding exclusive spaces of dimensions $d_{ij}$. Consequently the matrix with blocks $z_{ij}V_{ij}$ is, up to fixed unitary maps, a direct sum of
$$
 (Z/\sqrt p)\otimes I_c,\qquad z_{ij}I_{d_{ij}}\quad(i,j=0,\ldots,p-1).
$$
In particular $\|U_{ij}\|_{\rm HS}^2=c/p+d_{ij}$. This is also the trace of $E_{Ii}F_{Jj}$ on the full space. Indeed the two projections are supported in $E_I$ and $F_J$ respectively, and both commute with the opposite parent, so only the common range contributes. Every entry of $H/\sqrt m$ has squared modulus $1/m$, giving the second identity of (2).

## 3. Multiplication through the cuts

In the original phase,
$$
 e(x_p y_p/p^a)=\prod_{s=1}^a
    \omega^{ij}e(i J/p^{a-s+1})
$$
where $J$ here is its least nonnegative representative. Thus substituting (1) amounts in the normalized matrix to replacing each local block by
$$
 e(-i J/p^{a-s+1})(Z_{IJ})_{ij} V_{ij}.
$$
The extra scalar is a fixed row phase. Applying the local direct sum description to the determinant at every cut proves the product identity in (2) with a nonzero constant. In the product after the constant, choosing the diagonal monomial in each determinant gives coefficient one. Thus $\lambda$ is a coefficient of $\det W$, so it lies in the indicated cyclotomic integer ring.

Substituting $(Z_{IJ})_{ij}=\omega^{ij} e(i J/p^{a-s+1})$ gives $H$. Each determinant on the right of (2) has absolute value $p^{p/2}$ at this substitution, and $\det H$ has absolute value $m^{m/2}$. The first identity of (3) follows. Its left hand side is an algebraic integer and its right hand side rational, so it is an integer. This proves the asserted bound.

## 4. Compressing long primary coordinates

Call a level active if its sum of $c_{IJ}$ is positive. Write $e=v_p(m)$, distinguishing the integer $e$ from the exponential function $e(t)$. The number $b$ of active levels satisfies
$$
 b\le e+\left\lfloor\frac{e(m/p-1)}{p}\right\rfloor .
 \tag{4}
$$
Indeed the right side is zero when $e=0$. Otherwise let $r_s$ be the minimum valuation of a nonempty row prefix size at depth $s$. It is nonincreasing, starting at $e$. At a level with some $p\nmid c_{IJ}$, (2) gives
$$
 v_p(x_{Ii})+v_p(y_{Jj})=e-1.
$$
But the product of any row prefix size of length $s-1$ with $y_{Jj}$ is divisible by $m$, by the integral trace of the product of the corresponding commuting projections. Therefore $r_s<r_{s-1}$. At most $e$ levels have this property. All other active levels cost at least $p$ apiece in the sum of the $c_{IJ}$. Applying (3) gives (4).

There is a spectral pair of the same size on $C_{p^b}\times C_N$ obtained by keeping exactly these active row digits and the corresponding complementary column digits, in their original relative orders, and leaving the $C_N$ coordinates unchanged. Both maps are injective on their respective sets. Indeed order the active levels by $s_1<\cdots<s_b$. At each inactive level take $Z_{IJ}$ with every entry one. Its local substitution remains unitary by Section 2 since $c_{IJ}=0$. At level $s_l$ use
$$
 (Z_{IJ})_{ij}=\omega^{ij}e(i J'/p^{b-l+1}),
$$
where $J'$ is the retained column prefix of length $b-l$ extracted from $J$. This is a row scaling of the Fourier matrix, so again the substitution preserves unitarity. Formula (1) now gives exactly the compressed pairing. Duplicate projected labels would force identical rows or columns.

In fact we can replace each retained row digit $i$ by $\pi_I(i)$ for an **independently chosen permutation at each original row prefix**. Use this value in place of $i$ in both factors defining the active substitution. Each local substitution is still unitary by Section 2. The column labels are unchanged.

## 5. Lifting from all compressed tiles

Dropping arbitrary intermediate digits need not be a group homomorphism. We show that if **every** compressed row set in Section 4, including the permutation choices, tiles, then $X$ tiles. We use necessity of the Coven–Meyerowitz conditions as in [Hu et al.](https://arxiv.org/abs/2609.14026) and [Prajapati](https://arxiv.org/abs/2609.22280), also proved for cyclic sets in [Section 2 of the common spectrum note](../UniversalTileSpectra/Spectrum.md).

Call level $s$ balanced if, at every prefix of length $s-1$, all $p$ child sizes are equal. By the cyclotomic relation this is exactly a Fourier zero of pure order $p^s$. There are at most $e$ balanced levels by evaluating the product of the corresponding cyclotomic factors at one. A cyclic tile has exactly $e$, and has a zero of every mixed order obtained by selecting one pure zero order from each of any nonempty subset of the prime coordinates.

Choose the permutations at the active levels in increasing order. If a level was unbalanced, there is a prefix $I$ with a nonconstant vector of child sizes. All earlier choices have already fixed the compressed prefix to which it contributes. Fixing the other permutations at this level and varying $\pi_I$ produces at least two different child vectors for that compressed prefix, with fixed total. Hence one is nonconstant. Later choices cannot affect this. This constructs a single compressed row set on which all the original unbalanced active levels remain unbalanced. Since this set tiles, at least $e$ active levels were balanced originally. Thus exactly $e$ were balanced, and they remain balanced under **every** permutation choice, since any sums of constant vectors remain constant.

All pure orders away from $p$ are unchanged, so the prime-power counts for $X$ are correct. This uses $m\mid p^b N$ by the assumed tiling. Mixed zeros away from $p$ follow directly. For a mixed order involving a balanced level $s=s_l$, fix the desired character $\chi$ on $C_N$ obtained from the other selected orders. The corresponding mixed zero in **every** compression gives
$$
 \sum_{I} e(I'/p^l)
    \sum_i \omega^{\pi_I(i)}
    \sum_{x\in X_{Ii}}\chi(x_N)=0 ,
$$
where $I'$ uses the earlier permuted retained digits. Swapping two values of a single $\pi_I$ proves that the innermost sums are equal across its children. Therefore the original mixed Fourier coefficient of order $p^s\operatorname{ord}(\chi)$ vanishes too.

These conditions suffice for tiling. Indeed in each primary coordinate take all digits free precisely at the levels **not** in its pure zero list, fixing the rest to zero. The product box has size $p^aN/m$. At a nontrivial character the box has zero sum if any primary order uses a free level, while $X$ has zero sum otherwise. Fourier inversion proves unique addition. The same proof with the two sides reversed applies to $Y$.

## 6. Consequences

In a counterexample of minimal cyclic group order, every odd primary exponent $a$ satisfies (4) with $a$ in place of $b$. In fact if $b<a$ every compression tiles by minimality, contradicting Section 5. Thus if $p\mid m$ and $m<p^2$, at most one digit in that coordinate is needed. If $p\nmid m$ the entire odd primary coordinate disappears, recovering the [known removal result](https://hexagonmath.org/pdf/2612.00680v2#page=7).

For example, let the ambient group have three distinct prime factors with arbitrary positive exponents, and let $p$ be an odd one. Then **every spectral set of size $m<p^2$ tiles**. Indeed (4) gives $b\le1$. If $b=1$ use the [three-prime theorem with one odd exponent one](https://hexagonmath.org/pdf/2612.09341v1#page=1), and if $b=0$ use [Song and Wang, Theorem 1](https://arxiv.org/pdf/2611.38476#page=3), both recent preprints. Every compressed row set tiles, which is precisely the hypothesis needed for Section 5.

The argument does not settle the general case of spectral sets in cyclic groups. In particular, the transition argument uses $p$ odd and does not bound the exponent of two.
