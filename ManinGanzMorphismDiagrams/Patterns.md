# Directed graphs and partially ordered sets in smooth projective geometry

## 1. A single family with a prescribed graph

Let $R\subseteq\mathbb N^2$ be any computably enumerable relation, allowing loops. There are a simple abelian variety $T/\mathbb Q$, a point $P\in T(\mathbb Q)$ of infinite order and a smooth projective family $C\to T$ over $\mathbb Q$ with geometrically integral fibres of irregularity zero. Each fibre has a rational point over its field of definition. All fibres over a common field are birational, and over $\mathbb C$ they are diffeomorphic.

**Theorem A.** Write
$$
 R_P=\{([m]P,[n]P):(m,n)\in R\}.
$$
Over every characteristic-zero field, for all parameter points $s,t$ rational over that field, the following are equivalent.

1. $(s,t)\in R_P$.
2. There is a morphism $f:C_s\to C_t$ whose image is not a retract of $C_t$.
3. There is a morphism $f:C_s\to C_t$ for which no morphism $g:C_t\to C_s$ satisfies $fgf=f$.
4. There is a nonconstant $f:C_s\to C_t$ for which $fgf$ is constant for every $g:C_t\to C_s$.

Here juxtaposition denotes composition and a retract image means there is a morphism back to the image restricting to the identity on it. The image carries its reduced structure. Furthermore
$$
 \{(s,t):C_s\to C_t\text{ admits a nonconstant morphism}\}
 =\Delta_T\cup R_P .
$$
On the diagonal, membership in $R_P$ is equivalent to existence of a nonconstant endomorphism with constant square. The fibres at distinct parameters are never isomorphic. Every composite of two morphisms along $C_s\to C_t\to C_u$ with $s\ne t$ and $t\ne u$ is constant. This last property explains how the nonconstant-map relation can fail transitivity.

In particular one fixed family suffices to realize **all** computably enumerable directed graphs by restriction to computably specified subsequences. Use a universal enumeration of computably enumerable binary relations $R_e$ and take the relation on paired codes with edges $\langle e,m\rangle\to\langle e,n\rangle$ exactly for $(m,n)\in R_e$. For ordinary nonconstant-map existence the diagonal is automatic. Conditions 2–4 also distinguish the prescribed loops.

There is a complementary result when compositions are required to remain nonconstant.

**Theorem B.** Fix $H\ge1$ and computably enumerable relations $R_i\subseteq\mathbb N^2$ between successive levels $i,i+1$ for $0\le i<H$. There are $H+1$ smooth projective families $V_i\to T$ of the same kind as above. Between individual fibres the nonconstant morphisms occur exactly as follows.

* At equal levels the parameters must coincide, and all nonconstant endomorphisms are automorphisms.
* From level $i$ to level $j>i$, the parameters must be $[n_i]P,[n_j]P$ and there must be a path $n_i,\ldots,n_j$ with $(n_a,n_{a+1})\in R_a$ for every step.
* Every nonconstant morphism is a closed immersion. There are no nonconstant maps to lower levels.

Consequently every computably enumerable partial order with a computable assignment of levels in a fixed finite range, strictly increasing on strict comparisons, occurs as the nonconstant-map order on a computably selected collection of these fibres. For each $H$ one can fix the families uniformly for all such orders. We also recover the order on any finite selection from the **abstract endomorphism monoid** of its product, and determine the possible lengths of strictly decreasing chains of iterated images.

