# Slice defects and the Segre border rank of the row permanent

---

## 1. Prior-art verdict

No source proves the geometric Segre border rank of the row permanent $P_n$ for general $n$.

- **Han** (arXiv 2609.09141) proves that the *border Waring rank* of $x_1\cdots x_n$ is $2^{n-1}$ in characteristic 0, and the same for the border Waring cactus rank. His §4.2 says explicitly that the Segre border rank $\underline{R}(\mathrm{per}_n)=2^{n-1}$ is open. It also records $\underline R(\mathrm{per}_4)=8$ and $\underline R(\mathrm{per}_5)\in\{15,16\}$, both from Han–Ju–Kim.
- **Liu, ordinary rank** (hexagon 2611.01113): $R(P_n)=2^{n-1}$ for $\operatorname{char}\ne2$. The lower bound holds over every field, and the rank is strictly larger in characteristic 2 for $n\ge3$. Shortest decompositions are rigid (Glynn). Theorem "CI" in that paper also shows that the **Segre cactus rank** of $P_n$ is $2^{n-1}$, because the complete intersection $(x_i^2)$ has $C=2^n/2$.
- **Liu, five rows** (hexagon 2611.01116): $b_5=16$ in characteristics 0 and 2. The method is a $\mathbb Z$-incidence of compatible limit spans, a char-2 Borel fixed point and Boolean certificates.
- **Han–Song** (arXiv 2608.09708): $R(P_5)=16$ in characteristic 0. Their Prop. "brk_large_d" gives $\underline R(P_n)\ge\binom n{\lfloor n/2\rfloor}+1$ over $\mathbb C$.
- **Han–Ju–Kim** (arXiv 2503.12032): $b_4=8$, $b_5\ge15$, $b_6\ge29$, $b_7\ge55$ in characteristic 0, from recursive Koszul flattenings.
- MathWorld "Border Rank" and "Permanent" (updated 2026-12-09) list only the $n=5$ Segre value.
- Our own packages give: the pole-order class (`pnrows`); $b_6=32$ (`p6six`); $60\le b_7\le64$; $\liminf n^{1/4}b_n/2^n>0.5761$ (`pextb26`); the matched-pair conditional result (`pcuts26`).

## 2. Table of lower-bound techniques for $P_n$

