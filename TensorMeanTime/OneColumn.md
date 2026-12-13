# Four-tensor comparison with one extra column

**Research proof for review**

Let $k=\mathbb F_q$ and let $F$ denote the $ab$ by $cd$ flattening of an ordinary four-tensor on ordered factors. Assume
$$
             a\le b,\qquad c\le d,\qquad ab=cd-1,\qquad t=d-c,\qquad
             b/a,d/c\le C_0
$$
for a fixed $C_0$. Thus all sides are comparable to $c$. Work in standard field coordinates with sufficiently large minimum side.

**Claim.** Deterministic, polynomial-workspace, exact listing of all isomorphisms has mean bit cost at most
$$
               q^{O_{C_0}(1+t)}\operatorname{poly}(cd,\log q)
$$
for a uniform source, taking the maximum over its presentations and all targets before the expectation. In particular this is polynomial in the length and $q$ for bounded $t$, including $(n-1,n+1,n,n)$. Output streams without repetitions. Decision, a witness and counting satisfy the same bound. The $c<d$ full-row-rank case uses the additional [single radical lemma](SingleRadical.md). **The square column side $c=d$ does not need that lemma.**

The previous [direct argument, §5](Problem17.md) used only a fraction of order $q^{-2}$ here. The [kernel pair algorithm](KernelPairs.md) needs at least two kernel matrices. We obtain a left marking even on the full-row-rank event by pulling a vector back through $F^T$. There is one case where we use an inverse on a hyperplane instead.

## 1. Completing rare failures

An exact fallback of root mean square cost $q^{O_{C_0}(c)}\operatorname{poly}(cd,\log q)$ suffices. Here and below all such costs include the maximum in the claim. For clarity, fix a constant $l$ with $l^2>32\max(b/d,d/b)$ uniformly in the indicated formats. Minimize the dimension of the simultaneous endomorphism space on modes two and four over all pairs of ordered independent $l$-frames in the duals of modes one and three. The $l^2$ contractions at one fixed coordinate pair are independent uniform $b$ by $d$ matrices, so the minimizing space size has fourth moment at most $2q^8$ by [Unequal, §2](Unequal.md). Try every corresponding target pair and solve the two-map linear comparison. Undo these maps and solve on modes one and three using all $bd$ slices, again with fourth moment at most $2q^8$. Check every map and frame image. Reject any linear comparison whose dimension differs from the source endomorphism dimension, since composition with an invertible solution would identify the spaces. The minima and final space sizes are invariant. Cauchy–Schwarz gives the bound with frame factor $q^{l(a+c)}$.

Thus a detectable failure set of probability $q^{-Bc}$ for any sufficiently large constant $B=B(C_0)$ is affordable. All subsequent tests can achieve this for **any prescribed** $B$ on taking sufficiently many powers and then sufficiently large sides. Bounded sides can be handled by exhaustive enumeration.

In every fast branch require the endomorphism space of the $ac$ slices on modes two and four to be exactly the equal scalar line. Failure under the unconditional law has probability $q^{-\Omega_{C_0}(c^3)}$ by the rank-defect count of [Unequal, §2](Unequal.md), using $ac$ independent samples. This condition and all later centralizer tests use linear equations.

## 2. Markings and comparison

Write $V_i$ for the four primal spaces. Use $F:(V_3\otimes V_4)^*\to V_1\otimes V_2$. Its transpose acts from the dual of the first product to the last product. If $F'=P F Q^T$ with $P=g_1\otimes g_2$, $Q=g_3\otimes g_4$, then the kernel markings $L,R$ transform under $P^{-T},Q^{-T}$, respectively. Use the following cases, checking ranks and the relevant invariants on the target.

* At row deficiency $j>0$ mark any nonzero $L\in\ker F^T$ and $R\in\ker F$. Target trials cost at most $q^{2j+1}$. The probability $\Pr(j\ge i)\le4q^{-i(i+1)}$ by counting $i$-spaces in the left kernel pays for these trials.
* At full row rank fix a generator $R$ of the right kernel. Try all nonzero generators on the target. Regard $R$ as a $c$ by $d$ covector matrix. To define $L$ in the next three cases take the unique preimage
$$
                 F^T L=Z,\qquad 0\ne Z\in R^\perp
