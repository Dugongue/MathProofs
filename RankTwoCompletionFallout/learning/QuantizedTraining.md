# Exact Max-3-Cut transfer to two-coordinate quantized training

Two-coordinate integer dot-product embeddings exhibit a fixed training-loss gap on sparse data, even when the same observations have an efficiently constructible exact rational fit. The result applies to squared error on binary targets and to ordinary Bernoulli log loss on binary trials. In both models an optimum on the hard family exists with all latent coordinates in \(\{-1,0,1\}\).

Let \(G\) be a loopless undirected graph with \(m>0\) edges, allowing explicitly listed parallel edges, and let \(u_3(G)\) be the minimum number of monochromatic edges in any 3-coloring. Create one row for each vertex. For each edge, choose an orientation \((v,w)\) and make two new columns, each known just at these rows. In the first column specify targets \((1,0)\), and in the second specify \((1,1)\). There are four observed cells per edge. The prediction at an observed cell is the integer dot product \(z\) of its two latent vectors. Missing cells are ignored in the loss.

**Theorem.** On this family the minimum total squared error equals \(u_3(G)\). For Bernoulli log loss, use probability \(p(z)=2^z/(1+2^z)\). At a cell of target zero, supply one positive and one negative trial. At a cell of target one, supply two positive and one negative trial. The minimum total Bernoulli log loss is

\[
m(9\log 3-4\log 2)+\log(9/8)\,u_3(G).
\]

Both formulas hold with arbitrary integer latent factors or ternary latent factors. Over rational latent factors every instance has squared error zero and Bernoulli log loss \(m(9\log 3-4\log 2)\). All logarithms are natural.

## 1. The objective-preserving reduction

From an arbitrary integer embedding, read the parity of each row vector. The three nonzero parities are the three colors. Give each zero-parity row any of these colors. For an edge with a zero-parity endpoint, its \((1,1)\) column has an even prediction at that endpoint, so it disagrees with a prescribed one. If two endpoints have the same nonzero parity, their predictions in the \((1,0)\) column have the same parity, so at least one prediction disagrees with its target. Every monochromatic edge produced by this decoding has a disagreement, and different edges have disjoint item columns. Consequently every integer embedding has at least \(u_3(G)\) mismatched cells and squared error at least \(u_3(G)\).

Conversely, realize any 3-coloring by assigning the three row vectors \((1,0),(0,1),(1,1)\). On a bichromatic edge the two row vectors make a unimodular basis. To realize \((1,0)\), solve the two dot-product equations by inverting that two-by-two matrix. The result is ternary. To realize \((1,1)\), take \((1,1)\) for an edge between the two axes and the unit axis shared by the two row vectors for either of the other two unordered pairs. On a monochromatic edge one unit axis hits the common row vector at one, so use it in both columns. This gives a single mismatch, changing one prescribed zero to one. The squared loss is exactly the number of monochromatic edges.

The rational relaxation fits in polynomial time. Assign row \(i\) the vector \((1,i)\). Each column's two prescribed rows are independent, so solve its two linear equations over \(\mathbb Q\). All coordinates have polynomial bit length, because the denominators divide a nonzero difference of row indices.

## 2. Binary Bernoulli trials

At a cell with \(a\) positive and \(b\) negative trials, the total negative log likelihood for an integer score \(z\) is

\[
\ell_{a,b}(z)=(a+b)\log(1+2^z)-az\log 2.
\]

This is a strictly convex real function of \(z\), with unique minimizer at \(\log_2(a/b)\). Thus the \((1,1)\) trial count has minimizer zero and the \((2,1)\) count has minimizer one. Their minima are \(2\log 2\) and \(3\log 3-2\log 2\), respectively. Each edge has one target-zero cell and three target-one cells, for the stated baseline and eleven trials per edge.

For a target-zero cell the least positive loss excess over integer scores is at \(z=\pm 1\) and equals \(\lambda=\log(9/8)\). For a target-one cell the only candidates for the smallest excess are \(z=0\) and \(z=2\), by strict convexity. Their excesses are \(\log(32/27)\) and \(\log(125/108)\), both larger than \(\lambda\). Therefore each mismatch paid by the parity decoder costs at least \(\lambda\). The ternary embedding of any 3-coloring attains \(\lambda\) per monochromatic edge since its one mismatch is precisely a prediction of one at a target-zero cell. This proves the formula. The rational construction attains every cell minimum simultaneously.

## 3. Constant gaps with perfect completeness

Austrin, O’Donnell, Tan and Wright prove that for every fixed \(\eta>0\) it is NP-hard to distinguish 3-colorable instances from instances in which every 3-coloring leaves more than a \(1/17-\eta\) fraction of constraint weight monochromatic. This yields an unweighted edge-list gap with any arbitrarily small additional constant slack. For a weighted list of \(L\) constraints with weights summing to one, replace a positive-weight constraint of weight \(w\) by \(\lceil K w\rceil\) distinct copies for \(K=\lceil L/\eta\rceil\). The total weight in copies lies between \(K\) and \(K+L\), and every assignment's number of monochromatic copies is at least \(K\) times its weighted monochromatic fraction. The upper loss in the soundness fraction is at most \(\eta\). Perfect completeness remains. If a positive-weight loop occurs, the instance is a NO instance and can be sent directly to the construction for \(K_4\), which has monochromatic fraction \(1/6\). This handles the loopless input requirement. [Austrin et al., Theorem 1.1 and §2.1](https://www.cs.utexas.edu/~wright/papers/coloring.pdf)

In the squared-error model, the normalized optimum per observed cell is \(u_3(G)/(4m)\). It is NP-hard to distinguish zero optimum from optimum greater than any fixed gap strictly between zero and \(1/68\). In the logistic model, normalize per Bernoulli trial and subtract the known baseline \((9\log 3-4\log 2)/11\). It is NP-hard to distinguish zero excess from excess greater than any fixed gap strictly between zero and \(\log(9/8)/187\). These gaps also rule out additive approximations to the respective optima to error less than half the promised gap. Every NO instance in these reductions remains exactly realizable over the rational latent factors. The limits \(1/68\) and \(\log(9/8)/187\) are certified by this transfer, with no claim of optimality over all training reductions.

Ni's loopless Max-3-Cut construction gives a second comparison when the YES case may have positive loss. Its limiting cut fractions are \(29/30\) versus \(9/10\). Rounding edge weights to copies changes both normalized fractions by at most arbitrary constant slack. Thus the limiting hardness thresholds are \(1/120\) versus \(1/40\) for mean squared error, and \(\lambda/330\) versus \(\lambda/110\) for mean logistic excess. The limiting gaps are \(1/60\) and \(\lambda/165\), respectively. [Ni, Theorem 1.1 and §3](https://arxiv.org/html/2611.01402v1)

Probabilistic low-rank matrix completion with quantized measurements studies estimation from binary or discretized trials. The optimization result here is for worst-case sparse repeated observations, fixed two-dimensional integer factors, and the ordinary Bernoulli likelihood with a known scale. [Bhaskar, *Probabilistic Low-Rank Matrix Completion from Quantized Measurements*](https://www.jmlr.org/papers/v17/15-273.html)

This is a written proof with an exact finite verification of the objective and calibration identities. [Verifier](verify_learning.py)
