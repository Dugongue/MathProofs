# Recovering solutions from approximate decompositions

The [complex hardness construction](Border.md) gives an explicit two-way translation between a discrete solution and tensor factors. It is stable in the return direction.

**Proposition.** Write $N=a+1$ and $g=k-2$. A proper 3-coloring gives, in deterministic polynomial time, a decomposition of the integer tensor $T$ into $r$ summands
$$
 T=\sum_{j=1}^r b_j\otimes b_j\otimes (c_j/g),\qquad
 b_j\in\{0,1\}^N,\quad c_j\in\mathbb Z^r,\quad \|c_j\|_\infty\le 12N.
$$
Conversely, given any sum of at most $r$ complex rank-one tensors within max-entry error $1/(10^5N^6)$ of $T$, one can recover a proper 3-coloring. The decoding runs in polynomial bit time for explicitly given rational real and imaginary parts. No bound on the factor sizes is needed for the mathematical implication.

### Forward map

Use the edge squares. For the remaining squares, use one baseline full clique for each selector, putting the given coloring in the active copy and dummies throughout the inactive copy. Also use all cliques obtained by replacing one inactive dummy by a genuine color. These are $2+6m=a-k+1$ full cliques in total. Their indicators span $U$. Indeed the changes from the two baselines give all the within-part differences in the ordinary parts. Modulo these differences the two selector coordinates determine a vector of $U$, and the baselines give the two coordinate vectors there.

To check sizes, express a slice of $gT$ with parameters $(v,gq)$, where $q$ denotes the corresponding parameter of the unscaled slice. For a scaled edge slice take $g$ copies in its own coefficient. Otherwise $v=0$. Express $-q$ in the indicator basis just described. Its selector entries give the two baseline coefficients before handling differences. Their absolute sum is at most two by the explicit slice list. Subtracting these baseline vectors leaves a zero-sum vector in every ordinary part with entries of magnitude at most four. Each genuine color entry is the coefficient of its corresponding difference from the dummy. Expanding the differences into clique indicators gives integral coefficients of total absolute sum at most $2+8a\le 12N$.

Each full clique square has parameter $-g$ times its indicator, so this combination realizes $gq$. Cancel the remaining edge entries by the edge squares. Each correction coefficient is bounded by the preceding total absolute sum because each clique contributes zero or one in that entry. The free parameters now agree, proving the claimed decomposition upon division by $g$.

### Return map

Call the given sum $T'$. By [the separation proof](Robust.md), its third slices are independent. Thus the first two factors of its summands give $r$ projectively distinct rank-one matrices forming a basis of the new slice space. Their zero-zero entries are nonzero. Normalize each matrix there and round each entry in column zero to the nearer of zero and one. The separation proof through Section 3 applies to **every** input graph. It gives $r$ distinct Boolean points belonging to the original section. At most $|E|$ of these points encode edges. Any other one encodes a full clique. Read its selector and the colors in that copy, then check all edges of the original graph.

Thus even an approximate decomposition is a source of a discrete witness. The promise requires an actual list of summands with a small final residual. A decision oracle or a formal claim that a degeneration exists supplies no such list by itself.

[DecodingChecks.py](DecodingChecks.py) constructs and checks the integer coefficients and the return map on small instances.
