# Tensor direct sums, word order and orientation: five checks on new tensor and circuit preprints

Status: Informal, for review.

Five results on algebraic complexity and tensors. Each comes from reading a new preprint against the existing minimal-border-rank, tensor-isomorphism and gate-dichotomy notes in this repository. Each is re-proved here. Where a step rests on a cited theorem, the citation is given and the status says so.

* Ganz (Hexagon 2612.04058) shows that a zero summand can turn a non-principal commuting tuple into a principal one. **(A)** A summand that carries its own slice cannot do this: on concise $1_A$-generic cubic tensors, minimal border rank is additive under direct sums. Equivalently, principality of commuting tuples is local over disjoint joint spectra.
* Doron-Arad and Mossel (arXiv:2612.22767) use two shears. **(B)** For any $A,B\in SL_2$, $\operatorname{tr}(A^2B^2)-\operatorname{tr}((AB)^2)=2-\operatorname{tr}[A,B]$. So traces of words ignore letter order exactly when $\langle A,B\rangle$ is reducible. For the two shears the defect is $(1/36)^2$. The $2\times2\times2$ pencil tensors built from the two orderings are inequivalent over $\mathbb Q$ and equivalent over $\mathbb R$.
* Pelleriti and Pokutta give shifted-Hamming bounds (Hexagon 2612.04071). **(C)** From these, a code tensor has rank $m+1$ while every flattening has nonnegative and psd rank $2^{\Omega(m)}$. Every monotone arithmetic circuit for it needs $2^{\Omega(m)}$ product gates; an unrestricted $\Sigma\Pi\Sigma$ circuit uses $m+1$.
* Le proves rank bounds $R(k,d)$ for $\Sigma^k\Pi\Sigma\Pi^d$ identities (Hexagon 2612.04124). **(D)** A monomial lift gives $R(k,d)\ge 2d(k-2)$.
* **(E)** Concise $a\times a\times a^2$ tensors form one GL-orbit, and their SL-orbits are the fibres of the flattening determinant. A tensor and its two-leg transpose are SL-equivalent iff $a\equiv0,1\pmod 4$. The Pauli tensor ($a=2$, flattening determinants $\mp4i$) is the smallest case. Matrix-coefficient pencil tests (Banica, Hexagon 2612.04165, §9) see it through partial transposition.

## Results

