# Recovering parity equations from quantum three-colourings of clause graphs

## 1. What the clause construction preserves

A quantum three-colouring assigns to each vertex $v$ a partition $(v_1,v_2,v_3)$ of the identity by orthogonal projections on one finite-dimensional complex Hilbert space. Equal colours at adjacent vertices are orthogonal. Zero projections are allowed. A uniform rank-$r$ colouring requires every projection to have rank $r$.

Use the clause graph of Mančinska and Roberson [1, Figure 2 in the arXiv version]. We specify the edges to fix the convention.

* Form a triangle $T,F,B$. For each Boolean variable use vertices $x,\bar x$ making a triangle with $B$.
* For each clause $(\ell_1\vee\ell_2\vee\ell_3)$ add six fresh vertices. Three of them form a triangle $d_1,d_2,d_3$. Each remaining vertex $a_i$ is joined to $T$, the literal vertex $\ell_i$ and $d_i$.

Given a system of ternary parity equations, encode each equation by the four clauses forbidding the four incorrect triples. Use distinct variables within each equation and omit unused variables. An operator solution assigns self-adjoint involutions to the variables, commuting within each equation and multiplying there to its prescribed sign. Truth corresponds to sign $+1$.

**Theorem.** For this graph the following three sets coincide.

1. Dimensions of operator solutions.
2. Dimensions of quantum three-colourings.
3. Uniform ranks of quantum three-colourings.

More precisely the six simultaneous colour sectors of $T,F,B$ reduce every literal measurement. On each nonzero sector the literals give an operator solution, using the sector's $T$ colour for truth. Conversely **any** operator solutions chosen independently for the sectors occur this way, allowing zero sectors. There is no need to prescribe a colour in the graph or assume commutation beyond the colouring rule.

For general three-literal formulas, redundant ternary parity checks on pairs give the same conclusion for solutions commuting within clauses. For the magic square the common set is precisely the positive multiples of four. We address the vertex-count convention in Section 5.

## 2. A clause inequality on each sector

For adjacent vertices $v,w$ all their projections commute. Indeed for distinct indices $i,j,k$,
$$
v_i w_j v_k=v_i(I-w_i-w_k)v_k=0,
$$
and inserting $w_i$ or $w_k$ gives zero as well. Thus each $w_j$ is block diagonal for the $v$ partition. On a triangle the three projections of any one colour sum to $I$, since the three colour sums are at most $I$ and their total is $3I$.

Fix distinct colours $t,f,b$ and the nonzero sector projection $E=T_tF_f B_b=T_t B_b$. The six choices sum orthogonally to $I$. For each literal $\ell$ take the projection $S_\ell$ onto
$$
\operatorname{ran}E\ \cap\ \operatorname{ran}\ell_t .
$$
Opposite literals give orthogonal subspaces. Inside $\operatorname{ran}E$ this intersection is exactly the kernel of $\ell_f$ there, since $B_b$ already excludes $\ell_b$.

For every clause we have the order inequality
$$
S_{\ell_1}+S_{\ell_2}+S_{\ell_3}\ \ge\ E.
$$
Indeed
$$
E(d_i)_b E\ \le\ E(I-(a_i)_b)E=E(a_i)_f E,
$$
since $(a_i)_t$ is orthogonal to $T_t$. The right side is a positive contraction with range contained in $\operatorname{ran} S_{\ell_i}$. To check this, use
$$
E(a_i)_f E=B_b (a_i)_f T_t E
$$
by commutation at the edge $a_i T$. The projection $(\ell_i)_f$ commutes with $B_b$ and annihilates $(a_i)_f$. Thus it annihilates the displayed operator. Summing over the $d_i$ triangle proves the inequality. No commutation of $E$ with the clause triangle or the literals was used.

For each variable choose **any** projection $P_x$ on this sector with
$$
S_x\le P_x\le E-S_{\bar x}.
$$
Use $P_{\bar x}=E-P_x$. Every such independent choice preserves all the clause inequalities, with $S_\ell$ replaced by $P_\ell$.

## 3. Forcing commutation and removing all choices

Write $I$ for the identity of this sector. For one equation write $X_i=2P_{x_i}-I$ and let its sign be $\epsilon$. Each forbidden triple $s$ gives the inequality
$$
\sum_{i=1}^3 (I-s_i X_i)/2\ \ge\ I.
$$
Negation of all three signs takes forbidden triples bijectively to allowed ones. Consequently the four operators
$$
M_u=\tfrac14\left(I+\sum_{i=1}^3 u_iX_i\right),\qquad u_1u_2u_3=\epsilon,
$$
are positive. They sum to $I$, and their marginal at $u_i=\delta$ is $(I+\delta X_i)/2$, a projection.

Each $M_u$ lies below all its corresponding marginal projections. Thus multiplying the identity $\sum M_u=I$ on the left by any ordered product of marginal projections selects precisely the terms meeting all those conditions. Indeed a positive operator below a projection is fixed by it on either side and annihilated by its complement. The marginals therefore commute and the product $X_1X_2X_3$ is $\epsilon I$.

