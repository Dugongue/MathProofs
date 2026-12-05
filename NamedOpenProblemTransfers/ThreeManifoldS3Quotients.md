# S₃ quotients of closed 3-manifold groups: a dichotomy reduced to one question

**Status.** The open case stays open. Proved here: a controlled-transvection lemma; a converse (bounded $b_1$ forces a polynomial-time algorithm); and NP-completeness under one stated hypothesis (H). Two citations are quoted from memory and flagged below. Written proof, not independently audited.

## The question

Samperton–Weiß, *Obstruction theory and the complexity of counting group homomorphisms*, arXiv:2602.02885v2, §1.6, consider four problems for a fixed finite group $G$: existence of a nontrivial homomorphism, existence of a surjection, and counting each of these. Apart from abelian $G$, simple $G$ (Kuperberg–Samperton) and their own Theorem 1, they describe the dichotomies as wide open. They name $G=D_6=S_3$ with $\Gamma=\pi_1(M^3)$ as one of the two most interesting open cases. Elder–Shen–Weiß (2025) prove that $S_3$-surjection is NP-hard for finitely presented groups, but not for 3-manifold groups.

**Counting is already settled.** Galindo, arXiv:2605.06984, proves the Bridges–Samperton dichotomy. With $A=\mathrm{Vec}_G$ it gives that $\#\mathrm{Hom}(\pi_1M^3,S_3)$ is #P-hard, and Möbius inversion extends this to surjections. This note concerns the **decision** problem: does $\pi_1(M)$ surject onto $S_3$?

## 1. Setup and the controlled-transvection lemma (PROVED)

Let $M=H_g\cup_W H_g$, where the mapping class $W$ acts trivially on $H_1(\Sigma_g;\mathbb F_2)/A$ ($A$ = span of the meridians) and preserves $A$ mod 2. Examples are products of squared Dehn twists (the level-2 subgroup), and twists $T_\gamma$ with $[\gamma]\in A$ mod 2. Then $H^1(M;\mathbb F_2)\cong\mathbb F_2^g$, with coordinates $x_i=\chi(b_i)$.

**(a) Counting by characters.** Write $S_3=\mathbb F_3\rtimes\mathbb F_2$. Homomorphisms $\pi_1(M)\to S_3$ lying over a character $\chi\ne0$ are the crossed homomorphisms $Z^1(\pi;\mathbb F_3^\chi)$, and $|Z^1|=3^{d(\chi)+1}$ with $d(\chi)=\dim H^1(M;\mathbb F_3^\chi)$; here $B^1=\mathbb F_3$. Thus
$$\#\mathrm{Hom}(\pi_1M,S_3)=|\mathrm{Hom}(\pi_1M,\mathbb Z/3)|+\sum_{\chi\ne0}3^{d(\chi)+1},$$
and $\pi_1(M)$ surjects onto $S_3$ if and only if $d(\chi)>0$ for some $\chi\ne0$. A homomorphism over $\chi$ is onto exactly when its cocycle is nonzero on $\ker\chi$, and coboundaries vanish on $\ker\chi$.

**(b) Lagrangian formula.** For $\chi\ne0$, $d(\chi)=\dim\big(L(\chi)\cap W_\chi L(\chi)\big)$ inside $H_\chi:=H^1(\Sigma;\mathbb F_3^\chi)\cong H^1(\tilde\Sigma_\chi;\mathbb F_3)^-$, which has dimension $2g-2$. Here $L(\chi)$, the image of $H^1(H_g;\mathbb F_3^\chi)$, is a Lagrangian of dimension $g-1$.