$$
under the natural coordinate pairing. The preimage transforms correctly if $Z$ transforms by $Q$.

1. If $s=\operatorname{rank}R<c$, take $Z=xy^T$ for nonzero $x\in\ker R^T,\ y\in\ker R$. Try all corresponding target choices. Conditional on full row rank the kernel line is uniform. Thus $\Pr(c-s\ge u)\le 8q^{-u(t+u)}$, and $q^{2(c-s)+t}$ choices have mean $q^{O(1+t)}$.
2. If $s=c=d$ and the characteristic divides $c$, use $Z=R^{-T}$. Its pairing with $R$ is $c=0$ in $k$, and inversion followed by transposition gives precisely the primal transformation.
3. If $s=c<d$, choose a nonzero $y\in\ker R$. Use the single radical lemma to choose a nonzero $x\in V_3$ from a covariant family, and put $Z=xy^T$. Try all $q^t-1$ nonzero target $y$ and the corresponding target marks. Check the invariants determining the family size before enumeration. If the construction fails on the chosen source marking, use the fallback. The lemma bounds the exceptional probability and mean family size for fixed $R,y$ in the uniform model conditional on the kernel. For the worst presentation, sum those bounds over at most $q^{1+t}$ choices of generator and $y$ in the original presentation. This loses at most $q^{O(1+t)}$ in cost and still permits the required failure probability.
4. If $s=c=d$ and the characteristic does not divide $c$, use the unique right inverse $G$ of $F$ whose image annihilates $R^{-T}$. Indeed that hyperplane complements the kernel since the pairing is nonzero. It is independent of generator and $G'=Q^{-T}G P^{-1}$. This case uses no generator trial and no $L$.

In every marked case put $G=R L^T$ in flattened notation. Form the crossed operator
$$
 C_{ix,jy}=\sum_{u,v} F_{iu,xv}G_{yv,ju}
$$
on modes one and three. It transforms by conjugation under $g_1\otimes g_3$ for transported markings. For $z$ distinct powers $w\ge2$ prime to the characteristic (take the first $z$ eligible integers), require scalar common centralizers on mode one for $\operatorname{Tr}_3(C^w)$ and on mode three for all blocks $C_{ij}$. The latter span changes only by conjugation under a change of bases. If a source test fails go to the fallback. For each target trial solve for the first map by intertwining the powers, undo its conjugation and solve for the third map by intertwining the blocks. Each solution space must be one-dimensional to admit an invertible solution. Enumerate the invertibles, undo these two maps on the target tensor and solve for the other two via the scalar line test in §1. Check the tensor equation and **every** chosen mark, including $x,y$ separately where used. A true isomorphism determines exactly one set of target marks. All work per trial is polynomial in the length and $q$. The selection rules require no source randomness.

## 3. Why pulling back a vector works

For the row-deficient branch, sum over fixed nonzero $L,R$ satisfying the two zero kernel equations. Each pair costs $ab+cd-1$ tests and there are fewer than $q^{ab+cd}$ pairs, losing only a factor $q$. For the other marked branches we can sum over **all** choices of $R,Z$ described in §2, ignoring the procedure used to find $x$. For each nonzero $R$ there are at most $1+q^{c+d}$ possible $Z$. For fixed such $R,Z$ sum over all nonzero $L$. The equations
$$
                  FR=0,\qquad F^T L=Z
$$
again cost $ab+cd-1$ independent linear conditions, with the sole consistency check $\langle R,Z\rangle=0$. Thus the loss is at most $q(1+q^{c+d})$. This step avoids conditioning the mixing estimate on a vector chosen using the tensor.

The fraction of candidate $L$ or $R$ with respective rank below $a/2$ or $c/2$ is $q^{-\Omega_{C_0}(c^2)}$ by counting killed subspaces. With the stated losses we may afford fallback on these cases. Otherwise fix the two matrices and use coordinates making them leading rectangular identities of ranks $r,s$. Under the displayed affine equations, the only changes from the singular construction of [Higher, §4](Higher.md) are fixed right sides of the trace constraints.