| # | Statement | Status |
|---|---|---|
| A1 | $K$ algebraically closed, any characteristic. $T_1,T_2$ are concise cubic tensors with $T_1\oplus T_2$ $1_A$-generic (equivalently, each $T_i$ is). Then $\underline R(T_1\oplus T_2)=n_1+n_2$ iff $\underline R(T_i)=n_i$ for both $i$. | PROVED modulo Ganz 2612.04058 Prop. 2.7, Cor. 2.6 |
| A2 | **Disjoint-support law.** A commuting tuple lies in the principal component iff each of its primary blocks (generalised joint eigenspaces) does. | PROVED modulo the same |
| A3 | Contrast: over a common support point, principality is not inherited, nor preserved by adding summands (Ganz Prop. 8.12). In the cubic minimal-border-rank problem every padding block carries its own slice, so A1 applies and padding never changes the answer. | PROVED |
| A4 | Rational inputs: minimal border rank on concise $1_A$-generic tensors reduces in polynomial time to its primary blocks over $\mathbb Q$, each supported on one Galois orbit, and after translation to nilpotent tuples. The problem is closed under AND (direct sums) and is paddable. | PROVED |
| B1 | For $A,B\in SL_2(K)$: $\operatorname{tr}(A^2B^2)-\operatorname{tr}((AB)^2)=2-\operatorname{tr}[A,B]$. | PROVED |
| B2 | The trace of every word in $A,B$ depends only on its letter counts iff $\operatorname{tr}[A,B]=2$, iff $A,B$ have a common eigenvector over $\bar K$. Words of length $\le3$ never see order. | PROVED |
| B3 | For the shears $U,V$ of arXiv:2612.22767, $\operatorname{tr}(U^2V^2)=17/9$, $\operatorname{tr}((UV)^2)=2449/1296$, and the defect is $1/1296=(1/36)^2$. Combined with the gate dichotomy: if a pair's traces are order-blind, its succinct word problem is in CH. | PROVED (dichotomy part modulo LinearGroupGateDichotomyForThreeBodyDeflections) |
| B4 | Char $\ne2$: GL-orbits of $2\times2\times2$ tensors with nonzero hyperdeterminant correspond to square classes of the hyperdeterminant. $(I,U^2V^2)$ and $(I,(UV)^2)$ have classes $-35$ and $-143$: inequivalent over $\mathbb Q$, equivalent over $K$ iff $5005\in K^{\times2}$ (so over $\mathbb R$). | PROVED (classical classification re-proved) |
| C1 | $C\subset\mathbb F_2^m$ is linear with dual distance $\ge\delta m$, and the coset $u+C$ has minimum weight $\ge\eta m$. The tensor $T(x,y,z)=\mathrm{wt}(u+x+y+z)/m-\eta$ on $C^3$ has rank exactly $m+1$. Every flattening has nonnegative rank $\ge e^{c\,\delta m\,\eta^{3/2}}$ and psd rank $\ge e^{c\,\delta m\,\eta^{3/2}/2}$. Such codes exist with constant $\delta,\eta$. | PROVED modulo Pelleriti–Pokutta Cor. 3.6 |
| C2 | Every monotone arithmetic circuit computing $f_T=\sum T(x,y,z)X_xY_yZ_z$ has $\ge e^{c\,\delta m\,\eta^{3/2}}$ product gates, i.e. $N^{\Omega(1)}$ for $N=|C|$. A $\Sigma\Pi\Sigma$ circuit uses $m+1=O(\log N)$. Nonnegative tensor rank and nonnegative border rank are both $2^{\Omega(m)}$. | PROVED modulo the separation inequality (2) in the proof of Pelleriti–Pokutta Thm 3.1 |
| D1 | **Monomial lift.** A simple minimal $\Sigma^k\Pi\Sigma$ identity of linear rank $r$ lifts to a simple minimal $\Sigma^k\Pi\Sigma\Pi^d$ identity whose factor set has transcendence degree exactly $dr$. | PROVED |
| D2 | $R(k,d)\ge 2d(k-2)$ for all $k\ge3$, $d\ge1$, in Le's Theorem 1.1. | PROVED |
| E1 | Over any field: concise $a\times a\times a^2$ tensors form one GL-orbit, and SL-orbits correspond to values of $\det F_T$. The leg swap $\sigma$ multiplies $\det F$ by $(-1)^{a(a-1)/2}$. In char $\ne2$, $T\sim_{SL}\sigma T$ iff $a\equiv0,1\pmod4$. Scalar pencils of $T$ and $\sigma T$ are always isospectral. | PROVED |
| E2 | Pauli tensor $(I,X,Y,Z)$ against $(I,X,-Y,Z)$: flattening determinants $-4i$ and $+4i$; GL- but not SL-equivalent. Over $\mathbb Q$ use $(I,X,J,Z)$, $J=iY$: determinants $\pm4$. The coefficient test $\sum\Gamma_j\otimes T_j$ with $\Gamma=(X,Y,Z)$ gives spectra $\{-3,1,1,1\}$ and $\{3,-1,-1,-1\}$. That test is a partial transpose, and the sign is the orientation $\operatorname{tr}(XYZ)=2i$. | PROVED |

---

## A. Minimal border rank is additive on $1_A$-generic direct sums

**Setting** (Ganz, Hexagon 2612.04058, §2). $K$ is algebraically closed, $O=K[[\varepsilon]]$ and $F=K((\varepsilon))$. $Z_{r,n}\subset\operatorname{End}(K^n)^r$ is the principal component: the closure of the simultaneously diagonalisable commuting $r$-tuples. Two cited facts:

* **Cor. 2.6.** $X\in Z_{r,n}$ iff there are lifts $X_k(\varepsilon)\in\operatorname{End}(O^n)$ with $X_k(0)=X_k$ that are simultaneously diagonalisable by some $g\in GL_n(F)$.
* **Prop. 2.7.** $T\in A\otimes M\otimes M^*$ with $\dim A=\dim M=n$ is concise and $1_A$-generic, and $T(\alpha)$ is invertible. Then $\underline R(T)=n$ iff a basis $X_1,\dots,X_{n-1}$ of $E(T)=T(A)T(\alpha)^{-1}$ modulo $\mathrm{Id}$ lies in $Z_{n-1,n}$. The condition does not depend on the choices.

