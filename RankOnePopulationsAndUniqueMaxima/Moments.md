# Reading the winning word by binary moments

Consider the score rows of a polynomial-time relation with a unique highest-scoring word whenever nonempty. Scores have polynomial range and words have polynomial length, as in [the shared-array construction](Wide.md). We give a deterministic algorithm under a size bound **only at the winning row**. There is no bound on the ambiguity or the nonlinear circuit size of any other row beyond the original polynomial time bound.

## 1. Affine products

Use Boolean functions over $\mathbb F_2$ on $n$ bits. Suppose a set has indicator
$$
      I(x)=\prod_{i=1}^g(A_i(x)B_i(x)+C_i(x))
                      \prod_{j=1}^c L_j(x),
                  \qquad e=2g+c-n ,
$$
where all capital letters are affine forms and addition inside a factor is modulo two. Write $P(g,k)=\sum_{j=0}^{\min(g,k)}\binom gj$, interpreted as zero for negative $k$.

**Lemma 1.** For specified affine forms $M_1,\ldots,M_\ell$ the parity of the population restricted to $M_1=\cdots=M_\ell=1$ costs polynomial overhead times $1+P(g,e+\ell)$. The population modulo $2^v$, $v\ge1$, costs polynomial overhead times
$$
                1+P(g,e+\ell+v-1)\,P(g,v-1).
$$
Here fixed residues or polynomially many output bits are allowed, with running time also polynomial in $v$ outside the displayed factors.

For parity expand each parenthesis by choosing either the product or its affine alternative. If the alternative is used $u$ times, the term counts solutions to $2g+c+\ell-u$ affine constraints. Fewer than $n$ constraints contribute zero modulo two, since a consistent system has positive nullity. The remaining terms are solved by elimination. The count is odd precisely for a consistent system of full column rank.

For integer calculation replace each parenthesis by the exact integer expression $A_i B_i+C_i-2A_i B_i C_i$, evaluating affine forms as bits. With $u$ affine-only and $w$ triple choices the coefficient is $(-2)^w$ and there are $2g+c+\ell-u+w$ constraints. The term is divisible by
$$
                     2^{\max(w,u-e-\ell)} .
$$
Indeed the nullity lower bound and coefficient valuation add. Only disjoint choices with $w<v$ and $u<e+\ell+v$ can survive. This proves the bounds. The argument is related to polynomial-system parity methods such as [Dinur's multiple parity counting](https://arxiv.org/abs/2005.04800). The affine-product structure gives the stated enumeration.

## 2. Optimal row only

**Theorem 2.** Suppose there is a uniform polynomial-time construction for each score row of an indicator in the form of Lemma 1, with a bijection between satisfying strings and the valid words of that row. Suppose the original word bits are affine readouts or are deterministically decodable from the satisfying string. Fix a polynomial time budget $B(N)$ in input length. It suffices that $P(g,e+1)\le B(N)$ on the highest occupied row, whenever one exists. Then the decision, the optimizing word and its score, or an empty answer, are deterministically computable in polynomial time on this promise.

Skip rows exceeding the budget, determined by binomial sums capped at $B(N)+1$. In each other row compute the parity and the first moments $\sum_x x_j I(x)\bmod 2$. Keep the highest row of odd parity. Every truly higher row than the optimum is empty. At the optimum there is exactly one satisfying string, so the first moments are precisely its coordinates. If the relation is empty there is no odd row. No inference of uniqueness at an arbitrary odd row is used.

For a circuit with $w$ variable bits, affine gates and $g$ binary AND gates, name just the AND outputs and substitute all affine gates. The indicator of an AND equation $z_i=A_iB_i$ is $A_iB_i+1+z_i$. Requiring a final affine output one gives $n=w+g,\ c=1,\ e=g+1-w$. Thus **$g\le w+O(1)$ at the top suffices**. The inputs here are the actual variable bits of that row, including padding checks when necessary. Gates implementing the score test are charged. Appending unchecked bits would destroy uniqueness.

On the exact pair of [Wide](Wide.md), the same procedure reads the larger section. In section zero pin the first array to a fixed **nonzero** value, the second array to zero, every block other than block $j$ to zero and the current tag to one. Now the history before $j$ is rejected, block $j$ accepts exactly real words of score $j$, and the later blank blocks preserve that result. All circuit wires are forced. Hence these affine slices of one section count the actual score rows. Constant substitution and deletion of forced coordinates give the row presentation. The first moments recover the optimum even when the population of the entire section has many trailing zero bits.

## 3. Many blocks joined by linear maps

A global gate excess need not be small. Consider presentations split into blocks on disjoint private variables $x_b$. Neighbors in a tree share an edge symbol in $\mathbb F_2^{d_e}$, which can be any prescribed list of affine functions of the adjacent private variables on either side. Impose equality across each edge. More generally let each block test the incident symbols directly. In this version require a unique global symbol assignment per satisfying private string. The tree and all presentations must be available uniformly. Suppose
$$
             \sum_{e\ni b} d_e=O(\log N)
$$
at each block. For every assignment of the incident symbols, require the restricted indicator on $x_b$ to meet the polynomial bound of Theorem 2 on the winning row. Include the affine endpoint tests in $c$ if not eliminated. Allow a separate polynomial-time exact parity and first-moment calculation on any block instead.

Build local tables of parities for all symbol assignments. Sum products on the tree over $\mathbb F_2$ by successively combining children and summing the edge symbol. Induction gives exactly the parity of completions below every edge. To obtain any private bit moment replace just one table by its restricted first moment. A symbol bit moment is obtained by restricting that edge. There are polynomially many such evaluations. The proof of Theorem 2 applies with this larger eligibility test. Budget overruns can be detected and skipped with fixed clocks, provided every table returned within budget is exact.

For example on a path use disjoint arbitrarily long lists of private bits. In each block require their AND to be one by a binary tree of gates and pass a parity of the private bits to the next block, with a constant adjustment as needed. Add one redundant copy of the last AND gate and pin both outputs to one in this fixed presentation. There is a unique satisfying assignment after consistent adjustment. Each local excess is bounded including the two endpoint checks. In a single expanded presentation the excess grows with the number of blocks. No variable-by-variable separator inside a block is required.

## 4. A two-sided unambiguous version

The same conclusions with $\mathsf{FUP}$ in place of deterministic search hold if the uniform presentations and the guaranteed exact local tables are generated by total procedures with one polynomial transcript on every row. Simulate them in fixed order, including unsuccessful eligibility checks. There is exactly one complete transcript, even if every row is empty. Thus either decision has an unambiguous verifier by retaining the corresponding terminal result.

Applied to either of the two assumed tensor $M$ verifiers, this supplies sufficient conditions on its actual row circuits for $\mathsf{UP}\cap\mathsf{coUP}$. Membership in $M$ by itself imposes no numerical bound of the form used here.