*Proof.* $H^1(M;\mathbb F_2)\to H^1(H_g;\mathbb F_2)$ is injective, because $\pi_1H\to\pi_1M$ is onto. Hence $\chi|_H\ne0$, $H^0$ vanishes on $H_g$ and on $\Sigma$, and the Euler characteristic gives the dimensions. Mayer–Vietoris begins $0\to H^1(M)\to H^1(H)\oplus H^1(H')\to H^1(\Sigma)$. Half-lives-half-dies over a field gives injectivity and the Lagrangian property. ∎

**(c) Lemma.** Let $W$ fix $\chi$, and let $\tilde W$ be a lift commuting with the deck involution $\tau$. If $\chi(\gamma)=1$, then $T_\gamma^2$ acts on $H_\chi$ as the identity. If $\chi(\gamma)=0$, it acts as the symplectic transvection $t_c$ with $c=\gamma'-\gamma''$, where $\gamma'$ and $\gamma''=\tau\gamma'$ are the two lifts.

*Proof.* If $\chi(\gamma)=1$, the annulus around $\gamma$ is double covered by one annulus, and the lift of the $4\pi$-twist is the full twist $T_{\tilde\gamma}$. Since $\tau\tilde\gamma=\tilde\gamma$ with orientation preserved, $\langle\tilde\gamma,v\rangle=-\langle\tilde\gamma,v\rangle=0$ for anti-invariant $v$ (characteristic 3), so the action on $H^-$ is trivial. If $\chi(\gamma)=0$, the lift is $T_{\gamma'}^2T_{\gamma''}^2$, and $\langle\gamma'',v\rangle=-\langle\gamma',v\rangle$ on $H^-$. This gives $v\mapsto v+2\langle\gamma',v\rangle(\gamma'-\gamma'')=v+\langle c,v\rangle c$. Similarly, $T_\gamma$ with $[\gamma]\in A$ mod 2 always acts as $t_c^{-1}$. ∎

So $W_\chi$ is a product of transvections, each switched on or off by one linear bit $\chi(\gamma_k)$: a branching program over $\mathrm{Sp}(2g-2,\mathbb F_3)$.

## 2. Listing characters cannot help (PROVED)

For one fixed $\chi$, $d(\chi)$ is computed by linear algebra over $\mathbb F_3$ on the twisted cellular chain complex, in polynomial time. If all but $O(\log n)$ characters could be ruled out, the problem would be in P. Hardness can only come from the existential quantifier over exponentially many characters, so any reduction needs uniform control over $\chi$.

## 3. Converse (PROVED)

**Proposition.** Suppose there is $N$ such that every closed orientable $M$ with $b_1(M;\mathbb F_2)\ge N$ has $\pi_1(M)\twoheadrightarrow S_3$. Then $S_3$-surjection for closed 3-manifolds is in P.

*Algorithm.* Compute $b=b_1(M;\mathbb F_2)$. If $b\ge N$, answer yes. Otherwise test the $2^b-1$ nonzero characters by twisted linear algebra, using 1(a). ∎

## 4. Decoupling gadget (PROVED, modulo the citations flagged)

Surface: $\Sigma=S\cup P\cup V_1\cup\dots\cup V_n$. Here $S$ is a workspace of genus $h=5$ with one boundary circle; each $V_i$ is a torus with one hole, with curves $a_i,b_i$; and $P$ is a sphere with $n+1$ holes. Gluing: $W=W_0\circ B\circ V$.

- $W_0$ is supported in $S$. It is congruent to the $a\leftrightarrow b$ swap mod 2 and to a prescribed element mod 3. The Chinese remainder theorem allows this, because $\mathrm{Sp}(2h,\mathbb Z)\to\mathrm{Sp}(2h,\mathbb Z/6)$ is onto.
- $B$ and $V$ are products of squared Dehn twists, so they lie in the level-2 subgroup. $B$ is the program; $V$ is supported in $P\cup\bigcup V_i$.

**(i) Characters.** $A+WA\equiv A_{\mathrm{var}}\oplus H_1(S)$ mod 2, so $H^1(M;\mathbb F_2)=\{\chi_x : x\in\mathbb F_2^n\}$, with $\chi_x(b_i)=x_i$ and $\chi_x$ zero on $S$, on every $a_i$ and on $P$. $P$ is $\chi$-trivial because its $H_1$ is generated by separating circles.

**(ii) Canonical splitting.** For $\chi_x\ne0$ put $K=\mathrm{supp}\,x$. Mayer–Vietoris along the separating circles gives an orthogonal decomposition
$$H_\chi=H_1(S;\mathbb F_3)\oplus\bigoplus_{i\notin K}H_1(V_i;\mathbb F_3)\oplus R_K,\qquad \dim R_K=2|K|-2.$$
The $S$-summand and the $V_i$-summands ($i\notin K$) are identified canonically for all $\chi$, by lifting into the sheet that contains a fixed lift $P'$ of $P$. Dimension check: $2h+2(n-k)+2k-2=2g-2$.

**(iii) Controlled gates.** Take a curve $\gamma\subset S\cup\mathrm{band}(P)\cup V_i$ in the class $s+\alpha a_i\pm b_i$. Then $\chi(\gamma)=x_i$.
- If $x_i=1$, $T_\gamma^2$ acts as the identity on all of $H_\chi$, by Lemma 1(c).
- If $x_i=0$, $T_\gamma^2$ acts as $t_c$ with $c=s+\alpha a_i\pm b_i\in W_i:=H_1(S)\oplus H_1(V_i)$. This holds because $\gamma$ lies in a connected $\chi$-trivial region through $P$. The transvection fixes the orthogonal complement of $W_i$.

**(iv) The controlled gates generate $\mathrm{Sp}(W_i)$.** Let $X=\{s+\alpha a\pm b\}$. It spans $W_i$, and its non-orthogonality graph is connected: $b$–$(s+a+b)$, $(s\pm b)$–$(a+b)$–$b$. So the generated group is irreducible. It is generated by transvections, and $\mathbb F_3$ has no proper subfield, so it is all of $\mathrm{Sp}(W_i)$ by McLaughlin, *Some groups generated by transvections*, Arch. Math. 1967 (quoted from memory). Hence for every $U\in\mathrm{Sp}(H_1(S))$ there is a fixed word that realizes "$U\oplus\mathrm{id}$ on $W_i$ if $x_i=0$, identity on $H_\chi$ if $x_i=1$". Unconditional twists $T_\delta^2$ with $\delta\subset S$ generate $\mathrm{Sp}(H_1(S;\mathbb F_3))$.

**(v) Program.** Embed $S_5\subset\mathrm{GL}_5(\mathbb F_3)\subset\mathrm{Sp}(10,\mathbb F_3)$ by $A\mapsto(A,A^{-\mathsf T})$. Barrington's theorem (1989) turns a formula $\varphi$ of size $m$ into a program of length $\mathrm{poly}(m)$ over $S_5$. The program outputs a fixed 5-cycle $\sigma$ if $\varphi(x)=1$ and the identity otherwise. Each instruction $(i,U_0,U_1)$ becomes a controlled block for $U_0U_1^{-1}$ followed by $U_1$ applied unconditionally. So $B_\chi=P(x)\oplus\mathrm{id}$ with $P(x)\in\{\mathrm{id},\sigma\}$ on $H_1(S)$.

**(vi) Readout.** Set $L_S=\mathrm{graph}(D)$ and $L'=W_0^{-1}L_S=\mathrm{graph}(D')$ in the $(E,F)$ basis of the $\mathrm{GL}_5$ embedding, with $D=\mathrm{diag}(1,0,0,0,0)$ and $D'=\mathrm{diag}(0,1,1,1,1)$.
- $D-D'=\mathrm{diag}(1,-1,-1,-1,-1)$ is invertible, so $L_S\cap L'=0$.
- $\sigma D\sigma^{\mathsf T}-D'=-\mathrm{diag}(0,0,1,1,1)$ has corank 2, so $\dim(L'\cap\sigma L_S)=2$.

