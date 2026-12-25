# Frankl's conjecture for sparse separating families: the sharp linear range

**Status:** hand proofs, not independently audited. Frankl's union-closed sets conjecture remains **open**.

## 1. Statements

$F$ is a finite union-closed family of $m\ge2$ distinct finite sets with union $V$, $|V|=n\ge1$. For $x\in V$ let $F_x=\{A\in F:x\in A\}$, $f_x=|F_x|$ and $f=\max_xf_x$. The family is *separating* if the $F_x$ are pairwise different. Let $c$ be the infimum of $f/m$ over all such families, so Frankl's conjecture says $c=\frac12$, and it is known that $c\ge\psi:=\frac{3-\sqrt5}2$. Put $\varphi=\frac{1+\sqrt5}2$, so $1-\psi=\varphi^{-1}$. Logarithms are natural. For $C>2$ let $(\mathrm S_C)$ be the statement

> $(\mathrm S_C)$: every separating union-closed family with $m\le Cn$ and $m$ large enough (depending on $C$) has an element in at least $m/2$ members.

> **Theorem 1.** Let $F$ be separating and $r=m-n-1$. If $r\ge2$, then
> $$f\ \ge\ n+r\Bigl(1-\frac{\log m}{\varphi\log r}\Bigr).$$

> **Theorem 2.** Let $F$ be separating. Then
> $$f\ \ge\ c\,m+(1-c)\,n-\tfrac12-\frac{0.86\,m}{\sqrt{\log m}} .$$

> **Theorem 3.** Let $\rho=\dfrac{2(1-c)}{1-2c}$, with $\rho=\infty$ if $c=\frac12$. Then $(\mathrm S_C)$ holds for every $C<\rho$ and fails for every $C>\rho$.

Since $\rho$ increases with $c$ and $\rho=3+\sqrt5$ at $c=\psi$, the conjecture holds for all large separating families with $m\le Cn$, for every $C<3+\sqrt5=5.236\ldots$ Here is a version for all sizes.

> **Corollary 4.** Frankl's conjecture holds for a separating family if
> (a) $m\le\frac{10}3n$; or (b) $m\le4n$ and $m\ge135$; or (c) $m\le5n$ and $m\ge10^9$.

> **Corollary 5 (heavy members).** Let $F$ be a union-closed family (separating or not), $p=f/m$ and $q\in[p,1]$. Let $\eta m$ be the number of $M\in F$ that contain at least $(1-q)m$ members of $F$ as subsets. Then
> $$\eta\ \le\ \frac{q-c}{1-c}+\frac{2}{\sqrt{\log m}} .$$
> For every $p\in(c,1)$ the leading term cannot be improved, already for $q=p$.

Take $q=\frac12$: in a large counterexample at most a proportion $\frac{1-2c}{2(1-c)}+o(1)\le\frac{3-\sqrt5}4+o(1)<0.191+o(1)$ of the members contain at least half of the family.

**Relation to earlier work.** Falgas-Ravry's staircase gives the conjecture for separating families with $m\le2n$. Maßberg extended this to $m\le2n+2n/(\log_2n-\log_2\log_2n)$, still asymptotic to $2n$. Hu proved that if the conjecture holds for all separating families with $m\le Cn$, where $C>2$, then $c\ge\frac{C-2}{2(C-1)}$. This says exactly that $C\le\rho$. Theorem 3 is the converse of Hu's theorem, with no loss in the constant: *a linear range beyond $2n$ and a constant frequency bound are the same information*. The failure half of Theorem 3 is Hu's direction, proved below with a chain instead of coatoms.

## 2. The staircase and the remaining rows

Let $F$ be separating. If some $x$ has $F_x=F$, then $f=m$ and all lower bounds above hold. (Theorem 1: $n+r=m-1$. Theorem 2: $cm+(1-c)n\le m$.) Assume from now on that every $x$ is missing from some member and let
$$M_x=\bigcup\{A\in F:x\notin A\}\in F .$$
For $A\in F$ we have $x\notin A\iff A\subseteq M_x$. Three consequences:

* the $M_x$ are pairwise different, since $M_x=M_y$ gives $F_x=F_y$;
* $M_x\neq V$;
* for $x\ne y$: $x\notin M_y\iff F_x\subseteq F_y$. Indeed $x\notin M_y$ says that every member avoiding $y$ avoids $x$.