Adding $\mathrm{Id}$ or $0$ to a tuple does not change membership: their diagonalisable lifts are $\mathrm{Id}$ and $0$. Ganz's Lemma 8.11 gives more: membership depends only on the unital algebra generated.

**Theorem A1.** Let $T_i\in A_i\otimes M_i\otimes M_i^*$, with $\dim A_i=\dim M_i=n_i$, be concise. Suppose $T=T_1\oplus T_2$ is $1_A$-generic. Then $\underline R(T)=n_1+n_2$ iff $\underline R(T_1)=n_1$ and $\underline R(T_2)=n_2$.

*Proof.* The slices of $T$ are block diagonal, so $T$ is $1_A$-generic iff both $T_i$ are, and $T$ is concise iff both are. If $\underline R(T_i)=n_i$, adding the two approximations gives $\underline R(T)\le n_1+n_2$. Conciseness gives equality.

Conversely, take $\alpha=\alpha_1+\alpha_2$ with each $T_i(\alpha_i)$ invertible. Then
$$E(T)=\{X\oplus Y: X\in E(T_1),\,Y\in E(T_2)\},$$
which contains $P=\mathrm{Id}_{M_1}\oplus0$. The tuple $\mathcal X=(P,\;X_i\oplus0,\;0\oplus Y_j)$ is a basis of $E(T)$ modulo $\mathrm{Id}$. Suppose $\mathcal X\in Z_{n-1,n}$, and take lifts as in Cor. 2.6. They are simultaneously diagonalisable over $F$, so they commute.

The characteristic polynomial $\chi$ of $P(\varepsilon)$ has coefficients in $O$, and $\chi\equiv(x-1)^{n_1}x^{n_2}\pmod\varepsilon$. By Hensel's lemma, $\chi=fg$ with $f\equiv(x-1)^{n_1}$ and $g\equiv x^{n_2}$. The resultant of $f$ and $g$ is a unit of $O$, so $af+bg=1$ for some $a,b\in O[x]$. Put $E=(bg)(P(\varepsilon))$. By Cayley–Hamilton, $E$ is an idempotent, and it is a polynomial in $P(\varepsilon)$, so it commutes with every lift. Mod $\varepsilon$, $E$ is the projector onto the generalised $1$-eigenspace of $P(0)$, which is $M_1$. So $E(0)=E_0:=\mathrm{Id}\oplus0$. Put
$$h=EE_0+(1-E)(1-E_0).$$
Then $h\equiv1\pmod\varepsilon$, so $h\in GL_n(O)$, and $Eh=hE_0$. Every $h^{-1}X_k(\varepsilon)h$ commutes with $E_0$, so it is block diagonal, and its blocks reduce to the restrictions of $X_k(0)$ to $M_1$ and $M_2$.

A commuting family of diagonalisable operators restricts to a diagonalisable commuting family on each invariant subspace, because each minimal polynomial is still split and squarefree. So the $M_1$-blocks are simultaneously diagonalisable over $F$. They lift the tuple $(\mathrm{Id},X_i,0,\dots)$, so by Cor. 2.6 $(X_i)\in Z_{n_1-1,n_1}$, and by Prop. 2.7 $\underline R(T_1)=n_1$. The same holds for $T_2$. $\square$

**Theorem A2 (disjoint-support law).** Let $\mathcal X$ be a commuting $r$-tuple on $K^n$, and let $K^n=\bigoplus_\lambda V_\lambda$ be its decomposition into generalised joint eigenspaces, one for each point $\lambda\in K^r$ of the joint spectrum. Then $\mathcal X\in Z_{r,n}$ iff $\mathcal X|_{V_\lambda}\in Z_{r,\dim V_\lambda}$ for every $\lambda$.

*Proof.* The projectors onto the $V_\lambda$ are polynomials in $\mathcal X$. Adjoining them does not change the generated unital algebra, so by Lemma 8.11 it does not change membership. With the projectors adjoined, apply the Hensel splitting of A1 one projector at a time. That gives "only if". For "if", a block-diagonal sum of simultaneously diagonalisable lifts is simultaneously diagonalisable. $\square$