| Technique | Best general-$n$ bound | Why it stalls |
|---|---|---|
| Single matrix flattening | $\binom n{\lfloor n/2\rfloor}\sim 2^n\sqrt{2/(\pi n)}$ | The flattening rank of $P_n$ is $\binom nk$. |
| Flattening $+1$ (Han–Song Prop.) | $\binom n{\lfloor n/2\rfloor}+1$ (over $\mathbb C$) | It only excludes equality with the flattening rank. |
| Recursive / higher Koszul flattenings (HJK) | computational, $n\le7$ (29, 55) | Simple-tensor rank is $\prod\binom{d_i-1}{p_i}$, and the per$_n$ matrix is not of full rank. |
| Exterior groups with label blocks (`pme26`, `pextb26`) | $\Theta(2^n/n^{1/4})$, constant $>0.5761$ | Width-independent cap: quotient $\le\binom n{\lfloor n/2\rfloor}\prod_i C\sqrt{a_i+1}$ and $\le 2^A\binom n{\lfloor n/2\rfloor}$ (`pme26`). |
| Row grouping (`pnrows`) | $b_n\ge\binom nk+b_k+b_{n-k}-2$, $b_n^{1/n}\to2$ | Additive, so no exact doubling. |
| Han's staircase Young flattening, read as a Segre flattening | $b_n\ge 2^{\binom n2}/\rho_n$ (§4) | $\rho_n>2^{\binom{n-1}2}$ already at $n=4$. The bound is exact only if $\rho_n<2^{\binom n2}/(2^{n-1}-1)$. Unknown for $n=5$ (needs $\rho_5\le68$, known $\rho_5\le96$). |
| Liu evaluation spaces (ordinary rank, cactus) | $2^{n-1}$ for rank and Segre cactus rank | Needs the pair relations exactly in the ideal of the points, which fails for border limits. Transferred here with a defect term (§3). |
| Pole-order Laurent class (`pnrows` Thm 1) | exact $2^{n-1}$ in that class | Overlapping-row entries of the subset matrix lose integrality. |
| Matched pairs (`pcuts26`) | exact $2^{n-1}$ if $\lfloor n/2\rfloor-2$ pairs keep generic rank $\binom n2$; unconditional $b_5=16$ | Generic pair flattening rank can jump. |
| Incidence over $\mathbb Z$ + char-2 Borel point + certificates (Liu five rows; `p6six`; `p7p26`) | exact for $n=5,6$; $60\le b_7$ | Needs finite certificates for each $n$. |
| Border apolarity, fixed-ideal theorem (BB 1910.01944, CHL 1911.03515, BB 2601.19558) | framework only | Weak border apolarity is subject to the cactus barrier (BB 2601.19558; Buczyński 2602.11309). |
| Cactus barrier (Buczyński 2602.11309, Thm "determinantal cacti for smooth") | — | Every linear rank method bounds the **Segre border cactus rank**. Flattenings can reach $2^{n-1}$ only if that rank is $2^{n-1}$, which is open. The Segre cactus rank is $2^{n-1}$ (Liu). |
| Beyond-cactus nonlinear equations (tangency / Kronecker–Koszul, arXiv 2602.12762) | not yet applied to $P_n$ | — |
| Lovitz 2610.08504 (linear flattening barrier $2m-1$ on $m\times m\times m$); EGOW-type barriers | no obstruction | For $P_n$ in $(K^n)^{\otimes n}$ the ambient barriers are far above $2^{n-1}$. The binding obstruction is the cactus one. |

## 3. Main theorem: the evaluation argument for border limits

**Setting.** Let $K$ be algebraically closed, of any characteristic. Let $S=\bigotimes_{i=1}^n\mathrm{Sym}(V_i^*)$ with $V_i=K^n$, the multigraded Cox ring of $X=(\mathbb P^{n-1})^n$. For $J\subseteq[n]$ write $S_J$ for the multidegree-$1_J$ part, the multilinear forms in the rows of $J$.