Let $T=\{V\}\cup\{M_x:x\in V\}$, $|T|=n+1$, and $R=F\setminus T$, $|R|=r=m-n-1$. Let $a_x=|F_x\cap R|$.

> **Lemma 6.** $f=n+\max_xa_x$.

*Proof.* The set $M_x$ misses $x$, so $x$ lies in at most $n$ members of $T$, and $f\le n+\max a_x$. For the other direction choose $x$ with $a_x$ maximal, and then $y$ with $F_y\supseteq F_x$ and $F_y$ maximal under inclusion among all the columns. Then $a_y\ge a_x$. No $z\ne y$ has $F_y\subseteq F_z$, so $y\in M_z$ for all $z\neq y$. With $V$ this gives $n$ members of $T$ containing $y$, so $f_y=n+a_y\ge n+\max a_x$. $\square$

If $r\ge1$, put $P=\max_xa_x/r$, the largest frequency in the uniform law on $R$. Lemma 6 reads $f=n+rP$. The set $R$ need not be union-closed, but its unions lie in $F$, and $\log|R|$ is close to $\log|F|$ when $n/m$ is bounded away from 1. That is all the entropy method needs.

**Proof of Theorem 1.** Let $Y,Y'$ be independent and uniform on $R$. Then $H(Y\cup Y')\le\log m$. Order $V$. For the $i$-th point let $X_i$ and $X'_i$ be the conditional probabilities, given the earlier coordinates of $Y$ and of $Y'$, that the point is absent. Write $h$ for binary entropy. The inequality
$$h(xy)\ge\tfrac{\varphi}2\bigl(x\,h(y)+y\,h(x)\bigr),\qquad x,y\in[0,1]$$
of Alweiss–Huang–Sellke and the chain rule give
$$\log m\ge H(Y\cup Y')\ge\sum_i\mathbb E\,h(X_iX_i')\ge\varphi\sum_i\mathbb E[X_i]\,\mathbb E[h(X_i)]\ge\varphi(1-P)H(Y)=\varphi(1-P)\log r .$$
So $P\ge1-\frac{\log m}{\varphi\log r}$, and Lemma 6 finishes the proof. $\square$

**Proof of Corollary 4.** If $m\le2n$, then $f\ge n\ge m/2$ by Lemma 6. So let $m>2n$, and $m\le Cn$ with $a=1-1/C$. Then $\frac m2-1<r<am$. Theorem 1 says $f\ge m-1-\varphi^{-1}r\frac{\log m}{\log r}$. The function $r/\log r$ increases for $r\ge e$, so for $m\ge31$ it suffices that
$$\frac a\varphi\Bigl(1+\frac{\log(1/a)}{\log(am)}\Bigr)\le\frac12-\frac1m. \tag{1}$$
The left side decreases and the right side increases with $m$, so it is enough to check one value of $m$.

* $C=\frac{10}3$, $a=0.7$, $m=47$: left $<0.4769$, right $>0.4787$. There is no counterexample with $m\le46$: a minimal one has $n\ge12$ (Bošnjak–Marković), and it has $m\ge4n-1$ (Roberts–Simpson, Hu).
* $C=4$, $a=0.75$, $m=135$: left $<0.49242$, right $>0.49259$.
* $C=5$, $a=0.8$, $m=10^9$: left $<0.4944273+0.0053820<0.49982$, right $=0.5-10^{-9}$. $\square$

*Remark.* Using the computer-assisted bound $m\ge601$ for counterexamples (Long, Hexagon 2612.01184v9), (1) with $a=1-1/4.4$ and $m=601$ has left side $<0.4977$ and right side $>0.4983$. So the conjecture then holds for all separating families with $m\le4.4\,n$.

## 3. Laws of nearly full entropy

For the true constant $c$ we need a statement about the law on $R$, which is not uniform on a union-closed family.

> **Proposition 7.** Let $S$ be a union-closed family of $N\ge2$ sets, let $Y$ be a random member of $S$ with any law, let $\Delta=\log N-H(Y)$ and let $P$ be the largest frequency of an element under this law. Then $P\ge c-2\sqrt{\Delta/\log N}$.

This is Lemma 3 of Long's Hexagon 2612.06955, there with constant $1$ in place of $2$. That paper is recent and unrefereed, so we give a complete proof. It uses Long's two ideas (permutation products and random omission) and a shorter ending. Sharper, longer entropy-loss bounds of this kind are in this repository under [UnionStability/Endpoint.md](../UnionStability/Endpoint.md); the simple form suffices here.

