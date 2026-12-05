# Exact division-free complexity for weighted theta networks

A theta network consists of two distinct terminals \(s,t\) and a nonempty family of internally vertex-disjoint \(s\)-to-\(t\) paths. Direct edges from \(s\) to \(t\) are allowed, including parallel ones. An edge \(e\) has \(d_e\ge 1\) possible labels. Put an independent indeterminate \(X_v(\ell)\) at each vertex \(v\) for each tuple \(\ell\) of labels on its incident edges. The graph polynomial is
\[
 P_G=\sum_{\lambda\in\prod_e[d_e]} \prod_v X_v(\lambda|_{\delta(v)}).
\]
Write \(C_F(P)\) for the minimum number of binary arithmetic gates in a division-free circuit for the formal polynomial \(P\) over a field \(F\). Let \(M_F(a,b,c)\) be \(C_F\) of the trilinear matrix multiplication form with three edge dimensions \(a,b,c\), and let \(D_F(n)\) be \(C_F\) of a dot product of length \(n\). Thus \(M_F\) is symmetric in the arguments, and \(D_F(n)=\Theta(n)\) with absolute constants.

**Theorem.** Suppose that on each path \(i\), the first and last edge dimensions coincide with its minimum dimension \(c_i\). A direct edge automatically satisfies the hypothesis. Define
\[
 C=\prod_i c_i,\qquad q_i=C/c_i,\qquad h_i=\min(c_i,q_i).
\]
Let \(J\) be the set of paths with at least two edges. Number the consecutive dimensions on path \(i\) as \(d_{i,1},\ldots,d_{i,\ell_i}\). Then the circuit size is within a factor depending only on the graph of
\[
 \mathcal B_F=
 \max\left\{
 D_F(C),\
 \max_{i\in J} M_F(q_i,c_i,c_i),\
 \max_{\substack{i\in J\\1\le j<\ell_i}}
            M_F(h_i,d_{i,j},d_{i,j+1})
 \right\}.
 \tag{1}
\]
In fact \(C_F(P_G)\ge\mathcal B_F\). Empty maxima are omitted.

