# Exact complexity with two accounts

**Theorem.** Consider a finite explicit list of requests. Each menu is the image of a Boolean circuit on free input bits, with two unsigned binary outputs. Budgets and a positive threshold $N$ are in binary. Deciding whether there is a reserve of size at most $N$ is **NEXP-complete** under polynomial-time many-one reductions. Hardness holds with the following simultaneous restrictions.

* Every budget is the same, and every answer has the same total cost.
* All menus have the same convex hull, a line segment whose endpoints are supplied and always available.
* The least period for each request separately is two.
* $N$ is a power of two.

Here NEXP denotes nondeterministic time $2^{\mathrm{poly}(n)}$. The [complementary vertex test](Costs.md) proves $\Pi_2^P$-completeness on a more restrictive format with the threshold fixed by the number of digits. Here each vertex can retain one extra integer. Constraints on **differences** of these integers will verify an exponential computation. All results in this note are informal.

## 1. Upper bound

Guess a response table on at most $N$ states, with one successor and one circuit input per state and request. The [path argument](README.md) shows that if such a table admits balances, it admits nonnegative balances at most $N W$ per account, where $W$ bounds the absolute differences between costs and budgets. Indeed the maxima can use simple paths. Guess balances in this range and verify every transition. Equal balance vectors can be identified. The number of bits and verification time are at most singly exponential.

## 2. A local source problem

Use addresses $z\in\{0,1\}^m$. Choose one label from a finite alphabet at each address. Circuits specify permitted labels at a vertex and compatible pairs across each edge of the Boolean cube, with the endpoints identified by their addresses. Use an unordered edge convention, checking the two labels in canonical address order. We need a labeling satisfying all tests.

For clarity, here is the exponential tableau argument for hardness. Take a fixed nondeterministic single-tape machine for a language in NEXP, with all paths halting within its exponential time bound. After halting let the accepting and rejecting states persist without movement. Use a square of side $2^h$ large enough for the whole history and tape, with $h$ polynomial in input length. Place the initial head far enough from the ends to avoid them during the computation. The usual polynomial simulation cost of a single tape can be absorbed by increasing $h$.

Each cell symbol is a tape symbol, with the head state and a legal chosen instruction attached if the head is present. A tile records the triple of symbols centered there in the same row. Horizontal tests match the overlaps. Vertex tests enforce boundary sentinels, legal symbol formats, the initial row, and that any final-row head accepts. A vertical test compares an upper triple with the center of the lower triple. The written symbol, head presence and new control state at that center are determined by the upper triple, since the current instruction is already attached to the old head. The next instruction on a new head may be any legal one. Starting from the unique head, induction yields exactly legal rows with one head. All these tests use polynomial-size circuits, by comparing binary coordinates and reading the input at the initial positions.

Encode row and column separately by the reflected Gray map $j\mapsto j\mathbin{\mathrm{xor}}\lfloor j/2\rfloor$ on $h$ bits. Consecutive integers differ in one encoded position since a binary increment flips a suffix and adjacent XORs cancel inside the suffix. The inverse uses prefix XORs. Thus every needed adjacency is a cube edge on $m=2h$ bits. Ignore all other edges. This proves the source hardness directly.

## 3. One free integer at each vertex

For now balances are integer vectors with exact additive moves and no discarding. Put $d=m+2$, $N=2^d$. The first $d$ coordinates will be bits $(a,b,x)$ with $x$ an $m$-bit address. The last coordinate is an integer height. A request specifies allowed **increments** to these coordinates.

Index all pairs (address, label) by distinct integers $u$ between $1$ and $Q$, with $Q$ of polynomial bit length. Use the tag

$$
 c(u)=u+(2Q+1)u^2 .
$$

Write $c(z,l)$ for the resulting tag of a labeled address. Two tags have a sum that uniquely determines the unordered pair, allowing repetition. Reduction modulo $2Q+1$ gives the sum of indices, and division after subtraction gives the sum of squares. These determine the product and hence the two roots. Let $W=2c(Q)$.

Include a request for each of the $d$ bit coordinates. It allows a unit step of either sign in that coordinate and any simultaneous height change in $[-W,W]$. Project away height. By the [digit lemma](Costs.md), at most $N$ states are possible only if the projection is a translated binary cube and each vertex has one height. Translate so that the cube is standard and write the heights as $h_{ab}(x)$.

Each additional request below flips a specified nonempty mask of bits. This means the increments are zero off the mask and individually $+1$ or $-1$ on it. At a vertex just one such sign pattern stays in the cube. A circuit generating increments can therefore use the source and destination bits **on the mask only**. We specify sets of allowed height changes for each pattern. Missing patterns are permitted. Write $\bar x$ for bitwise complement and $x^{(i)}$ for the word with bit $i$ flipped.

### A common reference height