**A3: why this is not in conflict with Ganz Prop. 8.12.** There, the non-principal square-zero quadruple of format $(2,2)$ becomes principal after a one-dimensional summand with zero action is added. That summand is supported at the same point (the origin) as the module, and the projector onto it is not in the generated algebra, which is local. A2 says this cannot happen across distinct support points. In tensor terms, Prop. 8.12 turns a $5\times4\times4$ datum into a cubic $5\times5\times5$ one without adding a slice. In the cubic problem, a padding block $e\otimes e\otimes e^*$ comes with its own slice $0\oplus1$. So by A1, $\underline R(T\oplus e\otimes e\otimes e^*)=n+1$ iff $\underline R(T)=n$. The reduction rule: label every padding block by a slice.

**A4: algorithmic consequences.**

1. *AND-closure.* By A1, $T_1\oplus\dots\oplus T_k$ is a yes-instance iff every $T_i$ is. Padding with unit summands gives every larger format.
2. *Primary reduction over $\mathbb Q$.* Take $T$ with rational entries. Compute $E(T)$, choose a rational combination $Z=\sum c_kX_k$ with $\deg\operatorname{minpoly}$ maximal (a random choice works), and factor its characteristic polynomial over $\mathbb Q$ in polynomial time (Lenstra–Lenstra–Lovász). Coprime factors give rational idempotents in $\mathbb Q[\mathcal X]$, which split $T$ into rational direct summands. Each summand's joint spectrum is a single Galois orbit. Over $\bar{\mathbb Q}$ such a block splits further into Galois-conjugate blocks. $Z_{r,n}$ is defined over $\mathbb Q$, so conjugate blocks are principal together. Subtracting the eigenvalue times $\mathrm{Id}$ preserves $Z_{r,n}$, so each local block becomes a commuting nilpotent tuple.

So all of the difficulty of minimal border rank on concise $1_A$-generic tensors sits in local nilpotent modules. That is where Ganz's NP-hardness via square-zero tuples lives.

---

## B. Letter order in $SL_2$ words, and $2\times2\times2$ pencils

**B1.** Write $x=\operatorname{tr}A$, $y=\operatorname{tr}B$, $z=\operatorname{tr}AB$, with $A,B\in SL_2(K)$. By Cayley–Hamilton, $A^2=xA-I$ and $B^2=yB-I$. Then
$$\operatorname{tr}(A^2B^2)=\operatorname{tr}\big((xA-I)(yB-I)\big)=xyz-x^2-y^2+2,\qquad \operatorname{tr}((AB)^2)=z^2-2 .$$
By Fricke's identity, $\operatorname{tr}[A,B]=x^2+y^2+z^2-xyz-2$. Hence
$$\operatorname{tr}(A^2B^2)-\operatorname{tr}((AB)^2)=-(x^2+y^2+z^2-xyz-4)=2-\operatorname{tr}[A,B].$$

**B2.** Two facts are used. Traces are invariant under cyclic rotation. In $SL_2$, the trace of a word equals the trace of its reversal. A word of length $\le3$ with given letter counts is a cyclic rotation of any other word with the same counts ($AB\sim BA$; $AAB\sim ABA\sim BAA$). In length 4, the counts $\{A^2,B^2\}$ give exactly two cyclic classes, $AABB$ and $ABAB$. All other count vectors give one class.

*If* $\operatorname{tr}[A,B]=2$: then $A,B$ have a common eigenvector over $\bar K$ (classical; the trace map on pairs detects reducibility). In a triangular basis, the diagonal of a word is the product of the diagonals of its letters. These commute, so the trace depends only on the letter counts.

*Only if*: B1 gives a length-4 reordering with a different trace.

**B3.** In arXiv:2612.22767 (eq. (15), Lemma A.1), $U=\begin{pmatrix}1&1/6\\0&1\end{pmatrix}$ and $V=\begin{pmatrix}1&0\\-1/6&1\end{pmatrix}$. Here $x=y=2$ and $z=2+ab$ with $ab=-1/36$, so $z=71/36$. Then
$$\operatorname{tr}(U^2V^2)=2+4ab=\tfrac{17}{9}=\tfrac{2448}{1296},\qquad \operatorname{tr}((UV)^2)=z^2-2=\tfrac{2449}{1296}.$$
The defect is $-(z-2)^2=-1/1296$, so $\operatorname{tr}[U,V]-2=(ab)^2=(1/36)^2$. There are 30 nonempty words of length $\le4$, and B2 shows that length 4 is the first length at which reordering changes a trace.

