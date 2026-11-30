# Polynomial tensor division and exact counting at bounded incidence treewidth

Fix a finite field \(k=\mathbb F_q\), an order \(r\ge3\), and an integer \(w\ge1\). The tensor inputs are nonzero geometrically diagonal coordinate tensors \(A,B\), with respective dimensions \(n_A,n_B\) in every mode. The unknown \(X\) in \(A\boxtimes X\cong B\) is allowed to be an arbitrary nonzero tensor. Count quotient types up to independent linear changes of basis in the modes. Alternatively, pin the actual tensors \(A,B\) and include an identifying isomorphism \(A\boxtimes X\to B\) in the witness, allowing change of basis in \(X\) alone.

**Theorem.** There is a polynomially recognizable promise, defined below as treewidth at most \(w\) of an explicit bipartite graph, on which all the following tasks take deterministic polynomial bit time.

1. Decide whether a quotient exists, construct a quotient, and count quotient types exactly.
2. Construct a marked quotient and count marked quotient classes exactly.
3. Given any feasible reduced mass assignment, recover a source quotient over it and compute the exact number of source quotient types over it.

The construction identifies which witnesses survive the translation: forgetting the distribution of mass within a group of equal columns loses exactly a restricted-partition fiber. Keeping the local partition witnesses gives a bijection. Marking the actual identifying isomorphism has an additional exact weight. For comparison, unrestricted geometrically diagonal division is NP-complete, with parsimoniously \(\#\mathrm P\)-complete quotient-type counting, by the explicit permutation reduction. Thus the bounded-treewidth subfamily is in P and FP. An NP-hardness result for decision on this subfamily would imply \(\mathrm P=\mathrm{NP}\), and parsimonious \(\#\mathrm P\)-hardness for its quotient-type count would imply \(\mathrm{FP}=\#\mathrm P\). [Explicit permutation hardness](https://hexagonmath.org/pdf/2611.00886v1) · [Raw tensor transfer](https://github.com/Dugongue/MathProofs/blob/main/ComplexityLensHexagon/Topology.md)

## The graph and the exact witness translation

Let \(a_d,b_t\) count the degree-\(d\) and degree-\(t\) fields of the finite étale centroids of \(A,B\), respectively. Set \(D=\{d:a_d>0\}\), \(T=\{t:b_t>0\}\), \(\alpha=\sum_d d a_d=n_A\), and \(N=n_B=\sum_t t b_t\). If \(\alpha\) does not divide \(N\), reject and output zero counts. For all other instances put \(M=N/\alpha\). Form the admissible lengths and the normalized columns
\[
 L=\{\ell\in[1,M]:\operatorname{lcm}(d,\ell)\in T\text{ for every }d\in D\},
 \qquad
 c_{t,\ell}=\sum_{\substack{d\in D\\\operatorname{lcm}(d,\ell)=t}}d a_d .
\]
The admissible-length test is the usual support restriction in the cycle semiring. [Bridoux–Crespelle–Phan–Richard, §3](https://arxiv.org/html/2504.11943v2)

Group the lengths with equal full columns \((c_{t,\ell})_{t\in T}\) into classes \(J\). Denote their common column by \(c_{t,J}\). The graph has row vertices \(t\in T\), column vertices \(J\), and an edge \(tJ\) when \(c_{t,J}>0\). The graph may have isolated rows. This entire graph is computable in polynomial time by tabulating lengths up to \(M\). In the nonintegral-dimension case use the empty graph for the promise and give the immediate negative answer.

The centroid/Frobenius classification reduces the input and all successful quotients to finite cycle sums. In particular, reflection of geometric diagonality under Kronecker product permits arbitrary unknown tensors. The cycle product is
\[
 C_d C_\ell=\gcd(d,\ell) C_{\operatorname{lcm}(d,\ell)} .
\]
Write \(x_\ell\) for the number of quotient cycles of length \(\ell\). Cycles of inadmissible lengths cannot occur because all coefficients are nonnegative. Multiplying the multiplicity equation in row \(t\) by \(t\) and using \(\gcd(d,\ell)t=d\ell\) at every contributing pair gives
\[
 \sum_{\ell\in L} c_{t,\ell}\,\ell x_\ell=t b_t .
\]
Set \(z_J=\sum_{\ell\in J}\ell x_\ell\). The equations are exactly
\[
 \sum_{J} c_{t,J} z_J=t b_t\quad(t\in T).
\]
Every column sums to \(\alpha\). Summing the row equations forces \(\sum_J z_J=M\). Thus it suffices to allow \(z_J\in[0,M]\). For a given \(z\), write
\[
 \mathcal P_J(z_J)=\{(x_\ell)_{\ell\in J}\in\mathbb N^J:
                  \sum_{\ell\in J}\ell x_\ell=z_J\},
 \qquad \mu_J(s)=|\mathcal P_J(s)|.
\]
The source witness classes over \(z\) are in canonical bijection with the Cartesian product \(\prod_J\mathcal P_J(z_J)\). Each class of tensors over \(k\) is uniquely determined by its centroid type, and each vector gives the corresponding type exactly once. This proves the fiber claim, the existence restriction \(\mu_J(z_J)>0\), and the count
\[
 \sum_{z\ \mathrm{feasible}}\prod_J \mu_J(z_J).
\]
Forgetting the local partitions is a bijection precisely when \(\mu_J(z_J)=1\) for all \(J\) and all feasible \(z\). The decorated witness map always is a bijection. This is the exact Lens lifting test in this family.

Compute \(\mu_J(0),\ldots,\mu_J(M)\) as coefficients of
\(\prod_{\ell\in J}(1-s^\ell)^{-1}\) truncated at degree \(M\). Multiplying each successive factor by the usual unbounded-partition recurrence takes \(O(|J|M)\) integer additions. Retain an actual partition by backtracking on that recurrence if requested. These operations have polynomial bit complexity, since even the total number of vectors over all degrees up to \(M\) is at most \((M+1)^{|L|}\).

## The bounded-width counting algorithm

For fixed \(w\), find a width-\(w\) tree decomposition or reject the promise by Bodlaender’s algorithm. Root the decomposition, make it binary and nice with empty root and leaves, and insert an edge-processing node for each graph edge at a bag containing its endpoints. A repeated bag with a designated edge suffices. The number of bags is polynomial. [Bodlaender](https://epubs.siam.org/doi/abs/10.1137/S0097539793251219)

A table state assigns a feasible domain value \(z_J\) at each live column \(J\) and a partial contribution \(s_t\in[0,t b_t]\) at each live row \(t\). The partial contribution measures exactly the edges designated in the current subtree. The table records weighted assignments to columns that have been forgotten in that subtree, with all forgotten rows satisfied. Live columns have no weight yet.

- Start an introduced row at zero. An introduced column may take any allowed value.
- At the node for edge \(tJ\), add \(c_{t,J}z_J\) to \(s_t\), discarding overflow.
- Forget a row only if \(s_t=t b_t\).
- When forgetting a column, multiply by its weight at the selected value and sum over that value.
- At a join, match the live column values and add the partial row contributions of the two children. Multiply the children's weights and sum over all compatible pairs.

Each graph edge is processed once. By connectedness of the bags containing a vertex, every edge incident to a forgotten row has already been processed. Every column is weighted exactly once, at its highest forget event. At a join the forgotten choices belong to disjoint parts, so the stated product is exact. Induction on the decomposition proves the table invariant. The empty-root entry is the count. Taking weight \(\mu_J(z_J)\) gives the desired quotient-type count, and keeping one positive transition for each relevant entry produces a feasible \(z\) and hence a source quotient. A specified mass assignment can instead be lifted by the separate partition recurrences.

There are at most \((N+1)^{w+1}\) states per bag and a join enumerates at most the square of this bound. For unmarked counting, each integer entry is at most \((M+1)^{|L|}\). The fixed-width algorithm is polynomial because \(N\) is an actual mode dimension in an explicit input. This argument makes no polynomial bit-time claim for a succinct binary cycle-list input. The partial-sum recurrence is the same type of bounded-width dynamic programming used for unary integer systems. Its use here relies on the tensor classification and the exact normalized-column fibers. [Unary integer systems and structural restrictions](https://ijcai.org/proceedings/2018/0179.pdf)

## Counting witnesses with an identifying isomorphism

Fix a quotient type \(X\) satisfying the product equation, and choose one representative. The isomorphisms \(A\boxtimes X\to B\) are a torsor for \(\operatorname{Aut}(B)\). Changes of basis in \(X\) act freely on those isomorphisms by precomposition, because \(\mathbf 1_A\boxtimes g=\mathbf 1_{A\boxtimes X}\) forces \(g=\mathbf1_X\) in every mode. Any witness using another representative of the same quotient type is identified with one using the chosen representative. Thus this type contributes exactly \(|\operatorname{Aut}(B)|/|\operatorname{Aut}(X)|\) marked classes.

For a geometrically diagonal order-\(r\) tensor with degree multiplicities \(x_\ell\) the automorphism group has order
\[
 |\operatorname{Aut}(X)|
  =\prod_\ell \ell^{x_\ell}x_\ell!(q^\ell-1)^{(r-1)x_\ell}.
\]
Indeed the centroid automorphisms cyclically shift each degree-\(\ell\) field and permute equal-degree factors, and their kernel has \(r-1\) independent unit coordinates. [Proof of the tensor automorphism formula](https://github.com/Dugongue/MathProofs/blob/main/ComplexityLensExactTransfer/Tensors.md)

Replace each partition weight by
\[
 \nu_J(s)=
 \sum_{x\in\mathcal P_J(s)}
 \prod_{\ell\in J}
   \frac{1}{\ell^{x_\ell}x_\ell!(q^\ell-1)^{(r-1)x_\ell}} .
\]
Then multiply the final weighted count by \(|\operatorname{Aut}(B)|\). These are exactly the marked fibers, summed over their underlying quotient types. To carry out the computation with integers, put \(m_\ell=\lfloor M/\ell\rfloor\) and
\[
 E_\ell=\bigl(\ell(q^\ell-1)^{r-1}\bigr)^{m_\ell}m_\ell!.
\]
The denominator of every per-length term divides \(E_\ell\). In the contribution of length \(\ell\) to the truncated generating series, multiply each coefficient by \(E_\ell\). The resulting convolution gives a table for \(\nu_J(s)\prod_{\ell\in J}E_\ell\) by ordinary integer arithmetic. Use these scaled integer weights in the graph algorithm. Every column is weighted once, so the root entry is scaled by exactly \(\prod_\ell E_\ell\). This common factor has polynomial bit length, and every intermediate table entry is bounded by \((M+1)^{|L|}\prod_{\ell\in L}E_\ell\). The final quotient after multiplying by \(|\operatorname{Aut}(B)|\) is an integer by the witness count just proved.

A concrete quotient can be constructed as the multiplication tensor of the product of finite fields specified by its computed type. Over fixed \(k\), deterministic irreducible-polynomial construction has polynomial cost. To construct a marked solution, compute the centroids of \(A\boxtimes X\) and \(B\) by the centroid linear equations. For any such algebra \(E\), its Frobenius fixed algebra is \(k^m\), where \(m\) counts field factors. A basis of \(k^m\) separates its \(m\) coordinates. Successively split idempotent blocks using the level-set idempotents of a basis element, computed by interpolation on the fixed field \(k\). Keeping at most \(m\) nonzero blocks at each step extracts all the individual field factors in polynomial time. Match factors by degree and use explicit finite-field isomorphisms. Lenstra’s isomorphism algorithm works over the prime field. If needed, composing with a prime Frobenius automorphism corrects the restriction to \(k\), in at most \([k : \mathbb F_p]\) trials.

For each mode of each tensor, choose a nonzero vector in its primitive-central-idempotent summand. That summand has dimension one over the corresponding field factor, so these choices identify each mode as a free rank-one module over the centroid. In these coordinates the tensor is balanced across modes. The corresponding space of balanced tensors is a free rank-one module over \(E\), generated by its multiplication tensor using the trace pairings in the first \(r-1\) modes. This follows after splitting \(E\), when both spaces use the same diagonal basis. The unique scalar carrying the generator to the given tensor is a unit, determined by linear equations, because the tensor is concise in every geometric diagonal coordinate. Scaling one mode by that unit gives the tensor identification with the multiplication tensor. Using these maps and the centroid isomorphism constructs the requested marked witness in polynomial time. [Shoup](https://www.shoup.net/papers/detirred.pdf) · [Lenstra](https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1991b/art.pdf)

## A family where merging columns changes the width

Take \(h\ge2\), \(m\ge2\), \(j_0\ge1\), and pairwise distinct primes \(p_1,\ldots,p_m,r_1,\ldots,r_{j_0}\) all prime to \(h\). Use the centroid types
\[
 A=\sum_{i=1}^m C_{h p_i^2},\qquad
 B=\sum_{i=1}^m\sum_{j=1}^{j_0}\beta_{ij}C_{h p_i^2 r_j}
 \quad(\beta_{ij}>0).
\]
A quotient length divides at least one target length and must contain just one \(r_j\), to exponent one. If it contains \(p_i\), some other divisor length \(h p_k^2\) produces a forbidden output containing both \(p_i\) and \(p_k\). The admissible lengths are therefore exactly \(u r_j\) for \(u\mid h\) within the forced quotient dimension bound. Conversely each such length produces only supported rows, and its contribution to the ordinary cycle multiplicity in every row \(h p_i^2 r_j\) is \(u\). Thus the equations have a solution exactly when the values \(\beta_{ij}\) are independent of \(i\) for each \(j\). If their common value is \(\beta_j\), the quotient-type count is
\[
 \prod_{j=1}^{j_0}[s^{\beta_j}]
       \prod_{u\mid h}\frac1{1-s^u}.
\]
Here allowing a part exceeding \(\beta_j\) does not affect the coefficient. The designated values can fail equality, giving negative instances with the same target support. When all \(\beta_j\ge h\), the unmerged graph has one \(K_{m,\tau(h)}\) per tag, where \(\tau(h)\) is the number of positive divisors of \(h\). Its width is unbounded as \(m\) and \(\tau(h)\) grow, as seen from a \(K_{\min(m,\tau(h))+1}\) minor. After merging, the components are stars and thus have width one.

In this family the divisor has arbitrarily many composite centroid degrees, no one of them divides the others, the number of divisors of their least common multiple is unbounded, and the target can have arbitrarily many distinct degrees none of which divides that least common multiple. The criterion is a promise on the interaction of the divisor and target. It differs from restricting the divisor alone or enumerating all quotients. The underlying cycle product and admissible support are established tools. The claims here are the exact mass fibers, the bounded-width polynomial regime with counts of marked witnesses, and the displayed family. The argument is a written proof.
