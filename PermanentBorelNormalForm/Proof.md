# Borel normal form and a block recursion for the row permanent
- an exact Laplace-type block recursion for the subset matrix of `PermanentAllRows.md`, Theorem 1, which locates the doubling obstruction precisely;
- a general-$n$ Borel normal form generalizing the six-row normalization: strict valuation order of coordinates, plus a Borel-fixed flat limit scheme;
- a reduction of the slice-defect criterion, in that normal form, to a single tensor-membership test;
- a proof that Liu's nonzerodivisor step can never transfer verbatim to limit kernels.

Prior art: $b_n=2^{n-1}$ is not proved for general $n$ anywhere I could find. See the companion package on slice defects for the survey.

---

## 0. Notation

- $V=K^n$ with $K$ algebraically closed. $P_n=\sum_{\sigma\in S_n}e_{\sigma(1)}\otimes\cdots\otimes e_{\sigma(n)}$, with tensor factor $i$ called row $i$. $b_n$ is the geometric Segre border rank.
- $S_J=\bigotimes_{i\in J}V^*$ is the space of multilinear forms in the rows $J\subseteq[n]$. $\operatorname{Ann}_J\subseteq S_J$ is the set of forms $f$ with $f\lrcorner P_n=0$.
- $C_J\subseteq V^{\otimes J}$ is the span of all contractions of $P_n$ by forms on the complementary rows. It is spanned by the sums of all orderings of $|J|$-subsets of labels, so $\dim C_J=\binom n{|J|}$ and $\dim S_J/\operatorname{Ann}_J=\binom n{|J|}$.
- A *border decomposition* (arc) consists of the following data over a valuation ring $R\supseteq$ (residue field $k$) with fraction field $L$: $r$ distinct $L$-points $z_s=(a_{s1},\dots,a_{sn})$ of $X=(\mathbb P^{n-1})^n$ and weights $\lambda_s\in L$, such that $T_L=\sum_s\lambda_s a_{s1}\otimes\cdots\otimes a_{sn}$ is integral and reduces to $P_n$.
- *Normalized chart*: $a_{si}=e_1+\sum_{j\ge2}u_{sij}e_j$.

---

## 1. Doubling and the natural induction

**Proposition 1.1.**
- (a) "$b_n\ge 2b_{n-1}$ for all $n\ge3$" is equivalent to the conjecture, given $b_2=2$ and $b_n\le2^{n-1}$.
- (b) If $b_n\ge 2b_{n-1}-c$ for all $n\ge7$, then $b_n\ge c+2^{n-6}(32-c)$ for $n\ge6$, using $b_6=32$.

*Proof.* (a) Doubling gives $b_n\ge2^{n-2}b_2=2^{n-1}$. Conversely, the conjecture gives $b_n=2b_{n-1}$. (b) Put $d_n=b_n-c$. Then $d_n\ge2d_{n-1}$, so $d_n\ge 2^{n-6}d_6$. $\square$

So exact doubling is not a weaker target. Any doubling inequality with additive loss $c$ costs the fraction $c/32$ of $2^{n-1}$, starting from $n=6$.

**The structure of optimal decompositions does not split in half by rows.**
- For ordinary rank, Liu's evaluation-space proof (hexagon 2611.01113, Lemma "eval") peels **two rows at a time**: $2^{n-1}=\sum_k\binom n{n-2k}$. The parity variant starts at $n-1$ rows and gives $\sum_k\binom n{n-1-2k}=2^{n-1}$.
- In the inclusion–exclusion decomposition $t^{-(n-1)}\sum_{S\subseteq\{2..n\}}(-1)^{n-1-|S|}(e_1+t e_S)^{\otimes n}$, contracting row $n$, or row $1$, with $e_n^*$ gives a border decomposition of $P_{n-1}$. Both contractions are supported on the **same** $2^{n-2}$ terms, those with $n\in S$.
- The other $2^{n-2}$ terms are invisible to every $e_n^*$-contraction. Their only role is to cancel the label-$n$-free part $T_0$ of the tensor; $T_0=0$ exactly in this decomposition.
- So the second half of a doubling proof must show that **cancelling $T_0$ costs as many terms as producing the contraction**. Theorem 2.1 below makes this precise for the subset matrix.

---

## 2. Block recursion of the subset matrix (Laplace structure)

