# Enabling scalar variables by graph comparisons

Use the [theorem notation](README.md). We encode the feasibility of

$$
\sum_i z_i v_i=b,\qquad z_i=0\ \text{for inactive }i.
$$

The construction has no access to the activation bits.

## Linear systems inside a graph comparison

Write the equations with partial sums so each has at most three variable occurrences. Auxiliary variables are always enabled. The source system has the same left sides but all right sides zero, and the target has the specified right sides. Remove constant equations after checking consistency. Empty cases can be decided directly.

For every scalar variable make a separate color class of positions indexed by $F$. Give ordered pairs within that class binary relations naming their differences. A map preserving these differences has the form $x\mapsto x+z$, by comparing with position zero. Every translation works. Difference relations are identical in source and target.

For each equation introduce its own ordered relation on the corresponding classes, with precisely the tuples satisfying the equation on that side. The translated zero tuple forces the shifts to satisfy the specified right side. Conversely if the shifts satisfy that equation then translation carries its homogeneous relation onto the required relation, as is seen by subtracting the shifts. The tuple coordinates can be represented as separate positions even when the same variable occurs twice.

For each original coefficient class attach to position zero a copy of $A_i$ and to every other position a copy of $B_i$, on **both** sides. Use a private root at each attachment connected to the position and to all vertices of its graph. Colors separate positions, roots and attached vertices, and preserve the original graph colors. Thus a nonzero translation of this class is possible exactly when $A_i\cong B_i$. If so every translation extends independently across all copies. A zero translation always works locally. This is the only restriction on shifts besides the equations.

All relations have bounded arity. Give each tuple a node with its relation color and join it through separate nodes colored by argument position to its entries. Keep all auxiliary types separate. This is a vertex-colored graph of polynomial size since $|F|$ is polynomial. Encode colors by private paths as in the [order reductions](../GraphIsomorphismAndOrderBits/Order.md). This proves the span assertion. For related parity gadgets see [Torán, Section 2](https://www.uni-ulm.de/fileadmin/website_uni_ulm/iui.inst.190/Mitarbeiter/toran/reductions.pdf).

## Detecting rank

Assume $1\le k\le d$. Larger and nonpositive thresholds are immediate. Use an extension field $E$ of $F$ with $|E|>kd+1$ and polynomial cardinality, taking the least sufficient extension degree. One can enumerate monic polynomials over $F$ of that degree and test irreducibility by trial division up to half the degree. Enumerate field elements to find $\omega$ of multiplicative order at least $d$, using cyclicity. Extending the field preserves rank by the minor criterion.

Use the folded Wronskian construction of [Forbes and Guruswami, Construction 2.7 and Proposition 6.2](https://www.ias.edu/sites/default/files/math/csdm/14-15/ForbesGur.pdf). For each $t\in E$ form a $k$ by $d$ projection

$$
P(t)_{a,j}=(\omega^a t)^j,\qquad 0\le a<k,\quad 0\le j<d,
$$

with column zero constant one. Test whether all $k$ standard basis vectors of $E^k$ belong to the span of the active $P(t)v_i$. Each test uses the construction above. Accept if this holds at any $t$.

A rank below $k$ never passes. Otherwise pick $k$ independent active columns for the proof and view them as coefficient vectors of polynomials of degree below $d$. By invertible combinations among these columns obtain distinct leading degrees $j_1,\ldots,j_k$. The determinant after projection has coefficient at degree $\sum j_i$ equal to the product of the leading coefficients times the Vandermonde determinant on $\omega^{j_1},\ldots,\omega^{j_k}$. These nodes are distinct. Thus the determinant is nonzero of degree at most $k(d-1)$, and some $t\in E$ makes it nonzero. The basis change does not affect this success.

The disjunction over $t$ of conjunctions over basis vectors is a polynomial-size balanced monotone formula. The [ordered and unordered pair construction](../GraphIsomorphismAndOrderBits/Order.md) compiles it into one graph comparison.