*Link to the gate dichotomy.* LinearGroupGateDichotomyForThreeBodyDeflections shows that succinct products are PSPACE-complete exactly for non-solvable linear groups, with solvable groups in CH. If traces are order-blind, then by B2 the pair is triangularisable, so $\langle A,B\rangle$ is solvable and its succinct word problem is in CH. The converse fails: the normaliser of a torus is solvable but has $\operatorname{tr}[A,B]\ne2$. So order-blindness lies strictly inside the solvable side. A PSPACE-hard $SL_2$ compilation must therefore be order-sensitive already at length 4.

**B4.** Let $T$ be a $2\times2\times2$ tensor with slices $X_1,X_2$, and put $f_T(s,t)=\det(sX_1+tX_2)$. The discriminant of $f_T$ is Cayley's hyperdeterminant up to a fixed sign. Under $(g_1,g_2,g_3)$ it is multiplied by $(\det g_1\det g_2\det g_3)^2$: the leg-1 change substitutes linearly in $(s,t)$, and legs 2 and 3 multiply $f_T$ by $\det g_2\det g_3$. So the square class of the hyperdeterminant is a GL-invariant.

*Completeness* (char $\ne2$, nonzero hyperdeterminant $D$). Then $f_T\not\equiv0$, so after a leg-1 change $X_1$ is invertible, and legs 2 and 3 give $X_1=I$, $X_2=M$. $M$ has distinct eigenvalues, so $K[M]\cong K[x]/(\chi_M)\cong K[\sqrt D]$. If $D'\equiv D$ modulo squares, then $K[M']\cong K[M]$, so $M'$ is similar to $\alpha I+\beta M$ for some $\alpha$ and some $\beta\ne0$: both are cyclic with the same characteristic polynomial. A leg-1 change takes $(I,M)$ to $(I,\alpha I+\beta M)$, and conjugation finishes.

For $M=U^2V^2$: $D=(17/9)^2-4=-35/81$. For $M=(UV)^2$: $D=(2449^2-2592^2)/1296^2=-143\cdot71^2/1296^2$. The classes $-35$ and $-143$ differ over $\mathbb Q$, and they agree over $K$ exactly when $35\cdot143=5005$ is a square in $K$. In particular the two tensors are equivalent over $\mathbb R$. So the GL-class of the pencil $(I,W)$ records only the square class of $\operatorname{tr}(W)^2-4$, and over $\mathbb C$ nothing at all. It cannot stand in for the ordered product.

---

## C. A code tensor: rank $m+1$, nonnegative rank $2^{\Omega(m)}$

**Construction.** Let $C\subset\mathbb F_2^m$ be linear of dimension $k$, with dual distance $d^\perp\ge\delta m$ (in particular $d^\perp\ge3$). Let $u+C$ have minimum weight $\ge\eta m$, and define $T(x,y,z)=\mathrm{wt}(u+x+y+z)/m-\eta$ on $C^3$. Since $\mathrm{wt}(u+C)\ge\eta m$, $T$ is entrywise in $[0,1]$.

*Existence.* Take $k=m/2$ and $\eta=\delta=1/10$; then $H(1/10)<1/2$. By Gilbert–Varshamov, some $[m,m/2]$ code has dual distance $\ge\delta m$. Every $[m,m/2]$ code has covering radius $\ge\eta m$, since $2^{m/2}\,\mathrm{Vol}(m,\eta m)<2^m$. Pick $u$ at distance $\ge\eta m$ from $C$.

**Rank.** Write $\chi_i(w)=(-1)^{w_i}$. Then
$$T=(\tfrac12-\eta)\,\mathbf 1^{\otimes3}-\tfrac1{2m}\sum_{i=1}^m\chi_i(u)\,\chi_i|_C^{\otimes3}.$$
The restricted characters $\chi_i|_C$ are pairwise distinct and nontrivial because $d^\perp\ge3$, so $\mathbf 1,\chi_1|_C,\dots,\chi_m|_C$ are linearly independent. Also $\eta<1/2$: the average weight on $u+C$ is $m/2$ (no coordinate is constant on $C$), and constant weight $m/2$ would contradict that independence. So every flattening has rank $m+1$, hence $\operatorname{rank}T=\underline R(T)=m+1$.

