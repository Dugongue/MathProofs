# Frankl's conjecture when almost all generators are pairwise disjoint: a polynomial condition

**Status:** written proof, by hand, not independently audited. Frankl's union-closed sets conjecture remains **open**.

## 1. Statements

Let $B_1,\dots,B_k$ be distinct nonempty finite sets, and let $\mathcal F$ be the family of all their unions, including $\emptyset$. Put $m=|\mathcal F|$. An element is *abundant* if it lies in at least $m/2$ members. If a union-closed family does not contain $\emptyset$, adding $\emptyset$ raises $m$ and changes no frequency, so an element abundant afterwards was abundant before.

> **Theorem 1.** Suppose $r\ge1$ of the $k$ generators are pairwise disjoint, and let $s=k-r$. If $r\ge100\,s^3$, some element is abundant.

> **Theorem 2.** If $m\ge2^{\,k-k^{1/3}/45}$, some element is abundant.

> **Corollary 3.** Let $\mathcal F$ be a counterexample to Frankl's conjecture with $k$ generators and $m=2^{k-L}$. Then $L>k^{1/3}/45$. Moreover all but $s<9.64\,L$ of the generators are pairwise disjoint, and $k<101\,s^3$.

The package [FranklGeneratorDenseFamilies](../FranklGeneratorDenseFamilies/Proof.md) has Theorem 1 under the condition $r\ge s^3\,4^{s-1}$, and Theorem 2 for $m\ge2^{0.7}k^{-1/20}2^k$, that is, for $L\le\frac1{20}\log_2k-0.7$. It asks whether the exponential condition can be made polynomial. The theorems above answer this. For $s\le4$ the older condition is the weaker one, so it still gives more there. The proof below does not use the older Theorem 2. It takes from that package the coding of Section 2 and the extraction step of Section 6, which are proved again here.

## 2. Coding

Logarithms are to base 2 and $H$ is entropy in bits. For an element $x\in\bigcup B_i$ let $T_x=\{i\in[k]:x\in B_i\}$. For $S\in\mathcal F$ let $G(S)=\{i:B_i\not\subseteq S\}$, and let $\mathcal G=\{G(S):S\in\mathcal F\}$.

**Lemma 4.** $S\mapsto G(S)$ is injective, $\mathcal G$ is the family of all unions of sets $T_x$ (with the empty union), and $x\notin S$ if and only if $T_x\subseteq G(S)$.

*Proof.* $S$ is the union of the $B_i$ with $i\notin G(S)$, which gives injectivity. If $x\notin S$, no generator containing $x$ is inside $S$, so $T_x\subseteq G(S)$. If $x\in S$, some generator $B_i\subseteq S$ contains $x$, and $i\in T_x\setminus G(S)$. A generator is not inside $S$ exactly when it contains some $x\notin S$, so $G(S)=\bigcup_{x\notin S}T_x$. Conversely, given a set $Y$ of elements, let $S$ be the union of the generators disjoint from $Y$. Since $S\cap Y=\emptyset$, the generators not inside $S$ are exactly those meeting $Y$, so $G(S)=\bigcup_{x\in Y}T_x$. $\square$

So $\mathcal G$ is union-closed with $|\mathcal G|=m$, and $x$ is abundant if and only if at most half of the $G\in\mathcal G$ contain $T_x$.

Let $J\subseteq[k]$ index the $r$ disjoint generators and $N=[k]\setminus J$, $|N|=s$. Disjointness means $|T_x\cap J|\le1$ for all $x$. For $j\in J$ and $x\in B_j$ write $T_x=\{j\}\cup R_x$ with $R_x\subseteq N$, and put
$$I_j=\bigcap_{x\in B_j}R_x,\qquad V_j=\bigcup_{x\in B_j}R_x .$$
For $v\in N$ let $Q_v=\{j\in J:v\in I_j\}$, $q_v=|Q_v|$, $\mathcal G_v=\{G\in\mathcal G:v\notin G\}$ and $\Gamma_v=|\mathcal G_v|$. Write $\chi_j(G)=1$ if $j\in G$ and $\chi_j(G)=-1$ otherwise.

**(2.1)** *If $j\in G\in\mathcal G$ then $I_j\subseteq G$. Hence $G\cap Q_v=\emptyset$ for $G\in\mathcal G_v$.* Indeed $G$ is a union of sets $T_x$, and one of those containing $j$ has $x\in B_j$, so $R_x\subseteq G$.

