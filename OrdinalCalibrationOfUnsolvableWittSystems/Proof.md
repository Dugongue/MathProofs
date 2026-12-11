# Ordinal calibration of unsolvable Witt systems: proofs

Status: informal, not independently audited.

## 0. Setting and conventions

$W(\mathbb Z)$ is the ring of big Witt vectors, identified through the ghost map with the set $D\subseteq\mathbb Z^{\mathbb N_{\ge1}}$ of integer sequences satisfying Dwork's congruences
$$a_n\equiv a_{n/\ell}\pmod{\ell^{v_\ell(n)}}\qquad(\ell\text{ prime},\ \ell\mid n),\tag{D}$$
with coordinatewise $+,\cdot$, $(F_2a)_n=a_{2n}$ and $(V_2a)_n=2a_{n/2}$ for even $n$, $0$ for odd $n$ (companion package DiophantineProblemsOverWittVectors, §0). In second-order arithmetic an element of $W(\mathbb Z)$ is a set coding a sequence in $D$; (D) is $\Pi^0_1$. "The system $\Phi$ is solvable in $W(\mathbb Z)$" is the $\Sigma^1_1$ formula "there are sequences in $D$ satisfying every ghost coordinate of every equation". All theorems below are about this formalization. (The passage to Witt coordinates is Dwork's lemma; its proof is a finitary congruence computation at each index and can be carried out in $\mathrm{RCA}_0$ by $\Sigma^0_1$-induction on $n$. We use only the ghost formalization, so nothing depends on this remark.)

$F=F_2$, $E=V_2(1)$, $v=v_2$. For $Y\in D$ and $k\ge1$, $\delta_k(Y)=(y_{2^k}-y_{2^{k-1}})/2^k\in\mathbb Z$.

A *tree* is a set $S\subseteq\mathbb N^{<\mathbb N}$ closed under initial segments. For a primitive recursive tree $S$ let $\mathrm{Succ}_S(a,b)$ be: $a=\langle\sigma\rangle$, $b=\langle\sigma^\frown j\rangle$ for some $j$, and $\sigma^\frown j\in S$; here $\langle\cdot\rangle: \mathbb N^{<\mathbb N}\to\mathbb N$ is a fixed primitive recursive bijection with $\langle\emptyset\rangle=0$. By the MRDP theorem, formalized in elementary arithmetic EA (Gaifman–Dimitracopoulos), there is $P_S\in\mathbb Z[a,b,c_1,\dots,c_m]$ with
$$\mathrm{EA}\vdash\forall a,b\in\mathbb Z\ \big(\mathrm{Succ}_S(a,b)\leftrightarrow\exists c\in\mathbb Z^m\ P_S(a,b,c)=0\big).\tag{1}$$

## 1. The system and its provable correctness

Let $D_S\ge\deg P_S$ and $Q_S(N,A,B,C)=(2N)^{D_S}P_S(A/N,\,B/(2N),\,C_1/N,\dots,C_m/N)\in\mathbb Z[N,A,B,C]$. The system $\Psi_S$ in the unknowns $N,Y,X_1,\dots,X_m$ is
$$F(N)=2N,\quad (E-2)(N-2)=0,\quad (E-2)(FY-Y)=0,\quad Q_S\big(N,FY-Y,F^2Y-FY,FX_1-X_1,\dots,FX_m-X_m\big)=0 .$$
It is the system of the companion package plus the root equation $(E-2)(FY-Y)=0$, which says $y_{2n}=y_n$ for odd $n$, in particular $\delta_1(Y)=0$.

**Theorem 1.1.** For every primitive recursive tree $S$,
$$\mathrm{RCA}_0\vdash\ \big(S\text{ has an infinite path}\ \leftrightarrow\ \Psi_S\text{ is solvable in }W(\mathbb Z)\big),$$
and from a solution a path is $\Delta^0_1$-definable, and conversely.

*Proof.* We follow the companion proof and check that each step uses only $\Delta^0_1$-comprehension, $\Sigma^0_1$-induction and (1).

*Scaling element.* Suppose $N\in D$ satisfies the first two equations. At odd $n$, $E_n-2=-2$, so $N_n=2$. The formula $\forall n\le t\ (N_n=2^{v(n)+1})$ is $\Delta^0_1$ in $N$; induction on $t$ using $N_{2n}=2N_n$ proves it for all $t$. Conversely the sequence $2^{v(n)+1}$ exists by $\Delta^0_1$-comprehension and satisfies (D) (a congruence check at each index).

*Soundness.* Let $(N,Y,X)$ be a solution. The functions $k\mapsto\delta_k(Y)$, $k\mapsto\delta_k(X_l)$ exist by $\Delta^0_1$-comprehension; they are integers by (D) at $n=2^k$. At $n=2^{k-1}$ we have $(FY-Y)_n=N_n\delta_k(Y)$, $(F^2Y-FY)_n=2N_n\delta_{k+1}(Y)$, $(FX_l-X_l)_n=N_n\delta_k(X_l)$, so the last equation at $n$ reads $(2N_n)^{D_S}P_S(\delta_k(Y),\delta_{k+1}(Y),\delta_k(X))=0$ with $N_n\ne0$. Hence $P_S(\delta_k(Y),\delta_{k+1}(Y),\delta_k(X))=0$, and by (1), $\mathrm{Succ}_S(\delta_k(Y),\delta_{k+1}(Y))$ for all $k\ge1$. Let $\sigma_k$ be the sequence with code $\delta_k(Y)$. The root equation gives $\sigma_1=\emptyset$; $\Sigma^0_0$-induction (in the parameter $Y$) gives $|\sigma_k|=k-1$, $\sigma_k\in S$ and $\sigma_k\sqsubseteq\sigma_{k+1}$. Put $\alpha(i)=\sigma_{i+2}(i)$, a $\Delta^0_1$ definition. Then $\alpha\restriction i=\sigma_{i+1}\in S$ for every $i$.

*Completeness.* Let $\alpha$ be a path. Put $d_k=\langle\alpha\restriction(k-1)\rangle$ and let $c(k)\in\mathbb Z^m$ be the least (in a fixed primitive recursive enumeration of $\mathbb Z^m$) tuple with $P_S(d_k,d_{k+1},c(k))=0$. It exists by (1), and the least one exists by the $\Sigma^0_0$ least-number principle relative to $\alpha$; $k\mapsto c(k)$ is total and $\Delta^0_1$ in $\alpha$, so it exists. Define $f(0)=0$, $f(k)=f(k-1)+2^kd_k$ and $g_l(0)=0$, $g_l(k)=g_l(k-1)+2^kc_l(k)$ by primitive recursion, and $y_n=f(v(n))$, $(x_l)_n=g_l(v(n))$. Since $d_1=\langle\emptyset\rangle=0$, $y_{2n}=y_n$ for odd $n$. (D) holds (for odd $\ell$ both coordinates coincide; for $\ell=2$ the difference is $2^{v(n)}d_{v(n)}$ resp. $2^{v(n)}c_l(v(n))$). At every index $n$, with $v=v(n)$, the last equation equals $(2^{v+2})^{D_S}P_S(d_{v+1},d_{v+2},c(v+1))=0$. Each verification is a universally quantified $\Delta^0_0$ statement about the defined sequences, proved by computation. $\square$

**Size.** $\Psi_S$ has $m+2$ unknowns and four equations, the last of degree $D_S+O(1)$ in the unknowns, where $m$ and $D_S$ are the number of unknowns and the degree of an integer Diophantine representation of $\mathrm{Succ}_S$. Matiyasevich's nine-unknowns theorem (in the exposition of J. P. Jones, Universal Diophantine equation, J. Symbolic Logic 47 (1982); not re-opened here, so this bound is labelled "modulo that theorem") gives a representation over $\mathbb N$ with nine unknowns of the c.e. set $\{\pi(a,b):\mathrm{Succ}_S(a,b)\}$; writing each natural unknown and $a,b$ as sums of four integer squares and summing squares of equations gives $m\le44$, so at most 46 Witt unknowns.

## 2. Fixed systems unprovable in strong subsystems

For a primitive recursive linear order $\prec$ let $S_\prec$ be the tree of finite strictly $\prec$-descending sequences, and for a primitive recursive quasi-order $(Q,\le)$ let $B_Q$ be the tree of finite *bad* sequences ($q_0,\dots,q_k$ with $q_i\not\le q_j$ for all $i<j$).

**Lemma 2.1.** $\mathrm{RCA}_0$ proves: $S_\prec$ has no path $\leftrightarrow$ $\prec$ is well-ordered ("no infinite descending sequence"); $B_Q$ has no path $\leftrightarrow$ $Q$ is a well-quasi-order ("every infinite sequence has $i<j$ with $q_i\le q_j$").

*Proof.* A path is literally an infinite descending (resp. bad) sequence, and conversely. $\square$

The form "every nonempty set has a least element" is equivalent to "no infinite descending sequence" over $\mathrm{RCA}_0$: the range of a descending sequence has no least element, and from a set with no least element a descending sequence is defined by primitive recursion (take the element of least code below the previous one).

**Theorem 2.2.** Let $\mathcal T_0$ be the set of finite trees with Kruskal's embeddability (Simpson 1985, Definition 1.1–1.2), and $\mathcal T_n$ Friedman's labelled trees with gap embeddability (ibid., Definition 4.1). Let $\Gamma_0$, $\psi_0(\Omega_\omega)$ and $\varepsilon_0$ be given by their standard primitive recursive notation systems. The following fixed systems over $(W(\mathbb Z);+,\cdot,F_2,V_2)$ are unsolvable, and:

| system | unsolvable $\Leftrightarrow$ (over $\mathrm{RCA}_0$) | not provably unsolvable in | provably unsolvable in |
|---|---|---|---|
| $\Psi_{\varepsilon_0}:=\Psi_{S_{\prec\varepsilon_0}}$ | $\mathrm{WO}(\varepsilon_0)$ | $\mathrm{ACA}_0$ | $\mathrm{ACA}$ (full induction) |
| $\Psi_{\Gamma_0}$ | $\mathrm{WO}(\Gamma_0)$ | $\mathrm{ATR}_0$ | — (see remark) |
| $\Psi_{\mathrm{KT}}:=\Psi_{B_{\mathcal T_0}}$ | Kruskal's theorem | $\mathrm{ATR}_0$ | $\Pi^1_1\text{-}\mathrm{TI}_0$ |
| $\Psi_{\psi_0(\Omega_\omega)}$ | $\mathrm{WO}(\psi_0(\Omega_\omega))$ | $\Pi^1_1\text{-}\mathrm{CA}_0$ | — |
| $\Psi_{\mathrm{EKT}}:=\Psi_{B}$, $B=\{\langle n\rangle^\frown s: s\in B_{\mathcal T_n}\}$ | $\forall n\ \mathrm{WQO}(\mathcal T_n)$ | $\Pi^1_1\text{-}\mathrm{CA}_0$ | — |

*Proof.* Unsolvability: Kruskal's theorem (Simpson 1985, Satz 1.3), Friedman's extended theorem (ibid., Satz 4.2), and well-foundedness of the notation systems; then Lemma 2.1 and Theorem 1.1. The equivalences in the second column are Theorem 1.1 with Lemma 2.1 (for $\Psi_{\mathrm{EKT}}$ a path through $B$ is a number $n$ followed by an infinite bad sequence in $\mathcal T_n$).

Non-provability. Suppose a theory $T\supseteq\mathrm{RCA}_0$ proves "$\Psi$ unsolvable". By the second column $T$ proves the corresponding statement. Then: $\mathrm{ACA}_0\nvdash\mathrm{WO}(\varepsilon_0)$ (Freund, arXiv 2109.06258, Theorem 5.7 for $\mathrm{PA}[X]$ with Proposition 6.5, conservativity of $\mathrm{ACA}_0$ over $\mathrm{PA}[X]$; the transfinite-induction form there and the descending-sequence form are equivalent over $\mathrm{RCA}_0$ by the remark after Lemma 2.1); $\mathrm{ATR}_0\nvdash\mathrm{WO}(\Gamma_0)$ (Simpson 1985, Lemma 2.7); $\mathrm{ATR}_0\nvdash$ Kruskal (ibid., Satz 2.8); $\Pi^1_1\text{-}\mathrm{CA}_0\nvdash\mathrm{WO}(\psi_0(\Omega_\omega))$ (ibid., Lemma 5.13, due to Buchholz); $\Pi^1_1\text{-}\mathrm{CA}_0\nvdash\forall n\,\mathrm{WQO}(\mathcal T_n)$ (ibid., Satz 5.14).

Provability column: Kruskal's theorem in $\Pi^1_1\text{-}\mathrm{TI}_0$ is Friedman's result reported in Simpson 1985, Bemerkung 2.9 (not re-proved here). $\mathrm{ACA}\vdash\mathrm{WO}(\varepsilon_0)$: with full induction, transfinite induction up to each $\omega_n$ is provable by Gentzen's jump argument; we label this "classical, not re-opened". $\square$

*Remark.* Every system in the table is solvable in no model of $\mathrm{ZFC}$, i.e. the unsolvability is a true $\Pi^1_1$ sentence, absolute (companion package IndependenceForRingSolvabilityDoneCorrectly). The table records unprovability in subsystems, not set-theoretic independence. The systems with "—" are provably unsolvable in $\Pi^1_1\text{-}\mathrm{CA}_0$ plus the well-ordering of a slightly larger notation, or in $\mathrm{ZFC}$; we did not pin the least natural subsystem.

## 3. The $\Pi^1_1$ ordinal as a supremum of ranks of unsolvable systems

**The approximation tree.** Let $\Phi$ be a parameter-free system over $(W(\mathbb Z);F_2,V_2)$ in unknowns $Z_1,\dots,Z_r$. Each ghost coordinate at index $n$ of each term is an integer polynomial in the coordinates of the unknowns at indices $n2^j$, $|j|\le d$, for a constant $d$ computable from $\Phi$ (with $(V_2a)_n=0$ for odd $n$). A *level-$L$ node* is an assignment of integers $z^{(i)}_n$ for $i\le r$, $n\le L$, such that (D) holds among indices $\le L$ and every equation holds at every index $n$ all of whose dependence indices are $\le L$. Ordered by extension, the nodes form a primitive recursive tree $A_\Phi$ (a node at level $L$ is a sequence of length $L$ whose $n$-th entry codes the $r$ coordinates at index $n$).

**Lemma 3.1.** $\mathrm{RCA}_0\vdash(\Phi$ solvable $\leftrightarrow A_\Phi$ has a path$)$.

*Proof.* A solution restricts to a path; a path is a full assignment, every instance of (D) and every equation instance involves finitely many indices and holds at the level where they all appear. $\square$

For a well-founded tree $A$, $\mathrm{rk}(A)$ is the rank of its root ($\mathrm{rk}(\sigma)=\sup\{\mathrm{rk}(\tau)+1:\tau$ a child of $\sigma\}$). For a theory $T$, $|T|_{\Pi^1_1}=\sup\{\mathrm{otp}(\prec):\prec$ primitive recursive, $T\vdash\mathrm{WO}(\prec)\}$.

**Theorem 3.2.** Let $T\supseteq\mathrm{ACA}_0$ be a c.e. theory that is $\Pi^1_1$-sound. Then
$$|T|_{\Pi^1_1}=\sup\{\mathrm{rk}(A_\Phi):\ \Phi\text{ parameter-free over }(W(\mathbb Z);F_2,V_2),\ T\vdash\text{“}\Phi\text{ is unsolvable”}\}.$$

*Proof.* ($\ge$) Let $T\vdash$ "$\Phi$ unsolvable". By Lemma 3.1, $T\vdash\mathrm{WF}(A_\Phi)$. Over $\mathrm{ACA}_0$ a tree is well-founded iff its Kleene–Brouwer order $\mathrm{KB}(A_\Phi)$ is a well-order; the direction needed here (a descending sequence in $\mathrm{KB}$ yields a path, by taking at each length the eventual value, an arithmetical definition) uses arithmetical comprehension. So $T\vdash\mathrm{WO}(\mathrm{KB}(A_\Phi))$, hence $\mathrm{otp}(\mathrm{KB}(A_\Phi))\le|T|_{\Pi^1_1}$, and $\mathrm{KB}(A_\Phi)$ is truly a well-order by $\Pi^1_1$-soundness. Finally $\mathrm{rk}(A)\le\mathrm{otp}(\mathrm{KB}(A))$ for every well-founded tree: by induction on rank, the KB-predecessors of $\sigma$ include all proper extensions of $\sigma$, and the extensions below $\sigma$ have order type at least $\mathrm{rk}(\sigma)$ because the children of $\sigma$ are KB-ordered in blocks of order type at least their ranks.

($\le$) Let $T\vdash\mathrm{WO}(\prec)$, $\mathrm{otp}(\prec)=\gamma$. Then $T\vdash$ "$\Psi_{S_\prec}$ unsolvable" (Lemma 2.1, Theorem 1.1, $T\supseteq\mathrm{RCA}_0$). We show $\mathrm{rk}(A_{\Psi_{S_\prec}})\ge\gamma$ up to a finite shift, which suffices because $|T|_{\Pi^1_1}$ is a limit and $T$ proves $\mathrm{WO}(\prec+k)$ for every $k$ along with $\mathrm{WO}(\prec)$. Define a map $h$ from nodes $\sigma\in S_\prec$ with $|\sigma|=\ell\ge3$ to nodes of $A_\Psi$ at level $L_\ell=2^{\ell-1}-1$: put $d_k=\langle\sigma\restriction(k-1)\rangle$ for $k\le\ell+1$ (so $d_1,\dots,d_{\ell+1}$ are determined by $\sigma$), and $c(k)$ the least witness for $(d_k,d_{k+1})$, $k\le\ell$; assign $N_n=2^{v(n)+1}$, $y_n=f(v(n))$, $(x_l)_n=g_l(v(n))$ for $n\le L_\ell$ by the formulas of the completeness proof. For $n\le L_\ell$ we have $v(n)\le\ell-2$, so only $d_1,\dots,d_{\ell-2}$ and $c(1),\dots,c(\ell-2)$ enter. Every equation instance at $n$ whose dependence indices ($n,2n,4n$) are $\le L_\ell$ has $v(n)\le\ell-4$ and holds by the choice of $c(v(n)+1)$ (it needs $d_{v+1},d_{v+2}$ with $v+2\le\ell-2$). (D) holds as in the completeness proof. So $h(\sigma)$ is a node, $h$ preserves extension, and $\sigma\sqsubsetneq\tau$ implies $h(\sigma)\sqsubsetneq h(\tau)$ (the level strictly increases, and the assignments agree on common indices because they depend only on common initial data). By induction on rank, $\mathrm{rk}(h(\sigma))\ge\mathrm{rk}_{S_\prec}(\sigma)$. In $S_\prec$ the node $\langle a_0,\dots,a_{j}\rangle$ has rank $\mathrm{otp}(\{b:b\prec a_j\})$ (induction on $\prec$), so the nodes of length $3$ have ranks cofinal in $\gamma$ minus at most $2$ steps when $\gamma$ is a limit; hence $\mathrm{rk}(A_\Psi)\ge\gamma$ for limit $\gamma$. $\square$

**Corollary 3.3.** $|\mathrm{ACA}_0|_{\Pi^1_1}=\varepsilon_0$, $|\mathrm{ATR}_0|_{\Pi^1_1}=\Gamma_0$, $|\Pi^1_1\text{-}\mathrm{CA}_0|_{\Pi^1_1}=\psi_0(\Omega_\omega)$ (the values reported in Simpson 1985, §2 and §5, from Gentzen, Friedman–McAloon–Simpson and Buchholz) are exactly the suprema of solution-tree ranks of Witt systems these theories prove unsolvable.

**Proposition 3.4 (rank is necessary, not sufficient).** (a) If $T\vdash$ "$\Phi$ unsolvable" then $\mathrm{rk}(A_\Phi)<|T|_{\Pi^1_1}$ (Theorem 3.2, first half). (b) For every consistent c.e. $T\supseteq\mathrm{RCA}_0$ there is an unsolvable $\Phi$ with $\mathrm{rk}(A_\Phi)<\omega$ that $T$ does not prove unsolvable.

*Proof of (b).* Let $S=\{\emptyset\}\cup\{\langle p\rangle^\frown0^k:p\text{ codes a }T\text{-proof of }0=1,\ k\in\mathbb N\}$. $S$ is primitive recursive, $\mathrm{RCA}_0\vdash(\mathrm{WF}(S)\leftrightarrow\mathrm{Con}(T))$, and if $T$ is consistent $S=\{\emptyset\}$. Theorem 1.1 gives $\mathrm{RCA}_0\vdash(\Psi_S$ unsolvable $\leftrightarrow\mathrm{Con}(T))$, so $T\nvdash$ "$\Psi_S$ unsolvable" by Gödel's second theorem. The tree $A_{\Psi_S}$: a node at level $L$ encodes, along the chain of $1$, a chain $\sigma_1=\emptyset,\sigma_2,\dots$ of length about $\log_2L$ in $S$; since $S$ has no node of length $1$, there are no nodes at levels $L\ge 4$ (the equation at index $1$, whose dependence indices are $1,2,4$, needs $\mathrm{Succ}_S(\delta_1,\delta_2)$ with $\delta_1=0$, impossible). So $\mathrm{rk}(A_{\Psi_S})\le4$. $\square$

So unsolvability statements have two independent sources of unprovability: height (ordinal) and arithmetic content (consistency). The natural examples of §2 are of the first kind.

## 4. The existence side

**Proposition 4.1.** Let $M$ be an $\omega$-model of a theory $T$. If $T\vdash$ "$\Phi$ is solvable", then $\Phi$ has a solution coded in $M$.

*Proof.* The sentence holds in $M$; its witness is a set of $M$ satisfying an arithmetical condition, which is absolute between $M$ and the standard model because $M$ has the standard integers. $\square$

**Theorem 4.2.** There is a fixed system $\Psi_{(\omega)}$ over $(W(\mathbb Z);F_2,V_2)$ which is solvable, all of whose solutions compute $0^{(\omega)}$, such that $\mathrm{ACA}_0\nvdash$ "$\Psi_{(\omega)}$ solvable" and $\mathrm{ACA}_0^+\vdash$ "$\Psi_{(\omega)}$ solvable".

*Proof.* Let $\Theta(Z,g)$ say: $Z=\bigoplus_nZ_n$, $Z_0=\emptyset$, and for all $n,x$: if $x\in Z_{n+1}$ then $g(n,x)$ is the least $s$ such that $\varphi^{Z_n}_x(x)$ halts in $s$ steps, and if $x\notin Z_{n+1}$ then $g(n,x)=0$ and $\varphi^{Z_n}_x(x)$ never halts. $\Theta$ is $\Pi^0_1$ and its unique solution is $(0^{(\omega)},g^*)$ (induction on $n$: $Z_n=0^{(n)}$). Interleave $(Z,g)$ into one function; $\Theta$ becomes "the function is a path through a primitive recursive tree $S_{(\omega)}$". Put $\Psi_{(\omega)}=\Psi_{S_{(\omega)}}$. By Theorem 1.1 it is solvable, and every solution computes a path, hence $0^{(\omega)}$. The $\omega$-model $\mathrm{ARITH}$ of $\mathrm{ACA}_0$ contains no set computing $0^{(\omega)}$, so by Proposition 4.1 $\mathrm{ACA}_0\nvdash$ "$\Psi_{(\omega)}$ solvable". In $\mathrm{ACA}_0^+$ (existence of $\omega$-jumps) the pair $(0^{(\omega)},g^*)$ exists ($g^*$ is $\Delta^0_1$ in $0^{(\omega)}$), $\Theta$ is verified by arithmetical induction, and Theorem 1.1 gives a solution. $\square$

Over $\mathbb Z$ no such phenomenon exists: a true solvability statement over $\mathbb Z$ is a true $\Sigma^0_1$ sentence and is provable in Robinson's arithmetic.

## References

* S. G. Simpson, Nichtbeweisbarkeit von gewissen kombinatorischen Eigenschaften endlicher Bäume, Arch. Math. Logik 25 (1985) 45–65 (results of H. Friedman). Opened: Satz 1.3, Lemma 2.6, Lemma 2.7, Satz 2.8, Bemerkung 2.9, Satz 4.2, Lemma 5.12, Lemma 5.13, Satz 5.14.
* A. Freund, Unprovability in mathematics: a first course on ordinal analysis, arXiv 2109.06258. Opened: Theorem 5.7, Proposition 6.5, Theorem 6.8.
* H. Gaifman, C. Dimitracopoulos, Fragments of Peano's arithmetic and the MRDP theorem (1982).
* J. P. Jones, Universal Diophantine equation, J. Symbolic Logic 47 (1982) (nine unknowns; not re-opened).
* Companion package DiophantineProblemsOverWittVectors (the system $\Psi_T$); WeihrauchAndReverseMathematicsOfDiophantineProblems (the analytic version over $\mathrm{ACA}_0$).
