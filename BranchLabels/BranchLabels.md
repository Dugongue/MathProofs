# Branch labels on curves with nonreduced sections

A section of a reduced plane curve gives a finite set of branches on its normalization, each marked with a length. Which labels come from whole components? We study three versions of this question. The first asks how many residue equations exclude every extraneous **algebra** of labels. The second asks which labels preserve a linear series on the section. The third describes the integral homology of families of partial sections defined by the components they complete.

The motivation is the local grouping problem in Xuda Ye and Zhihan Zhang, *Factoring Bivariate Polynomials over Finite Fields*, §§2–4. For the relation between adjoints, residues and grouping see Martin Weimann, [*Factoring bivariate polynomials using adjoints*](https://arxiv.org/abs/1201.5787). We work on the normalization throughout. We make no complexity or priority claim.

## 1. The minimum number of residue equations

Let $X$ be a smooth projective geometrically connected curve over $k=\mathbb F_q$, where $q=p^h$. Let $E=\sum_P e_P P$ be a nonzero effective divisor with $s$ closed points in its support. Set $f_P=[k(P):k]$ and $R=H^0(E,\mathcal O_E)$. A differential $\omega$ with poles bounded by $E$ gives the functional

$$
T_\omega(a)=\sum_P \operatorname{Tr}_{k(P)/k}\operatorname{res}_P(\tilde a_P\omega)
$$

using arbitrary local lifts. Call a family separating if every unital $k$-subalgebra contained in its common kernel is contained in $k$. Equivalently, whenever all powers of a label pass every equation, the label is constant. The kernel itself may be much larger.

**Theorem 1.** Put $d=\gcd_P f_P$ and let $\epsilon=1$ if $p=2$ and $d$ is even, and zero otherwise. The least size of a separating family is

$$
\max\left\{
\sum_P f_P\lfloor e_P/2\rfloor,\quad
\left\lceil\frac{s-1+\epsilon}{h(p-1)}\right\rceil,\quad
\mathbf 1_{d>1}
\right\}.
$$

In particular large residue degrees at simple points cost at most one extra equation. At double points every unit of residue degree contributes to the first term.

**Proof.** All functionals vanishing on $k$ occur. Indeed the local rings are $k(P)[t]/(t^{e_P})$ by smoothness and separability, and principal parts pair perfectly with these rings by reversing coefficients and using the nondegenerate field trace. Global differentials have total residue zero. Modulo regular differentials their dimension is $\deg E-1$ by Riemann–Roch, proving the assertion.

Write $T:R\to k^r$ for the equations. The space $J$ of elements squaring to zero is the product of the ideals $(t^{\lceil e_P/2\rceil})$. Its dimension gives the first bound since any nonzero killed $z\in J$ hides $k+kz$. For the second, let $v_P$ be the images of the point indicators. They sum to zero and no proper nonempty subsum can vanish, since a killed indicator generates a hidden algebra. Delete one column. The remaining sequence in $V=\mathbb F_p^{hr}$ is zero-sum-free.

For clarity, such a sequence has length at most $hr(p-1)$. In the group algebra $\mathbb F_p[V]$ the product of $1-X^v$ over the sequence has identity coefficient one. Yet in basis coordinates this algebra is the truncated polynomial ring on $hr$ variables $X^{b_i}-1$ with their $p$th powers zero, by generation and dimension. Each factor belongs to the ideal of the variables, proving the bound. Finally, if all degrees share a prime divisor $\ell$, the coefficient fields admit a diagonal copy of $\mathbb F_{q^\ell}$, so zero equations cannot suffice.

For the converse take $r$ equal to the displayed maximum. Map $J$ injectively into $k^r$. Assign the first $s-1$ indicators vectors from a prime-field basis, using each at most $p-1$ times, and the last the negative sum. Only the empty and full subsums vanish. These assignments are independent because the coefficient algebra and the nilpotent ideal are complementary.

Here is why the extra unit in the numerator is necessary. If $p=2$ and $2\mid d$, choose a generator $u$ of the quadratic extension with trace one. Its conjugate is $u+1$. When $hr=s-1$ the first $s-1$ columns form a binary basis. Start with any diagonal embedding of this extension. Conjugating independently at the first $s-1$ points changes the image under $T$ of the embedded generator by any desired vector. Some embedding therefore has its generator killed, and together with one it spans a hidden quadratic field. This lower bound applies to every choice of equations.

It remains to extend the assigned columns to exclude every embedded prime-degree field. At each point we may prescribe maps on the subfields of prime degrees $\ell\mid d$ independently subject to their value on one. Indeed their tensor product maps isomorphically onto their compositum, since the degree is the product of the distinct primes. Tensor bases containing one give linear independence of the subfields modulo constants. Identify each copy with a fixed field of that degree. Call the last point the anchor.

* For $\ell\ne p$, use the column times normalized trace at every point. Add at the anchor a nonzero vector times a nonzero functional vanishing on one. On every twisted diagonal embedding the trace contributions cancel by conjugation invariance, leaving a nonzero map.
* For $\ell=p$, choose a functional $\lambda$ with $\lambda(1)=1$ whose $p$ conjugates under the $q$-power Frobenius form a basis of the dual. This follows from the normal basis theorem and the trace pairing, since the sum of a normal basis is nonzero and we may scale its generator to trace one. The sum of these conjugate functionals is the trace. Use the column times $\lambda$ at each point and add $b$ times the trace at the anchor. This preserves the columns. For $p=2$ take $b$ a spare prime-field basis vector, available by the corrected bound. For odd $p$ take any prime-field basis vector $b$.

To check the last choice, reparametrize any diagonal embedding so the anchor uses the identity. Write $\lambda_j$ for the conjugates with $\lambda_0=\lambda$. The coefficient of $\lambda_j$ for each $j\ne0$ in the total map is $b$ plus the sum of the nonanchor columns using twist $j$. In characteristic two this cannot vanish. For odd $p$, vanishing would require at least $p-1$ copies of $b$ for **each** of the $p-1$ nonzero twists. At most $p-1$ copies are available in total.

Extend linearly on the remaining directions. A hidden algebra has no nonzero nilpotent since its last nonzero power would lie in $J$. A finite reduced algebra is a product of fields, and the indicator condition excludes nontrivial idempotents. Thus it is a field. A sufficiently large iterate of Frobenius fixes that field pointwise and kills the nilpotent ideal, so the field lies in the coefficient algebra. Its degree divides every $f_P$ by projection. If nontrivial it contains one of the prime-degree fields just excluded. This proves the formula. $\square$

For example, over $\mathbb F_2$ a reduced section of $s$ closed points of even degrees needs $s$ equations. If one degree is odd and $s\ge2$, it needs only $s-1$.

### Several components

Let $X$ now be a disjoint union of geometrically connected curves over $k$, with $s_i\ge1$ marked rational points on component $i$ and no other marked points. Allow any lengths. Require each equation to kill the algebra of component constants, and require every hidden algebra to lie inside it. Put $j=\dim_k J$.

**Proposition 2.** The minimum $r$ satisfies

$$
r\ge j,\qquad hr(p-1)\ge\sum_i(s_i-1),\qquad p^{hr}\ge\prod_i s_i.
$$

It is at most the larger of $j$ and $\lceil(\sum_i\lceil(s_i-1)/(p-1)\rceil)/h\rceil$. In particular the first two lower bounds suffice if every $s_i-1$ is divisible by $p-1$, including all cases in characteristic two.

**Proof.** Delete one anchor per component. No nonempty selection of remaining columns can sum to zero even with an independent common sign per component. A negative selection equals the sum of its complement including the anchor, so a violation hides an indicator splitting a component. Conversely this signed condition excludes every such indicator. The group algebra argument applies, and sums of independently chosen initial segments in each component are distinct by subtraction, giving the product bound. For the upper bound allocate disjoint prime-field basis vectors by component, each used at most $p-1$ times, and restore anchors by zero totals. This satisfies the signed condition. Inject $J$ independently as before. In a reduced hidden algebra every element has values in $k$ at the marked points and has no higher terms by Frobenius. Interpolation in its values would give a forbidden indicator if it varied on a component. The residue realization applies componentwise. $\square$


## 2. When preservation of a linear series suffices

Work over an algebraically closed field, on one smooth projective connected curve of genus $g$. Write $n=\deg E$, and let $L$ be a line bundle of degree $a$. After trivializing on $E$ set

$$
C=\operatorname{im}(H^0(L)\to R),\qquad M=\{u\in R:uC\subseteq C\}.
$$

Changing the trivialization multiplies $C$ by a unit and leaves $M$ unchanged. Assume $C$ has a nonzero value at each support point and contains no point socle, meaning a vector supported at just one point $P$ with local entry $t^{e_P-1}$.

**Theorem 3.** If $M$ contains any nonscalar, even a nilpotent, then

$$
n\le 2g+2-2h^1(L)-2h^0(L(-E)).
$$

At $n=2g+2$, a multiplier idempotent splitting $E$ into two nonempty disjoint divisors $A,B$ exists for that split exactly when $h^1(L)=h^0(L(-E))=0$ and both $L(-A),L(-B)$ are effective and special with equality in Clifford's inequality.

**Proof.** Subtract a residue value from a nonscalar to obtain a nonzero nonunit $u\in M$. Let $A$ record its vanishing orders capped at the local lengths, and $B=E-A$. Both have positive degree. They can overlap. In $R$ the image ideal of multiplication by $u$ consists of jets vanishing along $A$, the kernel those vanishing along $B$. Consequently

$$
h^0(L)-h^0(L(-B))=\dim uC
\le h^0(L(-A))-h^0(L(-E)).
$$

The image is nonzero by full support.

If $h^1(L(-B))=0$, restriction to $B$ is onto, so $uC$ is the entire image ideal, containing a point socle. If $h^1(L(-A))=0$, restriction to $A$ is onto. The displayed inequality then forces $h^0(L(-B))-h^0(L(-E))\ge\deg A$, so $C$ contains the entire ideal vanishing along $B$, again impossible. Hence both bundles are special. $L(-A)$ is effective by the nonzero image in the ideal vanishing along $A$. For the other, if $h^0(L(-B))=0$, multiplication by $u$ on $C$ is injective and therefore surjective, contradicting full support at a zero of $u$.

Clifford's inequality now gives

$$
a+1-g+h^1(L)+h^0(L(-E))
\le h^0(L(-A))+h^0(L(-B))\le a-n/2+2.
$$

This proves the bound. For disjoint $A,B$, equality in the first inequality says precisely that the two subspaces supported on the separate parts span $C$, by counting their dimensions. This is equivalent to preservation by the corresponding indicator, proving the boundary assertion. $\square$

In particular for $a\ge2g$ and $n\ge\max(a+2,2g+3)$ the multiplier algebra is scalar. Base point freeness follows from Riemann–Roch, and a point socle would require a nonzero section vanishing on a divisor of degree $n-1>a$. Applied independently on the normalization components with the direct sum of their complete series, this identifies $M$ with the component constants. Thus the multiplier algebra equals the common kernel of **all** residue equations in this range.

**Sharpness with arbitrary collisions.** Let $\pi:X\to\mathbb P^1$ have degree two, $g\ge1$, let $L=\pi^*\mathcal O(g)$ and $E=\pi^*D$ for any effective divisor of degree $g+1$ on the line. Pullback gives all sections by injectivity and Riemann–Roch. Restriction downstairs is an isomorphism onto the jets by the cohomology of $\mathcal O(-1)$. Trivializing downstairs and pulling back, $C$ is the embedded algebra $H^0(D,\mathcal O_D)$ by finite flatness. Since it contains one, $M=C$. The hypotheses hold by the same degree argument. When $D$ is reduced its points give $g+1$ independent blocks, whereas a single point of length $g+1$ gives a local multiplier algebra with nilradical of dimension $g$ and no nontrivial idempotent.

## 3. The homology of partial branch selections

Let $S$ be the set of geometric support points on the normalization, and $I$ its component set, each component marked. This part forgets lengths. The component indicators from the preceding result specify the blocks $S_i$. For any simplicial complex $\Delta$ on $I$ containing the empty face, allow $U\subseteq S$ exactly when

$$
\{i:S_i\subseteq U\}\in\Delta.
$$

Write $K(\Delta)$ for this complex and $W=\ker(\mathbb Z^S\to\mathbb Z^I)$ for the kernel of the block map. Put $w=|S|-|I|$.

**Theorem 4.** There is a natural integral isomorphism

$$
\widetilde H_j(K(\Delta))\cong
\det W\otimes\widetilde H_{j-w}(\Delta).
$$

It respects inclusions of allowed families and permutations preserving the block system and family, including Frobenius for invariant data.

**Proof.** Grade augmented oriented chains by face cardinality, so deletion is contraction by the all-ones functional in the exterior algebra. Wedge a generator of the top exterior power of $W$ with lifts of an oriented component face. This is independent of the lifts, since one more factor in $W$ gives zero. It lands in allowed chains, as seen by taking one representative per block and using a basis of differences within each block. The boundary agrees with the shifted boundary with sign $(-1)^w$.

To see that this inclusion induces an isomorphism, split each block lattice into its difference lattice $W_i$ and one representative vector. Fix the exterior degrees $a_i$ in the $W_i$. A block is complete exactly in terms with $a_i=|S_i|-1$ and its representative present. Indeed wedges of differences expand within that block, and a top wedge together with the representative is the full oriented block up to sign. The basis change preserves the allowed span in both directions because it respects total degree within each block. Deletion preserves the $a_i$. If some $a_i$ is below the top, exterior multiplication by that representative preserves admissibility and contracts the summand, by the contraction identity. The only surviving summand is the canonical inclusion above. This proves naturality without any equivariant choice of representatives. $\square$

**Degree filtration.** Give components positive integer weights, for instance plane degrees, and allow completed weight at most $D\ge0$. Fix a lightest component $c$ of weight $m$. For every subset $T$ avoiding $c$ there is one integral interval summand in reduced homology, in degree $w+|T|-1$, present exactly for

$$
\operatorname{wt}(T)\le D<\operatorname{wt}(T)+m.
$$

Indeed on component chains quotient by the augmented star of $c$ (zero chains if $D<m$). When present the star contracts by adjoining $c$. The quotient has precisely those faces in the indicated interval, with zero boundary since deleting any vertex loses at least $m$. These quotients commute with increasing $D$, so each surviving face maps to itself until it dies. Theorem 4 transfers the entire filtration, with the determinant twist. For unit weights and $0\le D<|I|$ this gives the single Betti number $\binom{|I|-1}{D}$ in degree $w+D-1$.