Recall the matrix of `PermanentAllRows.md`, Theorem 1.
- Rows and columns are indexed by subsets $S,T\subseteq\{2,\dots,n\}$.
- $M=L\operatorname{diag}(\lambda)R$, where $L_{S\ell}$ is the product of the coordinates $u_{\ell,i,j}$ with the labels of $S$ placed injectively in rows $1,\dots,|S|$, and $R_{\ell T}$ places the labels of $T$ in rows $n-|T|+1,\dots,n$.
- The proof there uses only that $S$ occupies an initial segment of rows and $T$ a final segment, with any bijections. So fix the following placement:
  - if $n\in S$, put label $n$ in row 1 and the rest of $S$ increasingly in rows $2,\dots,|S|$; otherwise put $S$ increasingly in rows $1,\dots,|S|$;
  - put $T$ increasingly in the last $|T|$ rows, so label $n\in T$ sits in row $n$.

An entry is *honest* if the two row sets are disjoint ($|S|+|T|\le n$). Then it is a coefficient of $T_L$ with the anchor label $1$ in the unused rows. Otherwise it is *deep* ($|S|+|T|\ge n+1$).

**Theorem 2.1 (block recursion).** Order the rows as ($S\not\ni n$, $S\ni n$) and the columns as ($T\not\ni n$, $T\ni n$), and write
$$
M_n=\begin{pmatrix}A&B\\ C&D\end{pmatrix}.
$$
1. $B$ is the subset matrix for $n-1$ rows of the contracted decomposition $D^{(n)}=\sum_\ell(\lambda_\ell u_{\ell nn})\,a_{\ell1}\otimes\cdots\otimes a_{\ell,n-1}$. This decomposition converges to $e_n^*\lrcorner_{\text{row }n}P_n$, the permanent tensor on labels $1..n-1$ in rows $1..n-1$.
2. $C$ is the subset matrix for $n-1$ rows of $D^{(1)}=\sum_\ell(\lambda_\ell u_{\ell1n})\,a_{\ell2}\otimes\cdots\otimes a_{\ell n}$, which converges to the same permanent tensor on rows $2..n$.
3. The honest entries of $A$ are coefficients of words with no label $n$, so they tend to $0$. The honest entries of $D$ are coefficients of words with label $n$ twice, so they also tend to $0$.
4. If $B$ is invertible over $L$, then
$$
r\ \ge\ \operatorname{rank}M_n=\operatorname{rank}B+\operatorname{rank}\bigl(C-DB^{-1}A\bigr).
$$

*Proof.*
- (1) For $S\not\ni n$ and $T=T'\cup\{n\}$, the entry is $\sum_\ell\lambda_\ell u_{\ell nn}\prod_{i\le|S|}u_{\ell,i,s_i}\prod u_{\ell,\cdot,T'}$. Here $T'$ occupies the last $|T'|$ rows among $1..n-1$. This is exactly the $(n-1)$-row subset matrix of $D^{(n)}$, using labels $2..n-1$ and anchor $1$. The limit of $D^{(n)}$ is the contraction of the integral tensor $T_L$ by $e_n^*$ in row $n$.
- (2) The same argument with label $n$ in row $1$.
- (3) By definition of honest entries.
- (4) Right multiplication by $\begin{pmatrix}I&0\\-B^{-1}A&I\end{pmatrix}$ gives $\begin{pmatrix}0&B\\ C-DB^{-1}A&D\end{pmatrix}$. With $B$ invertible, its rank is $\operatorname{rank}B+\operatorname{rank}(C-DB^{-1}A)$. Finally $\operatorname{rank}M_n\le r$, since $M=L\operatorname{diag}(\lambda)R$. $\square$

**Corollary 2.2 (Theorem 1 by induction).** Assume the pole-order hypothesis of Theorem 1: $u\in t^aK[[t]]$ and $\lambda\in t^{-(n+1)a}K[[t]]$.
- Each contracted decomposition satisfies the $(n-1)$-row hypothesis, since its weights lie in $t^{-na}K[[t]]$.
- By induction, $B$ and $C$ are integral and reduce to block-unitriangular matrices, so they are invertible over $K[[t]]$.
- Grade rows by $|S|$ and columns by $|U|=n-1-|T|$. The reductions $\bar A,\bar D$ are supported where $|S|\ge|U|+2$, and $\bar B^{-1}$ is block lower triangular. So $\bar D\bar B^{-1}\bar A$ is supported where $|S|\ge|U|+4$.
- Hence $C-DB^{-1}A$ reduces to a block-unitriangular matrix, and $r\ge2^{n-2}+2^{n-2}$. $\square$