This is an exact asymptotic exponent over every field, with no chosen numerical value of the matrix multiplication exponent. For edge dimensions \(d_{i,j}=2^{\lfloor w_{i,j}N\rfloor}\) with fixed real nonnegative widths, write \(u_i=\min_j w_{i,j}=w_{i,1}=w_{i,\ell_i}\) and \(Q_i=\sum_{\nu\ne i}u_\nu\). Let \(U_F\) denote the rectangular matrix multiplication exponent, defined from the trilinear form with each dimension \(2^{\lfloor w N\rfloor}\) by taking \(\limsup_{N\to\infty}N^{-1}\log_2\) of its circuit size. Then (1) gives
\[
 \tau_F(G,w)=\max\left\{
 \sum_i u_i,\
 \max_{i\in J} U_F(Q_i,u_i,u_i),\
 \max_{\substack{i\in J\\1\le j<\ell_i}}
       U_F\!\bigl(\min(u_i,Q_i),w_{i,j},w_{i,j+1}\bigr)
 \right\}. \tag{2}
\]
Wang, Cao, Li and Gao give an exact exponent for weighted cycles and the block–cut formula for arbitrary graphs, as well as separated-rank estimates for certain theta graphs. Formula (2) computes circuit complexity on arbitrarily many paths in a single two-connected block and allows independently larger interior dimensions on a path. [Wang–Cao–Li–Gao, Sections 6.4 and 8](https://arxiv.org/html/2611.37796v1)

## Arithmetic facts

A size-\(S\) division-free circuit for the trilinear form with dimensions \(a,b,c\) computes the \(a\times c\) output matrix of the multiplication of an \(a\times b\) by a \(b\times c\) matrix in \(O(S)\) gates. Apply formal reverse-mode differentiation to the third array of the trilinear form and substitute zero for that array. Each gate adds only constantly many operations to the reverse sweep, and the derivatives are the entries of the product over any field. The reverse comparison, up to constant factor, follows by pairing the product with the third array at an extra \(O(ac)\) cost: the trilinear form depends on \(ac\) distinct variables in that array, and a binary circuit of size \(S\) can depend on at most \(S+1\) distinct variables. For the last claim, prune to the ancestor subgraph of the output and count edges in that connected graph, ignoring multiplicities for connectivity. The same variable-count bound and the direct sum-of-products circuit give \(D_F(n)=\Theta(n)\). [Baur–Strassen, The Complexity of Partial Derivatives](https://www.sciencedirect.com/science/article/pii/030439758390110X)

## Upper bound

Treat the input at an internal path vertex as a matrix whose row and column indices are the incoming and outgoing edge labels. Start with the terminal \(s\) tensor and process the paths one at a time, incorporating the matrices on a path by contracting that axis of the current tensor. At the start and finish of each path operation every terminal axis has its endpoint length, so for path \(i\) the product of the other axis lengths is \(q_i\).

If \(q_i\le c_i\), reshape the current tensor as a matrix with \(q_i\) rows. Multiply successively by all of the internal vertex matrices on path \(i\). The step at vertex \(j\) costs \(O(M_F(q_i,d_{i,j},d_{i,j+1}))\). Here \(q_i=h_i\). The current tensor ends the operation with the same axis dimensions and the \(t\)-end label on the processed axis.

If \(c_i<q_i\), first compose all of the internal matrices of path \(i\), forming one \(c_i\times c_i\) matrix. Starting with the first matrix means there is no setup multiplication. All subsequent multiplications in this composition have \(c_i\) rows in the accumulating product and cost \(O(M_F(c_i,d_{i,j},d_{i,j+1}))\). Here \(c_i=h_i\). Apply the composed matrix to the terminal tensor once, with cost \(O(M_F(q_i,c_i,c_i))\).

After all paths are processed, pair the resulting array with the terminal \(t\) tensor in a dot product of length \(C\). A direct edge retains its shared label throughout. The total number of matrix multiplications is bounded in terms of the graph alone. This proves the upper bound of (1).

## Lower bound

A specialization of variables to \(0,1\), or new independent input variables cannot raise the circuit size. The following substitutions select dot products and three-variable-block matrix multiplication forms. A rectangular identity on a path is the matrix that equals \(1\) when both indices are the same number at most a specified common width, and \(0\) otherwise. These substitutions use only \(0,1\) and produce a unique edge labeling for every retained monomial.

**The terminal dot product.** Set every internal path matrix equal to the rectangular identity of width \(c_i\) on its path. Each path now transports one label of that width, so the remaining terminal polynomial is a dot product of length \(C\).

**The terminal triangle for a path.** Fix \(i\in J\) and keep the matrix at one internal vertex of \(i\) variable on a \(c_i\times c_i\) block, setting all of its other entries to zero. Set all other internal matrices everywhere to rectangular identities of width \(c_\nu\) on their respective paths \(\nu\). The two end labels along path \(i\) give two edges of dimension \(c_i\) to the variable internal vertex. The other paths provide a shared tuple of \(q_i\) choices between \(s\) and \(t\). Thus the polynomial in the three remaining variable arrays is the form with dimensions \(q_i,c_i,c_i\).

**The triangle for an internal position.** Fix \(i,j\). Denote the internal vertex between edges \(j,j+1\) by \(v\), and its predecessor and successor on the path by \(p,r\). Keep \(p,v,r\) as the three variable vertices. The edges \(pv,vr\) retain their full dimensions \(d_{i,j},d_{i,j+1}\). We now route a common label of width \(h_i\) from \(p\) to \(r\) along the rest of the network as follows.

Set every internal matrix on any path \(\nu\ne i\) to the identity of width \(c_\nu\). There are \(q_i\) possible shared tuples between \(s\) and \(t\) on these paths, including direct edges. Choose an injection from \([h_i]\) into this tuple set. Every edge on \(i\) away from \(pv,vr\) has dimension at least \(c_i\ge h_i\). On each arm between \(p\) and \(s\) or between \(r\) and \(t\) set all intermediate matrices to rectangular identities of width \(h_i\). If \(s\) is distinct from \(p\), set its tensor to \(1\) exactly when its label on path \(i\) is a number \(a\in[h_i]\) and its complementary tuple is the chosen image of \(a\), and to \(0\) otherwise. If \(s=p\), retain its variables only on the complementary tuples in the injection image, labeling the surviving entries by their corresponding \(a\) and the full edge label toward \(v\). Use the same construction at \(t\) and \(r\). At any variable neighbor that is internal to \(i\), retain its outer index only in \([h_i]\) and its index toward \(v\) in the full range. These restrictions give exactly the form with dimensions \(h_i,d_{i,j},d_{i,j+1}\). For every choice of its three edge labels the two arm assignments, the common tuple, and the remaining intermediate labels are uniquely determined. The coefficients are \(1\) in every characteristic.

All three types of lower bound hold for the same graph and dimensions. This proves (1).

## Consequences

For variable \(N\), the dimensions \(q_i,h_i,C\) differ from those obtained by directly exponentiating their displayed real widths by at most a constant factor depending on the number of paths. A bounded-factor expansion of any dimension of a matrix multiplication form is computed by splitting that index into a bounded number of intervals, zero-padding each restricted form to the smaller dimensions, and summing. Shrinking dimensions is specialization. Thus bounded-factor discrepancies do not change the exponent. The limsup of a finite maximum is the maximum of the limsups, which proves (2).

For \(K_{2,m}\) with unit-width edges and \(m\ge2\), (2) gives the exact formula
\[
 \tau_F(K_{2,m})=U_F(m-1,1,1).
\]
Its separated rank exponent is \(2m\), since a bipartite flattening sees the tensor product of all \(2m\) edge identities, and the edge-label expansion has \(2^{2mN}\) simple terms. By splitting the long dimension into square blocks and using Strassen's seven-product algorithm, the circuit exponent is at most \(m-2+\log_2 7\). Thus the separation grows with \(m\) independently of any improvement in square matrix multiplication. The same separation is amplified by replacing the two-edge paths with arbitrary even-length paths of uniform width: (2) keeps the circuit exponent unchanged, and the bipartite rank exponent grows by the total added edge width. \(\square\)

