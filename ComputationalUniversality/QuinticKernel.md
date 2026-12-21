# A quintic with prescribed quadratic kernel and only translation tangents

Use $S=\operatorname{Sym}V$, $U\subset S_2$, $R=S/(U)$, $Z$ of dimension $n$, $T=S[Z]$, and $W=V\oplus Z$. We assume $R$ is the homogeneous coordinate ring of a geometrically integral nondegenerate projective variety, its ideal is linearly presented, and for
$$
                 K=\ker(V\otimes U\longrightarrow S_3)
$$
the following two rigidity properties hold.

* Maps $\alpha:U\to V$ with $\sum l_j\alpha(u_j)\in U$ for every $\sum l_j\otimes u_j\in K$ are exactly the derivatives $\partial_c|_U$ for constant $c\in V^*$, with $c$ unique.
* Maps $\alpha:U\to k$ with $\sum l_j\alpha(u_j)=0$ for every such relation vanish.

**Theorem.** For all sufficiently large $n$ a general functional $F\in(R[Z]_5)^*$ has apolar ideal $J\subset T$ with $J_2=U$, with quotient of Hilbert function
$$
             (1,N,b,b,N,1),\qquad N=\dim W,\quad b=\dim T_2-\dim U,
$$
and with
$$
         (T/J^2)_6^*=\{D_c F:c\in W^*\},\quad
         \dim(T/J^2)_6=N,\quad (T/J^2)_{\ge7}=0,
 \qquad (D_c F)(g)=F(\partial_c g).
\tag{1}
$$
Here apolarity is contraction, so the statement works in arbitrary characteristic. We take general points over the algebraic closure. The degree-six calculation must include the products $U J_4$, not just the square of the cubic kernel.

## 1. Auxiliary cubic kernel in the new variables

Write $P=\operatorname{Sym} Z$. We construct a quintic $f$ on the new variables, $\dim V$ quartics $g_a$ and $\dim R_2$ cubics $h_b$, all understood as functionals. Consider the map on $P_3$ whose coordinates are
$$
     f(-\,p)\quad(p\text{ a quadratic monomial}),\qquad
     g_a(-\,z_i),\qquad h_b(-).
\tag{2}
$$
Write $L$ for its kernel. The map is onto, the quartics are independent, and we will have
$$
   (P_6/L^2)^*=\{D_c f:c\in Z^*\}\quad\text{of dimension }n,\qquad
   (P_5/L P_2)^*=\langle f\rangle .
\tag{3}
$$

Here is a block construction and proof. Words are multisets of the $n$ letters. Use a color for each functional, of block length five, four or three according to its degree. Its values are one on chosen blocks of that color and zero elsewhere. A request consists of a color and a partner word $P_0$ of length the block length minus three, possibly empty. Require the following.

1. No two colored blocks share a three-letter word, counting different colors as different blocks.
2. For each request and each set $D$ of at most $20$ letters containing the support of $P_0$, some block $P_0 X$ of the requested color has $X$ squarefree of length three outside $D$. Any three-letter word on $D\cup X$ using a letter of $X$ which occurs in any block occurs in $P_0 X$ itself. Call such a completion fresh.
3. For every letter $e$ the five-letter blocks avoiding $e$ are connected, among themselves, by steps sharing a two-letter word.

For completeness these conditions hold for all sufficiently large $n$. Select colored blocks independently with probability $n^{-3+1/4}$ and discard both endpoints of any conflict in condition 1. Constants below may depend on the fixed number of colors. A fixed triple has expected $O(n^{-3/4})$ selected extensions. Each request has expected $O(n^{1/4})$ selected completions and $\gg n^{1/4}$ squarefree completions outside a specified forbidden set. Here and below the last lower bound refers to the expected selected count. By the binomial lower tail and a polynomial union bound, every such list has $\gg n^{1/4}$ selections with probability tending to one.

