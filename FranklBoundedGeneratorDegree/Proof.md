# Union-closed families whose generators overlap in few places

**Status:** written proof, by hand, not independently audited. Frankl's union-closed sets conjecture remains **open**. Theorem 2 below is due to Knill (1994); the proof here was found independently and has not been compared with the 2008 proof cited in Section 7. For the other statements we found no earlier source in the search described in Section 7.

## 1. Setting and statements

Let $B_1,\dots,B_k$ be distinct nonempty finite sets and let $\mathcal F$ be the family of all their unions, including $\emptyset$. Put $m=|\mathcal F|$. An element is *abundant* if it lies in at least half of the members of $\mathcal F$. (If one starts from a union-closed family without $\emptyset$, adding $\emptyset$ raises $m$ and changes no frequency, so an element abundant afterwards was abundant before.)

The *degree* $d_x$ of an element $x$ is the number of generators containing it. The generators are *linear* if two distinct ones share at most one element. $S$ always denotes a uniformly random member of $\mathcal F$.

> **Theorem 1 (criterion).** For each $t$ let $q_t$ be a probability vector on $B_t$ and $w_t\ge0$, $W=\sum_t w_t>0$. For $S\in\mathcal F$ with $B_t\not\subseteq S$ let $D_t(S)=\{s\ne t: B_t\setminus S\subseteq B_s\}$. If
> $$\sum_t\mathbb E\Bigl[\mathbf 1_{B_t\not\subseteq S}\Bigl(w_t\,q_t(S\cap B_t)-\tfrac12\sum_{s\in D_t(S)}w_s\Bigr)\Bigr]\ge0, \tag{1}$$
> then $\sum_t w_t\,\mathbb E\,q_t(S\cap B_t)\ge W/2$. In particular some element is abundant.

> **Theorem 2 (Knill for the existence statement).** Suppose every element has degree at most two, distinct elements lie in different sets of generators, and every generator has at least two elements. Pick a generator uniformly at random, then an element of it uniformly at random. The expected frequency of this element is at least $\frac12$. Consequently Frankl's conjecture holds for every family whose elements all have degree at most two.

> **Theorem 3.** Suppose the generators are linear and every element has degree at most three. Call a generator *tight* if it has exactly three elements and all three have degree three. If every tight generator meets only generators with at least five elements (for example, if there is no tight generator), then some element is abundant.

> **Theorem 4.** Suppose the generators are linear, every element has degree at most $d$, where $d\ge3$, and every generator has at least $1+2^d\ln d$ elements. Then some element is abundant. Again the average over a uniform generator and a uniform element of it is at least $\frac12$.

> **Corollary 5.** (a) Frankl's conjecture holds if $m\ge2^{k-2}$. (b) It holds if $m\ge2^{k-3}$ and the generators are linear with every tight generator meeting only generators with at least five elements.

## 2. Proof of Theorem 1

For $S\in\mathcal F$ let $G(S)=\{i:B_i\not\subseteq S\}$. Since $S$ is the union of the $B_i$ with $i\notin G(S)$, the map $S\mapsto G(S)$ is injective. Call $s$ a *support* of $S$ if $s\in D_t(S)$ for some $t\in G(S)$. A support satisfies $s\in G(S)$, because $\emptyset\neq B_t\setminus S\subseteq B_s$.

**Lemma 6.** $\Pr[s\in G(S)]\le\frac12+\frac12\Pr[s\text{ is a support of }S]$.

