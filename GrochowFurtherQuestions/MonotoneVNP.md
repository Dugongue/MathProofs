# Two questions about monotone VNP

In the discussion after Open Question 5.5, Grochow asks whether the Hamiltonian cycle family belongs to monotone VNP, and whether monotone VNP itself has a complete family under monotone p-projections. The answers are **no** and **yes**, respectively. We use the paper's real coefficient model. A monotone p-projection substitutes variables and nonnegative real scalars, with polynomial index blowup. Monotone VNP consists of sums over polynomially many Boolean witness variables of polynomial-degree families with polynomial-size monotone arithmetic circuits. These are informal proofs. [Grochow, Section 5 and Open Question 5.5](https://theoryofcomputing.org/articles/v013a018/v013a018.pdf#page=10)

## The Hamiltonian cycle family is outside monotone VNP

Yehudayoff's support transfer yields this answer together with Grochow's Hamiltonian-cycle monotone lower bound. The argument here includes the support transfer and a direct formulation of the Newton-polytope bound. [Yehudayoff's transfer, stated as Theorem 3.3 in Chatterjee–Gajjar–Tengse](https://eccc.weizmann.ac.il/report/2022/031/download/) · [Grochow, Corollary 4.7](https://theoryofcomputing.org/articles/v013a018/v013a018.pdf)

If $G(X,Y)$ has nonnegative coefficients, then
$$
\operatorname{supp}\left(\sum_{e\in\{0,1\}^{|Y|}}G(X,e)\right)
=\operatorname{supp}G(X,\boldsymbol{1}).
$$
Every monomial surviving at a Boolean assignment survives at the all-ones assignment, and the sum includes this assignment. Nonnegative coefficients prevent cancellation. The same equality holds for Newton polytopes. Consequently every family in monotone VNP has Newton polytopes that are also Newton polytopes of a family in monotone VP.

Here is a direct extension-complexity bound for the latter polytopes. Let a bounded-fanin monotone circuit of size $s$ compute a nonzero polynomial $P$. Delete all zero-polynomial subcircuits, bypassing additions with only one nonzero input. Unroll the circuit by beginning with one occurrence of the output. At an occurrence of a sum gate select one child. At an occurrence of a product gate take both children, counting parallel input wires separately. A variable leaf contributes one unit of its variable exponent, and a positive scalar leaf contributes zero. The exponent vectors of all resulting parse trees are exactly the support of $P$.

Introduce a nonnegative variable $v_g$ for the occurrences of each gate $g$, and a nonnegative variable $u_e$ for each wire directed from parent gate to child gate. The balances are
$$
v_g=\mathbf{1}_{g=\mathrm{output}}+\sum_{e\text{ enters }g}u_e.
$$
At a sum gate impose that the two outgoing wire values sum to $v_g$. At a product gate impose that each outgoing wire value equals $v_g$. The projection records for each input variable the sum of $v_g$ over leaves labeled by that variable. A parse tree gives a feasible integer point, so its exponent vector is in the projection. Conversely, given feasible values, at each occurrence of a sum gate with $v_g>0$ choose its outgoing wires with probabilities $u_e/v_g$. At a sum gate of zero flow an arbitrary choice suffices since it is reached with probability zero. Product gates take both children. Induction in topological order gives expected gate counts $v_g$ and expected wire counts $u_e$, so the projected point is an expectation of parse-tree exponent vectors. All values are bounded by induction down the finite directed acyclic circuit. This is an extended formulation with $O(s)$ inequalities and equalities. The use of Newton polytopes for monotone lower bounds follows Grochow and Hrubeš–Yehudayoff. [Grochow, Theorem 4.2](https://theoryofcomputing.org/articles/v013a018/v013a018.pdf) · [Hrubeš and Yehudayoff, Section 5.4](https://drops.dagstuhl.de/storage/00lipics/lipics-vol200-ccc2021/LIPIcs.CCC.2021.9/LIPIcs.CCC.2021.9.pdf)

The Newton polytope of the directed Hamiltonian cycle polynomial projects onto the symmetric traveling salesman polytope by summing opposite arc coordinates. That polytope has exponential extension complexity by the perfect matching lower bound and its known transfer to traveling salesman. Its directed version therefore also has exponential extension complexity. If Hamiltonian cycle lay in monotone VNP, the support identity and the flow formulation would give polynomial extension complexity, a contradiction. [Rothvoß, matching and traveling salesman extension complexity](https://arxiv.org/abs/1311.2369)

## A complete family for monotone VNP

Construct an explicit monotone universal verifier $U_N$ with ordinary inputs $X=(x_1,\ldots,x_N)$, Boolean witness inputs $Y=(y_1,\ldots,y_N)$, and ordinary parameter variables $\Lambda$. It will specialize to any polynomial of degree at most $N$ computed by a monotone circuit with at most $N$ gates and inputs from $X,Y$.

Use $N$ ordered slots for the input and operation gates of the circuit to be encoded. For each slot $i$ and every positive degree $d\le N$, introduce the expression
$$
T_{i,d}
=\mathbf{1}_{d=1}\sum_\ell b_{i,\ell}Z_\ell
 +\sum_{j<i} a_{i,d,j}T_{j,d}
 +\sum_{\substack{j,k<i\\r,s\ge1,\,r+s=d}}
 c_{i,d,j,k,r,s}T_{j,r}T_{k,s},
$$
where $Z$ is the concatenation of $X,Y$, and all lowercase coefficients are distinct parameter variables in $\Lambda$. A leading factor $\mathbf{1}_{d=1}$ just means the first sum is present only at $d=1$. The top expression is an additional scalar parameter plus a parameter-weighted sum of the $T_{i,d}$.

To program a circuit, record the actual degree-zero value of each gate as a nonnegative scalar. Use the $T_{i,d}$ for its positive-degree homogeneous components. A variable gate uses an appropriate term of the first sum. A sum gate uses its two predecessor components with coefficients one, or coefficient two if both predecessors coincide. For a product of gates $j,k$, use the positive-positive products with coefficient one and the two linear terms with coefficients equal to the degree-zero value of the opposite factor. If the same predecessor occurs twice, add contributions to any coincident term. All undesired parameters are set to zero. The top expression selects the output components, with its scalar parameter set to the actual constant term. Induction on the gates proves exactness. Higher-degree homogeneous parts are unneeded because no arithmetic operation lowers degree.

The degree in the universal verifier, including its parameter variables, is polynomially bounded. Every parse term of $T_{i,d}$ has $d$ variable-input leaves. Each leaf involves one parameter. Its positive-degree product steps form a binary tree with $d-1$ branching nodes. All other transitions are unary and strictly decrease the slot index along a path. Every unary transition belongs to at least one root-to-leaf path, so there are at most $Nd$ such transitions. Each transition contributes one parameter. Counting input and parameter degrees gives $O(Nd)$, and hence $O(N^2)$ after taking the top expression. There are polynomially many slots, parameter variables, and arithmetic gates even if each displayed sum is computed with binary additions. Recording constant terms as parameter values ensures that the programmable circuit does not generate long products of degree-zero subcomputations.

Finally include one extra ordinary nonnegative parameter variable $\lambda$ and define the universal family
$$
W_N(X,\Lambda,\lambda)
=\sum_{e\in\{0,1\}^{N}}\lambda U_N(X,e,\Lambda).
$$
This family belongs to monotone VNP. Given any monotone VNP family, choose a polynomially large $N=N(n)$ dominating its verifier size, degrees, ordinary arity, and witness count $m$. Program the universal verifier by a monotone projection to its component circuit, which ignores $N-m$ padded witness coordinates. The Boolean witness sum then includes each actual witness $2^{N-m}$ times. Projecting $\lambda$ to $2^{-(N-m)}$ removes exactly that factor. All other changes substitute coordinates or nonnegative scalars. Thus $W$ is complete for monotone VNP under monotone p-projections.

These results concern the monotone-verifier class defined just after Question 5.5. The broader question in Q5.5 concerns all VNP polynomials with nonnegative output coefficients and has different completeness requirements.
