# Exact circuit composition across two common terminals

Let \(F\) be a field. Each edge of a finite undirected loopless multigraph has a positive integer label dimension. At every vertex the input is an independent dense table indexed by the labels on its incident edges. The scalar contraction sums the product of the vertex table entries over all compatible edge labelings. All circuits in this note compute formal polynomials over \(F\), and size counts binary arithmetic gates with no divisions.

Suppose a graph \(G\) comprises \(m\ge 1\) branches with common distinct terminals \(s,t\), pairwise disjoint interiors, and no edges between different branch interiors. Direct edges joining \(s,t\) are treated separately. Each branch has at least one interior vertex. Its \(s\)-side and \(t\)-side boundary label tuples have the same number \(c_i\) of possibilities, where \(i\in[m]\) indexes branches. Number both boundary tuple sets by \([c_i]\). For each pair \(a,b\in[c_i]\), let \(A_i(a,b)\) be the branch transfer entry obtained by fixing these boundary tuples and contracting all the interior vertex tables. Assume that, for each \(i\), substitution of constants and independent variables for entries of the interior tables can turn the entire matrix \(A_i\) into a generic \(c_i\times c_i\) matrix.

Let \(C\) be the product of all \(c_i\) and the dimensions of all direct \(s,t\) edges, and put \(q_i=C/c_i\) and \(h_i=\min(q_i,c_i)\). Let \(P_i(h)\) be the scalar contraction of branch \(i\) alone with one additional direct \(s,t\) edge of dimension \(h\), with arbitrary tables on its two terminals. Denote minimum circuit size by \(L_F\). Let \(\operatorname{Dot}(d)\) and \(\operatorname{Tri}(a,b,c)\) denote the length-\(d\) dot product and the trilinear matrix multiplication form with edge dimensions \(a,b,c\).

**Theorem.** The size of the scalar contraction \(P_G\) satisfies
\[
 B_F\ \le L_F(P_G)\ \le\ O(m)\,B_F,\qquad
 B_F=\max\left\{
 L_F(\operatorname{Dot}(C)),\
 \max_i L_F(\operatorname{Tri}(q_i,c_i,c_i)),\
 \max_i L_F(P_i(h_i))
 \right\}.
 \tag{1}
\]
The constant in \(O(m)\) is absolute. If every branch edge dimension is a power of two, the generic-matrix hypothesis has the following sufficient cut test. Give each branch edge capacity \(\log_2 d_e\). Add a new source joined to \(s,t\) by two capacity-\(\log_2 c_i\) edges. If the source has minimum cut of size at least \(2\log_2 c_i\) to some interior vertex of the branch, the generic-matrix hypothesis holds by substitutions using only \(0,1\) and the matrix variables.

