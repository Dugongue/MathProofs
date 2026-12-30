# Enforcing total offsets without choosing an orbit order

Use the [linear description](README.md) and [primitive flows](Circuits.md). All tables below are finite relations of bounded arity with position roles. Encode any relation by a node per distinct record joined through separately colored incidence nodes to its arguments. Give every node kind a separate color. This gives unique extensions. Residues are fixed numerical colors, not permutable symbols. Colors can finally be encoded by private paths of lengths $1,2,3+c$ for positive color indices $c$.

## Orbitals and their actions

Use orbit nodes and ordered orbital nodes with endpoints, transposition, equality flag, vertex colors and adjacency. On within-orbit differences record addition. Record on each cross-orbital set the action of within-orbit differences at both endpoints, by changing the corresponding point. These tables are independent of origins. An isomorphism gives a permutation $\pi$ of orbits and linear maps $\alpha_i$ on the local direction spaces $V_i^*$. On each cross-orbital set it gives an affine bijection

$$
L\longmapsto \beta_{ij}L+c_{ij}.
$$

Indeed either endpoint translation action is transitive, and the action tables force the induced linear map on the quotient to intertwine both restriction maps. This also applies to the zero quotient. Transposition handles reversal. A lift on points must take the form $x\mapsto\alpha_i x+t_i$ in the corresponding orbit. The required offsets are precisely the restrictions of $t_j-t_i$ on the target overlaps. Every such lift preserves the graph.

## Intrinsic tests

Use one node for each listed nonzero flow $z$, with its support recorded by incidence. For every internal edge $e=\{i,j\}$ record the table on orbital labels

$$
(L,L')\longmapsto z_{ij}(L'-L).
$$

Here a vector in $W_{ij}$ evaluates a functional on that space. Use both orientations, with transposed orbital labels in the reverse direction. Both signs reverse, leaving the value unchanged. The tables determine the flow. The induced linear maps preserve the flow equations by duality with the endpoint actions and take primitive supports to primitive supports, since they identify the flow spaces on every subset. Thus all genuine graph maps transport the flow nodes.

For this flow let $A_e(L)=z_{ij}(L)$ in the temporary origins. A map preserving the tables changes each such function by an additive constant $a_e$ on all labels, equal to the target flow evaluated on the affine offset. We enforce $\sum_e a_e=0$ as follows.

For every subset $T$ of the support $S$ create a fiber $U_T$ of $p$ states. For $v\in S-T$ create also $U_{v,T}$ of $p$ states. Index nodes are tied to the flow, the indicated vertex if any and the unordered subset by incidence. States are **uncolored within each fiber**, except for the pins below. Using temporary numerical coordinates record all instances of

$$
U_{v,T}(a), L_{vw}, U_{v,T\cup\{w\}}(a+A_{\{v,w\}}(L_{vw}))
$$

as one relation for $w\in S-(T\cup\{v\})$, and all instances of

$$
U_T(a), U_{v,T}(b), U_{T\cup\{v\}}(a+b)
$$

as another. Pin zero in all fibers indexed by the empty subset and in $U_S$. In the chosen point origins the all-origin assignment has every cross label zero, so the final pin represents its total. Any other simultaneous point assignment has the same total by flow conservation.

The first relation forces states in $U_{v,T}$ to move by translation by the sum of $a_{\{v,w\}}$ over $w\in T$, by induction from the empty set. Every state is reached since each nonzero flow on a primitive support has nonzero entries on every internal edge by circuit minimality, and evaluation is onto. The second relation forces translation on $U_T$ by the sum over its internal edges. These forced translations satisfy both relations, and the final pin is respected precisely when the required total is zero. Thus arbitrary changes of point origins induce isomorphic encodings.

All primitive tests together force the offsets to lie in the image of the vertex translation map by finite-dimensional duality. Thus the orbital map lifts. For a self-map the lift lies in the supplied exact group, so fixes every orbital. The tables and forced translations fix all auxiliary nodes. The encoding is rigid.

There are $O(2^{|S|}|S|^2)$ subset and transition indices per flow, with polynomially many records per index. Since $|S|\le2+\log_p n$, the entire construction has polynomial size.