*Proof.* Let $s\in G(S)$ and suppose $s$ is not a support. Put $S'=S\cup B_s$. An index $t$ lies in $G(S)\setminus G(S')$ iff $\emptyset\neq B_t\setminus S\subseteq B_s$, i.e. iff $t=s$ or $s\in D_t(S)$. So $G(S')=G(S)\setminus\{s\}$. Hence $S\mapsto S'$ is injective on these $S$, and $s\notin G(S')$. This gives $\Pr[s\in G]-\Pr[s\text{ support}]\le\Pr[s\notin G]=1-\Pr[s\in G]$. $\square$

Now $q_t(S\cap B_t)=1$ when $t\notin G(S)$. So
$$\mathbb E\,q_t(S\cap B_t)=1-\Pr[t\in G(S)]+\mathbb E[\mathbf 1_{t\in G(S)}\,q_t(S\cap B_t)]
\ \ge\ \tfrac12-\tfrac12\Pr[t\text{ support}]+\mathbb E[\mathbf 1_{t\in G(S)}\,q_t(S\cap B_t)].$$
Multiply by $w_t$ and sum. Every support lies in some $D_t(S)$, so $\sum_{s\text{ support}}w_s\le\sum_{t\in G(S)}\sum_{s\in D_t(S)}w_s$. With (1) we get $\sum_tw_t\mathbb E\,q_t(S\cap B_t)\ge W/2$. The left side is $W$ times a weighted average of the element frequencies $\Pr[x\in S]$, so some $\Pr[x\in S]\ge\frac12$. $\square$

## 3. Two easy facts

**(E1)** If $\mathcal F$ has a member with one or two elements, one of its elements is abundant (well known; Sarvate and Renaud). For $A=\{x\}$, the map $S\mapsto S\cup A$ sends the members omitting $x$ injectively to members containing $x$. For $A=\{x,y\}$ it sends the members disjoint from $A$ injectively to members containing $A$. So if $N_{xy},N_x,N_y,N_\emptyset$ count the members by their trace on $A$, then $N_{xy}\ge N_\emptyset$, and the two frequencies add up to $2N_{xy}+N_x+N_y\ge m$.

**(E2)** If $x$ and $y$ lie in the same generators, deleting $y$ changes neither $m$ nor the other frequencies, and the generators stay distinct and nonempty. So we may assume that distinct elements lie in different sets of generators.

## 4. Degree at most two: proof of Theorem 2

Take $w_t=1$ and $q_t$ uniform on $B_t$. An element of $B_s\cap B_t$, $s\neq t$, has degree two and lies in exactly these two generators, so $|B_s\cap B_t|\le1$. If $t\in G(S)$ and $D_t(S)\ne\emptyset$, then $B_t\setminus S$ is contained in some $B_s\cap B_t$, so it is a single element of degree two. Hence $|D_t(S)|=1$ and $q_t(S\cap B_t)=1-1/|B_t|\ge\frac12$. So each term in (1) is nonnegative, and Theorem 1 gives the averaging statement.

For the consequence, apply (E2). It does not raise degrees. If some generator now has one element, use (E1). Otherwise use the averaging statement. $\square$

*Remark (graphs).* View the indices $1,\dots,k$ as vertices, and each element as the edge or loop formed by the generators containing it. The sets $G(S)$ are the vertex sets inducing no isolated loopless vertex. In this language Theorem 2 says: in a graph with minimum degree at least two (a loop counts once) and no repeated edges, pick a random vertex and a random edge at it. On average this edge is contained in at most half of these vertex sets. Knill shows that a non-loop edge meeting the fewest other non-loop edges has this property. His theorem is local; the averaging statement is a different one, and neither seems to contain the other.

## 5. Linear generators

Let the generators be linear with at least two elements each. Write $T_x=\{i:x\in B_i\}$. For $y\ne z$ in $B_t$ we have $T_y\cap T_z=\{t\}$. For $d_y\ge2$ put $c_y=1/(2^{d_y-1}-1)$. For $\emptyset\ne Z\subseteq B_t$ let $P_t(Z)=\Pr[B_t\setminus S=Z]$, and $L_t(x)=P_t(\{x\})$.

If $|B_t\setminus S|\ge2$ then $D_t(S)=\emptyset$ by linearity. If $B_t\setminus S=\{x\}$ then $D_t(S)=T_x\setminus\{t\}$. If $B_t$ contains an element $p$ of degree one, then $t\in G(S)$ forces $p\notin S$ (if $p\in S$, a generator containing $p$, necessarily $B_t$, is inside $S$). So $D_t(S)=\emptyset$ whenever $t \in G(S)$, and the $t$-term in (1) is nonnegative for every choice of $q_t$. We therefore only need to look at generators all of whose elements have degree at least two.

**Lemma 7.** Let all elements of $B_t$ have degree at least two, $x\in B_t$ and $Y\subseteq B_t\setminus\{x\}$. Then
$$P_t(\{x\}\cup Y)\ \ge\ L_t(x)\prod_{y\in Y}c_y .$$

*Proof.* The sets $G(S)$, $S\in\mathcal F$, are exactly the unions of sets $T_z$: $G(S)=\bigcup_{z\notin S}T_z$, and for any set $Z$ of elements, $\bigcup_{z\in Z}T_z=G(S)$ where $S$ is the union of the generators disjoint from $Z$. Also $z\notin S$ iff $T_z\subseteq G(S)$.

Let $B_t\setminus S=\{x\}$ and $G=G(S)$. So $t\in G$, $T_x\subseteq G$, and $T_y\not\subseteq G$ for $y\in B_t\setminus\{x\}$. Put $G'=G\cup\bigcup_{y\in Y}T_y=G(S')$. If $z\in B_t\setminus(Y\cup\{x\})$ had $T_z\subseteq G'$, then, since $T_z\setminus\{t\}$ is disjoint from all $T_y$ with $y\in Y$, we would have $T_z\subseteq G$, a contradiction. So $B_t\setminus S'=\{x\}\cup Y$. Given $G'$, the set $G$ is determined by the sets $G\cap(T_y\setminus\{t\})$, $y\in Y$, each a proper subset of $T_y\setminus\{t\}$. So at most $\prod_{y\in Y}(2^{d_y-1}-1)$ sets $S$ have the same image $S'$. $\square$

With uniform $q_t$ and $b=|B_t|$, averaging Lemma 7 over $x\in Z$ gives
$$\mathbb E[\mathbf 1_{t\in G(S)}q_t(S\cap B_t)]=\sum_{Z\ne\emptyset}P_t(Z)\Bigl(1-\frac{|Z|}b\Bigr)\ \ge\ \sum_{x\in B_t}L_t(x)\sum_{Y\subseteq B_t\setminus x}\Bigl(\frac1{|Y|+1}-\frac1b\Bigr)\prod_{y\in Y}c_y. \tag{2}$$
If all $c_y\ge c>0$, the inner sum is at least
$$\sum_{j=0}^{b-1}\binom{b-1}jc^j\Bigl(\frac1{j+1}-\frac1b\Bigr)=\frac{(1+c)^b-1}{cb}-\frac{(1+c)^{b-1}}b=\frac{(1+c)^{b-1}-1}{cb}=:f_c(b). \tag{3}$$
On the other side, the loss term of $t$ in (1) is
$$\tfrac12\sum_{x\in B_t}L_t(x)\sum_{s\in T_x\setminus t}w_s. \tag{4}$$

### Proof of Theorem 3

By (E1) we may assume that all generators have at least three elements. Put $w_t=\frac97$ for tight generators and $w_t=1$ for the others. We check that for each $t$ the $t$-term of (1) is nonnegative. We may assume that all degrees in $B_t$ are two or three, so $c_y\in\{1,\frac13\}$. Put $f=f_{1/3}$, so $f(b)=\frac3b\bigl((\frac43)^{b-1}-1\bigr)$.

* **$t$ tight.** Its neighbours have at least five elements, so they are not tight and have weight $1$. The loss (4) is $\sum_xL_t(x)$. With uniform $q_t$ the gain is at least $\frac97f(3)\sum_xL_t(x)=\frac97\cdot\frac79\sum_xL_t(x)$, which is equal to the loss.
* **$|B_t|\ge5$.** All neighbours have weight at most $\frac97$, so the loss is at most $\frac97\sum_xL_t(x)$. The gain is at least $f(b)\sum_xL_t(x)$. We have $f(b)\ge\frac97$, that is $(\frac43)^{b-1}\ge1+\frac37b$: for $b=5$ this is $\frac{256}{81}\ge\frac{22}7$, and it passes from $b$ to $b+1$ because $\frac43(1+\frac37b)\ge1+\frac37(b+1)$ for $b\ge1$.
* **$|B_t|=4$.** A neighbour of a tight generator has at least five elements, so $B_t$ meets no tight generator and the loss is at most $\sum_xL_t(x)$. The gain is at least $f(4)\sum_xL_t(x)=\frac{37}{36}\sum_xL_t(x)$.
* **$|B_t|=3$, not tight.** Again $B_t$ meets no tight generator, so all weights involved are $1$, and an element $x$ contributes the loss $\frac{d_x-1}2L_t(x)$.
  * *At most one element of degree three.* Take $q_t$ uniform. The inner sum in (2) for $x$ is $\frac23+\frac16(c_y+c_z)$, where $y,z$ are the other two elements. If $d_x=3$ then $c_y=c_z=1$ and the sum is $1$. If $d_x=2$ it is at least $\frac23>\frac12$.
  * *Two elements $x,y$ of degree three and $z$ of degree two.* Take $q_t(x)=q_t(y)=\frac14$, $q_t(z)=\frac12$. The sets $Z=\{x\},\{y\},\{z\}$ give the gain $\frac34L_t(x)+\frac34L_t(y)+\frac12L_t(z)$. By Lemma 7, $P_t(\{x,y\})\ge\frac13\max(L_t(x),L_t(y))$, which gives at least $\frac1{12}(L_t(x)+L_t(y))$; and $P_t(\{x,z\})\ge L_t(x)$, $P_t(\{y,z\})\ge L_t(y)$ give at least $\frac14(L_t(x)+L_t(y))$. The total is at least $\frac{13}{12}(L_t(x)+L_t(y))+\frac12L_t(z)$. The loss is $L_t(x)+L_t(y)+\frac12L_t(z)$.

So (1) holds, and Theorem 1 gives an abundant element. $\square$

### Proof of Theorem 4

Take $w_t=1$, $q_t$ uniform, $N=2^{d-1}$ and $c=1/(N-1)\le\frac13$. All $c_y\ge c$, and the loss of $t$ is at most $\frac{d-1}2\sum_xL_t(x)$. By (2) and (3) it suffices that $f_c(b)\ge\frac{d-1}2$. Write $b-1=vN$, so $v\ge2\ln d$. Since $\ln(1+c)\ge\frac c{1+c}=\frac1N$, we have $(1+c)^{b-1}\ge e^v$. Also $cb=c+cNv=c+(1+c)v\le\frac13+\frac43v$. So we need
$$e^v-1\ \ge\ \tfrac{d-1}2\bigl(\tfrac13+\tfrac43v\bigr).$$
At $v=2\ln d$ this reads $d+1\ge\frac16(1+8\ln d)$, which is true for $d\ge1$. For larger $v$ the derivative $e^v\ge d^2$ of the left side exceeds the derivative $\frac23(d-1)$ of the right side. $\square$

### Proof of Corollary 5

If $x$ has degree $d_x$, then $x\notin S$ iff $T_x\subseteq G(S)$, which holds for at most $2^{k-d_x}$ members. So $x$ is abundant if $2^{k-d_x}\le m/2$. If $m\ge2^{k-2}$, an element of degree at least three is abundant, and if there is none, Theorem 2 applies. If $m\ge2^{k-3}$, an element of degree at least four is abundant, and otherwise Theorem 3 applies. $\square$

## 6. Remarks and open points

1. **What is known in (a).** Corollary 5(a) follows by combining Knill's theorem with the one-line count above. It answers the question about graphs left open in the package `FranklGeneratorDenseFamilies`, and the answer to the graph question itself is Knill's theorem.
2. **Difference from Frankl-completeness.** Long's theorem on linear systems (Hexagon 2612.01186) concerns *every* union-closed family containing the given sets, and needs a large average degree. Theorems 3 and 4 concern the family generated by the given sets and assume a small degree. For linear systems of triples Theorem 3 adds nothing: three triples through a common point are Frankl-complete (Vaughan), and otherwise the degree is at most two. The new content is for mixed sizes and for generators with four or more elements.
3. **Theorem 4 is probably far from the truth.** The size condition grows exponentially in $d$. For very large generators the frequencies should be well above $\frac12$ when $d\ge2$, and only degree-one elements are near $\frac12$.
4. **Open.** The case of tight generators meeting small ones, i.e. all linear families of degree at most three. The method loses there: with uniform weights the guaranteed gain at a tight generator is $\frac79$ of the possible loss.
5. **Open.** Degree at most three without linearity. This would give Frankl's conjecture for $m\ge2^{k-3}$.

## 7. Credits and search

* E. Knill, *Graph generated union-closed families of sets*, arXiv:math/9409215 (1994): Theorem 3.1 there is the existence part of Theorem 2, proved with Kleitman's lemma. It was reproved by B. Llano, J. J. Montellano-Ballesteros, E. Rivera-Campo and R. Strausz, *On conjectures of Frankl and El-Zahar*, J. Graph Theory 57 (2008), as reported in Bruhn, Charbit, Schaudt and Telle, *The graph formulation of the union-closed sets conjecture*, arXiv:1212.4175. We have not seen the 2008 paper.
* D. G. Sarvate and J.-C. Renaud: members with one or two elements.
* C. D. Long, *Frankl-completeness of linear set systems*, Hexagon 2612.01186; T. P. Vaughan, *Three-sets in a union-closed family* (as cited by Long): used only in Remark 2.
* The coding $S\mapsto G(S)$ and the count in Corollary 5 are as in the package `FranklGeneratorDenseFamilies` in this repository.

The search covered arXiv and Hexagon listings for "union-closed" and "Frankl" up to 25 December 2026 (mostly titles and abstracts) and web searches for families with generators of bounded degree or linear generators. It was not exhaustive.