Hence $e(x):=\dim(L_S\cap W_0P(x)L_S)$ equals 2 if $\varphi(x)=1$ and 0 otherwise. The mod-2 condition ($W_0L_S$ transverse to $L_S$ mod 2) is imposed independently through the Chinese remainder theorem.

**(vii) Total.** For $x\ne0$, $d(\chi_x)=D_{\mathrm{var}}(x)+e(x)$, where $D_{\mathrm{var}}(x)=d_{M_{\mathrm{var}}}(\chi_x)$ and $M_{\mathrm{var}}:=H_n\cup_V H_n$ is closed. The $S$-summand and the variable summands do not interact: they are orthogonal, and $B$ acts as the identity off $H_1(S)$.

**(viii) Size.** Each squared twist is a $-1/2$ surgery on a curve in a level of $\Sigma\times I$. So $M$ has a triangulation of polynomial size, hence a Heegaard diagram of polynomial size via the dual handle decomposition.

## 5. Theorem (CONDITIONAL)

**Hypothesis (H).** There is a polynomial-time family of level-2 mapping classes $V_n\in\mathrm{Mod}(\Sigma_{n,1})$ such that $M_{\mathrm{var}}(n)=H_n\cup_{V_n}H_n$ has no $S_3$ quotient; equivalently, $d(\chi)=0$ for all $2^n-1$ nonzero characters.