We use the construction in [*Undecidability of the existence of any nonconstant morphism*, §§1–5](https://github.com/Dugongue/MathProofs/blob/e966aae6c6ef8e4544cdd0d1228aedc8d04b01b2/ManinGanzProjectiveMorphisms/Nonconstant.md), here called the preceding paper. The new ingredients are successive blocks of variables with exact transition conditions, control of arbitrary parameters including torsion, and a description of the maps of products.

## 2. The lists of quadratic and linear expressions

By [Davis–Putnam–Robinson–Matiyasevich](https://www-math.mit.edu/~poonen/papers/diophantine.pdf), for each edge relation $R_a$ choose a finite system of homogeneous integral quadratics
$$
 Q_{a,k}(x_0,u_a,b_a,w_a)=0
$$
whose solutions over the integers with $x_0=1$ project onto exactly the pairs $(u_a,b_a)\in R_a$. The symbols $u_a,b_a$ denote the input and output variables of block $a$ and $w_a$ a tuple of witness variables. Use four squares for nonnegativity, including on the two displayed variables, then homogenized addition and multiplication gates. Include in each block a fresh variable $h_a$ and append
$$
 h_a^2,\qquad h_a x_0,\qquad h_a z
 \quad\text{for every other variable }z\text{ of block }a
$$
to its list of quadratics set equal to zero. These impose no new condition on the pairs. They will force linear maps to preserve every coordinate of a block already present.

At level $i$ take the variable list consisting of $x_0$ and all blocks $a<i$. Denote its length by $N_i$. For all levels use the same indexed list of quadratics, replacing each expression from an absent block by zero. Write $Q^{(i)}$ for the expression at level $i$ for any particular index.

Use an abelian variety $A$ with $\operatorname{End}(A_{\mathbb C})=\mathbb Z$, dual $T$, symmetric ample line bundle $L$, and $P\in T(\mathbb Q)$ of infinite order, as in §1 of the preceding paper. Its dimension will be set after counting slots. Let $B_i=A^{N_i}$. An integer linear form corresponds to a map $B_i\to A$. A linear expression $C$ with coefficients in $T$ specifies a degree-zero line bundle $\xi_C$ on $B_i$ by the product of the corresponding pullbacks from $A$. For an integral vector $v$ write $C(v)\in T$ for evaluation, giving the class on $A$ obtained by pullback along the slope $z\mapsto([v_k]z)_k$.

For parameter $s\in T$, use the following expressions, with $b_{-1}=0$.
$$
 C^{(i,s)}_a=
 \begin{cases}
 (u_a-b_{a-1})P & 0\le a<i,\\
 x_0s-b_{i-1}P & a=i,\\
 0 & i<a\le H .
 \end{cases} \tag{1}
$$
The rows enforce agreement of successive outputs and inputs. To fix the sign of a degree-zero class we will use both $C_a$ and $C_a+x_0P$.

## 3. Bundle construction

On $B_i$ let $D=p_0^*L$, with $p_0$ projection to coordinate zero. For each quadratic $Q$ define $J(Q)$ by multiplicative extension of
$$
 x_k^2\mapsto(p_k^*L)^2,\qquad
 x_k x_l\mapsto(p_k+p_l)^*L\otimes(p_k^*L)^{-1}\otimes(p_l^*L)^{-1}
 \quad(k\ne l).
$$
Its pullback along a slope $v$ is $L^{2Q(v)}$. Translation of the slope changes this only by a degree-zero class by the theorem of the square. Degree-zero classes themselves pull back independently of translations.

Take one group of slots for each of the following entries, treating each displayed pair indexed by signs as a group. Coincident entries retain their separate indices.

| Entry | Lines in its group |
| --- | --- |
| Trivial | $\mathcal O$ |
| Distinguished line | $D$ |
| Fixed pair | $D\otimes\xi_{\pm x_0P}$ |
| Each quadratic index | $D^2\otimes J(Q^{(i)})$ |
| Each index $a$ of (1) | $D^2\otimes\xi_{\pm C^{(i,s)}_a}$ |
| Each index $a$ a second time | $D^2\otimes\xi_{\pm(C^{(i,s)}_a+x_0P)}$ |

Assign the groups distinct integers $j=0,1,\ldots,J$ independent of level and parameter. Assign $0$ to the fixed pair, $1$ to the distinguished line and $J$ to the trivial line. Use $3^j$ copies of each line in group $j$. This convention identifies each group's contribution to any multiset of line classes or degrees. Its contribution to a class is a digit zero, one or two times $3^j$, so there is no carry.

Tensor the direct sum with the four-dimensional sum-zero permutation representation $U$ of $H_0=A_5$. Denote this bundle by $W_{i,s}$ and its common rank by $r$. Now choose $l=r+1$ and $\dim A=l+1$ in §1 of the preceding paper. All choices are finite and independent of the parameter.

Let $G=H_0\times C_2$. Use a free $G$-variety $Z/\mathbb Q$ of dimension $l$ as in §§1 and 5 of the preceding paper, with rational point, simply connected over $\mathbb C$, Picard number one and ample canonical bundle. The action of $H_0$ on $W_{i,s}$ is through $U$. The involution inverts $B_i$ and exchanges the sign pairs, even when the two lines coincide. Use the normalized symmetric structures for the other lines. With the quotient convention put
$$
 M_{i,s}=\mathbb P_{B_i}(W_{i,s}),\qquad
 V_{i,s}=(Z\times M_{i,s})/G,\qquad S=Z/G .
$$
The Poincaré line bundle and rigidifications along the origins give the actions in families. The diagonal action is free, giving smooth projective families with geometrically integral fibres. Rational points are available from $Z$ and projective fibres over the origins. Irregularity is zero since the forms on the cover come from $B_i$ and are negated by inversion. At each fixed level the fibres are birational. For each varying pair at the generic point of $B_i$ choose a nonzero rational section of one line and obtain the second by inversion. These frames give equivariant generic identifications and therefore birational maps on the quotients. Smooth proper families over the connected complex base give diffeomorphic fibres.

## 4. From arbitrary maps to indexed equalities

Work over $\mathbb C$ for necessity. Every nonconstant map $V_{i,s}\to V_{j,t}$ lifts to a map
$$
 (z,m)\mapsto(\alpha(z),F(m))
$$
where $\alpha$ is an automorphism of $Z$ normalizing $G$ and $F:M_{i,s}\to M_{j,t}$ has positive projective fibre degree $d$. We recall why the proof of §§4–5 of the preceding paper applies.

* Every morphism from $M_{i,s}$ to a projective variety of dimension less than $\dim A$ is constant. Restrict its ample pullback $\mathcal O(k)\otimes\pi^*R$ along the trivial and $D$ sections over coordinate zero. Both restrictions come from constant maps by simplicity of $A$, forcing $k=0$. Then the map factors through $B_i$ and is constant on translates of every factor.
* Every map $Z\to M_{j,t}$ is constant by simple connectivity for the abelian projection and Picard number one with $l>r-1$ for the projective fibre. Every nonconstant self-map of $S$ lifts to an automorphism of $Z$ by simple connectivity, Picard number one and the ramification formula for the ample canonical class.
* Thus a map of quotients induces a self-map of $S$. If this is constant, the map lands in a single $M_{j,t}$ and projects constantly to $B_j$ by irregularity zero. Maps to the remaining projective fibre are constant by the two slice tests. Otherwise the lift has the stated form. The characteristic subgroup $H_0=[G,G]$ acts trivially on the source abelian base and has no fixed point on the target projective bundle since $U$ has no one-dimensional quotient. Hence $F$ cannot factor through the abelian base.

Write the base map of $F$ as translation composed with an integral matrix $K$ by rigidity. Write $F^*\mathcal O(1)=\mathcal O(d)\otimes\pi^*R$. We show that **$d=1$ even at arbitrary torsion parameters**.

First restrict the source bundle to coordinate zero $A\subset B_i$. Measure degrees by intersection with $L^{\dim A-1}$, divided by the resulting degree of $L$. The pulled-back target line degrees form the same multiset as the source degrees multiplied by $d$ and shifted by the degree of $R$. This numerical part of §3 of the preceding paper requires no separation of powers of line classes. In brief, sort both lists. Restriction to the first $k$ source variables requires at least $k$ surviving output forms by absence of projective common zeros. Negativity of the coefficient line kills every target form above the corresponding shifted degree. The resulting inequalities are equalities by summing, using the projective bundle relation on a complete intersection curve.

Cancel the common multiplicity four from $U$. Reading the ternary digits for the trivial and distinguished groups gives
$$
 \deg(R|_A)=0,\qquad K_{00}^2=d .
$$
At degree one on the source only the distinguished line and fixed pair occur, since the other nontrivial groups have even degrees. Their three classes have distinct $d$th powers since $P$ has infinite order. For any one such class of multiplicity $k$, restrict to its variables together with all lower-degree variables. At least $k$ surviving forms must come from the corresponding target degree $d$. In these forms only monomials on those $k$ variables contribute. A nonzero coefficient of degree zero forces the coefficient line trivial. Thus the matching in this degree is also an equality of line classes after the common twist by $R|_A$. The pulled-back distinguished line has multiplicity three and each fixed twist has multiplicity one after cancellation of four. Dividing out the distinguished class gives
$$
 \{\pm[K_{00}]P\}=\{\pm[d]P\}.
$$
Hence $|K_{00}|=d$ and $d=1$.

A degree-one map between the projective fibres of equal dimension is a projective linear isomorphism. Pushing down the corresponding linear forms gives an isomorphism of the pulled-back target bundle with the source bundle twisted by $R$. By Krull–Schmidt on the proper base the split lists match as line classes with multiplicities. Cancel four again and read ternary digits. The trivial group gives $R\simeq\mathcal O$. **Every indexed group therefore matches separately**, including pairs with coincident entries.

The distinguished line gives $(Kv)_0^2=v_0^2$ for every slope $v$, so $(Kv)_0=\epsilon v_0$ with one fixed sign $\epsilon$. Put $K'=\epsilon K$. The quadratic groups give
$$
 Q^{(j)}(K'v)=Q^{(i)}(v) \tag{2}
$$
as polynomial identities. The sign pairs give exact identities of degree-zero classes
$$
 C^{(j,t)}_a K'=C^{(i,s)}_a . \tag{3}
$$
Indeed let $u$ and $v'$ be the two sides in the dual abelian variety of $B_i$. After cancelling $D^2$, matching gives $u=\pm v'$ and $u+x_0P=\pm(v'+x_0P)$. If $u\ne v'$ both signs must be negative, contradicting $2x_0P\ne0$. This also covers parameters where some pairs coalesce.

## 5. Reading the paths

If $i>j$ the row $h_j^2$ of the source would equal zero by (2), an impossibility. Otherwise every old block $a<i$ is fixed by $K'$ in the sense that the corresponding rows of $K'$ are coordinate projections. Indeed the identity for $h_a x_0$ gives equality of the $h_a$ coordinates after cancelling $x_0$. The identities for $h_a z$ then give the other coordinates by cancelling $h_a$. In particular the base map is a closed immersion since a projection onto the old coordinates recovers the source up to sign and translation. With fibre degree one this makes $F$ a closed immersion, and étale descent over $Z\to S$ gives the same for the original map.

When $i=j$, (3) at $a=i$ gives $s=t$ and the base map is an automorphism. When $i<j$, evaluate $K'$ at the vector with $x_0=1$ and all other coordinates zero. Its new blocks $a=i,\ldots,j-1$ give integer solutions of the respective systems by (2). The values of their pairs $(u_a,b_a)$ lie in $R_a$. By (3) these satisfy
$$
 [u_i]P=s,\qquad [u_a]P=[b_{a-1}]P\ (i<a<j),\qquad [b_{j-1}]P=t.
$$
Since $P$ has infinite order, the pairs join to a path.

Conversely choose integer witnesses for a path and define a base map by retaining all old coordinates and appending the new blocks with entries equal to the witness values times $x_0$, using no translations. Then (2) and (3) hold. The quadratic line identities hold as actual isomorphisms. Old rows are unchanged and new rows use only multiples of coordinate zero, giving trivial $J(Q)$ by homogeneity and the slope formula. The degree-zero identities are exact as well. Choose rigidified isomorphisms in each slot. They are compatible with inversion and sign exchange by uniqueness, and with $H_0$ by using the identity on $U$. This gives the required embedding over $\mathbb Q$ after taking the product with $Z$ and descending. Equal vertices have the identity. This proves Theorem B over all characteristic-zero fields by descent to finitely generated subfields and embedding in $\mathbb C$ for necessity. By projectivity the complex statements hold for holomorphic maps.

For the partial order assertion let the elements have distinct integer codes and levels $0,\ldots,H$. At transition $a$ allow every ordered pair $(p,q)$ of comparable codes $p\le q$ with levels at most $a$ and $a+1$ respectively. An element is represented at its assigned level only. Any strict comparison can be witnessed by repeating the lower code until the last step. Every path gives a comparison by transitivity. The same universal pairing of program and vertex codes as in §1, now for lists of transition relations, makes one construction work for each fixed number of levels.

## 6. Product maps and Theorem A

Call any fibre in Theorem B a factor. **Every nonconstant map from a finite product of factors to a factor depends on exactly one input.** Here the target and sources all belong to the same construction.

Indeed, if the restriction to one input with the others fixed is nonconstant, it is an embedding by Theorem B. For a fixed line in a projective fibre $\mathbb P^{r-1}$ of that input the pullback of a target ample class has positive degree there. This degree remains constant as the other inputs vary over a connected variety. Therefore the same input gives a nonconstant slice everywhere.

If two inputs had nonconstant slices, restrict them both to projective fibres and hold all other inputs fixed. The image lies in a single projective fibre of the target. In fact each slice lies in such a fibre by §4. These fibres are disjoint or identical, being fibres of the map to $(Z\times B_j)/G$, and the two rulings intersect. We would get a map
$$
 \mathbb P^{r-1}\times\mathbb P^{r-1}\to\mathbb P^{r-1}
$$
positive on both rulings. The $r$th power of its hyperplane pullback would be both zero and nonzero by the product intersection ring. This is impossible. If all other slices are constant, evaluating at fixed rational points of those inputs gives the desired factorization over the ground field.

Take $H=1$, $R_0=R$, $X_s=V_{0,s}$, $Y_t=V_{1,t}$ and
$$
 C_s=X_s\times Y_s.
$$
For distinct parameters every nonconstant map $C_s\to C_t$ now has the form
$$
 (x,y)\longmapsto (x_*,i(x))
 \tag{4}
$$
where $i:X_s\hookrightarrow Y_t$ is an embedding. Such an embedding exists exactly on $R_P$. The dimension of the image is strictly smaller than $\dim C_s$, and two successive maps of this form compose to a constant. The same formula gives a square-constant nonconstant endomorphism on any prescribed loop.

In all cases (4) satisfies condition 4 of Theorem A, because a reverse morphism restricted to $\{x_*\}\times Y_t$ has constant first component. Also its image cannot be a retract. Such a retraction restricted to that slice would give a left inverse $Y_t\to X_s$ of $i$, contradicting Theorem B. Away from the diagonal and $R_P$ only constant maps exist and these have retract images and satisfy $fgf=f$ for any $g$. On the diagonal away from $R_P$ every endomorphism is a product of constants or automorphisms on the separate factors. Its image is a retract, its square has the same image, and $fgf=f$ by choosing inverses on the invertible factors and identities elsewhere. This proves Theorem A.

## 7. The abstract monoid recovers the partial order

Choose a nonempty finite set $D$ of distinct vertices in Theorem B and write $B_v$ here for the factor at vertex $v$. Let $v\le w$ mean that some nonconstant morphism $B_v\to B_w$ exists. Put
$$
 W=\prod_{v\in D}B_v,\qquad M=\operatorname{End}(W).
$$
For $f\in M$ define a partial function $\rho_f$ on $D$ by assigning to each nonconstant output its unique input from §6. Thus $\rho_f(w)\le w$ wherever defined. Every such partial function is realized by independent choices of embeddings and constants. Compositions satisfy
$$
 \rho_{fg}=\rho_g\circ\rho_f,
$$
because composites of embeddings remain embeddings. The image of $f$ is isomorphic to the product over $\operatorname{im}(\rho_f)$. Indeed after projecting to the inputs actually used, the resulting map is a closed immersion. Choose one output for each such input to obtain a product of closed immersions, then add the other outputs by taking a graph.

**Theorem C.** The abstract monoid $M$ first-order interprets $(D,\le)$ without parameters, uniformly in the construction.

Constant maps are exactly the left zeros $c$, defined by $cf=c$ for all $f$, since constants exist and evaluation at a constant gives a constant. Order idempotents by $e\preceq f$ if $ef=fe=e$. The minimal nonconstant idempotents for this order are exactly those using just one input.

To see this, for an idempotent $e$ let $J=\operatorname{im}(\rho_e)$. For $v\in J$ some output is an embedding applied to coordinate $v$. Comparing that output in $e^2=e$ forces output $v$ of $e$ to be the identity on input $v$. If $|J|>1$, replace all but one used input by fixed constants before applying $e$. The result is a strictly smaller nonconstant idempotent. If $|J|=1$, any nonconstant idempotent $f\preceq e$ depends only on this same input by $fe=f$, and preserves that input by idempotence. Then $ef=f$ forces $f=e$.

For minimal nonconstant idempotents $e,f$, put
$$
 e\rightsquigarrow f
 \quad\Longleftrightarrow\quad
 \exists b\in M\ \text{ with }fbe\text{ nonconstant}.
$$
If $e$ uses $v$ and $f$ uses $w$, their images are copies of $B_v,B_w$. A nonconstant composite gives a nonconstant map between these copies. Conversely an embedding $B_v\to B_w$ gives the desired $b$ by using its value on input $v$ for output $w$ and fixing other outputs to constants. Thus $e\rightsquigarrow f$ means exactly $v\le w$. Mutual reachability defines equality of the represented vertices. All vertices occur by coordinate idempotents. This proves the interpretation. Even the partial functions above are recovered, since $\rho_b(w)=v$ exactly when $fbe$ is nonconstant for **every** choice of these representatives. In one direction $e$ preserves input $v$ and $f$ preserves input $w$. For the converse use coordinate idempotents with all other outputs constant.

**An undecidable class theory.** Take the two fixed universal families of Theorem B for $H=1$. It is undecidable whether a given first-order monoid sentence holds in the endomorphism monoid of some nonempty product of distinct selected fibres. It is also undecidable whether it holds in all such monoids.

Here are details of the reduction from [Trakhtenbrot's theorem for one binary relation](https://arxiv.org/abs/2104.14445). Every finite bipartite order occurs. In such an order existentially mark four distinct elements $p,q,r,s$. Put
$$
 L=\{x:x<p,\ x\not<q\},\qquad
 R'=\{y:y<q,\ y\not<p\}.
$$
For $x\in L,y\in R'$ use as matching test the existence of a common strict upper bound of $x,y,r$, and as edge test the same with $s$ in place of $r$. Require $L$ nonempty and the matching test to give a bijection with $R'$. This interprets a nonempty finite binary structure on $L$, with edge from $x$ to $x'$ when the edge test holds between $x$ and the match of $x'$. Every such structure occurs. Take two copies of its domain and the two extra markers $r,s$ as bottom elements. At the top put $p,q$ over the respective copies alone, an element over each matched pair and $r$, and an element over each desired edge pair and $s$, with no further comparisons. Translating a sentence by this construction and Theorem C proves the assertion, with negation giving the second claim. This concerns a class of finite products of unbounded size.

## 8. Exact stabilization times in one parameter

Let the height $h(D)$ count vertices in a longest chain. For every $f\in M$,
$$
 f^{h(D)}(W)=f^{h(D)+1}(W).
$$
Indeed every trajectory of $\rho_f$ moves weakly down the partial order, so after $h(D)$ steps it has either stopped at a fixed point or become undefined. Hence the two iterate images are nested irreducible closed varieties of equal dimension by §7. Equality at this time is sharp. Along a longest chain send each output except the bottom to its predecessor as input, leaving everything else undefined. The resulting endomorphism first becomes constant exactly at iteration $h(D)$. Shorter chains give all intermediate times.

Fix any finite decreasing list of computably enumerable sets
$$
 I_2\supseteq I_3\supseteq\cdots\supseteq I_b,\qquad b\ge2 .
$$
There is one smooth projective family $W\to T$ such that, on the fibre at $[n]P$, an endomorphism first becoming constant at iteration $j$ exists exactly for $n\in I_j$ for each $2\le j\le b$. Every endomorphism has stabilized image by iteration $b$.

For the construction take for each $j$ a separate string of $j$ vertices at levels $0,\ldots,j-1$. Include its consecutive arrows precisely for $n\in I_j$, with no comparisons between different strings or different $n$. These transition lists are computably enumerable. Use disjoint codes $cn+d$ for the finitely many roles, with $c$ larger than every distinct nonnegative offset $d$. Take the product over roles of the corresponding level families pulled back by $t\mapsto[c]t+[d]P$. At $[n]P$ the selected order has height the largest active $j$, or one if no string is active. The claim follows by nesting of the sets and the height result. All fibres again have the same birational type, and over $\mathbb C$ the same diffeomorphism type.

These constructions concern everywhere-defined morphisms. The nonconstant maps between distinct fibres in Theorem A have smaller-dimensional images. Theorem B uses increasing dimension along strict comparisons. Neither yields undecidability of unrestricted dominance between smooth projective varieties of equal dimension.

## 9. All countable graphs and a sharp logical consequence

One can choose the universal family of Theorem A to have two further properties simultaneously.

* Every countable directed graph, even without any computability assumption, occurs as an **induced** graph on a subset of $\{[n]P:n\ge0\}$. Use condition 2, 3 or 4 for exact loops. Using existence of a nonconstant map gives the reflexive version.
* Over every characteristic-zero field $k$, the first-order theory of the structure with domain $T(k)$ and sole relation “there is a nonconstant $k$-morphism from the first fibre to the second” is Turing equivalent to true first-order arithmetic. No constants naming parameter values are needed.

For the first assertion, the universal list of computably enumerable graphs includes a computable countable graph with the one-point extension property. To construct one, start with one vertex. At each finite stage add a fresh vertex for every pattern of incoming and outgoing edges to the entire preceding stage and either loop choice. Declare no edges between distinct new vertices of that stage. Every pattern on finitely many vertices is eventually realized by a new vertex. Enumerating any countable graph and embedding its vertices successively proves the assertion. For an arbitrary graph the choice of subset need not be effective.

For the second assertion, enlarge the universal relation by a disjoint copy of the computable arithmetic graph of [the correspondence paper, §§3–4](Towers.md), with no tree component. This graph is acyclic. Its number, operation and argument vertices are definable by their levels on paths and the presence of a triangular shortcut at the vertex. The indicated incidence formulas give addition and multiplication on one vertex per natural number. Within the original universal part attach to every vertex a new private vertex joined to it in both directions. This leaves all old induced subgraphs unchanged. Use disjoint computable sets of codes for these parts. In the nonconstant-map relation delete the diagonal by a first-order test and retain only vertices having no mutual neighbor. This leaves the arithmetic graph and possibly isolated points, which fail its type tests. Hence the resulting structure interprets standard arithmetic without parameters.

Conversely the structure consists of the computably enumerable graph on the nonnegative orbit with the diagonal added, and otherwise isolated reflexive vertices. There are infinitely many of the latter from the negative multiples of $P$. Replacing this added set by a countably infinite set preserves all first-order sentences. Indeed one can match any finitely many such vertices and always extend the matching by one more while keeping all nonnegative orbit vertices fixed. The resulting countable presentation has an arithmetically definable edge relation, so each sentence translates effectively to arithmetic. This proves the equivalence. In particular the traces of parameter-free definable sets on the computably indexed number objects are exactly the arithmetical sets.

There is also a countable version of Theorem B for each fixed height bound, with no effectiveness required of the selected subset. Construct a computable universal countable order with levels $0,\ldots,H$ by realizing every consistent one-point extension over every finite subset at successive stages. To adjoin a point with prescribed lower and upper sets on a finite subset, take their downward and upward closures in the current order. Every element in the first closure already lies strictly below every element in the second, by consistency on the subset and transitivity. The levels remain strictly increasing, and no old comparisons change. At each stage process every prescription over subsets of the order at the start of that stage, including the empty subset. This gives a computable order with the extension property. Every countable order of height at most $H+1$ admits such levels by taking longest chains ending at each point, and embeds as an induced suborder by successive extensions. Theorem B now applies to the computable universal order.