**Nonnegative and psd rank of flattenings (C1).** In the flattening $x\mid(y,z)$, the entry is $\mathrm{ham}(u+x,\,y+z)/m-\eta$. The row strings $u+x$ and the column strings $y+z$ are both uniform on a coset of $C$, hence $t$-wise uniform for $t=d^\perp-1$. This is the dual-distance criterion, Lemma 5.1 of Pelleriti–Pokutta. Corollary 3.6 of Pelleriti–Pokutta (Hexagon 2612.04071; shifted Hamming matrices, shift $\eta$, $d=\lfloor(d^\perp-1)/2\rfloor$) gives
$$\operatorname{rank}_+\ge e^{c_1d\eta^{3/2}}/c_2,\qquad\operatorname{rank}_{\rm psd}^2\ge e^{c_1d\eta^{3/2}}/c_2 .$$
$T$ depends only on $x+y+z$, so the same holds for all three flattenings. Nonnegative tensor rank is at least the nonnegative rank of any flattening. It equals nonnegative border rank, because nonnegative rank-one terms of a decomposition are bounded entrywise by $T$, which makes the set of such decompositions compact.

**Monotone circuits (C2).** Let a monotone circuit with $s$ product gates compute $f_T$. Homogenise it, which keeps it monotone. With no cancellation available, $f_T=\sum_{p}\ell_p q_p$, a sum over at most $s$ product gates of degree 3, where $\ell_p$ is a nonnegative linear form and $q_p$ a nonnegative quadratic form. Every monomial of $\ell_pq_p$ must be set-multilinear. So $\ell_p$ lies in one block, say $X$, and $q_p$ is $YZ$-bilinear. Grouping the terms gives $f_T=A+B+C$, where $A$, $B$, $C$ are entrywise in $[0,1]$ and have nonnegative rank $\le s_X,s_Y,s_Z$ in the flattenings $X\mid YZ$, $Y\mid XZ$, $Z\mid XY$, with $s_X+s_Y+s_Z\le s$.

The separating kernel $K=\sum_{|S|\le d}\rho^{2|S|}\chi_S(u+x+y+z)$ is symmetric in $x,y,z$. In each flattening it has the form required in inequality (2) of Pelleriti–Pokutta, with row and column strings $2d$-wise uniform. Inequality (2) gives $\mathbb E\,K\cdot A\ge-c_2\beta s_X$, and the same for $B$ and $C$, with $\beta=e^{-c_1d\eta^{3/2}}$. The identity part of (2), Example 1 of that paper with $\rho=1-\eta/2$, gives $\mathbb E\,K\cdot f_T=-\eta/2-\eta^2/8$. Hence $s\ge(\eta/2)/(c_2\beta)=2^{\Omega(m)}$. Writing $N=|C|=2^{k}$, this is $N^{\Omega(1)}$ product gates for monotone circuits, against $m+1=O(\log N)$ for the $\Sigma\Pi\Sigma$ circuit above.

This is a change of domain from $\mathbb R$ to $\mathbb R_{\ge0}$ on one explicit rational family: the ranks move from logarithmic to polynomial in the format.

---

## D. A lower bound for depth-4 identity rank

Le (Hexagon 2612.04124, Thm 1.1) proves that every simple minimal $\Sigma^k\Pi\Sigma\Pi^d$ identity over a field of characteristic $0$ has factor transcendence degree $\le R(k,d)$.

**Telescoping identity.** Let $n=k-2\ge1$ and
$$P_i=\Big(\prod_{j<i}x_j\Big)(x_i-y_i)\Big(\prod_{j>i}y_j\Big),\qquad \sum_{i=1}^nP_i+\prod_jy_j-\prod_jx_j=0 .$$
This is a $\Sigma^k\Pi\Sigma$ identity of linear rank $2n$. It is *simple* because $\prod x_j$ and $\prod y_j$ are coprime.

