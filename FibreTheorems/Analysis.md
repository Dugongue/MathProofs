# Completing a fixed unbiased pair with one additional outcome

These informal results concern the anchored unbiasedness identities, not a classification of all measurement triples. They build on [Designolle and Farkas, Eq. (9) and the Hadamard–Clifford construction](https://arxiv.org/abs/2609.20728) and the [quaternionic deformation of sharp triples](../SharpUniversalIncompatibility/InequivalentExtremizers.md).

Let $H$ be a complex Hadamard matrix of order $n\ge2$ with entries of modulus one. On $\mathbb C^n\otimes\mathbb C^r$ fix the coordinate measurement and the column measurement of $H/\sqrt n$ tensored with $I_r$. A candidate third outcome is the range of the block column $(U_a)_a/\sqrt n$ with unitary blocks, exactly the rank-$r$ projections unbiased with the coordinate measurement. Define

$$
B_b=\sum_e\overline{H_{eb}}U_e,\qquad
\epsilon=\max_{a,b}\|H_{ab}B_b U_a^*+\overline{H_{ab}}U_a B_b^*-2I\|_{\rm op}.
$$

At $\epsilon=0$ summing over $a$ gives $B_bB_b^*=nI$. Thus the outcome is unbiased with the second measurement and the three normalized overlaps around a triangle have product $H_{ab}B_b U_a^*/\sqrt n$ of Hermitian part $I/\sqrt n$. The other anchors follow by unitary conjugation. A completion consists of $n$ mutually orthogonal such outcomes with zero error.

## 1. A robust exponential rank threshold for real Hadamard pairs

For real $H$ a completion exists exactly when $2^{\lfloor(n-1)/2\rfloor}$ divides $r$. Even a single candidate outcome with $\epsilon<1/(16n^2)$ forces this divisibility.

**Proof.** Multiply the residual at $a,b$ by $H_{ab}H_{eb}$ and average over $b$. Orthogonality gives

$$
\|U_e U_a^*+U_a U_e^*\|\le\epsilon\qquad(e\ne a).
$$

Right multiplication by a common unitary sets $U_0=I$. For $i>0$ this gives $\|U_i+U_i^*\|\le\epsilon$, $\|U_i^2+I\|\le\epsilon$ and $\|U_iU_j+U_jU_i\|\le3\epsilon$ for distinct positive indices.

Here is a finite-dimensional rounding argument. Use the group of signed ordered words in $m=n-1$ letters with squares $-1$ and distinct letters anticommuting. More explicitly elements are $(s,x)$ with sign $s$ and bit vector $x$, with product
$(st(-1)^{\sum_{i\ge j}x_i y_j},x+y)$ for factors $(s,x),(t,y)$, addition modulo two. Bilinearity gives associativity. Let $f$ evaluate signed words at the $U_i$ in increasing order. Sorting a product takes at most $m^2$ swaps and $m$ deletions, giving

$$
\|f(gh)-f(g)f(h)\|\le4n^2\epsilon=:\delta<1/4.
$$

Embed $\mathbb C^r$ isometrically into functions on this group with normalized counting measure by $(Vv)(g)=f(g)v$. Right translations $R_h$ satisfy $\|R_hV-Vf(h)\|\le\delta$. Hence averaging the translates of the projection $VV^*$ gives a commuting positive operator within $2\delta<1/2$ of that projection. Its spectral subspace above $1/2$ has dimension $r$ by eigenvalue perturbation. The central minus sign acts there by minus identity, since this holds on every translated range. Restriction gives exact anticommuting unitaries of square $-I$.

For $l=\lfloor m/2\rfloor$, the products of consecutive disjoint pairs of generators, each multiplied by $\mathrm i$, are commuting Hermitian involutions. Conjugation by the first generator of each pair flips precisely its own sign. Hence all $2^l$ joint eigenspaces have equal dimension.

Conversely use the Pauli matrices $X,Y,Z$ on $l$ qubits. Take $\mathrm i$ times each string consisting of $Z$ on all sites before site $j$, either $X$ or $Y$ there and identity thereafter. For odd $m$ add $\mathrm i Z^{\otimes l}$. These anticommute and square to $-I$. Take repeated copies to reach $r$ and adjoin $U_0=I$. The columns with blocks $H_{ac}U_a/\sqrt n$ are orthonormal by row unitarity and Hadamard orthogonality. Each has zero residual by cancellation of every off-diagonal anticommutator.

## 2. A uniform gap for all other abelian character tables

Let $H_{ab}=b(a)$ for elements $a$ of a finite abelian group and characters $b$. If any element has order greater than two, **every** candidate has $\epsilon\ge2/5$, independent of rank and group order. Thus among these fixed pairs only the elementary abelian two-groups admit completion, with the divisibility rule of Section 1.

**Proof.** For nonzero $t$ multiply the residual by $b(t)$ and average over characters. Orthogonality gives

$$
\|U_{a+t}U_a^*+U_a U_{a-t}^*\|\le\epsilon.
$$

Choose $t$ with $2t\ne0$, and put $F_j=U_{jt}U_{(j-1)t}^*$. Consecutive factors differ by a sign up to error $\epsilon$, so $\|F_{j+2}-F_j\|\le2\epsilon$. Thus $F_4F_3$ and $F_2F_1$ differ by at most $4\epsilon$. The same character calculation with step $2t$ at $a=2t$ bounds their sum by $\epsilon$. Both are unitary, giving $2\le5\epsilon$.

## 3. The complete labelled fibre in dimension eight

Fix the real four by four Walsh pair with $r=2$. Up to simultaneous unitary conjugation preserving each labelled outcome of this pair, the **ordered** completions are parametrized bijectively by

$$
\{+1,-1\}\times
\{\text{ordered triples of mutually perpendicular unoriented lines in }\mathbb R^3\}.
$$

In particular the family has three continuous parameters even after allowing arbitrary permutations of outcomes and settings, in the sense that the map from this parameter space to unlabelled classes has finite fibres.

**Proof.** Write the third measurement in block columns $(U_{ac})_a/2$. Choose the internal basis of each column uniquely by requiring $U_{0c}=I$. Section 1 gives three pairwise anticommuting skew-Hermitian unitaries per column. Each is traceless by conjugating with a different one. Identify traceless skew-Hermitian two by two matrices with imaginary quaternions via the standard complex representation. The multiplication law for imaginary vectors $v,w$ is $-v\cdot w+v\times w$. Consequently each column determines an orthogonal matrix $O_c$ whose three columns are its ordered imaginary vectors.

For $c\ne d$, orthogonality of the block columns says $I+\sum_{a=1}^3 U_{ac}^*U_{ad}=0$. Its real part requires $\operatorname{tr}(O_d O_c^T)=-1$. Its imaginary part requires $O_d O_c^T$ symmetric, since the sum of cross products is the axial vector of the skew difference up to sign. An orthogonal symmetric matrix of trace $-1$ has exactly one positive eigenvalue, so is a half-turn around a line.

Set $A_c=O_0^TO_c$ for $c=1,2,3$. These are half-turns. Two such rotations with unit axes $u,v$ have product trace $4(u\cdot v)^2-1$ by multiplying $2uu^T-I$ and $2vv^T-I$. Thus their axes must be perpendicular. Conversely three perpendicular axes give half-turns whose pairwise products are also half-turns. With any $O_0$ the resulting columns are orthogonal and satisfy the anchored identities by the anticommutator computation. This proves existence for all the parameters.

A unitary fixing all coordinate outcomes is block diagonal. Fixing the Walsh projections forces all diagonal blocks equal by comparing their nonzero scalar off-diagonal blocks. The normalization of row zero therefore leaves simultaneous conjugation by one two by two unitary. This acts by a common left rotation on the $O_c$, and every rotation occurs by unit quaternion conjugation. The invariants are exactly the sign of $\det O_0$ and the ordered axes of the $A_c$. Finally any unlabelled class has only finitely many labellings. For each fixed labelling two conjugations bringing its first pair to the chosen pair differ by the stabilizer just computed. This proves the finite-fibre assertion.

By the [sharpness and equality statement](../SharpUniversalIncompatibility/SharpUniversalIncompatibility.md) these completions attain generalized visibility $(1+\cos(\pi/9))/3$. The classification here requires the specified Walsh pair.