For clarity take $M=200$. No block has $M$ distinct selected conflicting neighbors with high probability, by the union bound $O(n^5)(O(n^{-3/4}))^M$. For a fixed request the expected number of ordered selected conflicting pairs starting at a completion is $O(n^{-1/2})$. For a fixed request and $D$, the same estimate holds for ordered pairs starting at a squarefree candidate outside $D$ and ending at a different block spoiling freshness, since only boundedly many triples need testing. In either case the probability of $M$ pairs with all endpoints distinct is at most $(O(n^{-1/2}))^M$ by independence. There are $O(n^{22})$ lists. Endpoints of a maximal matching therefore bound the number of deleted completions per request by $2M(M+1)$, using their closed conflict neighborhoods. Surviving completions of a given request need not be disjoint for the shorter colors. However for a fixed request and letter the expected number of candidate completions containing that letter in the completing triple is $O(n^{-3/4})$. The same list bound gives fewer than $M$ such selections simultaneously for all requests and letters. Each endpoint of a maximal matching of spoiler pairs therefore accounts for at most $1+5M$ candidates, since a spoiler meets the completing triple. This leaves fresh completions.

For connectivity fix $e$ and use the squarefree pairs avoiding it as vertices. A cut of smaller size $j$ has $\gg j n^2$ disjoint pairs of vertices across it, since each vertex meets only $O(n)$ others. Each extends in $\gg n$ ways to a squarefree five-letter block avoiding $e$, with bounded overcount. The mean number of selected crossing blocks is $\gg j n^{1/4}$. The binomial lower tail summed over at most $n^{2j+1}$ choices at each $j$ shows that all cuts retain a crossing after $O(j)$ deletions incident to the smaller side, as required by the preceding bound per request. Any nonsquarefree block avoiding $e$ joins this system through one of its two-letter subwords by freshness, using a completion avoiding $e$ and containing a squarefree pair. This proves the three conditions.

## 2. Exchanges

Call a triple good if it belongs to a block and bad otherwise. Its image in (2) is the coordinate vector of its unique request or zero, respectively. This proves surjectivity, and implies independence of the quartics by multiplying a proposed relation by a contraction letter. In degree six write $\equiv$ modulo $L^2$. If $A,A'$ and $B,B'$ respectively have equal images, then
$$
                 AB\equiv A'B+AB'-A'B'.
\tag{4}
$$
A single replacement is valid if the other factor is bad.

For a fresh completion $X$ of partner $P_0$ and a triple $B$ with support included in the forbidden set, $XB$ vanishes unless $P_0$ has length two and divides $B$. Indeed in all other cases choose a letter $b$ of $B$ in excess of its multiplicity in $P_0$. For $a\in X$, the triple $(B/b)a$ is bad because $B/b\ne P_0$ when the latter has length two, and otherwise is too long to divide it. The triple $(X/a)b$ is bad if $b$ is absent from $P_0$. Otherwise it has partner $(P_0/b)a$ in the same color. Using the bad factor replace it by a fresh completion of this new partner and repeat. The excess at $b$ persists while its multiplicity in the partner decreases. If $B$ was bad originally the same conclusion applies to any completion by a single replacement.

Split an arbitrary word as $AB$. For two good factors with partners $P_0,Q_0$ choose $A'$ fresh avoiding the supports of both partners and both factors, then $B'$ fresh avoiding these and $A'$. The last term of (4) vanishes by the preceding observation, including for an empty partner. Each other term vanishes unless the corresponding partner has length two and divides the opposite factor. The bad-factor cases follow directly from the observation. Hence every word containing no five-letter block vanishes.

A word of length six contains at most one distinct five-letter block by condition 1. For given $e$, the classes of $Ee$ with $E$ a five-letter block avoiding $e$ all agree. Indeed for a step sharing $P_0$ write $E=AP_0$ and $B=P_0 e$. If $B$ is bad we can change $A$ directly. Otherwise in (4) take the same fresh $A'$ at both ends of the step and choose $B'$ as above. The term $AB'$ vanishes since the only exception would give another five-letter block containing $e$. Thus both ends give $A'B$. Use connectivity and call this class $V_e$.

If $e$ occurs $j>0$ times in $E$, split $Ee=AB$ with both halves containing $e$. They have partners $B/e,A/e$. In (4) with fresh replacements the last term vanishes and the other two are $e$ times blocks with smaller multiplicities, those in $B/e$ and $A/e$. Induction gives $Ee\equiv(j+1)V_e$. The functionals $D_c f$ kill $L^2$ by differentiation and give the coordinate functionals on the $V_e$ by uniqueness. This proves the first part of (3).