**(2.2)** $\Gamma_v\ge2^{\,r-q_v}$. For $K\subseteq J\setminus Q_v$ choose for each $i\in K$ some $x_i\in B_i$ with $v\notin R_{x_i}$. The union of these $T_{x_i}$ lies in $\mathcal G_v$ and meets $J$ exactly in $K$.

**Trivial cases.** If $s=0$, then $\mathcal G=2^{[k]}$ and each $T_x$ is a single index, so every element is abundant. If $V_j=I_j$ for some $j\in J$, then all $x\in B_j$ have the same $T_x$, so $x\notin S$ if and only if $B_j\cap S=\emptyset$. The map $S\mapsto S\cup B_j$ sends the members disjoint from $B_j$ injectively to members containing $B_j$, so every $x\in B_j$ is abundant.

**From now on $s\ge1$ and $V_j\neq I_j$ for every $j\in J$.**

**The quantity to bound.** For $x\in B_j$, $j\in J$, let $D_x$ be the number of $G\in\mathcal G$ not containing $T_x$ minus the number containing it. Then
$$D_x=-\sum_{G\in\mathcal G}\chi_j(G)+2\,\#\{G\in\mathcal G:j\in G,\ R_x\not\subseteq G\}. \tag{1}$$
We look for an $x$ with $D_x\ge0$.

## 3. An entropy estimate

Let $C=2\ln2$.