> **Lemma 8 (Nistal, Long).** Let $\mathcal A$ be a random nonempty union-closed subfamily of $S$ and, given $\mathcal A$, let $Y$ be uniform on $\mathcal A$. If every element has frequency at most $1-z$ under the law of $Y$, then $z\,\mathbb E\log|\mathcal A|\le(1-c)\log N$.

*Proof.* Let $W=\bigcup S\in S$ and $E=\mathbb E\log|\mathcal A|$. We may assume $E>0$, and by continuity that $\mathcal A$ takes its values with rational probabilities. Let $0<q<E/\log N$ be rational. Take a list $A_1,\dots,A_t$ in which a proportion $q$ of the entries follows the law of $\mathcal A$ and the other entries are $\{W\}$; $t$ may be any large multiple of a fixed integer. Use disjoint copies of $W$, one for each pair (permutation $\sigma$ of $[t]$, index in $[b]$). Let $B_j$ be the product over these copies of the families $A_{\sigma(j)}$, a tuple being identified with the union of its entries. Each $B_j$ is union-closed. For nonempty $I\subseteq[t]$ let $B_I$ be the family of all unions of one member from each $B_j$, $j\in I$. Then $G=\bigcup_IB_I$ is union-closed, because a union of members of $B_I$ and $B_J$ lies in $B_{I\cup J}$.

Averaging over $\sigma$ gives $|B_{\{j\}}|=D:=\exp(b\,t!\,qE)$ for all $j$. For $|I|\ge2$, a copy contributes only one union if one of its factors is $\{W\}$, and at most $N$ unions otherwise. Two fixed positions both escape $\{W\}$ with probability at most $q^2$ over $\sigma$. So $|B_I|\le\exp(b\,t!\,q^2\log N)=o(D)$ as $b\to\infty$, since $q\log N<E$. For $i\ne j$, $B_{\{i\}}\cap B_{\{j\}}\subseteq B_{\{i,j\}}$. Hence $|G|=(1+o(1))tD$, and up to $o(1)$ the frequency in $G$ of any element is the average over $j$ of its frequency in $B_{\{j\}}$. For the copy of $x$ in any block this average is $q\Pr(x\in Y)+(1-q)\le1-qz$. So $c\le1-qz$. Let $q\to E/\log N$. $\square$

*Proof of Proposition 7.* Suppose $P<c$. Put $h_0=(c-P)/2\in(0,\frac14]$ and $z=1-c+h_0$, so all frequencies under $Y$ are at most $1-z-h_0$. Among the laws on $S$ with all frequencies at most $1-z$ let $Y^*$ have maximal entropy. Mixing $Y$ with a little of the uniform law gives an admissible law with full support. Entropy has infinite slope at the boundary of the simplex, so $Y^*$ also has full support. The Lagrange conditions (linear constraints) give $t_x\ge0$ and $Z>0$ with
$$\Pr(Y^*=A)=\frac1Z\exp\Bigl(-\sum_{x\in A}t_x\Bigr),\qquad t_x>0\Rightarrow\Pr(x\in Y^*)=1-z .$$
Hence $H(Y^*)=\log Z+(1-z)\sum_xt_x$. Gibbs' inequality for $Y$ gives $H(Y)\le\log Z+\sum_xt_x\Pr(x\in Y)\le H(Y^*)-h_0\sum_xt_x$. Therefore
$$H(Y^*)\ge\log N-\Delta,\qquad \sum_xt_x\le\Delta/h_0. \tag{2}$$

*Random omission.* Given $Y^*$, mark every absent element $x$ independently with probability $1-e^{-t_x}$, and let $K$ be the set of marks. For a set $B$ and $A\in S$ with $A\cap B=\emptyset$,
$$\Pr(Y^*=A,K=B)=\frac1Z\prod_{x\in A}e^{-t_x}\prod_{x\in B}(1-e^{-t_x})\prod_{x\notin A\cup B}e^{-t_x}=\frac1Z\prod_{x\in B}(1-e^{-t_x})\prod_{x\notin B}e^{-t_x},$$
which does not depend on $A$. So given $K$, $Y^*$ is uniform on the union-closed family $\{A\in S:A\cap K=\emptyset\}$. Lemma 8 gives
$$z\,H(Y^*|K)\le(1-c)\log N. \tag{3}$$