In degree five modulo $LP_2$ a triple can always be replaced by its fresh completion. For a good triple with partner $P_0$ and remaining pair $B$, if $B\ne P_0$ choose an excess letter $b$ of $B$. After fresh replacement $X$, change to $(X/a)b$ and remaining pair $(B/b)a$. The same descent in multiplicity kills the word, now without needing a bad second factor. Only the five-letter blocks remain. Blocks sharing a pair agree, and all five-letter blocks are connected since any two avoid some common letter for large $n$. The functional $f$ detects the common class. This proves (3).

## 3. Restoring the old variables

Take $F$ with parts in old degrees zero, one and two given respectively by $f$, the $g_a$ in a basis of $V$, and the $h_b$ in a basis of $R_2$. Higher old degrees can be zero. By (2) the pairing of $P_3$ with $(T/(U))_2$ is onto the full dual of the latter, with kernel $L$. Thus $J_2=U$, and every cubic can be replaced modulo $J_3$ by a pure new cubic. There are no linear annihilators by multiplication with a new variable. This gives the Hilbert function.

Let $G$ annihilate $(J^2)_6$. For $u\in U$ the functional $G(u\,{-})$ kills $J_4$, so there is a unique $\alpha(u)\in W$ with
$$
                       G(u p)=F(\alpha(u)p),\qquad p\in T_4.
$$
A linear syzygy, multiplied by arbitrary cubics, gives $\sum l_j\alpha(u_j)\in U$. The two rigidity properties applied to the old and new coefficients imply $\alpha(u)=\partial_c u$ for an old constant direction. Subtract $D_c F$, which annihilates $J^2$ by the product rule. Now $G$ kills $U T_4$. By (3) subtract a new translation to make $G$ zero on $P_6$ as well. New translations leave the normalization on $U T_4$ unchanged.

For $a\in V$, $G(a\,{-})$ on $P_5$ kills $L P_2$, since a cubic $a p$ with $p\in P_2$ can be replaced by a pure new cubic when multiplied by an element of $L$. Thus $G(a\,{-})=c(a) f$ there for a linear functional $c$. For $a,b'\in V$ and $p,q\in P_2$ replace $a p,b' q$ modulo $J_3$ by pure new cubics $A,B$. Expanding $G((a p-A)(b' q-B))=0$ gives
$$
             G(a b' p q)=c(a)F(b' p q)+c(b')F(a p q).
$$
Since $G$ kills $U T_4$, independence of the $g_a$ gives $\partial_c U=0$, hence $c=0$. Finally split every monomial of old degree at least two into two triples both of positive old degree. Apply the same two replacements. Every resulting term has lower old degree, so $G$ is zero by induction. This proves the degree-six assertion, including independence by the rigidity and the independent pure new translations.

## 4. Higher degrees

The preceding rank conditions are open on the chart of full degree-two pairing. Independently, for general $F$ no nonzero linear map $a:W\to W^*$ satisfies
$$
            (D_{a(u)}F)(v p)=(D_{a(v)}F)(u p)
                \quad (u,v\in W,\ p\in T_5).
$$
To test the minor choose a basis of $W^*$ on the cone cut out by $U$, possible by geometric integrality and nondegeneracy, using also the new axes. Take $F$ to be the sum of evaluations there. Values and transverse first derivatives at the basis points are independent on quintics, using the fifth powers and fourth powers times a different variable in dual coordinates. By the product rule the vector $b(v)a(u)-b(u)a(v)$ at each basis point $b$ is therefore proportional to $b$. Hence $a$ sends $\ker b$ into its line for every such $b$. Each dual basis vector in $W$ lies in at least two such kernels, so $a=0$.

Intersect these two nonempty opens. Any functional in degree seven killing $W(J^2)_6$ has first contractions of the form $D_{a(u)}F$ by degree six. Symmetry gives the displayed system and thus the functional vanishes. All higher vanishings follow by multiplication. $\square$