**Lemma 5.** Let $v\in N$, and let $\mathcal W'$ be a nonempty set of $w$ subsets $G$ of $[k]$ with $G\cap Q_v=\emptyset$. Let $A\subseteq J\setminus Q_v$. Then
$$\Bigl|\sum_{G\in\mathcal W'}\sum_{j\in A}\chi_j(G)\Bigr|\le w\sqrt{C\,|A|\,\bigl(s+\log(\Gamma_v/w)\bigr)} .$$
If $w\le2\Gamma_v$, the right side is at most $2\,\Gamma_v\sqrt{C\,|A|\,s}$. If $w=\Gamma_v$, it is $\Gamma_v\sqrt{C|A|s}$.

*Proof.* Let $G$ be uniform on $\mathcal W'$ and let $e_j=\mathbb E\chi_j(G)$. By subadditivity
$$\log w=H(G)\le H(G\cap A)+(r-q_v-|A|)+s .$$
Therefore $\sum_{j\in A}\bigl(1-H(\mathbf 1_{j\in G})\bigr)\le|A|-H(G\cap A)\le s+(r-q_v)-\log w\le s+\log(\Gamma_v/w)$ by (2.2). Pinsker's inequality gives $1-H(\mathbf 1_{j\in G})\ge e_j^2/(2\ln2)$. So $\sum_Ae_j^2\le C(s+\log(\Gamma_v/w))$, and Cauchy–Schwarz gives the first claim.

Put $y=w/\Gamma_v$. For $0<y\le1$ the function $y^2(s+\log(1/y))$ has derivative $y\bigl(2s+2\log(1/y)-1/\ln2\bigr)>0$, because $s\ge1$. So it is at most $s$ there. For $1\le y\le2$ it is at most $4s$. $\square$

## 4. The comparison step

Fix a nonempty $M\subseteq N$ and a set $A\subseteq J$ such that
$$V_j\setminus I_j\subseteq M\qquad\text{for all }j\in A. \tag{2}$$
Let
$$\mathcal G_M=\{G\in\mathcal G:M\not\subseteq G\},\qquad \mathcal W=\mathcal G_M\cup\{G\in\mathcal G:\ G=G_0\cup M\text{ for some }G_0\in\mathcal G_M\}.$$

**Lemma 6.** For $j\in A$,
$$\sum_{G\in\mathcal G\setminus\mathcal W}\chi_j(G)\le\rho_j:=\#\{G_0\in\mathcal G_M:\ j\notin G_0,\ M\setminus G_0\subseteq I_j\}.$$

*Proof.* Let $G\in\mathcal G\setminus\mathcal W$ with $j\in G$. Then $M\subseteq G$. Write $G$ as the union of all $T_z\subseteq G$, and let $G'$ be the union of those with $z\notin B_j$. Then $G'\in\mathcal G$ and $j\notin G'$. The omitted sets are of the form $\{j\}\cup R_x$ with $x\in B_j$, and there is at least one. By (2.1), $I_j\subseteq G$; by (2), $V_j\setminus I_j\subseteq M\subseteq G$. Hence
$$G=G'\cup\{j\}\cup V_j, \tag{3}$$
and $G\mapsto G'$ is injective.

*Case 1: $G'\notin\mathcal W$.* There are at most $\#\{G'\in\mathcal G\setminus\mathcal W:j\notin G'\}$ such $G$.

*Case 2: $G'\in\mathcal W$.* Then there is $G_0\in\mathcal G_M$ with $G'=G_0$ or $G'=G_0\cup M$. In both cases $j\notin G_0$, and (3), $M\subseteq G$ and $V_j\subseteq I_j\cup M$ give
$$G=G_0\cup M\cup I_j\cup\{j\}. \tag{4}$$
So $G$ is determined by $G_0$. Let $x\in B_j$. Since $I_j\subseteq R_x\subseteq I_j\cup M$, the set $G_0\cup T_x\in\mathcal G$ satisfies $(G_0\cup T_x)\cup M=G$. If $M\not\subseteq G_0\cup T_x$, this would put $G$ in $\mathcal W$. So $M\setminus G_0\subseteq R_x$ for every $x\in B_j$, that is, $M\setminus G_0\subseteq I_j$. The number of $G$ in Case 2 is therefore at most $\rho_j$.

Together, $\#\{G\in\mathcal G\setminus\mathcal W:j\in G\}\le\#\{G\in\mathcal G\setminus\mathcal W:j\notin G\}+\rho_j$. $\square$

**Lemma 7.** Under (2), with $a=|A|$,
$$\sum_{j\in A}\sum_{G\in\mathcal G}\chi_j(G)\ \le\ 2\sqrt{C\,a\,s}\ \sum_{u\in M}\Gamma_u .$$

*Proof.* Assign to each $G\in\mathcal W$ an element $u(G)\in M$. For $G\in\mathcal G_M$ choose $u(G)\in M\setminus G$. For $G\in\mathcal W\setminus\mathcal G_M$ choose $G_0\in\mathcal G_M$ with $G=G_0\cup M$ and put $u(G)=u(G_0)$. In both cases $G\cap Q_{u(G)}=\emptyset$: in the first by (2.1), and in the second because $G$ and $G_0$ have the same intersection with $J$. Let $\mathcal W_u=\{G\in\mathcal W:u(G)=u\}$. The sets in $\mathcal W_u\cap\mathcal G_M$ lie in $\mathcal G_u$, and each other set in $\mathcal W_u$ is $G_0\cup M$ for one of them, so $|\mathcal W_u|\le2\Gamma_u$.

By Lemma 6 the left side is at most $\sum_{j\in A}\bigl(\sum_{G\in\mathcal W}\chi_j(G)+\rho_j\bigr)$. Consider the contribution of a pair $(G,j)$ with $G\in\mathcal W$, $j\in A$ and $j\in Q_{u(G)}$. Here $\chi_j(G)=-1$, and $G$ is counted at most once in $\rho_j$, so the contribution is at most $0$. If $j\notin Q_{u(G)}$, then $G$ is not counted in $\rho_j$: being counted means $G\in\mathcal G_M$ and $u(G)\in M\setminus G\subseteq I_j$, that is, $j\in Q_{u(G)}$. Hence the left side is at most
$$\sum_{u\in M}\ \sum_{G\in\mathcal W_u}\ \sum_{j\in A\setminus Q_u}\chi_j(G),$$
and Lemma 5 bounds the term of $u$ by $2\Gamma_u\sqrt{Cas}$. $\square$

## 5. Proof of Theorem 1

Assume that $D_x<0$ for all $x\in\bigcup_{j\in J}B_j$. We show $r<100s^3$.

For each $j\in J$ choose $v_j\in V_j\setminus I_j$ with $\Gamma_{v_j}$ maximal, and $x_j\in B_j$ with $v_j\in R_{x_j}$. For $t\ge0$ let
$$N_t=\{v\in N:2^t\le\Gamma_v<2^{t+1}\},\quad n_t=|N_t|,\quad M_t=\bigcup_{t'\le t}N_{t'},\quad A_t=\{j\in J:v_j\in N_t\},\quad a_t=|A_t| .$$
By (2.2) every $\Gamma_v\ge1$, so the $N_t$ partition $N$ and the $A_t$ partition $J$. Fix $t$ with $a_t\ge1$. Then $n_t\ge1$. By the choice of $v_j$, condition (2) holds for $A=A_t$, $M=M_t$. Put $\nu_t=\sum_{l\ge0}2^{-l}n_{t-l}$, with $n_i=0$ for $i<0$. Then
$$\sum_{u\in M_t}\Gamma_u\le\sum_{l\ge0}2^{t-l+1}n_{t-l}=2^{t+1}\nu_t .$$

**Loss.** By Lemma 7, $\sum_{j\in A_t}\sum_{G\in\mathcal G}\chi_j(G)\le2^{t+2}\nu_t\sqrt{Ca_ts}$.

**Gain.** Since $v_j\in R_{x_j}$,
$$2\,\#\{G\in\mathcal G:j\in G,R_{x_j}\not\subseteq G\}\ \ge\ 2\,\#\{G\in\mathcal G_{v_j}:j\in G\}=\sum_{G\in\mathcal G_{v_j}}\bigl(1+\chi_j(G)\bigr).$$
For $v\in N_t$ let $A^v=\{j\in A_t:v_j=v\}$. It is disjoint from $Q_v$, because $v_j\notin I_j$. Lemma 5 with $\mathcal W'=\mathcal G_v$ gives
$$\sum_{j\in A^v}\sum_{G\in\mathcal G_v}(1+\chi_j(G))\ge\Gamma_v|A^v|-\Gamma_v\sqrt{C|A^v|s}\ \ge\ 2^t|A^v|-2^{t+1}\sqrt{C|A^v|s}.$$
Sum over $v\in N_t$. Cauchy–Schwarz and $\sqrt{n_t}\le n_t\le\nu_t$ show that the total gain is at least $2^ta_t-2^{t+1}\nu_t\sqrt{Ca_ts}$.

**Balance.** By (1),
$$0>\sum_{j\in A_t}D_{x_j}\ \ge\ 2^t\sqrt{a_t}\,\bigl(\sqrt{a_t}-6\,\nu_t\sqrt{Cs}\bigr),$$
so $a_t<36\,C\,s\,\nu_t^2$. For $t$ with $a_t=0$ we have $a_t\le36Cs\nu_t^2$ trivially. Now $\nu_t\le\sum_in_i=s$ and $\sum_t\nu_t\le2\sum_in_i=2s$, so $\sum_t\nu_t^2\le2s^2$. Since $r\geq 1$, some $a_t\ge1$, and
$$r=\sum_ta_t<72\,C\,s^3=144\ln2\cdot s^3<100\,s^3. \qquad\square$$

## 6. Proof of Theorem 2 and Corollary 3

Assume there is no abundant element, that is, $\Pr[T_x\subseteq G]>\frac12$ for all $x$, where $G$ is uniform on $\mathcal G$. Then $H(G)=\log m=k-L$.

**Lemma 8.** If $U\subseteq[k]$, $|U|=t\ge2$ and $\Pr[U\subseteq G]>\frac12$, then $H(G\cap U)\le t-c_0t$, where $c_0=\frac12-\frac14\log3>0.10375$.

*Proof.* Let $p=\Pr[U\subseteq G]$. Then $H(G\cap U)\le H(p)+(1-p)\log(2^t-1)$, with $H(p)$ the binary entropy. The right side decreases in $p$ for $p\ge\frac12$, so $H(G\cap U)\le1+\frac12\log(2^t-1)$. Let $d_t=t-1-\frac12\log(2^t-1)$. Then $d_2/2=c_0$, $d_3/3>0.19$, and $d_t/t\ge\frac12-\frac1t\ge\frac14$ for $t\ge4$. $\square$

Start with $W=\emptyset$. While some $x$ has $|T_x\setminus W|\ge2$, add $U=T_x\setminus W$ to $W$. The sets $U_1,U_2,\dots$ obtained are disjoint, have at least two elements, and satisfy $\Pr[U_i\subseteq G]>\frac12$. With $s=|W|$ at the end, subadditivity and Lemma 8 give
$$k-L=H(G)\le(k-s)+\sum_iH(G\cap U_i)\le k-c_0s,$$
so $s\le L/c_0<9.64\,L$ if $s\geq 1$. At the end $|T_x\setminus W|\le1$ for all $x$, so the $r=k-s$ generators with index outside $W$ are pairwise disjoint. If $s=0$ there is an abundant element by Section 2, a contradiction. So $s\ge1$. If $r=0$ then $k=s\le101s^3$. If $r\ge1$, Theorem 1 gives $k=r+s<100s^3+s\le101s^3$. In both cases $k<101s^3$ (for $r=0$ because $s<101s^3$). Hence
$$k<101\cdot(9.64)^3L^3<45^3L^3 ,$$
that is, $L>k^{1/3}/45$. This is Corollary 3, and Theorem 2 is its contrapositive. $\square$

## 7. Remarks

1. **What is new in the argument.** The earlier proof counted losses separately for each of the $2^s$ subsets of $N$, which costs a factor $2^s$. Here the losses are confined to the sets $G$ that miss a coordinate of $M$ and their enlargements $G\cup M$. There are at most $2\sum_{u\in M}\Gamma_u$ of these. A gain of size about $\Gamma_{v_j}$ is available for each $j$, and entropy bounds the imbalance on each slice $\{G:v\notin G\}$ with a deficit of only $s$ bits.

2. **Lattice form.** Let $\Lambda$ be a finite lattice with $k$ meet-irreducible elements and $|\Lambda|\ge2^{k-k^{1/3}/45}$. Then some join-irreducible $y$ satisfies $|{\uparrow}y|\le|\Lambda|/2$. To see this, reverse the order of $\Lambda$. Its meet-irreducibles become the join-irreducibles of the reversed lattice $\Lambda'$. Send $a\in\Lambda'$ to the set of meet-irreducibles $y$ of $\Lambda'$ with $a\not\le y$. This is injective and turns joins into unions, so the image is a union-closed family containing $\emptyset$, generated by the $k$ images of the join-irreducibles of $\Lambda'$. The members not containing $y$ correspond to the elements below $y$ in $\Lambda'$, that is, above $y$ in $\Lambda$.

3. **Range.** The exponent $k^{1/3}/45$ exceeds $1$ only for $k>91125$, and it exceeds $2$ only for $k>729000$. For smaller $k$ the elementary bound $m\ge2^{k-1}$, or $m\ge2^{k-2}$ via Knill's theorem (see [FranklBoundedGeneratorDegree](../FranklBoundedGeneratorDegree/Proof.md)), says more. The constants have not been optimised.

4. **Difference from earlier theorems.** Dense results in the literature compare $m$ with $2^n$, where $n$ is the number of elements; here $k$ is the number of generators. The theorem in [UnionStability](../UnionStability/Structure.md) allows arbitrary further members, but needs disjoint members that generate at least two fifths of the family. In Theorem 1 the disjoint generators may generate as little as a proportion $2^{-s}$, with $s$ growing like $r^{1/3}$.

5. **Open.** Can $r\ge100s^3$ be replaced by a linear condition $r\ge Cs$? With Section 6 this would give Frankl's conjecture for $m\ge2^{(1-c)k}$ with an absolute constant $c>0$. In the proof, one factor $s$ comes from the entropy of $G\cap N$ and two come from comparing $\sum_{u\in M}\Gamma_u$ with a single $\Gamma_v$.

## 8. Credits and literature checked

The coding by generators, Lemma 8 and the extraction step are from the package FranklGeneratorDenseFamilies in this repository. Using entropy for this conjecture goes back to Gilmer (arXiv:2211.09055). Knill's theorem is in arXiv:math/9409215.

For earlier versions of Theorems 1 and 2 we searched the Hexagon listings for "Frankl", "union-closed", "meet-irreducible" and "join-irreducible", and the 60 most recent arXiv entries for "union-closed", up to 25 December 2026. Titles and abstracts or opening pages were read, not whole papers. We also ran web searches for bounds in terms of the number of basis sets or meet-irreducibles. No such bound was found apart from the package named above. The paper of Lozin and Zamaraev on Horn functions (J. Combin. Theory Ser. A 202, 2024) and Abe's papers on the excess of a lattice could not be read in full.