*Information in the marks.* The mark of $x$ depends only on whether $x\in Y^*$, and the marks are conditionally independent. So $I(Y^*;K)\le\sum_xg(t_x)$, where for $t=t_x>0$ (absence probability $z$) $g(t)=h(z(1-e^{-t}))-z\,h(1-e^{-t})$. We have $g(0)=0$ and, with $w=\frac{1-z}z$,
$$g'(t)=z\,e^{-t}\log(1+e^tw)\le z\log(1+w)=z\log\tfrac1z\le\tfrac1e,$$
where the first inequality is concavity of the logarithm: $e^{-t}\log(1+e^tw)+(1-e^{-t})\log1\le\log(1+w)$. With (2), $I(Y^*;K)\le\frac1e\sum_x t_x\le\frac{\Delta}{e\,h_0}$.

*Conclusion.* By (2) and (3), $z\bigl(\log N-\Delta-\frac{\Delta}{eh_0}\bigr)\le(1-c)\log N=(z-h_0)\log N$. So $h_0\log N\le\Delta(1+\frac1{eh_0})$, that is $h_0^2\log N\le\Delta(h_0+\frac1e)\le\Delta$. Hence $c-P=2h_0\le2\sqrt{\Delta/\log N}$. $\square$

## 4. Proofs of Theorems 2 and 3 and Corollary 5

**Proof of Theorem 2.** If $r=0$, then $f\ge n=m-1\ge cm+(1-c)n-\frac12$, because $m=n+1$ and $c\le\frac12$ give $cm+(1-c)n=n+c$. Let $r\ge1$ and apply Proposition 7 with $S=F$ and $Y$ uniform on $R$: $\Delta=\log(m/r)$ and
$$f=n+rP\ge n+cr-2r\sqrt{\frac{\log(m/r)}{\log m}} .$$
With $u=r/m$, $u\sqrt{\log(1/u)}\le(2e)^{-1/2}<0.43$. Also $n+c(m-n-1)\ge cm+(1-c)n-\frac12$. $\square$

**Proof of Theorem 3.** *Range.* Let $C<\rho$, i.e. $\frac{1-c}C>\frac12-c$ (for $c=\frac12$ this holds for every $C$). If $m\le Cn$, Theorem 2 gives $\frac fm\ge c+\frac{1-c}C-O\bigl((\log m)^{-1/2}\bigr)$, which exceeds $\frac12$ for large $m$.

*Failure.* Let $c<\frac12$ and $C>\rho$. The function $p\mapsto\frac{2(1-p)}{1-2p}$ is continuous and increasing on $[c,\frac12)$. So there is a family $G$ with largest frequency $p<\frac12$ and $\frac{2(1-p)}{1-2p}<C$. Keeping one element from each class of equal columns, we may take $G$ separating. Let $G^k$ be the family on $k$ disjoint copies of the ground set whose members are unions of one member of $G$ in each copy, $N=|G|^k$, and $U$ its union. It is union-closed with largest frequency $p$, and it is separating because no element lies in all members. Add new elements $y_1,\dots,y_s$ and the members $U\cup\{y_1,\dots,y_i\}$, $1\le i\le s$, where $s$ is the largest integer with $s<(1-2p)N$. The new family is union-closed and has $m=N+s$ members. An old element has frequency at most $pN+s<m/2$. A new element has frequency at most $s<m/2$. It is separating: the columns of the $y_i$ are different and consist of new members only, and every old element also lies in an old member. So Frankl's conjecture fails for it, while
$$\frac mn\le\frac{N+s}s\longrightarrow1+\frac1{1-2p}=\frac{2(1-p)}{1-2p}<C\qquad(k\to\infty).\ \square$$

**Proof of Corollary 5.** Let $\mathcal H$ be the set of members $M$ that contain at least $(1-q)m$ members. The union $V$ is in $\mathcal H$. For every $M\in\mathcal H\setminus\{V\}$ take a point $x_M$, and for $A\in F$ let $A'=\{x_M:A\not\subseteq M\}$. Then $(A\cup B)'=A'\cup B'$, because $A\cup B\subseteq M$ iff $A\subseteq M$ and $B\subseteq M$.