**The doubling obstruction, exactly.** For an arbitrary arc, Theorem 2.1 splits the certificate into two $(n-1)$-row certificates $B$ and $C$, one for each contraction, plus the correction $DB^{-1}A$. This correction is built from the Hankel entries of the parts of $T_L$ that vanish in the limit: $T_0$ (no label $n$) in $A$, and $T_2$ (label $n$ twice) in $D$.

Doubling holds for an arc whenever $B$ is invertible and the correction does not destroy the rank of $C$. The only way it can fail is through **poles in the deep entries of $A$ and $D$**, i.e. in the cancelling mass.

**A negative check of the bookkeeping.** One might hope that crude valuation bookkeeping in Theorem 2.1 enlarges the pole-order class. Let $a$ bound all coordinate valuations and $b\ge a$ bound those of label $n$.
- Requiring $DB^{-1}A\equiv0$ entrywise gives the sufficient condition $2v(\lambda_\ell)\ge 1-2b-(n+1)a$, in a DVR with $v(t)=1$.
- But any arc converging to $P_n$ has a weight of pole order at least $b+(n-2)a$, from the coefficient of a permutation word containing label $n$.
- The two are compatible only for $n\le4$. So this route yields nothing new for $n\ge5$. At $n=4$ it does enlarge the class (it contains all two-scale monomial arcs), but $b_4=8$ is already known.

---

## 3. A Borel normal form for general $n$ (characteristic 2 and mixed characteristic)

**Theorem 3.1.** Suppose the length-$r$ secant variety contains $[P_n]$ over a field of characteristic $0$ or $2$. Then there is a border decomposition over a valuation ring $R$ with residue field $k=\bar k$ of characteristic $2$ (fraction field of characteristic $0$ or $2$) with the following properties.
1. Every row line $[a_{si}]$ reduces to $[e_1]$. So in the normalized chart every $u_{sij}$ lies in the maximal ideal.
2. **Strict valuation order:** for every term $s$ and row $i$, $0<v(u_{si2})<v(u_{si3})<\cdots<v(u_{sin})<\infty$.
3. For every set $\Lambda$ of terms, every row $i$ and every $d$ with $|\Lambda|+d\le n$, the span $\langle a_{si}:s\in\Lambda\rangle+E_d$ reduces to $E_{|\Lambda|+d}$, where $E_d=\langle e_1,\dots,e_d\rangle$.
4. The flat limit $Z_0$ of the $r$ points (the special fibre of their scheme-theoretic closure in $X_R$) is a length-$r$ subscheme supported at the single point $p_0=([e_1],\dots,[e_1])$. It is invariant under the simultaneous upper triangular Borel subgroup $B\subset\mathrm{GL}(V)$.

*Proof.*
- **Incidence.** Over $\mathbb Z$, let $U$ be the open set of $r$-tuples of Segre points with coefficients, as in `SixRowPermanentExact.md`, such that:
  - the points are distinct;
  - the sum is nonzero;
  - every span in (3) has its expected dimension.
- **Recording map.** On $U$, record:
  - the projective sum;
  - each span $\langle a_{si}:s\in\Lambda\rangle+E_d$ in its Grassmannian;
  - the point $[Z]\in\mathrm{Hilb}_r(X)$ of the reduced $r$-point scheme.
- **Equivariance.** Each $E_d$ is $B$-stable, so the recorded spans are $B$-equivariant functions of the tuple. So is $[Z]$.
- **The closure $\Gamma$.** Let $\Gamma$ be the reduced closure over $\mathbb Z$ of the graph. It is integral, projective over tensor space and $B$-stable.
- **Nonempty fibre.** Its closed image contains the length-$r$ secant variety in every fibre, because $U$ is dense in each parameter space. If $[P_n]$ is in that secant in characteristic $0$, closedness puts its reduction mod $2$ in the image. So the geometric characteristic-$2$ fibre of $\Gamma$ over $[P_n]$ is nonempty.
- **Fixed point.** In characteristic 2, $P_n$ equals the determinant tensor, and $g\cdot P_n=\det(g)P_n$. So the fibre is $B$-stable and projective, and the Borel fixed point theorem gives a fixed point.
- **Fixed-point data.** At that point:
  - every recorded row line is the unique $B$-fixed line $[e_1]$;
  - every recorded span is the unique $B$-fixed subspace of its dimension, a standard $E_m$;
  - the recorded scheme $Z_0$ is $B$-fixed, so its support is contained in $X^B=\{p_0\}$.