**Theorem.** Under (H), deciding whether $\pi_1(M)\twoheadrightarrow S_3$ for a closed 3-manifold $M$ is NP-complete.

*Proof.* NP membership: guess $\chi$ and check $d(\chi)>0$. Hardness: apply §4 to $\varphi\wedge y$ with a fresh variable $y$, so that $x=0$ is never a witness. Then $d(\chi_x)>0$ if and only if $\varphi(x)=1$. The count is $\#\mathrm{Hom}=|\mathrm{Hom}(\pi,\mathbb Z/3)|+3(2^n-1-\#\varphi)+27\cdot\#\varphi$, so the construction is also parsimoniously #P-hard. ∎

With §3, the decision problem reduces to one question:

> **Do $S_3$-free closed 3-manifolds have unbounded $b_1(\cdot;\mathbb F_2)$?**

If they do, in constructible level-2 form, the problem is NP-complete. If they do not, it is in P. What separates the two directions is the requirement "constructible, level 2, with Heegaard genus equal to $b_1(\mathbb F_2)$".

## 6. Evidence on (H) (not proofs)

- $n=3$: torus bundles with monodromy $\equiv I$ mod 6 work. The Prym part has dimension 0, and level 3 kills the base character. $T^3$ is the case $\varphi=\mathrm{id}$.
- Pairwise designs, where $V$ is a product of $T_{b_j}^2$ and $T_{\varepsilon_{jl}}^2$ with $\varepsilon_{jl}$ in class $b_j+b_l$, fail for $n\ge6$. They need every induced weighted Kirchhoff count to be nonzero mod 3. On triangles with $\pm1$ weights this means no monochromatic triangle, which $R(3,3)=6$ forbids. Not audited.
- Mapping tori of $\Sigma_\gamma$ with monodromy $\varphi$ in level 6: (H) becomes the requirement that the lifted monodromy has no eigenvalue $\pm1$ on any of the $4^\gamma-1$ Prym summands. For $\gamma=2$ this means trace 0 on 15 blocks in $\mathrm{SL}(2,3)$. No such $\varphi$ was found or excluded.
- Heuristic: for a random $V$ each character is transverse with probability about 0.6, and all $2^n$ events would have to hold at once. This weakly favours "bounded", that is, the problem being in P. No proof either way.

## 7. A partial formula for plumbed manifolds (SKETCH, superseded for counting)

Let $M_G$ be the plumbing over a graph $G$ in which each edge is doubled with opposite signs, with all genera 0 and all Euler numbers 0. Then $H^1(M;\mathbb F_2)=\mathbb F_2^V$ (fibre bits $y$) $\oplus\ \mathbb F_2^{b_1(G')}$ (cycle bits). Let $Z=\{v:y_v=0\}$, let $I=\{v\in Z :\text{all $G$-neighbours lie in }Z\}$, and let $m_Z=|E(G[Z])|$. Mayer–Vietoris gives, for $\chi\ne0$,
$$d(\chi)=2m_Z+2e(Z,Z^c)-2|Z\setminus I|+|I|-\mathrm{rk}\,r_0-\mathrm{rk}\,A_I,$$
where $r_0$ is the sign-twisted coboundary from $\bigoplus_{v\in I}\mathbb F_3$ to the tori, and $A_I$ is the $I\times I$ matrix with $a_{vu}=\varepsilon_e(1-(-1)^{\zeta_e})$ for each doubled edge $e$; here $\zeta_e$ is the edge's parallel-cycle bit and $\varepsilon_e$ the tree sign. Check: $Z=\emptyset$ gives $d=0$. This was aimed at counting, which Galindo's theorem now settles.

## Weakest steps

1. McLaughlin's theorem is quoted from memory. A direct generation argument is available but is not written out.
2. The sign conventions for the canonical sheet in 4(ii). A global sign does not change the subspaces involved.
3. Hypothesis (H) itself.

## Prior art

A search of this repository found no 3-manifold $S_3$ decision result. Papers citing arXiv:2602.02885 and Elder–Shen–Weiß were not checked online.
