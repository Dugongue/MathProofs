# Every finite length and degree tradeoff from one rational point

**Theorem.** There is a smooth geometrically integral hypersurface $H/\mathbf Q$ with ample canonical bundle and a point $o\in H(\mathbf Q)$ with the following property. Given any finite list of finite nonempty sets $A_i\subset\mathbf Z^2$, there are a **common** translation $T\in\mathbf N^2$ and rational points $p_i$ such that over every extension $K/\mathbf Q$,

$$
\{(l,d)\in\mathbf Z^2:\text{a chain from }o\text{ to }p_i
\text{ has length at most }l\text{ and total degree at most }d\}
= T+A_i+\mathbf N^2 .
$$

Here $\mathbf N$ includes zero. A step is a morphism from $\mathbf P^1_K$ with two marked $K$-parameters. Its degree is the degree of the pullback of $\mathcal O_H(1)$. Every nonconstant geometric rational map from the projective line, extended by properness, has image a smooth conic or a twisted cubic. In particular $H$ contains no geometric lines. Once the hypersurface and its fixed auxiliary data are chosen, the translation and marks are computable. No efficiency bound on their heights is asserted.

The proof is informal. It builds on the graph realizations in [Undecidable connectivity by rational curves on a fixed smooth projective variety](https://hexagonmath.org/2612.00539v1) and the hypersurface problem in [Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface](https://hexagonmath.org/2612.00619v1). With a single edge degree, shortest walks minimize both costs. Here a fixed collection of algebraic correspondences recovers an arbitrary finite set of incomparable costs. We give the geometric arguments, including confinement in all degrees.

## 1. Two degrees and a fixed graph

Use the elliptic curve $E:y^2=x^3-2$ with origin $O$ and $P=(3,5)$. The tangent formula gives $x(2P)=129/100$, so Nagell–Lutz gives infinite order. Integer multiples of $P$ remain distinct over every extension.

Our undirected graph has finitely many **types** of vertices, each a separate power of $E$, including the point $E^0$. An edge family consists of a power $W$ of $E$ and morphisms $f,g$ from $W$ to the vertex types, with $f$ a closed immersion and $f(w)\ne g(w)$ geometrically. For each $w$ include the undirected edge between its two images. Charge $(1,2)$ or $(1,3)$ per traversal, according to the family. All the types, maps and charges below are fixed independently of the input.

First translate the data by $S=(2h,5h)$ for a sufficiently large positive integer $h$. For each $(l,d)\in S+A_i$, put

$$
u=3l-d,\qquad v=d-2l.
$$

Both become nonnegative since translation adds $h$ to each of these expressions. Thus $(l,d)=u(1,2)+v(1,3)$. Encode each list of pairs $(u,v)$ by concatenating blocks

$$
\text{start}\quad\text{binary digits of }u\quad
\text{separator}\quad\text{binary digits of }v\quad\text{end}.
$$

Use most significant digit first, with one digit for zero. Pad at the end to a common word length $L$ with a sixth symbol. Assign the six symbols distinct digits $0,\ldots,5$ and let $N_i$ denote the base-six value of word $i$. The length disambiguates leading zeros.

Take a fixed finite automaton reading this format. At a block start it may select the block if none has yet been selected. It must select exactly one before acceptance. Concretely it tracks whether it is between blocks, in the first or second digit string, or in padding, and whether selection is pending, current or finished. The end symbol changes current to finished. Use a single accepting state by requiring at least one padding symbol and entering the accepting state on the first padding symbol after selection is finished. Only padding can be read there.

For each state use a vertex type with five registers $(b,c,x,U,V)\in E^5$. Every transition reading digit $j$ keeps $b$ and changes

$$
c\longmapsto c+P,\qquad x\longmapsto 6x+jP .
$$

On a binary digit of value $\epsilon$ in the selected first string it also changes $U$ to $2U+\epsilon P$. In the selected second string it changes $V$ by the corresponding rule. All other registers are retained. The binary value and the six-symbol code of a digit are separate. Denote the resulting morphism on registers by $F$. In the accepting state also allow the translations $U\mapsto U-P$ and $V\mapsto V-P$, with respective charges $(1,2)$ and $(1,3)$. These two translations are ordinary single edges.

### Making reversals expensive

Replace **each reading transition** by a separate vertex type with coordinates $(z,q)\in E^5\times E$, where $z=(b,c,x,U,V)$ holds the old registers. Use three edge families, all charged $(1,2)$.

* Join the source state at $z$ to $(z,O)$.
* Join $(z,q)$ to $(z,q+P)$.
* Join $(z,b)$ to the destination state at $F(z)$.

In the last family take $(z,b)$ as the first endpoint. Thus the required immersion holds even when $F$ is many-to-one. Finally a single vertex $o$ is joined by a $(1,2)$ edge to every initial state $(b,O,O,O,O)$, with the varying endpoint taken first. No other edges occur.

Choose a common integer $B>1+\max(u+v)$ and take $p_i$ in the accepting state at

$$
(BP,LP,N_iP,O,O).
$$

Every desired block gives a walk over $\mathbf Q$. Enter with $b=BP$, read the word forward, selecting that block, then reduce the two registers to zero by the two translations. Its cost is

$$
(1+L(B+2))(1,2)+(u+v,2u+3v).
$$

Conversely consider any walk, even over an algebraically closed extension. Discard the prefix before its last visit to $o$. Its value of $b$ must now be $BP$ throughout. Split the rest at visits to automaton states. In a private transition type the old registers never change. An excursion returning through the same side therefore returns to exactly the same vertex and can be dropped, including on the side where $F$ is many-to-one. A crossing between sides takes at least $B+2$ edges by infinite order of $P$. Count a crossing as forward or backward according to the reading direction. The register $c$ forces the forward count minus the backward count to equal $L$.

If there is a backward crossing, at least $2(B+2)$ extra conic edges are spent above the common reading cost. Their cost dominates every listed $(u+v,2u+3v)$ in both coordinates. Otherwise the $L$ readings are forward. The last $x$ forces the encoded word by uniqueness of base-six digits. Any discharge translations occur only after the selected block is complete, and subsequent padding leaves both registers alone. Their net counts must be $u,v$ by infinite order. Hence the walk costs at least the displayed pair for some selected block. This proves the claimed graph budget formula with

$$
T=S+(1+L(B+2))(1,2).
$$

## 2. Turning the graph into projective curves

Embed each vertex type $A$ in a separate coordinate block by $M_A^6$ for a very ample line bundle $M_A$. For an edge family of degree $e\in\{2,3\}$ with endpoint types $A,D$, put

$$
J=f^*M_A^{6/e},\qquad K=g^*M_D^{6/e}.
$$

On the projective bundle of lines of $J^\vee\oplus K^\vee$ use fibre coordinates $[s:t]$. Use the pure powers $s^e,t^e$ to evaluate the sections of the two endpoint embeddings at $f(w),g(w)$, adding their vectors if the types agree. For each $0<j<e$ evaluate the complete system of $J^{e-j}K^j$ against $s^{e-j}t^j$ in a fresh coordinate block specific to this family and $j$. The mixed bundles are very ample since $f$ is a closed immersion and $K$ is globally generated. Thus these are everywhere defined morphisms. Take the reduced union $X$ of their proper images and the vertex types.

On each fibre the endpoint vectors are independent since the endpoints are distinct. The mixed vectors are nonzero in separate blocks. Thus the fibre maps by the full degree-$e$ Veronese system into its span. In the interior a mixed block recovers the edge family and $w$ by its projective direction. Consequently distinct fibres meet only at common endpoints.

Every morphism from a geometric projective line to a power of $E$ is constant, by Riemann–Hurwitz on each projection. A nonconstant rational curve in $X$ must therefore meet a fibre interior. The mixed direction gives a rational map from its parameter line to $W$, extending by properness and constant by the same argument. The entire curve lies in the resulting closed fibre image. Any nonconstant parametrization costs at least its image degree. In a chain between vertices discard constant steps and combine consecutive uses of a single fibre. Changes of fibre occur only at endpoints. Drop traversals returning to the same endpoint. This gives a walk of no greater cost in either coordinate. Conversely the displayed rational walks give chains of exactly the stated costs using the fibre parametrizations.

## 3. Confinement for every degree

We include the argument for an arbitrary nonempty projective set $X\subset\mathbf P^q$ over $\mathbf Q$. Enlarge linearly to $\mathbf P^n$ with $n>q+\dim X$ and $n\ge4$. Choose $a\ge1$ so $V=H^0(\mathcal I_X(a))$ generates the twisted ideal, let $r=\dim V$, and choose

$$
m\ge r+5n+2,\qquad D>n\big(m^2(a+1)+a\big).
$$

Use the equation $\sum_{i=1}^m F_i L_i^D=0$ with $F_i\in V$ and linear forms $L_i$. Choose any $n+1$ of the forms independent, and require that for every forest of $2n-1$ edges on the indices there be no geometric line on which the used forms have nonzero restrictions proportional across every edge. For a fixed line the restrictions vary freely in dimension two per index. Rooting each tree imposes one independent condition per nonroot when all used restrictions are nonzero. The lines vary in dimension $2n-2$, so even the closure of the bad incidence image is proper. This exclusion persists over extensions.

Require any $r$ of the $F_i$ to span $V$. Off $X$ the system is base point free and Bertini gives smoothness for general coefficients. On $X$ one $L_i$ is nonzero at each point, so varying $F_i$ gives at least $n-q$ independent normal derivatives there, using the linear equations of $\mathbf P^q$ multiplied by suitable forms of degree $a-1$. Since $n-q>\dim X$, the bad incidence again has proper image closure. All the open conditions hold simultaneously over $\mathbf Q$ by infinitude. Smoothness implies geometric integrality since distinct hypersurface components meet. Adjunction gives ample canonical bundle.

Suppose over an algebraically closed extension a map of degree $h>0$ from the projective line has image outside $X$ generically. Write $f_i,\ell_i$ for the pullbacks. More than $4n$ terms $f_i\ell_i^D$ survive since at most $r-1$ first factors and $n$ second factors vanish identically. Join two surviving indices if their terms belong to a common minimal linear dependence over the constants. No vertex is isolated since the terms sum to zero. A spanning forest has at least half as many edges as vertices, so retain $2n-1$ forest edges.

For a minimal dependence of size $s$, remove the common zero divisor, giving sections of degree $b$ with no common zero. Each has at most $(a+1)h$ distinct zeros. The Wronskian of any $s-1$ is nonzero and independent of the omitted section up to constant. Indeed they form a basis, and elimination to distinct leading orders gives a nonzero Vandermonde in characteristic zero. The determinant of derivatives of orders $0,\ldots,s-2$ has degree $(s-1)b-(s-1)(s-2)$ by the triangular changes under local frame and parameter changes. At each point omit a section nonvanishing there. Each other section of order $v$ contributes at least $\max(0,v-s+2)$ to the order of the determinant. Summation gives

$$
sb-s(s-2)(a+1)h\le(s-1)b-(s-1)(s-2).
$$

Hence $b\le m^2(a+1)h$. For each edge the quotient of its terms has pole degree at most $b$, and $f_j/f_i$ has pole degree at most $ah$. It follows that

$$
D\deg(\ell_i/\ell_j)\le\big(m^2(a+1)+a\big)h.
$$

Write each ratio as $u/v$ in coprime homogeneous coordinates of its degree. The rows $vL_i-uL_j$ annihilate the generic image point and have rank $n$ over the function field. Lower rank would give a line through that point in their common kernel, with all used restrictions nonzero there, contrary to the forest condition. The maximal minors of $n$ independent rows recover the map generically. After removing their common factor its degree is at most the sum of those $n$ row degrees, strictly less than $h$ by the choice of $D$. This contradiction confines every rational curve to $X$. Applying the construction to Section 2 completes the theorem.

## 4. A difference invisible to all linear prices

For each $n\ge2$ choose the two sets

$$
A=\{(0,n),(n,0)\},\qquad A'=A\cup\{(1,n-1)\}.
$$

Use the same translation for both. Every nonnegative linear price gives the same minimum for the two pairs of points since the added vector lies on the segment. At budget $T+(1,n-1)$ the second pair admits a chain immediately. For the first pair the least number of repetitions achieving the budget on average is exactly $n$. Indeed the sum of the two coordinates forces equality in each coordinate on average, and the fraction using the second extreme must be $1/n$.

In the finite reserve formulation, from each offset $r$ a cost $a$ must allow some next offset $r'$ with $a+r'\le b+r$ for budget $b$. A cycle of offsets gives a feasible average, and the successive partial sums of budget minus cost on a feasible periodic list give a reserve, translating them simultaneously if needed. Thus the minimum reserve sizes are $n$ and $1$. More generally every finite two-coordinate reserve problem with nonempty alternatives transfers unchanged by adding $T$ to all budgets. The theorem preserves every one of the transition inequalities existentially in the chosen cost, even over an algebraic closure.