*The map $A\mapsto A'$ is injective.* If $A\neq B$, say $x\in A\setminus B$. Then $x$ is not in all members, and $M_x$ contains exactly $m-f_x\ge(1-p)m\ge(1-q)m$ members, so $M_x\in\mathcal H\setminus\{V\}$. Moreover $A\not\subseteq M_x$ and $B\subseteq M_x$.

So $F'=\{A':A\in F\}$ is union-closed with $m$ members. Its columns correspond to the sets $\{A\in F:A\not\subseteq M\}$. They are different for different $M$, nonempty (they contain $V$) and of size at most $qm$. So $F'$ is separating with $\eta m-1$ points and largest frequency at most $q$. If $\eta m\ge2$, Theorem 2 gives
$$qm\ \ge\ cm+(1-c)(\eta m-1)-\tfrac12-\frac{0.86\,m}{\sqrt{\log m}},\qquad\text{so}\qquad \eta\le\frac{q-c}{1-c}+\frac2m+\frac{1.72}{\sqrt{\log m}},$$
using $1-c\ge\frac12$. If $\eta m=1$, the last inequality is clear. For $m\ge14$ the two error terms add up to at most $2/\sqrt{\log m}$. For $m\le54$ we have $2/\sqrt{\log m}>1$ and the claim is trivial.

*Sharpness.* Let $c<p<1$. Take $G$ separating with largest frequency $p_0\in[c,p)$ close to $c$, form $G^k$ with $N$ members, and add a chain of $s$ new tops as above with $\frac{s}{N+s}$ close to $\frac{p-p_0}{1-p_0}$. The largest frequency is that of an old element, $p'=\frac{p_0N+s}{N+s}$, which is close to $p$. Every new top contains at least $N\ge(1-p_0)N=(1-p')m$ members, so $\eta\ge\frac s{N+s}$, which is close to $\frac{p-c}{1-c}$. $\square$

## 5. Remarks

1. **Where the conjecture stays hard.** If the conjecture is false, the families in the proof of Theorem 3, with shorter chains, give counterexamples for every ratio $m/n>\rho$. So beyond the linear range of Theorem 3 nothing further follows from separation alone. Enlarging the range means enlarging $c$, by exactly the relation $\rho=\frac{2(1-c)}{1-2c}$.
2. **Values.** $c\ge\psi$ gives $\rho\ge5.236$. The computer-assisted bound $c>0.4043$ (Hexagon 2612.04815, unrefereed) gives $\rho>6.22$. We did not check that bound.
3. **Under Frankl's conjecture**, Theorem 2 gives $f\ge\frac{m+n}2-O(m/\sqrt{\log m})$ for separating families. Some error term is needed: the power set has $f=\frac m2$ and $n=\log_2m$.
4. **Lattice form.** Let $L$ be a finite lattice in which more than a proportion $\frac{1-2c}{2(1-c)}+\varepsilon$ of the elements have at least half of $L$ below or equal to them. If $|L|$ is large in terms of $\varepsilon$, then some meet-irreducible $y$ of $L$ satisfies $|\{x\in L:x\le y\}|\le|L|/2$. This is Corollary 5 with $q=\frac12$ for the family $\{\{y \text{ meet-irreducible}:a\not\le y\}:a\in L\}$.

## 6. References

* R. Alweiss, B. Huang, M. Sellke, *Improved lower bound for Frankl's union-closed sets conjecture*, arXiv:2211.11731.
* I. Bošnjak, P. Marković, *The 11-element case of Frankl's conjecture*, Electron. J. Combin. 15 (2008), R88.
* H. Bruhn, O. Schaudt, *The journey of the union-closed sets conjecture*, arXiv:1309.3297.
* V. Falgas-Ravry, *Minimal weight in union-closed families*, arXiv:1101.2589.
* J. Gilmer, *A constant lower bound for the union-closed sets conjecture*, arXiv:2211.09055.
* Y. Hu, *On the union-closed sets conjecture*, arXiv:1706.06167.
* C. D. Long, *The conditional entropy threshold for frequent elements in union-closed families*, Hexagon 2612.06955; the source for Section 3, which credits J. Nistal for Lemma 8. Also Hexagon 2612.01184v9 (no counterexample with at most 600 sets).
* J. Maßberg, *The union-closed sets conjecture for small families*, arXiv:1508.05718.
* I. Roberts, J. Simpson, *A note on the union-closed sets conjecture*, Australas. J. Combin. 47 (2010).