It is *minimal*. Fix $i$ and set $y_j=x_j$ for every $j\ne i$. Then $P_l=0$ for $l\ne i$. With $X'=\prod_{j\ne i}x_j$, the remaining terms $-\prod x_j$, $\prod y_j$ and $P_i$ become $-x_iX'$, $y_iX'$ and $(x_i-y_i)X'$. These are pairwise non-proportional, so a vanishing subsum $S$ meets $\{-\prod x,\ \prod y,\ P_i\}$ in nothing or in everything, for each $i$. Hence $S$ is empty or the whole sum.

**D1 (monomial lift).** Let $\Phi=\sum_{i\le k}\prod_j\ell_{ij}$ be simple and minimal, with linear factors spanning an $r$-dimensional space. Choose $r$ independent factors as coordinates $z_1,\dots,z_r$. Then $\Phi$ lives in $K[z]$ after a linear change of variables, which preserves simplicity and minimality. Substitute $\varphi:z_s\mapsto\prod_{t=1}^dw_{s,t}$ with fresh variables $w_{s,t}$, and write each factor $z_s$ as the $d$ linear factors $w_{s,t}$. Every other factor becomes a polynomial of degree $\le d$.

* *Minimal:* $\varphi$ is injective, since the monomials $\prod_tw_{s,t}$ are algebraically independent.
* *Simple:* let $h$ be an irreducible common factor of the $\varphi(T_i)$. The torus $\{(\lambda_{s,t}):\prod_t\lambda_{s,t}=1\}$ is connected, acts on $K[w]$ with invariant ring $K[z]$, and permutes the finitely many associate classes of factors. So $h$ is semi-invariant, i.e. a monomial times an element of $K[z]$. Since $h$ is irreducible, either $h=w_{s,t}$ or $h\in K[z]$. If $h=w_{s,t}$, then $z_s$ divides every $T_i$. If $h\in K[z]$: $K[w]$ is free, hence faithfully flat, over $K[z]$, so $hK[w]\cap K[z]=hK[z]$, and $h$ divides every $T_i$ in $K[z]$. Either way simplicity of $\Phi$ is contradicted.
* *Rank:* the factor set contains all $dr$ variables $w_{s,t}$, so its transcendence degree is exactly $dr$.

**D2.** Applying D1 to the telescoping identity gives transcendence degree $2d(k-2)$, so $R(k,d)\ge2d(k-2)$.

---

## E. Orientation in the format $a\times a\times a^2$

**E1.** Write $T=\sum_je_j\otimes T_j$ with $a\times a$ slices $T_j$, and let $F_T$ be the $a^2\times a^2$ flattening whose columns are the vectorised slices. Transport acts by $F\mapsto(A\otimes B)FC^{-\mathsf T}$, and $\det(A\otimes B)=(\det A\det B)^a$.

* *GL.* If $T$ is concise, $F_T$ is invertible, and $C$ alone acts transitively on invertible matrices. So there is one GL-orbit.
* *SL.* $\det F_T$ is SL-invariant, and $SL_{a^2}$ alone is transitive on each of its fibres. So SL-orbits correspond to values of $\det F_T$. This is the terminal case $c=ab$ of OrientedCastlingDeterminantImages.
* *Leg swap.* $\sigma T=\sum e_j\otimes T_j^{\mathsf T}$ permutes the rows of $F_T$ by $E_{pq}\leftrightarrow E_{qp}$, a product of $a(a-1)/2$ transpositions. So $\det F_{\sigma T}=(-1)^{a(a-1)/2}\det F_T$.

Hence, in characteristic $\ne2$, $T$ and $\sigma T$ are always GL-equivalent, and they are SL-equivalent iff $a\equiv0,1\pmod 4$. Every scalar pencil $\sum c_jT_j^{\mathsf T}=(\sum c_jT_j)^{\mathsf T}$ is isospectral to the corresponding pencil of $T$, so scalar spectral data never separates $T$ from $\sigma T$.

**E2: the Pauli case, $a=2$.** Take slices $(I,X,Y,Z)$. Their transposes are $(I,X,-Y,Z)$, which is also the GL-image of the original under $\mathrm{diag}(1,1,-1,1)$ on the slice leg. With row-major vectorisation, $\det F=-4i$ and $+4i$. Over $\mathbb Q$, use $J=iY=\begin{pmatrix}0&1\\-1&0\end{pmatrix}$, which gives $\det F=\pm4$.