Use masks flipping both $a,b$ and either no address bit or just bit $i$, one request for each case. On the pair of layers $00,11$ require zero height change. On $01,10$ allow the whole interval $[-W,W]$. Since the masks identify the pair, these are valid rules. They force $h_{00}(x)=h_{11}(x)=h_{11}(x^{(i)})$ for all $x,i$. Subtract the common height everywhere.

### Writing the labels

Use one request flipping $a$ and all address bits, keeping $b$ unchanged. In the direction $a=0$ to $a=1$ allow the positive tag of any permitted label at the **destination** address $z$. For the reverse allow the negatives of those same tags, using the address on the $a=1$ side. These rules never inspect $b$. They force

$$
 h_{10}(z)=c(z,l_z),\qquad h_{01}(\bar z)=-c(z,l'_z)
$$

for permitted labels, initially unrelated.

### Identifying the copies and testing edges

Flip both layer bits and all address bits. Between $00,11$ require zero change. From $01$ to $10$ allow twice any tag, and in reverse its negative. The difference of the two heights just displayed is a sum of tags. Uniqueness of pair sums therefore forces $l_z=l'_z$.

Finally, for each $i$ flip both layer bits and all address bits **except** $i$. Again require zero change between $00,11$. From $01$ to $10$ allow sums

$$
 c(z,l)+c(z^{(i)},l')
$$

over all compatible labeled edges in direction $i$, and for the reverse allow their negatives. The circuit guesses the entire edge. It need not see the omitted bit. The actual move from $(0,1,\bar z)$ reaches $(1,0,z^{(i)})$. Uniqueness of pair sums enforces the test at that very edge, including the labels attached to the correct endpoints.

Conversely a valid labeling gives all these heights and satisfies every request since no required difference exceeds $W$. The construction uses polynomially many bits and gates. To generate a menu guess a pattern and its auxiliary data, testing the conditions above. Each menu is symmetric under negation. For now it is convenient to allow an empty menu if no pattern passes. The next step gives total output circuits.

## 4. Removing side information and extra coordinates

For the label-writing request also offer $\pm 2e_1$ in the first bit coordinate with all other increments zero. Neither can join points of the forced cube. Every other request already has at least one opposite pair, using a reference-layer pattern if necessary. Thus all vector menus have individual period two, with no zero increment. Invalid guesses may return a fixed available increment.

Apply the projection argument of [Section 4 of the main proof](README.md) in $d+1$ coordinates with this threshold $N$ and digit bound $P=W+2$. Explicitly use $B=4NP+1$, map $v$ to $t=\sum_{j=0}^d v_j B^j$, and set

$$
 M=P B^{d+1},\qquad L=NM+1,\qquad K=N+1,\qquad H=KL .
$$

Add increments $L,-KL$ to every request and output $(H-t,H+t)$ at budget $(H,H)$ for the chosen scalar increment $t$. The two endpoints are available via fixed selector bits. Their increments are $L$ and $-KL$, so the cost segment need not be symmetric around the budget. All numbers and all arithmetic circuits have polynomial bit size. The projections of nonzero vectors are nonzero by the digit bound. Thus the individual periods remain two.

Projection sends a vector solution to a solution of no greater size. Conversely, given a solution with at most $N$ states, take one of minimum size and restrict to the minimum-sum layer. The resulting scalar graph with one chosen response per request has no proper sink component. Every edge lies on a simple cycle of length at most $N$, so the two extra increments cannot occur, and the sum of vector labels around each simple cycle vanishes by the base bound. Lifting by path sums recovers a vector solution of at most $N$ states. This argument uses the threshold only on the yes side. It places no upper bound of $N$ on the optimum of a no instance. This finishes the reduction.

## 5. Consequences

The same construction gives NEXP-hardness for the following tests, always with a binary threshold and a polynomial list of requests.

* Use the two weighted coordinate classes on minimum Hamming weight words of a [single binary parity-check matrix](Costs.md) per instance, with the syndrome depending on the request. The common minimum Hamming weight is supplied. The positive rate and relative distance guarantees survive. One may also use sparse affine constraints on normalized rank-one matrices over a fixed finite field. The upper bound remains NEXP in both discrete problems since enumerating all candidate words or matrices and checking optimality takes at most singly exponential time before the table verification.
* Use [compressed terminal marks](SuccinctCurves.md) on a fixed smooth hypersurface with length and total degree as the two accounts. The circuits may be combined by a request selector and padded to a common output width. A single common translation preserves the budgets and the minimum reserve. The conclusion is hardness, without an upper bound for arbitrary marks or a claim about expanded coordinates.
* Use the [two-variable ideal containment test](README.md) with the exponent pairs of the generators given by circuits. In this case the test is NEXP-complete by the equality with reserve size. All input ideals have the same integral closure.

In particular the hardness does not arise from finding a cheap answer to one request. The common endpoint answers already optimize all linear prices. It comes from making the choices agree across all states.