- **The valuation ring.** Take a valuation ring dominating the local ring of this point in the function field of $\Gamma$ (Stacks 01J8; in equal characteristic a $k[[t]]$-arc also suffices).
  - Its generic point is an actual decomposition of a tensor whose reduction, after a unit scaling, is $P_n$.
  - The $R$-point of $\mathrm{Hilb}_r$ is the flat closure of the generic points, by uniqueness in the valuative criterion. So its special fibre is $Z_0$.
  - This gives (1), (3) and (4).
- **Proof of (2).** It is (3) with $|\Lambda|=1$. Write $a=e_1+\sum_j u_je_j$. Then $\langle a,E_k\rangle=E_k\oplus\langle\sum_{j>k}u_je_j\rangle$. This reduces to $E_{k+1}$ iff the line of $(u_{k+1},\dots,u_n)$ reduces to $[1:0:\cdots:0]$, iff $v(u_{k+1})<v(u_j)$ for all $j>k+1$. Take $k=1,\dots,n-2$. Finally $u_n\ne0$ because the expected dimension at $k=n-1$ is part of $U$. $\square$

*Remarks.*
- (2) is the general-$n$ form of the flag normalizations used in `p6six` and `p7p26`. Its key point is that $E_k$ is $B$-stable, so spans with $E_k$ may be recorded.
- It forbids, for example, straight lines $u=tc$ with equal orders. These are recovered as torus limits of the normal form.
- Recording $[Z]$ in the Hilbert scheme is what makes $Z_0$ Borel-fixed. This is used next.

---

## 4. The slice defect in Borel normal form: a single-tensor test

The companion slice-defect package (Theorem A) transfers Liu's evaluation argument to border limits. In the notation above, define for $J\subseteq[n]$
$$
\varepsilon(J)=\dim\bigl(I(Z_0)_J\lrcorner P_n\bigr),
$$
where $I(Z_0)_J$ is the set of forms in $S_J$ vanishing on the projection of $Z_0$ to the rows $J$. For self-containment, here is the inequality used.

**Theorem 4.1 (slice-defect bound).** For a chain $J_0\subset J_1\subset\dots\subset J_m$ with $|J_{j+1}|=|J_j|+2$, $|J_0|\le1$ and $|J_m|\ge n-1$,
$$
r\ \ge\ 2^{n-1}-\sum_{j<m}\varepsilon(J_j).
$$
In particular, if $\varepsilon(J)=0$ for one set $J$ of $n-3$ rows, then $r\ge2^{n-1}$.

*Proof.*
- Let $I(0)_J$ be the reduction of the saturated lattice of forms vanishing at the $r$ projected $L$-points. Then:
  - $I(0)$ is closed under multiplication;
  - it has codimension $\le r$ in each $S_J$;
  - $I(0)_J\subseteq\operatorname{Ann}_J$, since a lift contracts $T_L$ to $0$;
  - $I(0)_J\subseteq I(Z_0)_J$, by flatness.