Suppose $\underline R(P_n)\le r$. By curve selection there is a DVR $R\supseteq K$ with fraction field $L$ (after a finite extension) and the following data:
- distinct points $p_1,\dots,p_{r'}\in X(L)$ with $r'\le r$;
- weights $\lambda_s\in L$ such that $T_L=\sum_s\lambda_s\,p_s$ is integral and reduces to $P_n$.

Let $Z\subset X_R$ be the scheme-theoretic closure of $\{p_s\}$. It is flat and finite of degree $r'$ over $R$. Let $Z_0$ be its special fibre, the *limit scheme*, of length $r'$. For each $J$, let $I(0)_J\subseteq S_J$ be the reduction of the saturated lattice $I(Z_L)_J\cap S_J\otimes R$. Let $I(Z_0)_J=\ker(S_J\to H^0(\mathcal O_{Z_0}(1_J)))$.

Write $\Sigma_J\subseteq\bigotimes_{i\in J}V_i$ for the span of all contractions of $P_n$ by forms on the complementary rows. It is spanned by the sums of all orderings of $|J|$-subsets of labels, and $\dim\Sigma_J=\binom n{|J|}$. Let $\langle Z_0\rangle_J=I(Z_0)_J^{\perp}$.

**Definition (slice defect).** $\varepsilon(J)=\dim\bigl(I(Z_0)_J\lrcorner P_n\bigr)=\dim(\langle Z_0\rangle_J+\Sigma_J)-\dim\langle Z_0\rangle_J$.

So $\varepsilon(J)=0$ exactly when every $J$-slice of $P_n$ lies in the multilinear span of the limit scheme projected to the rows $J$.

**Theorem A.** Let $J_0\subset J_1\subset\cdots\subset J_m$ be subsets of $[n]$ with $|J_j|=|J_{j-1}|+2$, $|J_0|\le1$ and $|J_m|\ge n-1$. Then
$$
r\ \ge\ 2^{n-1}-\sum_{j=0}^{m-1}\varepsilon(J_j).
$$

**Corollary B (three-row slice criterion).** Suppose that for some set $K$ of three rows, every slice of $P_n$ obtained by contracting the rows in $K$ lies in the multilinear span of the limit scheme projected to the other $n-3$ rows. Then $r\ge2^{n-1}$. Equivalently: in any border decomposition of length $<2^{n-1}$, for **every** set $J$ of $n-3$ rows, some multilinear form in the rows $J$ vanishes on the limit scheme but does not annihilate $P_n$.

More generally, if $\varepsilon(J)=0$ for a set with $|J|=n-3-j$, then
$$
r\ge 2^{n-1}-\sum_{i\ge1}\binom n{n-1-j+2i}.
$$
For $j=1$ this is $2^{n-1}-1$, and for $j=2$ it is $2^{n-1}-n$.

**Corollary C.** If $P_n\in\langle Z_0\rangle$, i.e. $\varepsilon([n])=0$, then $r\ge2^{n-1}$. This is the border form of Liu's Segre cactus bound.

**Proof of Theorem A.**

*(a) The limit ideal.* $I(0)=\bigoplus_J I(0)_J$ is closed under multiplication by $S$, since products of lifts are lifts. It has codimension at most $r'\le r$ in each degree, because the codimension equals that of the evaluation kernel at $r'$ points.

*(b) $I(0)_J\subseteq\mathrm{Ann}(P_n)_J$.* A lift $\tilde f\in I(Z_L)_J$ vanishes at the $J$-projections of all $p_s$. So $\tilde f\lrcorner T_L=\sum_s\lambda_s\tilde f(p_{s,J})\,p_{s,J^c}=0$, and reducing gives $f\lrcorner P_n=0$.

*(c) $I(0)_J\subseteq I(Z_0)_J$.* A lift vanishes on $Z_L$. Since $Z$ is flat, $\mathcal O_Z$ has no $t$-torsion, so the lift vanishes on $Z$ and hence on $Z_0$.

*(d) A unit pair relation.* For a pair of rows $\{a,b\}$, the space $\mathrm{Ann}(P_n)_{\{a,b\}}$ contains $x_iy_i$ and $x_iy_j-x_jy_i$. These have no common zero on $\mathbb P^{n-1}\times\mathbb P^{n-1}$ in any characteristic (Liu 2611.01113, proof of Thm 2): the exchange forms make the two points proportional, and then some $x_iy_i\ne0$. The support of $Z_0$ is finite and $K$ is infinite, so some $H$ in this space is nonzero at every support point. Then $H$ is a unit on the Artinian scheme $Z_0$. Hence $Hf\in I(Z_0)$ implies $f\in I(Z_0)$.

*(e) The chain.* Put $Q=I(Z_0)\cap\mathrm{Ann}(P_n)$, an ideal containing $I(0)$, and $e(J)=\dim(S/Q)_J$.
- By (a), $e(J)\le r$ for every $J$.
- $(S/Q)_J$ surjects onto $(S/\mathrm{Ann}P_n)_J$, which has dimension $\binom n{|J|}$.
- Take $J'=J\setminus\{a,b\}$ with $H$ as in (d). Multiplication by $H$ maps $(S/Q)_{J'}$ into the kernel of that surjection, because $(Hf)\lrcorner P_n=f\lrcorner(H\lrcorner P_n)=0$.
- The kernel of multiplication by $H$ is $\{f:Hf\in Q\}/Q_{J'}$. Since $Hf\in\mathrm{Ann}$ automatically, $Hf\in Q$ iff $Hf\in I(Z_0)$, iff $f\in I(Z_0)$ by (d). So the kernel is $I(Z_0)_{J'}/Q_{J'}\cong I(Z_0)_{J'}\lrcorner P_n$, of dimension $\varepsilon(J')$.

Therefore $e(J)\ge\binom n{|J|}+e(J')-\varepsilon(J')$. Also $e(J_0)\ge\binom n{|J_0|}$, and $\varepsilon(\emptyset)=0$. Iterating up the chain,
$$
r\ \ge\ e(J_m)\ \ge\ \sum_{j}\binom n{|J_j|}-\sum_{j<m}\varepsilon(J_j).
$$
The sizes $|J_j|$ run over all integers $\le|J_m|$ of the parity of $|J_m|\in\{n-1,n\}$, so $\sum_j\binom n{|J_j|}=2^{n-1}$. $\square$

**Proof of Corollary B.** Let $\mathcal B=\{J:\varepsilon(J)>0\}$. It is closed under supersets. Indeed, if $f\in I(Z_0)_J$ and $f\lrcorner P_n\ne0$, then for a row $c\notin J$ some linear form $g$ in row $c$ has $g\lrcorner(f\lrcorner P_n)\ne0$, and $fg\in I(Z_0)$. So if $\varepsilon(J)=0$, then $\varepsilon$ vanishes on every subset of $J$.

For $|J|=n-3$, take a chain inside $J$ that starts at $\emptyset$ or a singleton (according to the parity of $n-3$) and ends at $J_{m-1}=J$. Then set $J_m=J\cup\{\text{two rows}\}$, of size $n-1$. Theorem A gives $r\ge2^{n-1}$.

For the general statement, end at $|J_m|=n-1-j$ and drop the missing binomials. Corollary C is the case $J=[n]$, since $\varepsilon([n])=0$ forces $\varepsilon\equiv0$. $\square$

**Checks against known values and controls.**

- **$n=3$.** Take $J_0=\emptyset$ and $J_1$ a pair. The only defect is $\varepsilon(\emptyset)=0$, so Theorem A gives $b_3\ge4$ **unconditionally**, which is correct. Directly: $I(0)_{ab}\subseteq\mathrm{Ann}_{ab}\cap I(Z_0)_{ab}$ and $H\in\mathrm{Ann}_{ab}\setminus I(Z_0)_{ab}$, so the codimension of $I(0)_{ab}$ is at least $3+1$.
- **$n=4$.** The criterion reads: if the limit points in some row span $K^4$, then $r\ge8$. This is consistent with $b_4=8$.
- **$n=5$.** The criterion reads: if the projected limit scheme on some two rows spans all ten tensors $e_i\otimes e_j+e_j\otimes e_i$ with $i<j$, then $r\ge16$. This is consistent with $b_5=16$.
- **Optimal inclusion–exclusion decomposition.** Its limit scheme is the square-free scheme $\{x_2^2=\cdots=x_n^2=0\}$ on the small diagonal at $e_1^{\otimes n}$. This scheme spans $P_n$, so $\varepsilon\equiv0$ and the bound is tight. The cruder Hilbert-function defect $\delta(J)=\operatorname{codim}I(0)_J-h_{Z_0}(1_J)$ is positive here (for $n=4$, $\delta=1$), so $\varepsilon$ is the right defect.
- **W-state control** (border rank 2, rank $n$). Its pair relations $y_1y_2$ and $x_1y_2-y_1x_2$ have the common zero $[1{:}0]^2$, which is exactly the support of its limit scheme. Step (d) fails, so the argument correctly does not apply.
- **Characteristic.** Every step is characteristic-free, and the upper bound $2^{n-1}$ holds over every field, so no characteristic conflicts with the statement.
- **Cactus.** Steps (a) through (e) use only $T_L\in\langle Z_L\rangle$, never that the points are reduced. So **Theorem A also holds for border cactus decompositions**, i.e. for limits of length-$r$ schemes whose spans contain $T$. It is therefore subject to the cactus barrier. A proof that $\varepsilon$ vanishes on some $(n-3)$-set must either use that the points are rank one and smoothable, or prove the stronger statement that the Segre border cactus rank of $P_n$ is $2^{n-1}$.

**What is new.**
- Liu proved the evaluation inequality for honest decompositions and for schemes that span $P_n$, i.e. rank and cactus rank.
- Liu's five-row paper and border apolarity (BB) record the limit spans $W_J=I(0)_J^\perp$. They do not pair them with the flat limit scheme $Z_0$.
- The combination here is new as far as I can find:
  - the ideal $Q=I(Z_0)\cap\mathrm{Ann}(P_n)$;
  - the exact identification of the loss as the slice defect $\varepsilon$;
  - the superset-closure argument that reduces everything to one $(n-3)$-row slice condition;
  - the observation that the method is cactus-valid.
- Corollary B weakens the hypothesis of Corollary C (Liu: $P_n$ in the span of the limit scheme, a statement about all $n$ rows) to a statement about $n-3$ rows.

## 4. Transfer of Han's Young flattening to Segre (partial, with obstruction)

Han's map is $\Psi(z)=\Phi^{-1}\circ\mathscr C_{\tilde\lambda}\circ z^{\wedge}|_{\mathbb S_\lambda V}$ with $\lambda=(n-1,\dots,1)$. It is linear on all of $V^{\otimes n}$, and $\Psi(P_n)$ has full rank $2^{\binom n2}$ (proved via the determinant mod 2). Hence, for the Segre border rank,
$$
b_n\ \ge\ \Bigl\lceil 2^{\binom n2}/\rho_n\Bigr\rceil,\qquad \rho_n:=\max\{\operatorname{rank}\Psi(v_1\otimes\cdots\otimes v_n)\}.
$$

**Proposition D.**
1. $\rho_n=\operatorname{rank}\Psi(e_{\sigma(1)}\otimes\cdots\otimes e_{\sigma(n)})$ for any permutation $\sigma$.
2. $\rho_n=\dim\operatorname{span}_{u}\prod_{j=1}^{n-1}\Delta_j(e_j,u_1,\dots,u_{j-1})$. Here $\Delta_j$ is the $j\times j$ minor on rows $1..j$ of a generic $(n-1)\times n$ matrix $X$, evaluated on the listed column vectors.
3. $2^{\binom{n-1}2}\le\rho_n\le\prod_{i=0}^{n-2}\binom{n-1}{i}$.
4. $\rho_3=2$ and $\rho_4=9$. Hence $b_3\ge4$ and $b_4\ge\lceil 64/9\rceil=8$, so this flattening alone reproves $b_4=8$.

*Proof.*
- (1) $\Psi$ is $\mathrm{GL}(V)$-equivariant, generic $n$-tuples are ordered bases, and $\mathrm{GL}$ acts transitively on ordered bases. Rank is lower semicontinuous, so its maximum is attained on this open set.
- (2) In characteristic 0, $\Phi^{-1}\mathscr C_{\tilde\lambda}$ is a nonzero multiple of the isotypic projection $W_\lambda\to\mathbb S_\lambda$, because $\mathbb S_{\tilde\lambda}$ has multiplicity one in $W_{\tilde\lambda}=\Lambda^n\otimes W_\lambda$ (Han's Pieri argument). The product-of-initial-minors map $\mu:W_\lambda\to K[X]$ realizes that projection. $\mathbb S_\lambda$ is spanned by the flag tensors $\bigotimes_j F_j$ with $F_j=u_1\wedge\dots\wedge u_j$, and $z^{\wedge}$ sends such a tensor to $\det(v_n,F_{n-1})\bigotimes_{j<n}(v_j\wedge F_{j-1})$. The scalar factor is nonzero on a dense set.
- (3) The lower bound is semicontinuity at the symmetric point $v^{\otimes n}$, where Han gives $2^{\binom{n-1}2}$. The upper bound is $\dim\bigotimes_{j<n}(e_j\wedge\Lambda^{j-1}V)$.
- (4) For $n=4$, the span of $(e_2\wedge u)\otimes(e_3\wedge u\wedge w)$ is all of $(V/e_2)\otimes\Lambda^2(V/e_3)$, which has dimension 9. This is checked by polarization on basis vectors. The nine products $X_{11}\Delta_2(2,\alpha)\Delta_3(3,\beta,\gamma)$ have distinct torus weights except one pair. That pair is independent by the Plücker relation $\Delta_2(1,2)\Delta_3(2,3,4)=\Delta_2(2,3)\Delta_3(1,2,4)-\Delta_2(2,4)\Delta_3(1,2,3)$. $\square$

**Obstruction.** The transfer is exact at $n$ only if $\rho_n<2^{\binom n2}/(2^{n-1}-1)$. For $n=5$ this means $\rho_5\le68$, with $2^{6}=64\le\rho_5\le96$ known. Deciding this is a finite computation that I did not run: the rank of the span of the $u$-polarizations of
$$
X_{11}\,\Delta_2(e_2,u_1)\,\Delta_3(e_3,u_1,u_2)\,\Delta_4(e_4,u_1,u_2,u_3)
$$
inside $\mathbb S_{(4,3,2,1)}K^5$, of dimension 1024, by elimination weight space by weight space. If $\rho_5\le68$, this gives a flattening proof of $b_5=16$ in characteristic 0. Asymptotically, $\log\prod_i\binom{n-1}i\sim n^2/2$ against $\log 2^{\binom{n-1}2}\sim n^2(\ln2)/2$. So unless $\rho_n$ stays near its lower end, the transfer bound becomes trivial for large $n$. By the cactus barrier it can succeed for all $n$ only if the Segre border cactus rank of $P_n$ is $2^{n-1}$.

## 5. Remaining gap

The conjecture follows from either of two statements.
1. **(Slice statement.)** In every border decomposition of $P_n$, there is a set $J$ of $n-3$ rows such that every $J$-slice of $P_n$ lies in the multilinear span of the flat limit scheme projected to $J$. Weaker forms also suffice:
   - a chain with total defect $\sum\varepsilon(J_j)$ at most $2^{n-1}-r$;
   - $\varepsilon(J)=0$ for an $(n-4)$-set, which gives $\ge2^{n-1}-1$.
2. **(Cactus statement, needed for any flattening proof.)** The Segre border cactus rank of $P_n$ is $2^{n-1}$.

Theorem A shows that any shorter decomposition must have a positive slice defect along every $(n-3)$-row set. No unconditional control of $\varepsilon$ is known beyond $\varepsilon(\emptyset)=0$, which gives $n=3$.


## 6. References

- C. Han, border Waring rank of $x_1\cdots x_n$, arXiv:2609.09141.
- C. Han, H. Ju, Y. Kim, recursive Koszul flattenings, arXiv:2503.12032.
- Han–Song, rank of the $5\times5$ permanent tensor, arXiv:2608.09708.
- W. Buczyńska, J. Buczyński, border apolarity, arXiv:1910.01944; apolarity for border cactus decompositions, arXiv:2601.19558.
- A. Conner, A. Harper, J. M. Landsberg, border apolarity for matrix multiplication, arXiv:1911.03515.
- J. Buczyński, cactus barriers, arXiv:2602.11309.
- Tangency flattenings beyond cactus, arXiv:2602.12762.
- B. Lovitz, beyond the linear flattening barrier, arXiv:2610.08504.
- Border rank of GL(V)-invariant tensors, arXiv:2508.17845.
- Liu, tensor rank of the permanent, hexagonmath.org/2611.01113v1; five-row border rank, hexagonmath.org/2611.01116v1; border Waring rank of powers of a square-free monomial, hexagonmath.org/2611.01115v1.
