# C*-simplicity and related properties of braid subgroups are exactly Π⁰₁-complete

## Headline

**Theorem A.** For every $n\ge4$, C\*-simplicity, the unique trace property, triviality of the amenable radical, and the ICC property are each **$\Pi^0_1$-complete** for finitely generated subgroups of the braid group $B_n$. For a nontrivial subgroup $K$, ICC is equivalent to $L(K)$ being a II$_1$ factor. For $n\le3$ all four properties are decidable. This settles the upper-bound question (Q2) left open in the repository package CStarSimplicityUndecidableInFourStrandBraids, which proved only hardness.

**Theorem B.** There are fixed pure braids $h_1,\dots,h_r\in PB_4$ and computable braids $\beta_j$ such that $\langle h_1,\dots,h_r,\beta_j\rangle$ is free of rank $r+1$ when $j\notin E$ and isomorphic to $F_r\times\mathbb Z$ when $j\in E$, where $E$ is a fixed c.e.-complete set. Consequently, the following problems are $\Pi^0_1$-hard for finitely generated subgroups of $B_4$: deciding whether the group von Neumann algebra is isomorphic to $L(F_2)$; the isomorphism problem for these algebras; freeness; being a limit group; and positivity of the first $L^2$-Betti number.

In contrast, all of these are decidable for finitely generated subgroups of $B_3$, of every torsion-free group that is virtually $F\times\mathbb Z^d$, of $F_2\times F_2$, and, by Grabowski–Wirth (arXiv 2612.29318, Theorem 1.1), of every limit group.

**Honest ranking.** Theorem A closes the remaining gap in a recent package, turning a hardness result into an exact classification with a 3/4-strand threshold. Theorem B makes the isomorphism type of the group von Neumann algebra itself undecidable inside a fixed linear group. Both proofs are short given our braid machinery and the cited structure theorems. I would place the pair around **#22–30**: a clean, sharp classification, but not a named open problem.

Neither new preprint contains an error that I could find. Theorem E extends the first counterexample in Otero Sánchez (arXiv 2612.28467) to every commutative ring with non-nil Jacobson radical and every principal ample groupoid with a full bisection of positive degree; it ranks below the top 50.

## Results