Wang, Cao, Li and Gao give a one-vertex composition rule via the block–cut tree. Two common terminals couple the branch boundary labels through the two terminal tables. Formula (1) accounts for that coupling and applies to branches of arbitrary internal topology. [Wang–Cao–Li–Gao, Proposition 37](https://arxiv.org/html/2611.37796v1)

## The circuit identity

The form \(P_i(h)\) is
\[
 \sum_{\ell=1}^{h}\sum_{a,b=1}^{c_i}
     X_{\ell,a} A_i(a,b)Y_{\ell,b}.
 \tag{2}
\]
Thus the formal derivatives with respect to the entries of \(Y\) give the full matrix product \(XA_i\). For a scalar circuit of size \(S\), formal reverse differentiation computes all of its partial derivatives in \(O(S)\) gates. To see this, give the output an adjoint of \(1\) and traverse the gates in reverse order. At each gate use the sum, difference or product rule to add its adjoint contributions to the two predecessors. There are at most two contributions per gate and no divisions. Prune to the ancestor subgraph of the output before applying the construction. For (2), every displayed \(Y\) variable occurs under the generic-matrix hypothesis. This gives the claimed simultaneous product circuit over any field. The same argument applied to \(\operatorname{Tri}(q_i,c_i,c_i)\) computes the product of a \(q_i\times c_i\) matrix by a \(c_i\times c_i\) matrix with only an absolute constant-factor overhead. [Baur–Strassen, The Complexity of Partial Derivatives](https://www.sciencedirect.com/science/article/pii/030439758390110X)

## Upper bound

View the input table at \(s\) as an array with one axis of length \(c_i\) per branch, and the direct edge indices as additional axes. Process one branch at a time. Applying \(A_i\) on axis \(i\) replaces the \(s\)-side label by the \(t\)-side label while preserving every axis length. Flattening all axes other than \(i\) gives a current \(q_i\times c_i\) table \(X\). The final contraction after all branch applications is its dot product with the input at \(t\).

If \(q_i\le c_i\), use (2) with \(h_i=q_i\) and compute \(XA_i\) by differentiating with respect to \(Y\). If \(c_i<q_i\), use (2) with \(h_i=c_i\), compute its derivatives and specialize \(X\) to the identity to obtain the \(c_i\times c_i\) transfer matrix. Apply the rectangular multiplication circuit controlled by \(L_F(\operatorname{Tri}(q_i,c_i,c_i))\) to the actual table and this transfer matrix. Neither use of (2) needs second derivatives. Summing these costs and the final dot product proves the \(O(m)\) bound in (1).

## Lower bound

Set each transfer matrix to the identity using its generic-matrix substitution, followed by specialization of those matrix variables. With the direct edges, all branches now jointly carry one common tuple of \(C\) choices between the terminals. This specializes \(P_G\) to \(\operatorname{Dot}(C)\).

For a fixed \(i\), specialize every other branch transfer to the identity. The complementary labels, including direct edges, are now one shared label with \(q_i\) choices. Leave \(A_i\) generic by its permitted substitution. With the arbitrary terminal tables this specializes \(P_G\) to \(\operatorname{Tri}(q_i,c_i,c_i)\).

For the \(P_i(h_i)\) bound, keep the original branch \(i\) tables. As before, specialize all complementary transfers to the identity. Restrict the common complementary label to an arbitrary subset of \(h_i\) choices by zeroing the other entries at both terminals. The remaining contraction is exactly (2) with \(h=h_i\) and the original inside of branch \(i\). Substitution cannot increase circuit size, proving the lower bound in (1).

## Sufficient cut test

Fix a branch \(i\) and put \(b_i=\log_2 c_i\). Represent each original edge label as a string of \(\log_2 d_e\) bits for that edge \(e\). The sum of the bit capacities of the branch edges at either terminal is \(b_i\). Under the assumed minimum cut bound, the integral max-flow min-cut theorem gives \(2b_i\) unit paths from the new source to the chosen interior anchor, with at most \(\log_2 d_e\) uses of each original edge \(e\). This follows by canceling any flow in opposite directions along the same undirected edge before decomposing the integral flow into paths. Each of the two source edges carries \(b_i\) units. The net flow out of each terminal along original edges is \(b_i\), its full incident capacity. Therefore all boundary bit slots are used once in the direction away from their terminal.

Assign each routed unit a distinct bit slot on every edge it traverses, and fix all unused bit slots to zero. At each interior vertex other than the anchor, set its table equal to the indicator of the following local conditions: unused bit slots are zero, and the incoming and outgoing bits assigned to the same unit path agree. At the anchor, the incoming routed bits determine a full pair of boundary tuples \((a,b)\). Use the entry \(Z_{a,b}\) of a generic matrix there when all unused bits are zero, and set other entries to zero. For any fixed pair of boundary tuples, every routed bit is uniquely determined on its whole path and every unused bit is fixed. Consequently there is exactly one surviving internal labeling, and its contribution is \(Z_{a,b}\). This proves the sufficient test. The same construction works when \(b_i=0\), with all original bit slots unused and one variable at the anchor. \(\square\)

## A family with cyclic branch interiors

Take each branch to have two internal vertices \(u_i,v_i\), both adjacent to \(s\) and \(t\), with all four boundary edges of bit capacity \(a_i\). Add the internal edge \(u_iv_i\) of bit capacity at least \(2a_i\). Route the \(s\) and \(t\) edges incident to \(u_i\) directly there, and route the other two boundary edges through \(v_i\) to \(u_i\). This meets the cut test with \(c_i=2^{2a_i}\). The number of branches can be arbitrarily large, and original direct \(s,t\) labels can be included. Formula (1) characterizes the circuit size of these networks by the maximum of explicit rectangular multiplication and four-vertex contraction costs, up to \(O(m)\). The whole networks have no cut vertex for positive widths. The result therefore applies to compositions outside the block–cut formula and outside the two-terminal path setting.