Matrix coefficients, as in the matrix pencils $\sum A_i\otimes x_i$ of Banica (Hexagon 2612.04165, Thm 9.5 and the Pauli example after it):
$$X\otimes X+Y\otimes Y+Z\otimes Z=2\,\mathrm{SWAP}-I,\quad\text{spectrum }\{-3,1,1,1\},$$
$$X\otimes X-Y\otimes Y+Z\otimes Z=-(I\otimes Y)(2\,\mathrm{SWAP}-I)(I\otimes Y)^{-1},\quad\text{spectrum }\{3,-1,-1,-1\}.$$
The second operator is the partial transpose of the first: $\mathrm{SWAP}^{T_2}=2P_{\Phi^+}$. So matrix-coefficient tests react to $\sigma$ through partial transposition, the same mechanism as in the Peres criterion.

With the coefficients held fixed, this test is a fixed-coordinate statistic, not an SL-invariant. Under the full slice-leg action it can only re-detect $\det F$. The sign it detects is the orientation of the slice basis: $\operatorname{tr}(XYZ)=2i$, while $\operatorname{tr}(X^{\mathsf T}Y^{\mathsf T}Z^{\mathsf T})=\operatorname{tr}(ZYX)=-2i$. This is the same volume moment $A_1A_2A_3=iI$ that Banica's pencil uses.

E2 is a regression test for spectral invariants proposed for SL tensor isomorphism. It is not a reduction between GL and SL tensor isomorphism.

---

## Scope notes

* B4 (the $2\times2\times2$ pair) is not a GL-versus-SL separation; over $\mathbb R$ the two tensors are GL-equivalent. The square class of the discriminant is moreover a complete GL-invariant, so nothing finer is available to these tensors.
* In E, scalar-pencil isospectrality holds for every tensor against its two-leg transpose, not only for Pauli slices. The matrix-coefficient spectra are fixed-coordinate data.
* In A1, the field is algebraically closed of any characteristic, and $1_A$-genericity of the sum is needed (it is automatic from that of the summands). For concise tensors that are not $1_A$-generic, the statement is open (see below).
* C requires $\eta$ to be a fixed constant. The rank is exactly $m+1$ because $\eta<1/2$ is automatic.

## Open questions

1. **Beyond the minimal case.** For concise $1_A$-generic $T_1,T_2$, is $\underline R(T_1\oplus T_2)-n_1-n_2\ge\max_i(\underline R(T_i)-n_i)$? Is the excess additive? Additivity of the excess would turn the $n$ versus $n+1$ gap of ConciseUniversality into a multiplicative gap under $T^{\oplus k}$.
2. **Without $1_A$-genericity.** Does A1 hold for all concise cubic tensors?
3. **Longer words.** For irreducible pairs in $SL_2$, do distinct cyclic and reversal classes of words with equal letter counts always have distinct trace polynomials?
4. **Circuit size.** In C2, is the monotone circuit size (not only the number of product gates) superlinear in $N$, i.e. is the exponent constant $>1$ for a good choice of code?
5. **Depth 4.** Close the gap between $2d(k-2)$ and Le's tower-type $R(k,d)$. Is $R(k,d)=O(dk)$?

## Credits

* D. Ganz, *Minimal border rank of concise tensors is NP-hard in every characteristic*, Hexagon 2612.04058: Prop. 2.7, Cor. 2.6, Lemma 8.11, Prop. 8.12.
* I. Doron-Arad and E. Mossel, arXiv:2612.22767: eq. (15), Lemma A.1 (the shears $U,V$).
* N. Pelleriti and S. Pokutta, Hexagon 2612.04071: Thm 3.1 and inequality (2), Cor. 3.6, Lemma 5.1, Example 1.
* L. V. H. Le, Hexagon 2612.04124: Thm 1.1.
* T. Banica, Hexagon 2612.04165, §9.
* Classical: Fricke's trace identities; Cayley's hyperdeterminant; Gilbert–Varshamov; Lenstra–Lenstra–Lovász factoring.
* Repository notes used: ConciseMinimalBorderRankConsequences, ConciseUniversality, LinearGroupGateDichotomyForThreeBodyDeflections, GrochowCatalogueProofsVIII/OrientedCastlingDeterminantImages.