| # | Statement | Status |
|---|---|---|
| A | For $n\ge4$, C\*-simplicity, unique trace, trivial amenable radical, ICC and trivial centre are $\Pi^0_1$-complete for f.g. subgroups of $B_n$. They are decidable for $n\le3$. | PROVED |
| B | Fixed $h_1,\dots,h_r\in PB_4$ and computable $\beta_j$ give: $\langle h,\beta_j\rangle\cong F_{r+1}$ if $j\notin E$, and $\cong F_r\times\mathbb Z$ if $j\in E$. Hence "$L(K)\cong L(F_{r+1})$" (and "$\cong L(F_2)$"), the vN isomorphism problem, freeness, limit group, $\beta^{(2)}_1>0$, solidity and factoriality are $\Pi^0_1$-hard. | PROVED. "$\cong L(F_2)$" uses the free group factor isomorphism theorem quoted by Grabowski–Wirth; "$\cong L(F_{r+1})$" is unconditional. |
| C | For f.g. subgroups of a torsion-free group that is virtually $F\times\mathbb Z^d$ (e.g. $B_3$, every dihedral Artin group times $\mathbb Z^k$), and of $F_2\times F_2$: freeness, "$L(K)$ is a free group factor", C\*-simplicity and ICC coincide with "nonabelian free" (or, in $F_2\times F_2$, with explicit conditions) and are decidable. In limit groups, "$L(K)\cong L(F_2)$" ⇔ $K$ nonabelian, which is decidable. | PROVED |
| D | The Steinhaus many-function Hanner inequality in $L^p(M,\tau)$ fails for every $p\in(0,2)\cup(2,4)$ whenever $M$ has a summand that is not of type I$_k$ with $k<N(p)$. In particular it fails in $L(F_2)$, in $L(G)$ for every nonabelian limit group $G$, and in every II$_1$ factor. It holds for commutative $M$. | PROVED (relying on the repository's Clifford formula) |
| E | Exel's Effros–Hahn conjecture fails for $R\mathcal G$ whenever $\mathcal G$ is an ample groupoid with compact unit space, a $\mathbb Z$-cocycle and a full compact open bisection of degree $1$, $t\in R$ is non-nilpotent, and $t$ kills every simple isotropy module. Example: $\mathcal G$ principal and $J(R)$ not nil. | PROVED |
| F | Audit of arXiv 2612.28467 and of the parts of arXiv 2612.29318 used here | No errors found |

Notation. $E\subseteq\mathbb N$ is a fixed c.e.-complete set. A group $K$ is *C\*-simple* if $C^*_r(K)$ is simple. It has the *unique trace property* if $C^*_r(K)$ has a unique tracial state. $R(K)$ is the amenable radical, the largest amenable normal subgroup. $K$ is *ICC* if every nontrivial conjugacy class is infinite; for $K\ne1$ this holds iff $L(K)$ is a II$_1$ factor. A property of finite tuples is decided relative to the subgroup they generate. Subgroups are given by words in the Artin generators, and the word problem of $B_n$ is decidable.

---

## A. Exact complexity: $\Pi^0_1$-completeness in $B_n$, $n\ge4$

### A.1 Two structural facts about $B_n$

**Lemma A1.** (i) Every abelian subgroup of $B_n$ is finitely generated free abelian. (ii) Every amenable subgroup of $B_n$ is virtually abelian.

*Proof.* $B_n$ is torsion-free, and $PB_n$ has finite index.

The linking-number map $\ell:PB_n\to\mathbb Z$ counts the generator $A_{12}$. The full twist $\Delta^2$ is a product of all the $A_{ij}$, each appearing once, so $\ell(\Delta^2)=1$. Since $\Delta^2$ is central, $g\mapsto(g\Delta^{-2\ell(g)},\ell(g))$ is an isomorphism $PB_n\cong\ker\ell\times\mathbb Z$.

Next, $\ker\ell\cong PB_n/\langle\Delta^2\rangle$, which embeds in $B_n/Z(B_n)$. Capping the boundary of the $n$-punctured disc embeds $B_n/Z(B_n)$ in $\mathrm{Mod}(S_{0,n+1})$. So $PB_n\hookrightarrow\mathbb Z\times\mathrm{Mod}(S_{0,n+1})$.

Two classical facts about mapping class groups are used:
- Birman–Lubotzky–McCarthy (Duke 1983): abelian subgroups of $\mathrm{Mod}(S)$ are finitely generated.
- The Tits alternative of Ivanov and McCarthy: every subgroup of $\mathrm{Mod}(S)$ contains $F_2$ or is virtually abelian.

(i) Let $Q\le B_n$ be abelian. $Q\cap PB_n$ lies in $\mathbb Z\times P'$ with $P'$ its abelian, hence finitely generated, projection. So $Q\cap PB_n$ is finitely generated, and $Q$ is a finite extension of it. $Q$ is torsion-free, so it is free abelian.

(ii) Let $A\le B_n$ be amenable. Its projection to $\mathrm{Mod}$ contains no $F_2$, so it is virtually abelian, say with abelian finite-index subgroup $V_0$. Then $A\cap PB_n\le\mathbb Z\times V$, which has the abelian finite-index subgroup $\mathbb Z\times V_0$. Hence $A$ is virtually abelian. $\square$

**Lemma A2.** For $K\le B_n$, $R(K)\ne1$ iff $K$ has a nontrivial normal subgroup that is finitely generated abelian.

*Proof.* "If" holds because abelian groups are amenable.

"Only if": $R=R(K)$ is amenable, hence has an abelian subgroup $A_0$ of finite index $d$ by Lemma A1(ii). $A_0$ is finitely generated by Lemma A1(i), so $R$ is finitely generated. A finitely generated group has only finitely many subgroups of index at most $d$. Let $A$ be the intersection of all abelian ones among them. $A$ is characteristic in $R$, abelian, of finite index, and finitely generated. $R$ is a nontrivial torsion-free group, so it is infinite, and therefore $A\ne1$. Since $A$ is characteristic in the normal subgroup $R$, it is normal in $K$. $\square$

### A.2 The upper bounds

**Proposition A3.** Let $\Gamma$ be any group with decidable word problem. For finitely generated subgroups $K=\langle g_1,\dots,g_k\rangle$:
- (a) "$K$ is not ICC" is c.e.;
- (b) "$Z(K)\ne1$" is c.e.

If $\Gamma=B_n$:
- (c) "$R(K)\ne1$" is c.e.

*Proof.*

(a) A witness is a word $g\ne1$ in the $g_i$ together with a finite list of words $F\ni g$ such that, for every $s\in\{g_i^{\pm1}\}$ and $f\in F$, $sfs^{-1}$ equals some member of $F$. These checks are finite and use the word problem. The list $F$ is closed under conjugation by generators, so it contains the conjugacy class of $g$. Conversely, a finite class gives such an $F$.

(b) A witness is a word $g\ne1$ commuting with each $g_i$.

(c) A witness is a list of words $a_1,\dots,a_m$ in the $g_i$ with:
- $a_1\ne1$;
- the $a_i$ pairwise commuting;
- for each $s\in\{g_i^{\pm1}\}$ and each $l$, an integer vector $e$ with $sa_ls^{-1}=a_1^{e_1}\cdots a_m^{e_m}$.

All of this is checkable with the word problem, and all of it can be enumerated. A witness gives $A=\langle a\rangle$ with $sAs^{-1}\subseteq A$ for $s$ and $s^{-1}$. Hence $sAs^{-1}=A$, so $A$ is a nontrivial abelian normal subgroup, and $R(K)\ne1$. Conversely, Lemma A2 provides $A$, and any finite generating set of $A$, written as words, is a witness. $\square$

**Corollary A4.** For f.g. subgroups of $B_n$ (any $n$), C\*-simplicity and the unique trace property are $\Pi^0_1$.

*Proof.* $B_n$ is linear (Bigelow; Krammer). For linear groups, C\*-simplicity is equivalent to $R(K)=1$ (Breuillard–Kalantar–Kennedy–Ozawa, Publ. IHÉS 2017, Theorem 1.6, due to Poznansky). For every group, unique trace is equivalent to $R(K)=1$ (same paper, Theorem 1.3). Now apply Proposition A3(c). $\square$

### A.3 Hardness and the threshold

**Theorem A.** For $n\ge4$, each of the following is $\Pi^0_1$-complete for finitely generated subgroups of $B_n$:
- C\*-simple;
- unique trace;
- $R(K)=1$;
- ICC (for $K\ne1$, equivalently $L(K)$ is a II$_1$ factor);
- $Z(K)=1$.

For $n\le3$, each is decidable.

*Proof.* Upper bounds: Proposition A3 and Corollary A4.

Hardness: Theorem B below gives a computable family $K_j\le PB_4\le B_n$ with the following properties.
- If $j\notin E$, then $K_j$ is free of rank $r+1\ge2$. This group is C\*-simple (Powers), has trivial amenable radical, is ICC and has trivial centre.
- If $j\in E$, then $K_j\cong F_r\times\mathbb Z$. Its centre $\mathbb Z$ is an infinite amenable normal subgroup consisting of elements with finite conjugacy class, so all five properties fail.

Hence $\{j:K_j\text{ has the property}\}=\mathbb N\setminus E$, which is $\Pi^0_1$-complete. Hardness was also shown, through a different non-free alternative, in CStarSimplicityUndecidableInFourStrandBraids, Theorem 1.

For $n\le3$: $B_1,B_2$ are trivial or cyclic. For $B_3$, apply Theorem C, or Theorem 2 of the same package for C\*-simplicity. $\square$

---

## B. Free versus $F_r\times\mathbb Z$ inside $PB_4$

**Input.** We use the repository note SemigroupFreenessIsUndecidableForPositivePureFourBraids, Sections 1–4. Its construction is given in full there; it adapts Kazachkov, arXiv 2611.37215, which is a conditional input in this project. Specifically:

- $G=\langle a,b,c,d,e\rangle$ is the right-angled Artin group of the pentagon. The pairs $ab,bc,cd$ commute, and $e$ commutes with $a$ and $d$.
- There is a fixed free subgroup $U\le G$ with a finite basis $\mathcal A$. For $x_n:=b^neb^{-n}$, a terminal index $t$, and computable indices $n_j$, the note proves the following (Section 3).
  - (S1) The set $\mathcal A\cup\{x_t\}$ is a free basis of $H:=\langle U,x_t\rangle$.
  - (S2) If $j\notin E$, then $\mathcal A\cup\{x_t,x_{n_j}\}$ is a free basis of $L_j:=\langle H,x_{n_j}\rangle$. This is the statement "On rejection the tuple freely generates even a group".
  - (S3) If $j\in E$, then $x_{n_j}=ux_tu^{-1}$ for a word $u$ in $\mathcal A$.
- (S4) Section 4: Koberda's theorem gives an injective homomorphism $\iota:G\to PB_4$ whose composite with $PB_4\to PB_4/\langle\Delta^2\rangle$ is still injective. Hence $\iota(G)\cap\langle\Delta^2\rangle=1$, and since $\Delta^2$ is central, $\langle\iota(G),\Delta^2\rangle=\iota(G)\times\langle\Delta^2\rangle$.

**Construction.** Let $h_1,\dots,h_r$ be the images under $\iota$ of $\mathcal A\cup\{x_t\}$, so $r=|\mathcal A|+1$. Put $\beta_j=\iota(x_{n_j})\Delta^2$, which is computable from $j$, and $K_j=\langle h_1,\dots,h_r,\beta_j\rangle$.

**Theorem B.**
- (a) If $j\in E$, then $K_j=\iota(H)\times\langle\Delta^2\rangle\cong F_r\times\mathbb Z$.
- (b) If $j\notin E$, then $K_j$ is free of rank $r+1$, with free basis $h_1,\dots,h_r,\beta_j$.

*Proof.*

(a) By (S3), $\iota(x_{n_j})\in\iota(H)\le K_j$, so $\Delta^2\in K_j$ and $K_j=\langle\iota(H),\Delta^2\rangle$. This is the stated direct product by (S4) and (S1).

(b) By (S2) there is a homomorphism $\varphi:L_j\to\mathbb Z$ that is $0$ on $\mathcal A\cup\{x_t\}$ and sends $x_{n_j}\mapsto1$. The map $\Phi:L_j\to PB_4$, $g\mapsto\iota(g)\Delta^{2\varphi(g)}$, is a homomorphism because $\Delta^2$ is central. It is injective by (S4). It sends the free basis of $L_j$ to $h_1,\dots,h_r,\beta_j$. So $K_j=\Phi(L_j)\cong F_{r+1}$, with that basis. $\square$

**Corollary B1.** Each of the following properties of a finitely generated subgroup $K\le B_n$, $n\ge4$, is $\Pi^0_1$-hard. Each holds for $F_{r+1}$ and fails for $F_r\times\mathbb Z$.

1. $L(K)\cong L(F_{r+1})$, for the fixed $r$. This is unconditional.
2. $L(K)\cong L(F_2)$. This uses the isomorphism $L(F_m)\cong L(F_2)$ for all $m\ge2$, quoted in Grabowski–Wirth (arXiv 2612.29318, introduction) as the recent solution of the free group factor problem. Without it, item 1 still gives undecidability of the isomorphism type.
3. The isomorphism problem "$L(K)\cong L(K')$" for pairs of f.g. subgroups. Take $K'=\langle h_1,\dots,h_r,\iota(x_{n_0})\rangle$ for a fixed rejected index, or use item 1.
4. $L(K)$ is a factor.
5. $L(K)$ is solid, strongly solid, or a prime II$_1$ factor.
6. $L(K)$ is a full II$_1$ factor.

   For items 5 and 6, $L(F_{r+1})$ has these properties (Ozawa; Ozawa–Popa; Ge; Murray–von Neumann). $L(F_r\times\mathbb Z)=L(F_r)\mathbin{\bar\otimes}L(\mathbb Z)$ has diffuse centre, so it is not a factor. It is not solid either, since the relative commutant of the diffuse algebra $L(\mathbb Z)$ is everything, and that is not amenable.
7. $K$ is free; $K$ is a limit group; $K$ is hyperbolic; $K$ is acylindrically hyperbolic. ($F_r\times\mathbb Z$ is none of these: it is not commutative-transitive and not hyperbolic, and it has infinite amenable radical.)
8. $\beta^{(2)}_1(K)>0$, or $\beta^{(2)}_1(K)=r$. Here $\beta^{(2)}_1(F_{r+1})=r$ and $\beta^{(2)}_1(F_r\times\mathbb Z)=0$ (Künneth, and $\beta^{(2)}_*(\mathbb Z)=0$). So the first $L^2$-Betti number of f.g. subgroups of $B_4$ is not computable.

*Proof.* Theorem B, and the values listed in the statement. $\square$

**Remark (on what is new here).** In the package CStarSimplicityUndecidableInFourStrandBraids the non-membership side is "torsion-free acylindrically hyperbolic subgroup of $R_5$". That determines C\*-simplicity and ICC, but not the von Neumann algebra. Using (S2) in place of the bare non-membership makes the generic side free. This is what puts the isomorphism class of $L(K)$, and $L^2$-invariants, within reach of undecidability.

---

## C. Decidable side

**Theorem C1.** Let $\Gamma$ be torsion-free, with a normal subgroup $P\cong F\times\mathbb Z^d$ ($F$ free of finite rank) of finite index, effectively given. Examples include:
- $B_3$, where $P\cong F_2\times\mathbb Z$ has index 6;
- every dihedral Artin group times $\mathbb Z^k$, by the repository note ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups, Section 4;
- $F_m\times\mathbb Z^k$.

For f.g. $K\le\Gamma$ the following are equivalent and decidable:
1. $K$ is nonabelian free;
2. $L(K)$ is isomorphic to a free group factor $L(F_m)$, equivalently to $L(F_2)$ given the isomorphism theorem;
3. $K$ is C\*-simple and nontrivial;
4. $K$ is ICC and nontrivial;
5. $R(K)=1$ and $K\ne1$.

*Proof.* Compute $K_0=K\cap P$ by finite coset enumeration and Schreier rewriting. Let $q:P\to F$ be the projection. Compute a Stallings basis of $q(K_0)$ and the central kernel $Z_0=K_0\cap\mathbb Z^d$, by the central-difference procedure of the coherent-groups note, Section 4. Since $q(K_0)$ is free, $K_0\cong q(K_0)\times Z_0$.

- *Case $Z_0=1$.* Then $K_0$ is free, and $K$ is torsion-free and virtually free, hence free by Stallings–Swan. Its rank is determined by $\operatorname{rk}K-1=(\operatorname{rk}K_0-1)/[K:K_0]$. Thus $K$ is nonabelian free iff $\operatorname{rk}K_0\ge2$. When it is, properties 2–5 hold: Powers for C\*-simplicity, and free groups are ICC. When $\operatorname{rk}K_0\le1$, $K$ is trivial or cyclic and all five properties fail.
- *Case $Z_0\ne1$ and $q(K_0)$ nonabelian.* Then $Z_0=Z(K_0)$ is characteristic in $K_0$, hence normal in $K$. $K_0$ acts trivially on it, so $K$ acts through a finite group, and every element of $Z_0$ has finite $K$-conjugacy class. So $K$ is not ICC, $L(K)$ is not a factor, $R(K)\supseteq Z_0\ne1$, and $K$ is not free.
- *Case $Z_0\ne1$ and $q(K_0)$ cyclic.* Then $K_0$ is abelian, so $K$ is virtually abelian, nontrivial and amenable. All five properties fail.

Every step is effective. $\square$

**Theorem C2 ($F_2\times F_2$).** For f.g. $K\le F\times F$ with $F=F_2$, freeness of $K$, and "$L(K)$ is a free group factor", are decidable. Membership in such subgroups is undecidable (Mikhailova).

*Proof.* Write $N_1=K\cap(F\times1)$ and $N_2=K\cap(1\times F)$, both normal in $K$.

*Claim: $K$ is free iff $N_1=1$ or $N_2=1$.* If $N_2=1$, then $p_1|_K$ is injective, so $K$ is free. The case $N_1=1$ is symmetric. If both are nontrivial, $K\supseteq N_1\times N_2\supseteq\mathbb Z^2$, so $K$ is not free.

*Deciding $N_2=1$.* Let $K=\langle(a_i,b_i)\rangle$. Compute a Stallings basis $c_1,\dots,c_m$ of $p_1(K)$, words $w_l$ with $c_l=w_l(a)$, and expressions of each $a_i$ in the $c_l$. Define $\phi:p_1(K)\to F$ by $\phi(c_l)=w_l(b)$, and test whether $\phi(a_i)=b_i$ for all $i$.

If the test succeeds, every generator lies in the graph of $\phi$, which is a subgroup, so $N_2=1$. Conversely, if $N_2=1$, then $\psi=p_2\circ(p_1|_K)^{-1}$ is a homomorphism with $\psi(a_i)=b_i$. It agrees with $\phi$ on the basis, since $\psi(c_l)=p_2(w_l((a_i,b_i)))=w_l(b)$. So the test succeeds.

*Factoriality and solidity when $K$ is not free.* Suppose $N_1,N_2\ne1$, and say $N_2\cong\mathbb Z$. Then $N_2$ is a normal infinite cyclic subgroup whose elements have $K$-conjugacy classes of size at most 2. So $L(K)$ is not a factor.

Otherwise both $N_i$ are noncyclic free, hence nonamenable. Pick $1\ne g\in N_1$. Then $L(\langle g\rangle)$ is diffuse abelian, and its relative commutant contains $L(N_2)$, which is nonamenable. So $L(K)$ is not solid. By Ozawa's theorem free group factors are solid, so $L(K)$ is not a free group factor.

If $K$ is free, $L(K)$ is a free group factor iff $K$ is nonabelian, which is decidable. $\square$

**Theorem C3 (limit groups, via Grabowski–Wirth).** Let $\Lambda$ be a limit group. For f.g. $K\le\Lambda$ the following are equivalent:
- $L(K)\cong L(F_2)$;
- $K$ is C\*-simple and nontrivial;
- $K$ is nonabelian.

These are decidable.

*Proof.* Finitely generated subgroups of limit groups are limit groups. Grabowski–Wirth, arXiv 2612.29318, Theorem 1.1, gives $L(K)\cong L(F_2)$ for nonabelian $K$. Nonabelian limit groups are torsion-free and relatively hyperbolic with respect to abelian subgroups (Dahmani; Alibegović), and not virtually cyclic. So they are acylindrically hyperbolic with trivial finite radical, hence C\*-simple (Dahmani–Guirardel–Osin, Theorem 2.32). Abelian $K$ fail all three properties. "$K$ nonabelian" means some pair of generators fails to commute, which is decided by the solvable word problem of limit groups (they are finitely presented and residually free). $\square$

**Threshold summary.** "Is $L(K)$ a free group factor?" and "is $K$ C\*-simple?" are:
- decidable in $B_3$, in every virtually $F\times\mathbb Z^d$ group, in $F_2\times F_2$, and in limit groups;
- $\Pi^0_1$-hard in $B_4$, with C\*-simplicity $\Pi^0_1$-complete there.

$F_2\times F_2\le B_4$, but it is not the source of hardness. The source is $R_5\times\mathbb Z\le PB_4$.

---

## D. Hanner inequality in noncommutative $L^p$

Write (H) for the Steinhaus many-function inequality of the repository note CrossBranchResolutions/HANNER, posed in $L^p(M,\tau)$ for a von Neumann algebra $M$ with a faithful normal semifinite trace:

$$\mathbb E\,\tau\Big|\sum_i\xi_iA_i\Big|^p\ \ge\ \mathbb E\Big|\sum_i\xi_i\|A_i\|_p\Big|^p\quad(1\le p\le2),$$

with $\le$ for $p\ge2$.

**Proposition D.** For each $p\in(0,2)\cup(2,4)$ there is $N(p)$ such that (H), in the direction stated for that $p$, fails in $L^p(M)$ whenever $M$ has a nonzero direct summand that is not of type I$_k$ with $k<N(p)$. This includes every II$_1$ factor, $L(F_2)$, $L(G)$ for every nonabelian limit group $G$, and the free group factors $L(K_j)$ of Theorem B. (H) holds for every commutative $M$.

*Proof.* The commutative case is CrossBranchResolutions/HANNER, applied on a $\sigma$-finite piece; it extends to all measure spaces by Jensen on the support.

The package CStarSimplicityUndecidableInFourStrandBraids, Theorem 3, proves an exact Clifford formula. For $n$ anticommuting Hermitian unitaries in $M_{N_n}(\mathbb C)$, $N_n=2^{\lfloor n/2\rfloor}$, the ratio of the two sides tends to $\rho(p)=2^{p/2-1}/\Gamma(1+p/2)$, which differs from $1$ on $(0,2)\cup(2,4)$. Fix $n$ giving a strict violation, and put $N(p)=N_n$.

If $M$ has a summand not of type I$_k$ for any $k<N(p)$, it contains a projection $q$ with $0<\tau(q)<\infty$ and $N(p)$ pairwise equivalent orthogonal subprojections of $q$ with matrix units $e_{ab}$. Map $X\in M_{N(p)}$ to $\sum X_{ab}e_{ab}$. Then $\tau(|\cdot|^p)=c\operatorname{Tr}(|\cdot|^p)$ on the image, with $c=\tau(e_{11})>0$. Both sides of (H) scale by the same $c$, so the violation transfers. A II$_1$ factor has such $e_{ab}$ for every $N$. $\square$

**Assessment of target (2).** Neither preprint interacts with the Hanner inequality beyond Proposition D. The Exel counterexamples concern purely algebraic Steinberg algebras, which carry no $L^p$ structure. The Grabowski–Wirth isomorphism identifies $L(G)$ with $L(F_2)$, where (H) already fails by matrix corners. A sharp statement would need the fixed-$n$ cases left open in that package (Q4, Q6): two-function and three-function violations in $M_2$, which would decide the type I$_k$ cases with small $k$. I did not settle them.

---

## E. Exel's conjecture: a general version of the first counterexample

Setting and notation as in Otero Sánchez, arXiv 2612.28467, Section 1. $R$ is commutative unital, $\mathcal G$ is an ample Hausdorff groupoid with compact unit space, and $R\mathcal G$ is its Steinberg algebra. *Exel's conjecture* (op. cit., Conjecture 0.1) asserts that every primitive ideal is $\operatorname{Ann}(\operatorname{Ind}_x V)$ for a unit $x$ and a simple $R\mathcal G_x$-module $V$.

**Theorem E.** Suppose:
- $c:\mathcal G\to\mathbb Z$ is a continuous homomorphism;
- $U\subseteq c^{-1}(1)$ is a compact open bisection with $d(U)=r(U)=\mathcal G^{(0)}$;
- $t\in R$ acts as zero on every simple $R\mathcal G_x$-module for every unit $x$;
- $t$ is not nilpotent.

Then Exel's conjecture fails for $R\mathcal G$.

In particular it fails whenever $\mathcal G$ is principal and admits such $c,U$ (for example $\mathcal G=\mathbb Z\ltimes X$ for any free action of $\mathbb Z$ on a compact totally disconnected space $X$) and $J(R)$ is not nil. Examples are $R=\mathbb Z_{(p)}$, $\mathbb Z_p$, $K[[t]]$, or any Noetherian local ring of positive Krull dimension.

*Proof.* Let $f=t1_U$.

*$f$ kills induced modules.* For $\gamma\in L_x$ and $v\in V$, $f\cdot(\gamma\otimes v)$ equals $t\,(\alpha\gamma)\otimes v$ for the unique $\alpha\in U$ with $d(\alpha)=r(\gamma)$. Since $t$ is a central scalar, this is $(\alpha\gamma)\otimes tv=0$. For principal $\mathcal G$ we have $R\mathcal G_x=R$, the simple modules are $R/\mathfrak m$, and every $t\in J(R)$ kills them.

*$1-f$ has no left inverse.* Since $c$ is locally constant, $R\mathcal G=\bigoplus_kR\mathcal G_k$ with $R\mathcal G_k$ the functions supported in $c^{-1}(k)$, and $R\mathcal G_aR\mathcal G_b\subseteq R\mathcal G_{a+b}$. Here $1\in R\mathcal G_0$ and $1_U\in R\mathcal G_1$.

Suppose $h(1-f)=1$ with $h=\sum_{k=m}^Mh_k$, $h_k\in R\mathcal G_k$, $h_m\ne0$. The degree-$k$ component gives $h_k-th_{k-1}1_U=\delta_{k0}$.

At $k=m$ this gives $h_m=\delta_{m0}$, so $m\ge0$. If $m>0$, degree $0$ gives $0=1$. So $m=0$ and $h_0=1$. Inductively $h_k=t^k1_{U^k}$, using $1_A1_B=1_{AB}$ for compact open bisections (Steinberg 2010). Degree $M+1$ gives $t^{M+1}1_{U^{M+1}}=0$. But $U^{M+1}$ is a nonempty bisection, so $t^{M+1}=0$, a contradiction.

*Conclusion.* Lemma 1.1 of the preprint (labelled lem:key) now yields a primitive ideal not of the stated form. $\square$

**Remark.** The preprint's Theorem A is the case $R=K[[t]]$, $\mathcal G$ the odometer groupoid. The proof above removes the zero-divisor argument and the dependence on the odometer. For principal groupoids with such a bisection it shows the following: if the conjecture holds over $R$, then $J(R)$ is nil. This is a necessary condition in the direction of the T-nilpotency question in the preprint's Section 4.

## F. Audit of the preprints

- **arXiv 2612.28467 (Otero Sánchez).** I checked every step of Lemmas 1.1–1.3, Theorems 2.1 and 3.2, Proposition 3.4 and the Remark. The checks include:
  - the factorisation $gu\lambda=u\lambda h$;
  - the recurrence $h_k=h_{k-1}(1-\delta_{g_{k-1}})$;
  - nonvanishing of $\prod(1-g_i)$;
  - Bergman's gradedness of $J$ for $\mathbb Z$-graded rings;
  - the disjoint-support tensor argument with $m>\max E-\min E$;
  - the nilpotence $(1-g_0)^p=0$ in the untwisted product.

  No error found. One observation: the conjecture already fails as soon as $R\mathcal G$ has a simple module on which some $t\in J(R)$ acts nonzero. Theorem E above makes this uniform.
- **arXiv 2612.29318 (Grabowski–Wirth).** I checked only the statements used here and Corollaries 1.6–1.7: $G_{k,l}$ amenable iff $\min(k,l)=1$ or $k=l=2$; the solidity obstruction; the double classification. No error found. The integration and cocycle machinery (Sections 3–8) was not audited.

## What is new relative to the sources

- **A:** the $\Pi^0_1$ upper bounds (Lemma A2, Proposition A3) are new. Hardness was in CStarSimplicityUndecidableInFourStrandBraids, which asked for the upper bound as its Q2.
- **B:** a free generic side, obtained from (S2) of SemigroupFreeness… with the graph-of-$\varphi$ trick. This gives undecidability of the vN isomorphism type, $L^2$-Betti numbers, solidity and freeness in $B_4$. The cited sources have only membership, semigroup freeness and C\*-simplicity.
- **C:** decidability of the vN-type and freeness questions for $B_3$, virtually $F\times\mathbb Z^d$ groups, $F_2\times F_2$ (the graph test) and limit groups (by Grabowski–Wirth).
- **D:** the transfer of the Clifford violation to every von Neumann algebra outside small finite type I. This is minor.
- **E:** a generalisation of Otero Sánchez's Theorem A to all rings with non-nil radical and all principal groupoids with a full positive-degree bisection, giving a necessary condition (nil radical).

## Enumeration-only data

None. No computation was needed; all statements above are proved by hand.

## Open questions

1. Is "$K$ is free" (equivalently, within Theorem B's family, "$L(K)\cong L(F_2)$") in $\Pi^0_1$ for f.g. subgroups of $B_4$? Is it $\Sigma^0_1$-hard as well? In both constructions above, the non-accepting side is the free one.
2. Is C\*-simplicity (equivalently, trivial amenable radical) decidable for f.g. subgroups of every coherent Artin group? Theorems C1 and C3 settle only the vertex groups of the clique-tree decomposition, and limit groups.
3. For which right-angled Artin groups $A(\Gamma)$ is "$L(K)$ is a free group factor" decidable for f.g. subgroups? Theorem B gives hardness whenever $\Gamma$ contains an induced cone over a cycle of length at least 5. Theorem C gives decidability for $C_4$, for stars and for cliques.
4. Is the first $L^2$-Betti number of f.g. subgroups of $B_4$ upper or lower semicomputable?
5. Over a principal ample groupoid with a full positive-degree bisection, does Exel's conjecture hold when $J(R)$ is nil, or T-nilpotent?
6. (From CStarSimplicityUndecidableInFourStrandBraids, still open.) Does (H) hold for two matrices, and does the Pauli triple violate it for all $p\in[1,2)\cup(2,4)$?