In particular all choices of $P_x$ solve the equations. Fix all choices except the one at $x$. An equation using it determines its involution uniquely from the other two. The two endpoint choices must coincide, giving
$$
S_x+S_{\bar x}=E.
$$
On this decomposition $x$ has colour $t$ on the first summand and $f$ on the second, by the triangle with $B$. It follows that the sector reduces every literal measurement, as claimed.

## 4. Extension and general formulas

Given an operator solution, fix the control colours to $t,f,b$, and use the two sign projections of each variable at colours $t,f$ with the colours interchanged for its negation. Within each clause the literals commute and every nonzero joint eigenspace satisfies the clause. Colour the six fresh vertices on each such eigenspace classically. Pick one true literal, give its $a_i$ colour $f$ and the other two colour $b$. Give its $d_i$ colour $b$ and the other two colours $t,f$ in either order. This verifies every edge. Sum these eigenspace projections separately for each clause. Taking direct sums over sectors gives the specified extension.

Conversely Section 3 gives operator solutions on all nonzero sectors of any colouring. Taking their direct sum gives a solution in the full dimension. Summing only sectors with one fixed colour on $B$ gives a solution in the rank of that outcome when nonzero. Hence a uniform rank $r$ gives a solution in dimension $r$. From such a solution extend as above and take the direct sum of the colouring and its two cyclic shifts. The rank at every outcome is now $r$. This proves the theorem.

The conclusion is unchanged if one includes either or both additional edges $T d_1$ and $F d_3$ in each gadget. Every lower bound still applies. In the extension, once the chosen $d_i$ receives $b$, assign $f$ to the remaining vertex of smaller index and $t$ to the other. Then $d_1$ avoids $t$ and $d_3$ avoids $f$.

**Extension.** Start instead with an arbitrary formula having three distinct variables per clause, disregarding unused variables. A solution consists of binary projective measurements commuting within each clause, with zero projection on its unsatisfying joint assignment. For each pair $x,y$ occurring together introduce one fresh variable $z$ and add the four clauses of $xyz=+1$ in sign notation. This leaves every solution uniquely extendible by $Z=XY$. Apply the graph construction to the enlarged formula. Sections 2 and 3 still apply to the added equations and show reduction and commutation for all original clauses. Their inequalities now hold on commuting projections and exclude precisely the unsatisfying sign spaces. The converse extension works unchanged. Thus the three sets and the independent sector prescription agree also for this enlarged graph, with only linear growth in formula size.

## 5. The magic square and its graph convention

Take a square of nine variables with positive row and column products except for negative last column. Denote its upper left two-by-two block by
$$
\begin{pmatrix} A&B\\ C&D\end{pmatrix}.
$$
Here the letters name operators in the square. The pair $A,D$ commutes across to $B,C$. The remaining entries in the first two rows are $AB,CD$, and in the first two columns $AC,BD$. Thus
$$
ACBD=BDAC=-ABCD.
$$
Cancellation gives $CB=-BC$ and $DA=-AD$. The joint sign spaces of $D,C$ have equal dimensions, because $A$ and $B$ flip their respective signs and preserve the other. Hence four divides the dimension. Conversely put the two pairs on separate two-dimensional factors, each as the swap matrix and $\operatorname{diag}(1,-1)$. Use the displayed products and $ACBD$ at the last entry. The two sign reversals ensure commutation in the last row and last column, and interchanging $B,C$ gives the required minus sign. This realizes dimension four and direct sums give every multiple.

Lalonde [2, p. 4] raises the possibility of ranks two and three for the magic-square graph obtained through the satisfiability reduction, calling it a graph on 57 vertices. **For the clause construction specified by the arXiv Figure 2 of [1] with the four-clause expansion of each parity equation, neither rank occurs.** The vertex count in this convention is
$$
3+2\cdot9+6\cdot(6\cdot4)=165.
$$
The preprint [1] gives $2n+6m+3$ for $n$ variables and $m$ clauses. The journal version prints $2n+3m+3$ but describes six fresh vertices per clause in the same paragraph. The figure and the six-vertex description agree. Counting just six clauses would count equations instead of clauses, and one disjunction cannot represent a ternary parity equation. The conclusion here concerns the stated edges and makes no assertion about a differently specified 57-vertex graph.

## References

1. L. Mančinska and D. E. Roberson, [Oddities of quantum colorings](https://arxiv.org/abs/1801.03542), Figure 2 and the discussion preceding Fact 4. See also the [journal version](https://research-information.bris.ac.uk/ws/portalfiles/portal/111432351/Full_text_PDF_final_published_version_.pdf), Figure 2 and Theorem 2.
2. O. Lalonde, [On the Quantum Chromatic Numbers of Small Graphs](https://doi.org/10.37236/12506), Electronic Journal of Combinatorics 32 (2025), P1.18.