- Put $Q=I(Z_0)\cap\operatorname{Ann}$ and $e(J)=\dim S_J/Q_J$, so $e(J)\le r$.
- For a pair $\{a,b\}\subseteq J$ and $J'=J\setminus\{a,b\}$, take $H\in\operatorname{Ann}_{\{a,b\}}$ that is nonzero at the support of $Z_0$. In Borel normal form $H=x_{a1}x_{b1}$ works. In general, Liu's pair relations have no common zero, in every characteristic.
- $H$ is a unit on $Z_0$, so multiplication by $H$ maps $S_{J'}/Q_{J'}$ into the kernel of $S_J/Q_J\to S_J/\operatorname{Ann}_J$. Its kernel is $I(Z_0)_{J'}/Q_{J'}$, of dimension $\varepsilon(J')$.
- Hence $e(J)\ge\binom n{|J|}+e(J')-\varepsilon(J')$. Iterate.
- For the last clause: $\varepsilon(J)=0$ implies $\varepsilon(J')=0$ for $J'\subseteq J$. Indeed, a form $f\in I(Z_0)_{J'}$ with $f\lrcorner P_n\neq0$ can be multiplied by a linear form in a new row, which keeps it in $I(Z_0)$ and its contraction nonzero. So take a chain inside $J$ and end with two more rows. $\square$

**Theorem 4.2 (Borel reduction of the slice criterion).** Take the normal form of Theorem 3.1 and a set $J$ of rows, $k=n-|J|$. Let
$$
P'_J=\sum_{\tau:J\to\{k+1,\dots,n\}\ \text{bijective}}\ \bigotimes_{i\in J}e_{\tau(i)}\in V^{\otimes J},
$$
the permanent of the top $|J|$ labels on the rows $J$. Then:
1. $\varepsilon(J)$ is the dimension of a $B$-submodule of $C_{J^c}\cong\Lambda^kV$.
2. $\varepsilon(J)=0$ iff $P'_J\in\langle Z_0\rangle_J:=I(Z_0)_J^{\perp}$.
3. Equivalently, $\varepsilon(J)>0$ iff $I(Z_0)_J$ contains a form $f=\sum_\tau c_\tau\prod_{i\in J}x_{i,\tau(i)}$ of content $\{k+1,\dots,n\}$ with $\sum_\tau c_\tau\ne0$. In the affine chart at $p_0$, this is the pure top-degree polynomial $\sum_\tau c_\tau\prod_{i\in J}y_{i,\tau(i)}$ vanishing on the projection of $Z_0$.

Consequently, **if $b_n<2^{n-1}$ (in characteristic 0 or 2), there is a Borel-fixed flat limit $Z_0$ of length $r<2^{n-1}$, supported at $p_0$, such that for every set $J$ of $n-3$ rows the single tensor $P'_J$ lies outside $\langle Z_0\rangle_J$.** Conversely, membership $P'_J\in\langle Z_0\rangle_J$ for one $(n-3)$-set $J$ forces $r\ge 2^{n-1}$.

*Proof.*
- **Equivariance.** $I(Z_0)$ is $B$-stable, $P_n$ is $B$-semi-invariant in characteristic 2, and contraction is equivariant. So $I(Z_0)_J\lrcorner P_n$ is a $B$-submodule of $C_{J^c}$.
- **The module $C_{J^c}$.** In characteristic 2 the symmetrization of $e_{l_1}\otimes\cdots\otimes e_{l_k}$ equals the antisymmetrization. So $C_{J^c}\cong\Lambda^kV$ $B$-equivariantly. This gives (1).
- **Eigenvectors.** A nonzero $B$-submodule contains a $B$-eigenvector (Lie–Kolchin). The $B$-eigenvectors of $\Lambda^kV$ are the multiples of $e_1\wedge\dots\wedge e_k$:
  - torus weights of distinct $e_S$ are distinct, so an eigenvector is some $e_S$;
  - the transvection $e_j\mapsto e_j+ce_i$ ($i<j$) acts on $\Lambda^kV$ as $1+cE_{ij}$, exactly, since $E_{ij}^2=0$ there, in every characteristic;
  - $E_{ij}e_S=0$ for all $i<j$ forces $S=\{1..k\}$.
- **Proof of (2).** $\varepsilon(J)=0$ iff $C_J\subseteq\langle Z_0\rangle_J$ (the identity $\varepsilon=\dim(\langle Z_0\rangle_J+C_J)-\dim\langle Z_0\rangle_J$). The intersection $\langle Z_0\rangle_J\cap C_J$ is a $B$-submodule of $C_J\cong\Lambda^{|J|}V$. The lowest-weight vector $e_{\{k+1..n\}}$, which corresponds to $P'_J$, generates $\Lambda^{|J|}V$ as a $B$-module: each operator $E_{ij}$ moves one label down, and every subset is reached. So $C_J\subseteq\langle Z_0\rangle_J$ iff $P'_J\in\langle Z_0\rangle_J$.
- **Proof of (3).** This is the weight-space dual of (2). Within content $\{k+1,\dots,n\}$, the pairing of $f$ with $P'_J$ is $\sum_\tau c_\tau$, and $I(Z_0)_J$ and $\langle Z_0\rangle_J$ are torus-graded and mutually annihilating.
- **The consequence.** Combine with Theorem 4.1 and Theorem 3.1. In the mixed-characteristic case, Theorem 4.1 is linear algebra over the valuation ring, and the flat closure of finitely many $L$-points is finite and flat (torsion-free) over $R$. $\square$

**Checks.**
- **$n=3$.** $J=\emptyset$ and $P'_\emptyset=1\in\langle Z_0\rangle_\emptyset=K$, so $b_3\ge4$ unconditionally. Correct.
- **$n=4$.** $|J|=1$, $P'_J=e_4$, and $\langle Z_0\rangle_{\{i\}}$ is a $B$-stable subspace $E_d\subseteq V$. The test reads: *some row projection of $Z_0$ spans $V$*. A hypothetical $b_4\le7$ arc would need $Z_0\subseteq\{x_{i4}=0\ \forall i\}$. This is consistent with $b_4=8$.
- **Optimal decomposition (tightness of the test, outside the normal form).** For the inclusion–exclusion arc itself, $Z_0$ is the square-free scheme $(y_{ij}-y_{i'j},\,y_j^2)$ on the small diagonal (see the slice-defect package). A top-content polynomial restricts to $(\sum_\tau c_\tau)\prod_{j>k}y_j$, which is nonzero in the square-free algebra. So the membership $P'_J\in\langle Z_0\rangle_J$ holds for every $J$, and the bound is attained. I did not determine the Borel-fixed limit that Theorem 3.1 attaches to this arc.
- **Controls.**
  - The argument needs $P_n=\det_n$, i.e. characteristic 2 on the special fibre. It says nothing about $\det_n$ in characteristic 0, which has larger border rank.
  - For the W-state, the pair relations share the support point, so Theorem 4.1 does not apply. No false conclusion follows.
  - The test is cactus-valid (see the slice-defect package), so it cannot by itself beat the cactus barrier. It reduces the conjecture to a statement about Borel-fixed smoothable limits.

---

## 5. Why Liu's step cannot transfer verbatim, and an open intermediate class

**Proposition 5.1 (limit kernels have no unit pair relation).**
- Let $\Sigma_0$ be the limit (in the Grassmannian) of the spans $\langle z_1,\dots,z_r\rangle$, so $P_n\in\Sigma_0$ and $\dim\Sigma_0=r$.
- For $J=[n]\setminus\{a,b\}$, let $\Pi^0_J$ be the limit of the spans of the projected points.
- Suppose the projected points are independent, so $\dim\Pi^0_J=r$. This holds after a negligible generic perturbation whenever $r\le n^{n-2}$.

Then for every $H\in\operatorname{Ann}_{\{a,b\}}$, multiplication by $H$ from $S_J/I(0)_J$ to $S_{[n]}/I(0)_{[n]}$ has a nonzero kernel. Equivalently $H\lrcorner\Sigma_0\subsetneq\Pi^0_J$.

*Proof.*
- $H\lrcorner P_n=0$ and $P_n\in\Sigma_0$, so $\dim H\lrcorner\Sigma_0\le r-1$.
- Contraction of the limit is contained in the limit of contractions, and $H\lrcorner\langle z_s\rangle=\langle z_{s,J}\rangle$ when $H(z_{s,ab})\neq0$. So $H\lrcorner\Sigma_0\subseteq\Pi^0_J$, which has dimension $r$.
- Dualize: $S_J/I(0)_J\cong(\Pi^0_J)^*$, and the transpose of multiplication by $H$ is $H\lrcorner$. $\square$

So the nonzerodivisor property in Liu's lemma always fails for the limit-kernel ideal. A border proof must pass to the flat limit $Z_0$ (as in Theorem 4.1) and pay the slice defect. Equivalently, it must control the non-commutation $H\lrcorner\lim\neq\lim H\lrcorner$. This is the same phenomenon as the deep-entry poles in Theorem 2.1 and the pole case of the six-row proof.

**Torus-degeneration class (open).**
- Let $\rho_\gamma(t)=\operatorname{diag}(t^{\gamma_1},\dots,t^{\gamma_n})$ act on all rows. Decompositions of the form $t^{-\Gamma}\rho_\gamma(t)\cdot w$, with $w$ fixed of rank $\le r$, are the same thing as tensors $w$ of rank $\le r$ whose lowest $\gamma$-weight part is $P_n$.
- So the class interpolates between ordinary rank ($\gamma=0$, Liu: $2^{n-1}$) and straight lines ($\gamma=(0,1,\dots,1)$, Theorem 1: $2^{n-1}$).
- For general $\gamma$, $2^{n-1}$ is open. Here $Z_0$ is the Gröbner degeneration of the points.
- The obstruction is the same in both arguments. The weight functional $h\mapsto\sum_s\alpha_sh(z_s)$ is unconstrained on low-weight polynomials that are not multi-affine. These enter both the subset matrix (deep entries above the weight diagonal once the $\gamma_j$ spread) and the slice defect.
- This is the smallest natural class strictly between known cases. It is a good next target.

---

## 6. What is new

- **Theorem 2.1** (Laplace block recursion of the subset matrix) and the resulting identification of the doubling obstruction as the Schur correction from the cancelling parts $T_0$ and $T_2$. Also the inductive proof of Theorem 1, and the negative bookkeeping check for $n\ge5$.
- **Theorem 3.1**, a general-$n$ Borel normal form:
  - strict valuation order of coordinates;
  - all flag spans standard;
  - a Borel-fixed flat limit scheme supported at one point.
  The previous six- and seven-row arguments recorded a few flags for chosen marked terms. Recording spans with the $B$-stable $E_k$, and the Hilbert point, is new here.
- **Theorem 4.2.** In the normal form, the slice defect (slice-defect package, Theorem A and Corollary B) collapses to one tensor-membership test, $P'_J\in\langle Z_0\rangle_J$, and $\varepsilon(J)$ is the dimension of a Borel submodule of $\Lambda^kV$.
- **Proposition 5.1.** The limit-kernel ideal never admits Liu's unit pair relation, so the verbatim transfer of Liu's proof is impossible.
- Proposition 1.1 and the two-row versus one-row discussion are elementary.

Prior art used:
- Liu, hexagon 2611.01113: evaluation spaces, pair relations without common zero, and Segre cactus rank $2^{n-1}$ via the complete-intersection theorem.
- `PermanentAllRows.md` Theorem 1; `SixRowPermanentExact.md` (incidence over $\mathbb Z$, Borel fixed point, valuation rings).
- Theorem A of the companion slice-defect package.
- Han 2609.09141, for context: border Waring rank, not Segre.

---

## 7. Remaining gap

The conjecture, in characteristics 0 and 2 simultaneously, follows from:

> **(Borel slice statement.)** Let $Z_0$ be a $B$-fixed flat limit of $r<2^{n-1}$ points of $(\mathbb P^{n-1})^n$, supported at $([e_1],\dots,[e_1])$, arising from a border decomposition of $P_n$ in characteristic 2. Then for some set $J$ of $n-3$ rows, every form of content $\{4,\dots,n\}$ in the rows $J$ that vanishes on $Z_0$ has coefficient sum $0$.

Weaker sufficient forms:
- the same for a smaller $J$ with the bound $2^{n-1}-\sum_{i\ge1}\binom n{n-1-j+2i}$ (slice-defect package, Corollary B);
- a defect sum $\sum\varepsilon(J_j)\le 2^{n-1}-r$ along one chain.

For the doubling route specifically, what is needed is control of $DB^{-1}A$ in Theorem 2.1, i.e. of the deep Hankel entries of the vanishing parts $T_0$ and $T_2$. For general arcs no such control is known beyond the pole-order class, and naive valuation bookkeeping provably gives nothing for $n\ge5$.

An exact "$b_n\ge2b_{n-1}$" proof is equivalent to the full conjecture (Proposition 1.1), so no shortcut exists there.

---

## 8. References

- C. Han, border Waring rank of $x_1\cdots x_n$, arXiv:2609.09141.
- Liu, tensor rank of the permanent, hexagonmath.org/2611.01113v1; five-row border rank, hexagonmath.org/2611.01116v1.
- Earlier MathProofs packages: Powers of two and the row permanent; The six-row permanent has Segre border rank 32; seven-row permanent criteria and simultaneous poles; Slice defects and the Segre border rank of the row permanent.
