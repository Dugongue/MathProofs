# The gate dichotomy for linear groups: succinct products are PSPACE-complete exactly when the monodromy is non-solvable

Status: Informal, for review.

Doron-Arad and Mossel (arXiv:2612.22767) prove three-body prediction PSPACE-hard. They compile a quantified Boolean formula into an exponentially long word, indexed by a polynomial-size circuit, in two unipotent matrices $U,L\in SL_2(\mathbb Z[1/6])$. These are the linearised gravitational deflections (their Lemmas `lm:letters`, `lm:word`, `th:word`). The companion package *DeflectionGatesSolvableGateLawAndRobustPSPACECeiling* isolated this layer as the *succinct word problem* SWP$(G)$: given a circuit that lists the letters of a word of length $\le 2^{\mathrm{poly}}$, decide whether the word is trivial in $G$. It showed that a fixed-encoding AND gadget forces perfect normal closure. It left open three things: the converse, the free group, and solvable groups. This note settles all three for linear groups. **(1) Dichotomy.** For every finitely generated linear group $G$ over any field, SWP$(G)$ is PSPACE-complete if $G$ is not solvable, and lies in the counting hierarchy CH if $G$ is solvable. It is C$_=$P-hard when $G$ is infinite. In particular SWP$(F_2)$ is PSPACE-complete, although $F_2$ has no fixed-encoding AND gadget and its straight-line-compressed word problem is in P (Lohrey). PSPACE-hardness for the paper's group $\langle U,L\rangle$ follows without the paper's word lemma. **(2) Exact gate law.** In any group, a composable AND gadget with encoding $\{1,u\}$ exists iff the normal closure of $u$ is perfect. In that case SWP is PSPACE-hard. **(3) Monodromy reading.** Under linearised compilation, integrable dynamics (abelian derivative group) reaches only C$_=$P, and polygonal billiards (triangular derivative group) only CH. Any system whose linearised return maps contain two shears with different fixed directions reaches PSPACE, which is the ceiling. Non-integrability enters as non-solvability, not as non-commutativity. **(4) Algebraic version.** With formal parameters the threshold moves down. Unipotent succinct products have constant degree and lie in VP. Affine (metabelian, "scale-and-shift") succinct products already produce the permanent, so by VP ≠ VNP they leave VP. The formal-shear $SL_2$ family is in VPSPACE, and if it had polynomial-size constant-free circuits then PSPACE ⊆ P/poly.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Section criterion.** If a finitely generated group $G$ has a finite non-solvable section $H/K$ ($H\le G$, $K\trianglelefteq H$), then SWP$(G)$ is PSPACE-hard. | PROVED |
| 2 | **PSPACE upper bound.** For every finitely generated $G\le GL_k(F)$, $F$ any field, SWP$(G)\in$ PSPACE. | PROVED |
| 3 | **Solvable linear groups are in CH.** For every finitely generated solvable $G\le GL_k(F)$, $F$ any field, SWP$(G)\in$ CH. This proves the solvable-linear-groups conjecture of the companion package DeflectionGatesSolvableGateLawAndRobustPSPACECeiling. | PROVED |
| 4 | **Dichotomy.** For finitely generated linear $G$: SWP$(G)$ is PSPACE-complete ⇔ $G$ is not solvable. Otherwise it is in CH, and it is C$_=$P-hard iff $G$ is infinite (the "if" direction is proved). So unless CH = PSPACE, solvable linear groups are never PSPACE-hard. | PROVED (1+2+3, Tits alternative) |
| 4′ | SWP$(F_2)$, SWP$(SL_2(\mathbb Z))$ and SWP$(\langle U,L\rangle)$ are PSPACE-complete. The proof does not use Lemma `lm:word` of arXiv:2612.22767. | PROVED |
| 5 | **Exact gate law.** For $u\ne1$ in any group $G$, the following are equivalent: (a) some word $W(X,Y)$ with constants in $G$ has $W(1,1)=W(u,1)=W(1,u)=1$ and $W(u,u)=u$; (b) $\langle\!\langle u\rangle\!\rangle_G$ is perfect; (c) $u\in[N,N]$ with $N=\langle\!\langle u\rangle\!\rangle_G$. If they hold and $G$ is finitely generated, SWP$(G)$ is PSPACE-hard. | PROVED |
| 6 | **Monodromy dichotomy (linearised compilation).** Abelian derivative group (Liouville-integrable regions, three vortices) gives C$_=$P. Triangular group (polygonal billiards) gives CH. Two shears with distinct fixed lines generate a non-solvable group, which gives PSPACE-complete. | PROVED (as statements about the linearised layer) |
| 7 | **Algebraic trichotomy.** (a) Succinct products in $UT_k(F[x])$ with affine entries have degree $\le k-1$ and lie in VP. (b) There are circuit-succinct words over $\{D(x_{ij})^{\pm1},T(1),I\}\subset\mathrm{Aff}(F(x))$ whose $(1,2)$-entry is $\mathrm{perm}_n$. So affine succinct products are VNP-hard, and by VP ≠ VNP they are not in VP. (c) The formal-shear family $f_n(\lambda,y)\in\mathbb Z[\lambda,y]$ ($SL_2$, Boolean instance variables $y$) is in VPSPACE. If $f_n\in\mathrm{VP}^0_{\mathrm{nb}}$ then PSPACE ⊆ P/poly, and if those circuits are polynomial-time constructible then P = PSPACE. | (a), (b) PROVED; "not in VP" PROVED MODULO VP ≠ VNP; (c) PROVED (VPSPACE membership sketched) |
| 8 | Linearity is essential in 3. There are finitely presented solvable groups with undecidable word problem (Kharlampovich), and for those SWP is undecidable. | PROVED MODULO cited result |
| 9 | Physical transfers (Coulomb charges, fixed $n\ge4$, worst-case restricted problem, four vortices). The Coulomb layer is non-solvable (conjugate to the paper's), and the others are expected to be; 6 then places them at PSPACE for linearised compilation. The full physical hardness still needs tracking estimates. | CONJECTURE (Coulomb layer level PROVED) |

Section 7 lists open questions and Section 8 the credits.

---

## 0. Definitions

Let $G$ be generated by a finite set $S$. A *circuit-succinct word* is a pair $(m,\mathcal C)$. Here $m\le2^{\mathrm{poly}}$ is given in binary, and $\mathcal C$ is a Boolean circuit that maps $i<m$ to a letter of $S^{\pm1}$. **SWP$(G)$**: is $[w]=c_1\cdots c_m$ equal to $1$? Changing $S$ changes SWP only by polynomial-time reductions. Replace each letter by a fixed word; the parity issue below is handled by Lemma 1.2. We write $[X,Y]=XYX^{-1}Y^{-1}$. A word's inverse is the reversed word with every letter inverted, and its address map is still polynomial-time.

This is the leaf-language form of the word problem (Hertrampf–Lautemann–Schwentick–Vollmer–Wagner). It is *not* the straight-line-program (compressed) word problem: for $F_2$ the latter is in P (Lohrey), while the former is PSPACE-complete (Theorem 4′). The paper's word has exactly the circuit-indexed form. Its letters are selected by an arithmetic test on the encounter index.

---

## 1. Hardness: the section criterion (Theorem 1)

**Lemma 1.1 (exact gadgets).** In any group, for $X\in\{1,a\}$ and $Y\in\{1,b\}$:
* $[X,Y]=1$ unless $X=a$ and $Y=b$, in which case $[X,Y]=[a,b]$;
* for $X\in\{1,e\}$, $eX^{-1}$ exchanges $1$ and $e$.

All of these are identities, not congruences.

**Lemma 1.2 (parity).** Let $G_{\rm ev}$ be the set of elements of $G$ that have an even-length word over $S^{\pm1}$. It is a subgroup of index $\le2$. If $P$ is a perfect subgroup of a quotient $H/K$ ($H\le G$), every element of $P$ lifts to an element of $H\cap G_{\rm ev}$.

*Proof.* $G_{\rm ev}$ is closed under products and inverses, and $G=G_{\rm ev}\cup sG_{\rm ev}$. The image of $H\cap G_{\rm ev}$ in $H/K$ has index $\le2$. Its intersection with $P$ therefore has index $\le2$ in $P$. A perfect group has no subgroup of index 2, because such a subgroup is normal with abelian quotient. So the intersection is all of $P$. $\square$

**Theorem 1.** If $G$ has a finite non-solvable section $H/K$, then SWP$(G)$ is PSPACE-hard.

*Proof.* The derived series of the finite non-solvable group $H/K$ stabilises at a perfect $P\ne1$. Fix $r$ such that every $p\in P$ is a product of $r$ commutators of elements of $P$; $r\le|P|$ works, padding with $[1,1]$. Fix a table $p\mapsto(a_1(p),\dots,a_r(p);b_1(p),\dots,b_r(p))$ with $p=\prod_i[a_i(p),b_i(p)]$. By Lemma 1.2, fix for each $p\in P$ a word $\hat w(p)$ of one common even length $\ell$, padded with $ss^{-1}$, representing an element of $H$ over $p$. Let $\hat w(1)$ be $(ss^{-1})^{\ell/2}$. All of this is a finite table that depends only on $G$.

Let $\Phi=Q_1x_1\cdots Q_nx_n\,\psi$ with $\psi$ in 3-CNF. Pad the clauses to a power of two with $(x_1\vee\neg x_1)$ and the clause width to 4 by repetition. Then $\Phi$ becomes a complete binary tree of depth $D=n+O(\log|\psi|)$. Its gates are AND ($\forall$, clause conjunction) and OR ($\exists$, disjunction), and its leaves are literals. Write OR $=\neg\,\mathrm{AND}(\neg\cdot,\neg\cdot)$. For a node $v$, an assignment $\sigma$ to the variables quantified above it, and $p\in P$, define two words by recursion:

* leaf with literal $\lambda$: $W(v,p)=\hat w(p)$ if $\lambda$ is true under $\sigma$, else $\hat w(1)$; $E(v,p)=\hat w(p)$;
* AND with children $L,R$: $W(v,p)=\prod_{i=1}^r[W(L,a_i(p)),W(R,b_i(p))]$, and $E$ likewise with $E$ in place of $W$;
* NOT with child $c$: $W(v,p)=E(c,p)\,W(c,p)^{-1}$, $E(v,p)=E(c,p)$.

At a quantifier node the two children receive $\sigma$ extended by $x_j=0$ and by $x_j=1$.

*Claim.* $E(v,p)$ evaluates to a fixed element $e(v,p)\in H$ over $p$. $W(v,p)$ evaluates to exactly $e(v,p)$ if $v$ is true under $\sigma$, and to exactly $1$ otherwise. *Induction.* Leaves hold by construction. For AND, Lemma 1.1 applies factor by factor, and $\prod_i[e(L,a_i),e(R,b_i)]=e(v,p)$ maps to $\prod_i[a_i,b_i]=p$. For NOT, Lemma 1.1 applies with $e=e(c,p)$.

*Succinctness.* $|W(v,p)|$ and $|E(v,p)|$ depend only on the position of $v$ in the formula tree, because all leaf words have length $\ell$. They satisfy $|W_{\rm AND}|=2r(|W_L|+|W_R|)$ and $|W_{\rm NOT}|=|E_c|+|W_c|$. So they are integers $\le(8r)^D\ell$, computable by dynamic programming. To find the $i$-th letter of $W(\mathrm{root},p_0)$, descend the tree. At each node the lengths decide which block contains $i$: a child $W$ or $E$, possibly inverted, with a known $p$ from the table. Along the way record the quantifier bits of $\sigma$ and whether an odd number of inversions has occurred. At the leaf, evaluate the literal. This takes polynomial time.

Choose $p_0\ne1$. If $\Phi$ is true, $[W]=e(\mathrm{root},p_0)$, which maps to $p_0\ne1$, so $[W]\neq1$. If $\Phi$ is false, $[W]=1$. So TQBF reduces to the complement of SWP$(G)$, and PSPACE is closed under complement. $\square$

*Remark.* For $H=F_2$ one can take encodings exactly in $F_2$, with no finite quotient: $(u_{j},v_{j})=([u_{j+1},v_{j+1}],[u_{j+1},v_{j+1}^{-1}])$, starting from $(x^2,y^2)$. The commutators $[a,b]$ and $[a,b^{-1}]$ are cyclically reduced, not proper powers, and not equal up to inversion. So they do not commute. Two non-commuting elements of a free group freely generate a rank-2 subgroup (Nielsen–Schreier plus Hopficity), and the recursion stays inside free bases. This is the exponential-length version of Robinson's NC¹-hardness argument for $F_2$. It is also the uniform form of the "strongly efficiently non-solvable" (SENS) property of Bartholdi–Figelius–Lohrey–Weiß.

---

## 2. Upper bound for all linear groups (Theorem 2)

**Specialisation lemma.** Let $G=\langle S\rangle\le GL_k(F)$ be finitely generated.

*Characteristic $0$.* The entries of $S^{\pm1}$ lie in a domain $R=\mathbb Z[1/N][t_1,\dots,t_r][\alpha][1/f]$. Here $t$ is a transcendence basis, $\alpha$ is integral over $\mathbb Z[t]$ with monic minimal polynomial $\mu(t,\alpha)$ of degree $e_0$, and $f\in\mathbb Z[t]$. For $\tau\in\mathbb Z^r$ and a prime $p$ with $p\nmid N f(\tau)$, let $\varphi_{\tau,p}:R\to A_{\tau,p}=\mathbb F_p[\alpha]/(\mu(\tau,\alpha))$. Then for a word of length $m$:
$$[w]\ne I\iff\exists\,(\tau,p):\ \tau\in\{0,\dots,c\,m\}^r,\ p\le 2^{\mathrm{poly}},\ p\nmid Nf(\tau),\ \varphi_{\tau,p}([w])\ne I .$$

*Proof.* ⇐: each $\varphi_{\tau,p}$ is a ring homomorphism. ⇒: let $e\ne0$ be an entry of $[w]-I$, and $E=N^{cm}f^{cm}e\in\mathbb Z[t][\alpha]/(\mu)$. Its $t$-degree is $O(m)$ and its coefficients have $O(m\log m)$ bits. Let $\mathrm{Nm}(E)\in\mathbb Z[t]$ be the determinant of multiplication by $E$ in the basis $1,\dots,\alpha^{e_0-1}$. It is nonzero, because $R\otimes\mathbb Q(t)$ is a field. Its degree is $O(m)$ and its height is $2^{O(m\log m)}$. By the combinatorial Nullstellensatz, $\mathrm{Nm}(E)\cdot f$ does not vanish on the grid $\{0,\dots,cm\}^r$, so pick such a $\tau$. Its coordinates have $O(\log m)=\mathrm{poly}$ bits. The nonzero integer $N f(\tau)\mathrm{Nm}(E)(\tau)$ has $2^{O(\mathrm{poly})}$ bits, so one of the first $2^{O(\mathrm{poly})}$ primes, each of polynomial bit length, does not divide it. Determinants commute with specialisation, so multiplication by $\varphi_{\tau,p}(E)$ is invertible on $A_{\tau,p}$. Hence $\varphi_{\tau,p}(e)\ne0$. $\square$

*Characteristic $p_0$.* The same argument works with $R=\mathbb F_{p_0}[t][\alpha][1/f]$. Take a separating transcendence basis, which exists because $\mathbb F_{p_0}$ is perfect, so a primitive element exists. Specialise $\tau\in S_0^r$ for a subset $S_0\subseteq\mathbb F_{p_0^j}$ of size $>\deg$, with $j=O(\log m)$. An irreducible polynomial of degree $j$ over $\mathbb F_{p_0}$ is guessed and verified by Rabin's test. No prime is needed.

**Theorem 2.** SWP$(G)\in$ PSPACE for every finitely generated linear $G$.

*Proof.* Enumerate the polynomially long pairs $(\tau,p)$. For each pair, stream $i=0,\dots,m-1$ and keep the running product in $GL_k(A_{\tau,p})$, which takes polynomially many bits. $\square$

---

## 3. Solvable linear groups lie in CH (Theorem 3)

**Lemma 3.1 (finite solvable prefixes).** Let $Q$ be a fixed finite solvable group of derived length $d$, and let $\mathcal O$ be an oracle. The map that sends a succinct word (whose circuit may query $\mathcal O$) and an index $i$ to the prefix product $q_i\in Q$ is in $\mathrm{FP}^{\#\mathrm P^{\cdots^{\#\mathrm P^{\mathcal O}}}}$, with $d$ nested levels.

*Proof.* Induction on $d$. If $Q$ is abelian, $q_i=\sum_{a}\#\{t\le i:c_t=a\}\cdot a$, a $\#\mathrm P^{\mathcal O}$ count. In general, the image of $q_i$ in $Q/Q'$ is computed this way. With a transversal $\tau$ of $Q'$, the Reidemeister–Schreier letters $h_t=\tau(\bar q_{t-1})c_t\tau(\bar q_t)^{-1}\in Q'$ form a succinct word relative to $\#\mathrm P^{\mathcal O}$. Then $q_i=h_1\cdots h_i\,\tau(\bar q_i)$, and the induction hypothesis applies to $Q'$. $\square$

**Theorem 3.** If $G\le GL_k(F)$ is finitely generated and solvable, then SWP$(G)\in$ CH.

*Proof.* By Mal'cev's theorem (with Lie–Kolchin), $G$ has a normal subgroup $G_0$ of finite index that is triangularisable over $\bar F$: $XG_0X^{-1}\le T_k(\bar F)$. Here $Q=G/G_0$ is finite and solvable. Adjoin the entries of $X$ and the eigenvalues to $R$; this is still a finitely generated domain as in §2. With a transversal $\tau$ of $G_0$ and $q_i$ the prefix images in $Q$,
$$[w]=h_1\cdots h_m\,\tau(q_m),\qquad h_i=\tau(q_{i-1})c_i\tau(q_i)^{-1}\in\mathcal H,$$
where $\mathcal H$ is the finite set of Schreier generators. By Lemma 3.1, $h_i$ is computable in $\mathrm{FP}^{\mathcal C_1}$ for a fixed level $\mathcal C_1$ of CH. Moreover $[w]=1$ iff $q_m=1$ and $\prod_iM_i=I$, where $M_i=Xh_iX^{-1}=D_i+N_i$ is triangular, with $D_i$ its diagonal and $N_i$ strictly upper triangular. A product of $k$ strictly upper triangular factors, with diagonal factors in between, vanishes. Hence
$$\prod_{i=1}^mM_i=\sum_{s=0}^{k-1}\ \sum_{t_1<\cdots<t_s}D_{[1,t_1)}N_{t_1}D_{(t_1,t_2)}\cdots N_{t_s}D_{(t_s,m]} .$$
The $j$-th entry of an interval product is $D_{I,jj}=\prod_{h\in\mathcal H}d_j(h)^{n_h(I)}$, with $n_h(I)=\#\{t\in I:h_t=h\}$ a $\#\mathrm P^{\mathcal C_1}$ count. After $\varphi_{\tau,p}$ it is evaluated by repeated squaring in the finite ring $A_{\tau,p}$. No discrete logarithms are needed. So each chain term, for fixed $(\tau,p)$, is in $\mathrm{FP}^{\#\mathrm P^{\mathcal C_1}}$. Each coordinate, in $\{0,\dots,p-1\}$, of the sum over the $\le m^{k-1}$ polynomially indexed tuples is a $\#\mathrm P^{\#\mathrm P^{\mathcal C_1}}$ function, reduced mod $p$ at the end. The specialisation lemma adds one existential quantifier over $(\tau,p)$. In characteristic $p_0$ it also guesses and verifies the irreducible polynomial. Altogether $[w]\ne1$ is in $\mathrm{NP}^{\mathrm{PP}^{\mathrm{PP}^{\mathcal C_1}}}\subseteq$ CH. $\square$

*Remarks.* (i) The CH level depends only on $G$: roughly the derived length of $G/G_0$ plus 3. (ii) Theorem 3 was the solvable-linear-groups conjecture of the companion package DeflectionGatesSolvableGateLawAndRobustPSPACECeiling (not the robustness Conjecture D′ of ThreeBodyPredictionBetweenPSPACEAndEXP, which remains open). For $\mathrm{BS}(1,2)=\mathrm{Aff}(\mathbb Z[1/2])$ the translation part is $\sum_t\varepsilon_t2^{E_t}$, with prefix-sum exponents $E_t$ of exponential size. The modular route above avoids the carry problem that made a direct binary computation look harder.

**Lower bound for infinite solvable $G$.** A finitely generated linear torsion group is finite (Burnside–Schur), so an infinite $G$ contains $z$ of infinite order. Replacing $z$ by $z^2$ if necessary, let $z$ and $z^{-1}$ have words of the same even length. The C$_=$P-hardness reduction for $\mathbb Z$ (companion package, Theorem D(3)) transfers.

---

## 4. The dichotomy (Theorems 4, 4′)

**Theorem 4.** Let $G$ be finitely generated and linear. If $G$ is not solvable, SWP$(G)$ is PSPACE-complete. If $G$ is solvable, SWP$(G)\in$ CH, and it is C$_=$P-hard when $G$ is infinite.

*Proof.* The upper bounds are Theorems 2 and 3. Suppose $G$ is not solvable. If $G$ is not virtually solvable, the Tits alternative (any characteristic) gives $F_2\le G$. $F_2$ maps onto $A_5$, which is 2-generated, so $A_5$ is a finite non-solvable section. If $G$ is virtually solvable, the normal core $S$ of a solvable finite-index subgroup is solvable, normal and of finite index, and $G/S$ is finite and non-solvable. Theorem 1 applies in both cases. $\square$

**Theorem 4′.** SWP is PSPACE-complete for $F_2$, $SL_2(\mathbb Z)$ and the paper's $\Gamma=\langle U,L\rangle$. For $\Gamma$: $U$ and $L$ are unipotent of infinite order with distinct fixed lines. The Zariski closure of $\langle U\rangle$ is the whole upper unipotent group, that of $\langle L\rangle$ the whole lower one, and together they generate $SL_2$. So $\Gamma$ is Zariski-dense in the non-solvable group $SL_2$, hence not virtually solvable. This proof does not use the paper's Lemma `lm:word`. The paper's word gives more: a *positive* word, promised to evaluate to $I$ or $U$.

**Contrast.** Fixed-encoding gadgets do not exist in $F_2$ (companion Theorem C). The varying-encoding construction of Theorem 1 still reaches PSPACE. So the right invariant for succinct hardness is non-solvability, not perfect normal closure.

---

## 5. The exact gate law (Theorem 5)

**Theorem 5.** For $u\ne1$ in a group $G$ with $N=\langle\!\langle u\rangle\!\rangle_G$, the following are equivalent: (a) a composable AND gadget for $\{1,u\}$ exists; (b) $N$ is perfect; (c) $u\in[N,N]$.

*Proof.* (a)⇒(c) is companion Theorem C. (c)⇔(b): $[N,N]$ is characteristic in $N$, hence normal in $G$. So $u\in[N,N]$ gives $N\le[N,N]$, and the converse is trivial. (c)⇒(a): write $u=\prod_{i=1}^r[a_i,b_i]$ with $a_i,b_i\in N$. Each $a_i$ is a product $\prod_jg_{ij}u^{\varepsilon_{ij}}g_{ij}^{-1}$, and likewise each $b_i$. Put $A_i(X)=\prod_jg_{ij}X^{\varepsilon_{ij}}g_{ij}^{-1}$ and define $B_i(Y)$ the same way. Then $A_i(1)=1$ and $A_i(u)=a_i$. The word $W(X,Y)=\prod_i[A_i(X),B_i(Y)]$ satisfies $W(1,\cdot)=W(\cdot,1)=1$ and $W(u,u)=u$. $\square$

*Hardness.* If (b) holds and $G=\langle S\rangle$, then $u$ has an even-length word. Otherwise a length-parity homomorphism $\chi$ would exist with $\chi(u)=1$, and $N$ would map onto $\mathbb Z/2$. Fixed-encoding Barrington recursion, with NOT $X\mapsto uX^{-1}$ and leaf words of equal even length, then gives PSPACE-hardness exactly as in Theorem 1. The paper's commutator gadget $C(X,Y)$ is an instance of (c)⇒(a) inside $\Gamma$.

---

## 6. Readings: monodromy and algebraic complexity

### 6.1 Monodromy dichotomy (Theorem 6)

In a deflection-type construction, the logic is carried by products of linearised return maps at a reference point. These lie in a finitely generated linear group $G$, the *derivative group*, and the readout is a test on the product. Linearised compilation over that orbit family is SWP$(G)$. By Theorem 4:

* **Abelian** derivative group: C$_=$P (companion Theorem D(3)). This case covers Liouville-integrable regions, where the derivatives are $\begin{pmatrix}I&0\\tD\omega&I\end{pmatrix}$, the decoupled Kepler proxy and three point vortices.
* **Solvable** derivative group, for example polygonal billiards (upper triangular derivatives in $(s,\theta)$): CH.
* **Two shears with distinct fixed lines**, i.e. unipotent elements of $SL_2$ that do not commute: they generate a Zariski-dense, hence non-solvable, group, and linearised compilation is PSPACE-complete. This is the paper's case, from the mutual 1–2 deflection. The Coulomb layer (companion Theorem E) is of this kind. Any other system whose return dynamics supplies two transverse shears would be too; the restricted problem (Kepler-map shears) and four vortices (eclipses) are expected to be, but this is not verified here.

By the companion package's robust ceiling (Theorem A), PSPACE is also the most that robust prediction can reach. So at the linearised level the three-body mechanism is optimal, and the passage from integrable to non-integrable is the passage from C$_=$P through CH to PSPACE. Non-integrability matters through non-solvability of the monodromy. These are statements about the linearised layer only. Branching mechanisms at discontinuities are outside their scope.

### 6.2 Algebraic trichotomy (Theorem 7)

Fix a field $F$ and a polynomial-size alphabet $\mathcal A$ of $k\times k$ matrices whose entries are variables or constants. A *succinct product* is $\prod_{i<m}M_{\mathcal C(i)}$ for a circuit $\mathcal C$.

**(a) Unipotent.** If $\mathcal A\subset UT_k(F[x])$ has affine entries, every entry of the product is a sum over chains $t_1<\dots<t_s$, $s\le k-1$, of products of $s$ entries. So it has degree $\le k-1$ in polynomially many variables. It therefore has a polynomial-size circuit with constants, and lies in VP. Its coefficients are GapP counts, so constant-free circuits are a separate question.

**(b) Affine.** Let $D(x)=\begin{pmatrix}x&0\\0&1\end{pmatrix}$ and $T(b)=\begin{pmatrix}1&b\\0&1\end{pmatrix}$, so that $D(a)T(1)D(a)^{-1}=T(a)$. Index blocks by $\sigma\in[n]^n$. Block $\sigma$ is $D(x_{1\sigma(1)})\cdots D(x_{n\sigma(n)})\,T(1)\,D(x_{n\sigma(n)})^{-1}\cdots D(x_{1\sigma(1)})^{-1}$ if $\sigma$ is a permutation, and $I^{2n+1}$ otherwise. Each block equals $T(\prod_ix_{i\sigma(i)})$ or $I$, and translations add. So the $(1,2)$-entry of the product is $\mathrm{perm}_n(x)$. The letter at any position is computable in polynomial time. Hence succinct products in the metabelian group $\mathrm{Aff}$ are VNP-hard under this encoding. By VP ≠ VNP (for the permanent in characteristic $\ne2$, and for the Hamiltonian-cycle polynomial in every characteristic, through the analogous block construction over Hamiltonian cycles), they do not lie in VP.

**(c) Non-solvable.** Let $y$ encode a QBF of size $n$, and let $\beta_n(y,i)$ be the arithmetisation of the letter circuit of Theorem 1, instantiated in $SL_2(\mathbb Z)=\langle U(1),L(1)\rangle$ with the section $SL_2(\mathbb Z)\to SL_2(\mathbb F_5)$ (non-solvable; $P=SL_2(\mathbb F_5)$ is perfect). Let $f_n(\lambda,y)$ be the matrix entries of $\prod_iM_i$, where $M_i$ selects among $U(\lambda)^{\pm1}$, $L(\lambda)^{\pm1}$ and $I$ through $\beta_n$. The family has polynomially many variables, degree $2^{\mathrm{poly}}$ and coefficients computable in PSPACE (evaluate mod primes at many points and interpolate, all in polynomial space), so it is in VPSPACE (Koiran–Perifel). Suppose constant-free circuits $C_n$ of size poly$(n)$ compute $f_n$. Evaluating $C_n$ over $\mathbb F_5$ at $\lambda=1$ and Boolean $y$ is a ring homomorphism. By Theorem 1 it gives $I$ iff $\Phi$ is false, because the true value maps to $p_0\ne I$ in $SL_2(\mathbb F_5)$. So TQBF ∈ P/poly, and if the $C_n$ are uniformly constructible then P = PSPACE. This is an explicit instance of the Koiran–Perifel transfer principle between VPSPACE and VP.

**Reading.** The Boolean thresholds are nilpotent → C$_=$P, solvable → CH, non-solvable → PSPACE. The algebraic thresholds sit lower: unipotent → VP (a torus with formal units is nilpotent but gives monomials x^N of exponential degree, so nilpotent alone does not give VP), metabelian → VNP-hard (outside VP), non-solvable → VPSPACE-type. With formal deflection strengths, scale-and-shift monodromy, which hyperbolic but solvable dynamics already has, is algebraically hard. Boolean hardness needs non-solvability.

### 6.3 Linearity is essential (Theorem 8)

Kharlampovich constructed finitely presented solvable groups (derived length 3) with undecidable word problem. Their SWP is undecidable, since words of length $m$ are a special case. So Theorem 3 really uses linearity. Free solvable groups are linear (Magnus embedding), so finitely generated free metabelian groups are covered by Theorem 3.

### 6.4 Physical transfers (Item 9)

No physical transfer is proved here. For the Coulomb system the linearised layer is non-solvable (6.1); for fixed $n\ge4$, restricted and four-vortex systems this is expected but not verified. What is missing in each case is the analogue of the paper's physical tracking estimates. These are additive error budgets across encounters, with prefix norms bounded by $2^{O(n)}$ (companion Theorem B).

---

## 7. Open questions

1. **Exact levels.** Where do SWP$(\mathrm{BS}(1,2))$ and SWP(lamplighter $\mathbb Z/2\wr\mathbb Z$) sit in CH? Are they C$_=$P-complete, or hard for $\mathrm{C}_=\mathrm P^{\mathrm{C}_=\mathrm P}$ or PP? Theorem 3 gives a level about the derived length plus 3.
2. **Positive words (monoids).** The paper's word is positive. Is the positive SWP of $\langle U,L\rangle^+$, or of every non-solvable linear semigroup, PSPACE-hard? Theorem 1 uses inverses.
3. **Non-linear groups.** Is SWP PSPACE-hard for every finitely generated non-solvable group with decidable word problem? For Grigorchuk's group and Thompson's group $F$, Bartholdi–Figelius–Lohrey–Weiß establish an efficient non-solvability property (SENS); if it holds uniformly with polynomial-time computable witnesses, Theorem 1's recursion applies. Is there a non-solvable group with SWP in CH?
4. **Smooth non-linearised logic.** Can a smooth system whose derivative groups along all orbits are solvable still be robustly PSPACE-hard, through nonlinear (KAM) effects?
5. **Algebraic (c) unconditionally.** Is the formal-shear family outside VP$^0_{\rm nb}$ unconditionally, for example from VP ≠ VNP and a VNP-hard projection inside a non-solvable succinct product?
6. **Physical transfers** (Section 6.4).

---

## 8. Credits

* I. Doron-Arad and E. Mossel, *The Three-Body Problem is Computationally Hard*, arXiv:2612.22767 (2026). The main theorem, the gate layer ($U$, $L$, Lemmas `lm:letters`, `lm:word`, `th:word`) and all physical estimates are theirs.
* D. A. Barrington (1989), bounded-width branching programs; D. Robinson (1993), NC¹-hardness of the word problem of $F_2$; U. Hertrampf, C. Lautemann, T. Schwentick, H. Vollmer and K. W. Wagner (1993), leaf languages and polynomial-time bit-reductions (finite groups).
* L. Bartholdi, M. Figelius, M. Lohrey and A. Weiß, *Groups with ALOGTIME-hard word problems and PSPACE-complete compressed word problems*, arXiv:1909.13781 (CCC 2020): SENS groups. M. Lohrey, compressed word problem of free groups in P.
* J. Tits, the Tits alternative (1972). A. I. Mal'cev and E. Kolchin, triangularisation of solvable linear groups. I. Schur, finitely generated periodic linear groups are finite. O. Kharlampovich (1981), finitely presented solvable group with undecidable word problem. W. Magnus, embedding of free solvable groups.
* N. Alon, combinatorial Nullstellensatz. M. O. Rabin, irreducibility test over finite fields.
* L. G. Valiant, VP and VNP. P. Koiran and S. Perifel, VPSPACE and transfer theorems (2009). The proof of VP ≠ VNP used in 7(b) is the 2026 preprint hexagon:2611.00954, as cited.
* Companion packages from the same crossover: DeflectionGatesSolvableGateLawAndRobustPSPACECeiling (Theorems A–D used and extended here), ThreeBodyPredictionBetweenPSPACEAndEXP, ThreeBodyPredictionWithOnlyTimeAsInput, ArithmeticPlacementOfThreeBodyQuestions.