In detail, the mode-one statistics have form $D_w\pi$, where $\pi$ projects onto the first $r$ coordinates. Only mode-three indices up to $s$ occur in the traced products. In these coordinates the free blocks $Z_{xy}$ have entries $F_{iu,xv}$ with $u\le r,\ v=y\le s$, and satisfy $\operatorname{tr}(\pi Z_{xy})=Z_{xy}^{\rm rhs}$ and $\sum_{x\le s} Z_{xx}=0$. Here the superscript denotes the coordinate of the fixed tensor $Z$, or zero on the deficient branch. All increments used in [Higher, §4](Higher.md) have disjoint successive supports in both indices, so lie in the homogeneous constraint space. A frequency-dependent change of coordinates on the leading $r$ indices preserves the allowed increments. Translation of the law does not affect the top mixed difference. For degree $w$ take disjoint mode-three sets of size $\lfloor s/(2w)\rfloor$ and internal mode-one sets of size $\lfloor r/(2w)\rfloor$, excluding the singleton endpoints. The same cycle estimate gives bias $q^{-\Omega_{C_0,z}(c^3)}$. Even after summing over $q^{zar}$ frequencies the $D_w$ are within $q^{-\Omega_{C_0,z}(c^3)}$ of independent uniforms in total variation.

On mode three use just the $z$ blocks $C_{i1}$ for $2\le i\le z+1$. They use $F_{i1,xv}$ with $v\le s$, absent from the $L$ constraint. They are independent uniform $c$ by $s$ matrices followed by projection onto the first $s$ coordinates, subject to one zero-trace constraint each.

For $z$ uniform $u$ by $v$ matrices $D_i$ with $v\ge u/2$ and projection $\pi$, the nonscalar commutation probability for the $D_i\pi$ is at most
$$
                    \sum_{h=1}^u q^{1+2uh+z-zvh}.
$$
Indeed commutation with $P$ implies $PD_i=D_i\pi P\iota$ for a fixed section $\iota$ of $\pi$, imposing at least $v h$ equations for geometric eigenspace defect $h$ of $P$. The extra $z$ allows trace conditioning. See [Unequal, §2](Unequal.md). Taking $z$ sufficiently large beats every required $q^{-Bc}$ even after the earlier losses. This proves the estimates for all marked branches.

## 4. A right inverse on a hyperplane

Fix an invertible kernel generator in the remaining case and use bases with $R=I$. Write $\lambda$ for the flattened identity row of length $c^2$ and $H=\ker\lambda$. Since $\lambda\lambda^T=c\ne0$, $F|_H$ is a uniform isomorphism onto the $ab$-space, and $G$ is its inverse with image in $H$. We detail the two changes to the proofs for an ordinary square inverse.

### Powers on mode one

Use the shear argument of [Higher, §3](Higher.md). Write $F=(I+X)F_0$, where $F_0$ has the same law, and $X$ has rows in mode-two positions $W$ and columns in disjoint positions $U$, each of size $\lfloor b/4\rfloor$. Then $G=G_0(I-X)$. Take $A$ to be the rows of $F_0$ with second index in $U$ and $B$ the columns of $G_0$ with second index in $W$. The rows of $A$ form a uniform independent frame of traceless arrays, since restriction identifies those rows with $H^*$. Given $A$, the columns of $B$ form a uniform independent frame in the kernel of
$$
                        \widetilde A=\begin{pmatrix}A\\ \lambda\end{pmatrix}.
$$
This follows by extending the given rows to an isomorphism on $H$.

Split mode four into a first half $J$ and complement $P$. Drop failure of full row rank of $\widetilde A_J$ once, before Fourier inversion. Unconditioned traceless rows are unrestricted uniform on $J$ because $P$ contains a diagonal position. The fixed row $\lambda_J$ is nonzero. Union bounding dependent row combinations and paying at most four for framing gives failure $q^{-\Omega(c^2)}$. The event respects mode-one basis changes. At fixed good $A_J$, $A_P$ is uniform subject to one affine trace equation per row. The good event already forces independence.

