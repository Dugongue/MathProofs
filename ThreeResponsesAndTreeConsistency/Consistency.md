# Minimal consistency of real multiplicity tree automata is complete for the existential theory of the reals

## Problem and answer

[Kiefer, Marušić and Worrell, *Minimisation of Multiplicity Tree Automata*, Section 7, p. 24](https://lmcs.episciences.org/3224/pdf#page=24) ask for the complexity of minimal consistency for multiplicity tree automata over the reals. They point out that describing all transition entries costs exponential size in the alphabet rank. This concerns consistency with samples. Minimizing a given automaton while preserving its values on **all** trees is a different problem.

The input is a finite list of explicitly given ordered ranked trees with rational target weights and a dimension bound $n$ (even in binary). An automaton assigns a vector in $F^n$ to each nullary symbol, a multilinear map $(F^n)^k\to F^n$ to each symbol of rank $k>0$, and one linear readout to the root. Computation is bottom up. Ask whether some such automaton has all the given values. Smaller dimensions embed by padding zeros.

**Theorem.** For $F=\mathbb R$ the problem is $\exists\mathbb R$-complete under polynomial-time many-one reductions, with no bound on the ranks. Hardness holds with zero-one targets under either of the following restrictions separately.

* Dimension two, one leaf symbol and unary chains of length three with a variable unary alphabet.
* A fixed alphabet consisting of a single leaf and a single binary symbol, even on combs in which every right child is either that leaf or a pair of leaves.

For word automata hardness likewise holds over a binary alphabet. Over the rationals the unrestricted tree and the two fixed-alphabet problems are equivalent to rational polynomial feasibility. Over every fixed finite field they are NP-complete. Over the integers they are computably enumerable complete. In these variants take input weights in the indicated domain.

## Compressing a transition on the observed inputs

Write $N$ for the number of sample nodes. After checking duplicate trees for contradictory targets, dimension at least $N$ always suffices. Use one basis vector per distinct sampled subtree and specify the transition on each observed tuple of basis vectors to give its parent's basis vector. Tuples coincide only for identical subtrees at a fixed symbol. Extend by zero and choose the readout according to targets. Handle the empty list directly, and dimension zero by testing all targets for zero. Henceforth $1\le n\le N$.

Fix an existing realization and one symbol of rank $k>0$ occurring $m$ times. Let $x_{ti}\in F^n$ be the child states at occurrence $t$, position $i$. On those occurrences the transition supplies vectors $y_t$. For $J=(j_1,\ldots,j_k)$ consider the evaluation column
$$
 v_J=\left(\prod_{i=1}^k (x_{ti})_{j_i}\right)_{t=1}^m.
$$
Every output coordinate column belongs to the span of these vectors by multilinearity. Over a field at most $m$ of them span that space. Therefore on all occurrences simultaneously one may replace the transition by
$$
 (x_1,\ldots,x_k)\mapsto
 \sum_{s=1}^m u_s\prod_{i=1}^k \ell_{si}(x_i)
$$
with $u_s\in F^n$ and linear forms $\ell_{si}$, even coordinate projections. This also bounds the number of nonzero scalar entries needed by $mn$ at this symbol. Doing this for every symbol preserves every sample state by induction on height.

Now introduce variables for every node state, readout, leaf vector and the displayed factors, permitting arbitrary linear forms. Equate the node states to their local evaluations, sharing factors across all occurrences of a symbol. Pin the readouts. A solution defines actual multilinear transitions, so the argument proves equivalence. The description has polynomial size because every used rank is at most $N$ and long products can use intermediate gates. No basis of an exponentially long matrix must be found. This proves the upper reduction to polynomial feasibility and, over finite fields, NP membership.

Over a principal ideal domain there is a variant that avoids assuming that some subset of $m$ columns generates the module. At step $i$ take the submodule of $R^m$ spanned by all prefix evaluation columns through child $i$, with the empty prefix giving the all-ones column. A basis of at most $m$ elements exists since submodules of finite free modules over a PID are free. Each new basis column is a linear combination of previous basis columns multiplied componentwise by a child coordinate column. Consequently the new list of basis values at occurrence $t$ is obtained by applying a matrix of linear forms in $x_{ti}$ to the preceding list. Starting with the scalar one, compose these matrices through all $k$ children and apply a final linear output map, padding intermediate lengths to $m$. This is a polynomial-size multilinear transition on arbitrary inputs and gives each prescribed $y_t$. Using unknown matrix coefficients gives the same upper reduction over the integers.

## Width two and three unary steps

We include the arithmetic reduction for completeness. See also the [two-state table construction](../MachineSpectra/Arithmetic.md). Start with polynomial equations over the domain and split them into registers with gates $x+y=z$, $xy=z$ and pins to zero or one. Obtain integer constants by doubling and addition and negatives by adding to zero. Over the reals this suffices for the full existential theory. Push negations to atoms, replace $p>0,p\ge0,p\ne0$ by $pu^2=1,p=u^2,pu=1$ with fresh witnesses, and combine zero tests by sums of squares for conjunction and products for disjunction. Over a finite field force Boolean variables with $x^2=x$ and use multiplication and $1-x$ for Boolean circuits. For the integer lower bound use the [Davis–Putnam–Robinson–Matiyasevich theorem](https://arxiv.org/abs/2309.14987).

Use width two, a leaf vector $v$, readout $\lambda$ and words read from the leaf outward. Three disjoint layers of unary letters allow samples of the form $r_i B_j c_k$ with arbitrary rows, matrices and columns, since the inner letter acts on $v$ and the outer letter is followed by $\lambda$. Conversely all choices are realized by taking the first basis vector and its dual as endpoints. Select two anchor rows and two anchor columns and require their table at letter $E$ to be the identity. Stacking the anchors gives $P B_E Q=I$. Both $P,Q$ are invertible by taking determinants. Normalizing by $r_i P^{-1}, P B_j Q,Q^{-1}c_k$ leaves the table unchanged and makes the anchors standard and $B_E=I$. Thus every normalized coordinate is readable via anchor tests.

Force a row $(1,x)$ and column $(-x,1)^\top$ per register by pinning their indicated ones and setting their pairing through $E$ to zero. For addition introduce a fresh upper unitriangular core with top right forced to $y$ by requiring its first row to annihilate the column for $y$. Require the row for $x$ times this core times the column for $z$ to vanish. For multiplication pin the bottom row of a fresh core to $(1,1)$ and require its first column annihilated by the row for $x$ and its second by the row for $z$. Its first row is now $(-x,-z)$. Annihilating the column for $y$ with this first row imposes $xy=z$. Pins use the second coordinate of a register row. This proves both directions, and every yes instance admits the standard endpoints above.

## Compressing the alphabet to two letters

Suppose the preceding sample alphabet has $s$ letters indexed $j=0,\ldots,s-1$. Set $d=2s$ and work in dimension at most $d$. Use two letters $A,D$ acting in **reading order on columns**, and index coordinates from zero. Require
$$
 \lambda A^i v=[i\equiv0\pmod d]\quad(0\le i<2d).
$$
These words include the empty word. The vectors $v_j=A^j v$ and covectors $p_j=\lambda A^{(-j\bmod d)}$ for $0\le j<d$ have the identity pairing, so they are dual bases, using the same determinant argument after padding. Also $A^d v=v$ by testing with every $p_j$. Thus $A$ is a cyclic shift in this basis, and the endpoints are the zeroth vector and its dual.

Force the image of $D$ into the first two coordinates by zero samples $p_i Dv_j=0$ for $2\le i<d$ and all $0\le j<d$. Each is a word with a run of shifts on either side of $D$. Translate old letter $j$ by shifting $2j$ steps then applying $D$. On the first two coordinates this acts exactly by the first two rows of columns $2j,2j+1$ of $D$. These blocks are independent. The new machine therefore gives a width-two realization of the old samples, and any old solution with standard endpoints supplies a new one by filling in these blocks. The new samples have polynomial total length.

For the binary-tree version, use a single leaf $c$ and binary symbol $B$. Replace a shift on a subtree $t$ by $B(t,c)$ and the other letter by $B(t,B(c,c))$. Any tree automaton gives two linear maps by freezing the corresponding right inputs, so a tree solution gives a word solution. Conversely in the normalized word solution the leaf is $v_0$ and its shift is $v_1$. Set $B(x,v_0)=Ax$ and $B(x,v_1)=Dx$ and extend bilinearly, for example by zero on remaining basis vectors on the right. Then $B(c,c)$ indeed has value $v_1$. The compilation preserves every target and the width bound.

The alphabet and dimension restrictions are separate. Fixing both over the reals gives only constantly many scalar parameters and is not required for either reduction. All upper bounds here concern explicitly supplied samples, without a succinct encoding of exponentially many children.
