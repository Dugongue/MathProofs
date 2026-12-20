# Hamilton cycles on odd directed tori by online selection

For every odd $m\ge3$ and $d\ge2$, the arcs $x\to x+e_i$ of $(\mathbb Z/m)^d$ partition into $d$ directed Hamilton cycles. Dimension three is the result reported by Knuth in [Claude's Cycles](https://cs.stanford.edu/~knuth/papers/claude-cycles.pdf). The general odd theorem is [Sanghyun Park, Hamilton decompositions of equal-side directed tori, Theorem 3.4](https://arxiv.org/pdf/2605.04734v3). We use Park's coordinate splitting. An online rule replaces the incidence tree in his integer selection argument and yields an exact cost for unbalanced splits.

## 1. Two exceptional rows suffice for the odd theorem

Suppose supports $A$ of size $r\ge2$ arrive one by one, each containing distinct labels. Sizes can vary and supports can repeat. Choose three subsets $J_0,J_1,J_*$ of each support, all of size $\lfloor r/2\rfloor$. Its contribution to a label is its signed membership
$$
                    1_{J_0}+1_{J_1}-2\,1_{J_*}.
$$

**Online integer selection.** After every arrival, all labels seen so far can have cumulative charges in $\{-2,-1,1,2\}$, without changing past choices.

**Proof.** If at least two labels are new, group the new labels into pairs and at most one triple. In a pair select one member in row $0$ and the other in rows $1,*$. In a triple select a different member in each row. This gives charges $(1,-1)$ and $(1,1,-2)$. Complete each quota with the same old labels in all rows, possible since the groups used half the new labels rounded down per row. If no labels are new use identical rows.

If just one label is new, pair it with any old label. Give the old one charge $+1$ or $-1$ so its absolute total toggles between one and two, giving the opposite charge to the new label. Complete with identical choices elsewhere. $\square$

In a block of $m$ copies of the support, use the first two choices once each and the default $J_*$ on the remaining copies. Total selections of each label are congruent to its cumulative charge modulo $m$, hence coprime to $m$.

## 2. Why a unit gives one orbit

Start on the directed $m$-cycle with $d$ parallel copies of each arc, colored by $d$ Hamilton cycles. More generally each coordinate has a multiplicity, meaning that many parallel positive arcs at every vertex. To split a coordinate of multiplicity $r\ge2$, replace it by two of multiplicities $q=\lfloor r/2\rfloor$ and $r-q$. Project by adding those coordinates, recording the first new coordinate as a fiber variable $t\in\mathbb Z/m$.

At each old vertex the support consists of the $r$ colors using the split direction there. Choose $q$ of them for the first child, the others for the second. Make this decision identically in all fibers of that vertex. Every color still follows its former cycle downstairs. Upstairs $t$ increases by one exactly when that color is chosen. The first return after a downstairs tour is translation by the total number of selections of that color. A unit gives one orbit on the fiber and hence one Hamilton cycle upstairs. All arcs are used with the prescribed multiplicities by construction.

Before the first split all $m$ vertices have the same support. Before every subsequent split the latest projection supplies blocks of $m$ vertices with identical direction assignments within each block. Every color occurs in some support since a Hamilton cycle must move in each coordinate. Thus §1 applies at every split. After $d-1$ splits all multiplicities are one. This proves the theorem, including the entire odd case of Claude's Cycles. The argument does not address Park's even-modulus theorem.

## 3. The sharp number of exceptional rows

Allow a general quota $0<b<r$ per row. In each support block of $m$ rows we ask for a default $b$-subset used on all but at most $e$ rows. A label must have a unit total modulo $m$ after every completed block from its first appearance onward. Put
$$
 q=\min(b,r-b),\qquad h=\lceil r/q\rceil-1 .
$$

**Sharp selection theorem.** For arbitrary streams of fixed type $(r,b)$, selection is possible exactly when $r\le mq$. The minimum worst-case $e$ is
$$
                  E=\min\{j\ge h: \gcd(j,m)=1\}.
$$
For varying feasible types the maximum of the respective $E$ suffices and is sharp when any type may appear first. The exceptional positions may be confined to the same initial segment of the rows. The necessity already holds for a single block.

**Lower bound.** For one block complement if necessary to use quota $q$. Each label needs at least one selection, giving $r\le mq$. Each of the $q$ default labels must be omitted a positive number of times coprime to $m$. Each omission is on an exceptional row, and together they supply at least $r-q$ selections outside the default. Some default label has at least $\lceil(r-q)/q\rceil=h$ omissions, forcing at least $E$ exceptional rows.

**Construction.** Feasibility gives $h\le m-1$, so $E\le m-1$. Use the global maximum $E_{\max}$ for mixed streams. Work first with the smaller quota. Complementing the final choices in a block negates all its deviations from default, so either sign of a two-label transfer will remain available.

For $k\ge1$ let $a_k$ be the least integer at least $k$ coprime to $m$. Then
$$
                       k\le a_k\le 2k
$$
because the first power of two at least $k$ works. Consequently a group of $k+1$ fresh labels, $1\le k\le h$, can be served with one slot per row. Choose one default member and divert the first $a_k$ rows to the other $k$ members, each once or twice. The deviations are $-a_k$ at the default member and ones or twos elsewhere. They are units and $a_k\le E$.

If $h\ge2$ and $t\ge2$ labels are fresh, form $g=\min(q,\lfloor t/2\rfloor)$ groups of fresh labels of sizes between $2$ and $h+1$. Indeed $2g\le t\le (h+1)g$ since $r\le(h+1)q$ when $g=q$, and otherwise pairs and at most one triple suffice. Fill the remaining $q-g$ slots identically on old labels. There are enough because $t-g\le r-q$, by $t\le r$ when $g=q$ and by $\lceil t/2\rceil\le\lceil r/2\rceil\le r-q$ otherwise.

For the remaining cases use a two-label operation. Record each old label's signed cumulative deviation from its block defaults as either $s$ or $2s$ for a fixed signed unit $s$ with $|s|\le E_{\max}$. The initial group assignments allow this, recording $\pm2$ as twice $\pm1$. Pair one old label with one fresh label. Transfer a signed amount $s$ or $-s$ to the old label to toggle between its two possible totals. The fresh label receives the opposite signed amount and can itself be recorded in the required form. Either orientation is achieved by choosing the default member of the pair appropriately and switching to the other on the first $|s|$ rows. The operation is valid also when a final complementation is required.

If $t=1$ use this operation once and fill the remaining slots identically. If $h=1$ then $r=2q$. Pair fresh labels with each other as far as possible, then pair a remaining fresh label with an old one by the operation above. Pair the remaining old labels arbitrarily and choose one fixed member of each such pair. If $t=0$ always use identical rows. This completes the online induction. $\square$

For example, a split $7=2+5$ requires three exceptional rows at modulus five and four at modulus nine. At modulus three it is impossible in one block. By contrast a split $2q=q+q$ needs just one exceptional row for every odd modulus.

## 4. Consequences for splitting and orbit counts

Any prescribed binary tree of multiplicity splits works in §2 provided every internal node satisfies
$$
                      r\le m\min(b,r-b).
$$
For a first split the criterion is necessary for this projection construction, even with no default-row restriction. There is only one block and each color must return by a unit. At later stages overlapping supports can supply additional options, so the one-block lower bound is a universal bound over streams.

The same choices also control intermediate cycle counts when vertex projection is iterated. For a single old cycle and a fiber translation by $a$, there are $\gcd(a,m)$ lifted cycles, each of length $m/\gcd(a,m)$ times the old length. This follows by taking the cosets of the subgroup generated by $a$. Thus keeping every observed total a unit at each completed block is exactly what permits the selections to stop after any prefix without losing transitivity for any label already seen in the corresponding translation action.

## 5. A closed rule in dimension three

Here is an explicit specialization. At $(x,y,z)$ let $s=x+y+z$ and $u=y+z$ modulo $m$. Assign colors $A,B,C$ as follows.

* Give the $x$ direction to $A$ at $s=0$, to $B$ at $s=1$, and to $C$ otherwise.
* The other two colors take $y,z$. At $s=0$ give $y$ to $C$ by default and switch to $B$ when $u=0$. At $s=1$ give $y$ to $C$ by default and switch to $A$ when $u=0$. At every other $s$ give $y$ to $A$. The last free color takes $z$.

Indeed the first split projects $(x,u)$ to $s$. The three $x$ counts are $1,1,m-2$, all units. The second split projects $(x,y,z)$ to $(x,u)$. Each fixed $s$ contributes a multiple of $m$ to each default count of $y$. The two switches give signed corrections $(1,1,-2)$ in color order, all units. The return argument proves the assertion.