For a Fourier test of highest supported degree $w$, take the first $w$ shear differences as in [Higher, equation (2)](Higher.md). The result averaged over increments is nonnegative for each baseline, so relaxing the frame $B$ to unrestricted independent columns in $\ker\widetilde A$ costs at most a factor four. With $D$ any fixed right inverse of $\widetilde A_J$, sample
$$
                   B_P\ \text{freely},\qquad
                   B_J=Y-D\widetilde A_P B_P
$$
with $Y$ uniform in the column kernel of $\widetilde A_J$ independently. In the support notation of that proof choose **all** mode-three sets $S_i$ among the numerical indices in $J$, each of size $p=\lfloor c/(4w)\rfloor$. Choose the disjoint $P_i$ in $P$. Then every increment to $A_P$ is off the diagonal, satisfying its affine restriction. Take $|P_i|=|U_i|=|W_i|=l'=\lfloor\min(b,c)/(8w)\rfloor$. In particular $l'=\Theta_{C_0,w}(c)$. The singleton endpoints in mode one and constant size $h$ internal sets are unchanged.

On the increment cosets the products of $A$ and $B$ increments vanish by successive disjoint $S_i$ or disjoint $P_i$. The extra row of $\widetilde A_P$ is fixed. Thus $B_J$ is jointly affine on these cosets and the next $2w$ differences leave exactly the same free cycle as in that proof. For completeness, on each edge the shear flattening has $al'$ rows and at most $hl'$ columns, and the other random flattening has $(l')^2$ rows and at most $hp$ columns. Both have $\Omega_{C_0,w}(c^2)$ surplus rows. Allowing a constant nullity in the first and then projecting away at most that constant times $l'$ rows in the second, the ordered independent-list count bounds failure by $q^{-Kc^2}$ for any fixed $K$ with sufficiently large nullity allowances. The edge codimension is $O_{C_0,w,h,K}(c)$ as in [Higher, §3](Higher.md). The cycle bias before taking the $2^{3w}$-th root is bounded up to constant factors by
$$
          q^{-Kc^2}+q^{O_{C_0,w,h,K}(c)}
                   (q^{-hp^2/2}+4wq^{-\Omega_w(h^2p^2)}).
$$
Choose $K,h$ large enough to beat $q^{-za^2-c^2}$ after taking the root. Fourier inversion and restoration of the dropped event give total variation $q^{-\Omega_{C_0,z}(c^2)}$. The centralizer estimate in §3 applies.

### Blocks on mode three

Now take $A_i$ to be the first $z$ full row blocks, each of size $b$ by $c^2$, and $B$ the $(z+1)$st column block of $G$. The same conditional frame law holds with these $A_i$ stacked in $A$. Relax $B$ as above. The annihilator test of [Unequal, §3](Unequal.md) becomes
$$
         \sum_i A_i(J_i\otimes I_c)=\sum_i P_i A_i+v\lambda
$$
with $v\in k^b$. Scalar $J_i$ give the mandatory zero traces. To exclude any nonscalar tuple, first allow unrestricted $A$, charging $4q^{zb}$ to restore its traceless frame law. For fixed coefficients with maximum geometric defects $u>0$ among the $J_i$ and $v_0$ among the $P_i$, the affine right side leaves the same rank bound on each of the $c$ systems. A union bound costs
$$
     4q^{zb+b}\sum_{u\ge1,v_0\ge0}
         q^{2z+2zcu+2zbv_0-(bcu+c^2v_0)/2}
             =q^{-\Omega_{C_0,z}(c^2)}.
$$
Outside this event the selected blocks are independent uniform trace-zero matrices in the relaxed law, by linear duality. The bounded frame factor and §3 give the desired scalar centralizer estimate. This completes the proof. $\square$

## Limits

The dependence on $d-c$ is exponential. The proof needs comparable sides. No independence between the two centralizer tests is claimed. The bounds rely on the indicated prior mixing estimates and, for a full row kernel matrix with $c<d$, the single radical lemma. This is an informal argument requiring independent mathematical review.
