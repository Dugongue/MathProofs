# A gap in Schmidt number for states invariant under every partial transpose

## The result

Fix any integer $h\ge2$. Given a Boolean formula in 3-CNF on $n\ge2$ variables and $1\le d\le\log_2 n$, one can construct in deterministic time $n^{O_h(d)}$, after reading and deduplicating the clauses, a real rational density matrix $\rho$ on $h$ copies of $\mathbb C^N$, with $N=n^{O_h(d)}$. It is supported on the symmetric subspace and unchanged by partial transpose on **any** subset. It has the following properties.

* For a satisfiable formula, $\rho$ is a mixture of projectors onto $v^{\otimes h}$ where $v$ is a normalized nonzero Boolean vector.
* Otherwise every unit vector in its range has Schmidt rank at least $2^d$ across **every** nontrivial bipartition. More quantitatively, every unit vector of Schmidt rank below $2^d$ across even one such cut has squared projection onto this range at most $1-N^{-40}$.

Thus the second case is at trace distance at least $N^{-40}$ from the convex hull of all pure states of Schmidt rank below $2^d$ across some cut, even when different terms use different cuts. Indeed test the range projection, which has probability one on the given state. Trace distance means half the trace norm of the difference. For $h=2$ this compares with all states of [Schmidt number](https://arxiv.org/abs/quant-ph/9911117) at most $2^d-1$.

**Consequences.** For every fixed $k$ the promise of full separability versus this distance from the hull with rank at most $k$ is NP-hard by a deterministic many-one reduction, already with all the symmetry promises. Take $d=\lceil\log_2(k+1)\rceil$ and pad the formula with unused variables if necessary. The same holds for distinguishing supports with an explicit input state, using the range property above. A full-rank variant drops symmetric support but preserves permutation and partial-transpose invariance. Mix in the maximally mixed state with weight $N^{-40}/2$. Full separability persists in the positive case and the distance bound loses at most a factor two in the negative case.

For fixed $h$, even a polynomial-time distinguisher with Schmidt threshold $2^{o(\sqrt{\log N})}$ and the same inverse-polynomial distance would imply a deterministic $n^{O_h(\log n)}$ algorithm for 3-SAT. Use $d=\lfloor\log_2 n\rfloor$. The threshold is eventually below $2^d$ since $\log N=O_h(\log^2 n)$. This last consequence is conditional, and none of these results asserts a constant metric gap.

### Method and context

[Gharibian](https://arxiv.org/abs/0810.4507) proved strong NP-hardness of the weak membership problem for separability. [Guruswami, Ren and Tang](https://doi.org/10.4230/LIPIcs.APPROX/RANDOM.2026.19) study a rank-one promise for matrix spaces, including a Boolean moment construction in Section 4. We need an actual positive operator with a separable ensemble whenever a solution exists. The existence of some product vectors in a space would leave this requirement unanswered.

We arrange that every marginal of a prescribed small size is computable without knowing a satisfying assignment. These marginals specify the entire proposed operator. We then use complementary Boolean restrictions to control the singular values of every vector in its range. A fixed inconsistent cardinality equation provides a positive fallback whenever the proposed moments fail a test. The proof below includes all three constructions.

## 1. Encoding with computable local views

Put $t=2hd$. We produce a constraint system with finite alphabets and constraints of bounded arity. It has a solution exactly for satisfiable inputs. For each satisfying assignment there is a distribution of solutions whose marginals on at most $t$ variables agree with one common deterministic procedure. A query to the procedure takes $n^{O_h(d)}$ bit operations. For unsatisfiable inputs we need only that the procedure returns rational numbers within the same time bound.

Use a prime field of order $p$ with $3t+1<p<2(3t+1)$, obtained by trial division using Bertrand's postulate. Fix $s=3t+1$ distinct nonzero points. Encode each original bit by evaluations there of a polynomial of degree at most $t$ with that bit as constant term. Require by linear checks that each word is such an evaluation of some polynomial of degree at most $t$, initially without checking its constant. For a variable with value $x$ include the polynomial test $x^2-x$. For a clause take the product of the false indicators of its literals, $1-x$ for a positive literal and $x$ for a negative one. Require each test to vanish at the constants.

Implement the latter tests pointwise. At position $i$, evaluate each test on the local word entries, creating a new symbol with this value by a constraint of arity at most four. Interpolating these $s$ values at zero is a fixed linear functional, since the composed polynomial has degree at most $3t$. Require the result to be zero. Word membership is likewise a list of homogeneous linear checks, by taking a basis of the annihilator of the evaluation space. Thus valid words give a satisfying Boolean assignment by evaluation at zero. The random choice in the forward direction is to choose the nonconstant coefficients independently and uniformly for each input variable, as in [Shamir's polynomial interpolation construction](https://doi.org/10.1145/359168.359176). At any set of at most $t$ positions the word entries of each variable are independent uniform field elements regardless of the secret, by the Vandermonde determinant with nonzero points.

### Converting a long equation to short checks

For each linear check $\sum_i c_i y_i=0$, introduce a fresh $s$ by $s$ field array with row sums $c_i y_i$ and column sums zero. Enforce these sums by successive additions within rows and columns, retaining prefix sums, zero starts and final equality tests. All constraints now have arity at most four. Such an array exists precisely when the equation holds. In a valid encoding choose it uniformly from the affine solution space, independently for different checks conditional on the words.

The joint law of any proper subset of rows and proper subset of columns, observed together, depends only on the specified sums of those rows and columns. In fact choose the union of the observed lines uniformly subject to those sums. The remaining rectangle has both sides nonempty, and the missing row and column demands have equal totals. Fill all but the last row and column freely, then solve the remaining entries. This gives a constant number of completions. Prefix sums on observed lines are computed from their entries.

For use with quadratic constraints, turn this system into a binary constraint system in the sense of pairwise compatibility. Give each variable a part with one option per field symbol and each local check a part with one option per legal tuple. Forbid inconsistent pairs between a tuple and each variable it reads. Occurrences of the same variable in one tuple must agree. Exactly one option per part must be selected. The solution correspondence is bijective, including the auxiliary symbols.

Here are details of the local marginal procedure for the enlarged system. Requesting one part or tuple reveals at most one position of the words, or data from one row or column of a check array. In the latter case expose the whole line. A final row test can also require the word symbol at its own position. An array cell alone can be read by its row. All position-local polynomial tests use a single common position. Thus $t$ requests require at most $t$ positions and at most $t$ lines of any array. For a column of a check array no word values are needed except those already required by observed rows. Conditional on the positions, the line rule just proved applies independently to each array. Only $O(t)$ individual original word symbols are needed, since a position-local output uses at most three. Enumerate their values and use the uniform law. For each choice the requested array entries and prefix tests reduce to linear equations on the observed lines, so their probability is a ratio of solution counts obtained by elimination. The dimensions and number of systems are polynomial in $n,t$, and $p^{O(t)}=n^{O_h(d)}$. This gives the claimed procedure with polynomial bit lengths per elementary probability. The procedure works also with repeated requests, marginalizing any unused entries.

## 2. A quantitative restriction bound

Use one Boolean variable per option. The equations $f_j=0$ say that each part has sum one, products of distinct options within a part vanish, and products of forbidden pairs vanish. They are integer equations of degree at most two. A Boolean solution is exactly an assignment passing the pair checks. Add unused independent Boolean variables until the total $m$ is at least $n^2+8hd+8$. Write
$$
 N=\sum_{i=0}^d\binom mi,\qquad
 B=\mathbb C[x_1,\ldots,x_m]/(x_i^2-x_i:1\le i\le m).
$$
Use the squarefree monomial basis $x^S$. Let $B_a$ be its span through degree $a$. Products use union of sets. At level $j\ge1$ call a linear functional $\lambda$ on $B_{2j}$ admissible if
$$
 \lambda(x^S f_i)=0\quad\text{for }|S|\le 2j-2 .
$$
Write $H_j(\lambda)_{S,T}=\lambda(x^{S\cup T})$ for $|S|,|T|\le j$. In particular no positivity or normalization is required.

We allow any system of degree at most two in which the sum of absolute coefficients of each equation is at most $2m$ and every nonsolution in the Boolean cube violates some equation by at least $1/2$. Set
$$
 \tau=[1000m^3 4^d]^{-1}.
$$

**Lemma.** If there is no Boolean solution then for $1\le j\le d$,
$$
 \sigma_{2^j}(H_j(\lambda))\ge
 (\tau/9)^j\max_{|S|\le2j}|\lambda(x^S)| .
$$
Singular values are in decreasing order.

*Proof.* Normalize the maximum to one, omitting the trivial zero case. For the inductive step $j>1$ and a coordinate $i$, restrict by $e_1=x_i$ or $e_0=1-x_i$, defining $\lambda_{i,b}(q)=\lambda(e_bq)$ on $B_{2j-2}$. Both children are admissible at level $j-1$. Pull back the form by
$$
 (p,q)\longmapsto e_0p+e_1q,\qquad p,q\in B_{j-1}.
$$
The pullback is block diagonal with the two child matrices since the multipliers are orthogonal idempotents. Multiplication by $x_i$ has at most two inputs for each output monomial and takes each input to one output, so its norm is at most $\sqrt2$. For $1-x_i$ the bound is $1+\sqrt2$, and the two bounds combined in Euclidean norm give less than three. We use the bound three, hence a factor nine on singular values of the pullback.

If both child maxima are at least $\tau$, induction gives $2^j$ singular values at least $\tau(\tau/9)^{j-1}$ in the pullback. The inequality $\sigma_r(P^{\mathsf T}HP)\le\|P\|^2\sigma_r(H)$ transfers the claim with denominator nine.

Otherwise for every $i$ choose $a_i$ such that the opposite child has maximum less than $\tau$. Then
$$
 |\lambda(x_i p)-a_i\lambda(p)|\le\tau
$$
for every monomial $p$ of degree at most $2j-2$. Thus $\lambda(x^S)$ differs from $a^S\lambda(1)$ by at most $|S|\tau$ through degree $2j-1$.

For $j>1$, choose an equation violated by $a$. Admissibility gives $|\lambda(1)|/2\le 4mj\tau$ by comparing the equation with its evaluation at $a$. All moments through degree $2j-1$ consequently have magnitude at most $10m^2\tau$. A moment of magnitude one must have index $U$ of size $2j$. Restrict to the principal submatrix on the $j$-subsets of $U$. The entries on complementary pairs form a scalar of modulus one times a permutation matrix. The remaining entries have operator norm together at most $4^j10m^2\tau<1/2$. Thus at least $\binom{2j}j\ge 2^j$ singular values exceed $1/2$.

For clarity, at $j=1$ we prove the claim directly, without the preceding restriction argument. Write $H=H_1$, with index $0$ for the empty set. If $\sigma_2<\epsilon=\tau/9$, each two by two minor has magnitude at most $6\epsilon$ by comparison with a rank-one approximation entrywise within $\epsilon$. Symmetry and the principal minor on the indices of a maximal entry imply that some diagonal entry has magnitude at least $1/2$. Since $H_{ii}=H_{0i}$, the principal minors on $0,i$ give $|H_{00}|\ge1/3$. Indeed if $i\ne0$ has large diagonal then $|H_{ii}|\cdot|H_{00}-H_{ii}|\le6\epsilon$. The same inequalities for every $i$ give bits $b_i$ with $|H_{0i}-b_i H_{00}|\le36\epsilon$, since one factor is at least $1/6$. Using the minors through $H_{00}$ now gives $|H_{ij}-b_i b_j H_{00}|\le234\epsilon$. Evaluating a violated equation at $b$ would imply $1/6\le 2m\cdot234\epsilon$, impossible. This completes the induction.

Since $4^d\le m$, $9/\tau\le m^8$ and $N\ge(m/d)^d\ge m^{d/2}$, the lemma implies
$$
 \sigma_{2^d}(H_d)\ge N^{-17}\|H_d\|_F .
$$
Here the largest entry dominates $\|H_d\|_F/N$.

## 3. Building the state

For $|U|\le 2hd$ let $y_U$ be the procedure's probability that all option bits in $U$ are set, using zero for any query involving an unused bit and one for the empty query. For tuples of $h$ sets each of size at most $d$, put
$$
 D_{S_1,\ldots,S_h\,;\,T_1,\ldots,T_h}
   =y_{S_1\cup\cdots\cup S_h\cup T_1\cup\cdots\cup T_h}.
$$
Test that $D$ is positive semidefinite. In every column, fix all but two of the row indices in every possible way. Test that the resulting matrix is $H_d(\lambda)$ for an admissible functional, checking all the multiplier equations. These are rational linear tests apart from positivity, which can be checked by exact symmetric elimination. If a test fails use the replacement below. Otherwise output $D/\operatorname{Tr}D$. The trace is positive since the all-empty diagonal entry is one. The union formula gives partial-transpose invariance and symmetry separately in the row and column indices, hence symmetric support.

In the satisfiable case define $w(x)=(x^S)_{|S|\le d}$ on a random valid encoding, setting unused bits to zero. The marginal guarantee says exactly that $D$ is the expectation of $w(x)^{\otimes h}(w(x)^{\otimes h})^{\mathsf T}$. This passes all tests by pointwise validity. Normalizing reweights each term in proportion to $\|w(x)\|^{2h}$.

In the unsatisfiable case suppose the tests pass. Every range vector has all the indicated slices admissible by linearity. Fix a cut and choose one free index on either side. For any tensor of cut rank less than $2^d$, each corresponding slice has matrix rank less than $2^d$. By the singular value bound, the squared error in approximating each range slice by such a slice is at least $N^{-34}$ times the squared norm of the range slice. Summing over all fixed indices proves the same relative estimate for the whole vector. For a unit vector $u$ of low cut rank with nonzero range projection $Pu$, approximate $Pu/\|Pu\|$ by its orthogonal projection onto the line of $u$. Its squared error is $1-\|Pu\|^2$, proving the claimed estimate. Zero projection is immediate.

### A positive replacement

A failed test certifies unsatisfiability. To return a state of the same dimensions use the single equation $\sum_i x_i-c=0$ with $c=\lfloor m/2\rfloor+1/2$, and put $y_U=(c)_{|U|}/(m)_{|U|}$ using falling factorials. This is the fractional cardinality construction from sum-of-squares lower bounds, discussed by [Potechin](https://arxiv.org/abs/1711.11469). The equation satisfies the hypotheses of the lemma. The recurrence for these moments makes the equation vanish against all monomial multipliers through degree $2hd-1$, which suffices for every slice since the fixed indices have total degree at most $(2h-2)d$.

For positivity put $r=hd$ and consider the full moment matrix through degree $r$, of which $D$ is a restriction with repetitions. Every row of lower degree is a combination of rows of the next degree, since
$$
 (c-|S|)\operatorname{row}_S=\sum_{i\notin S}\operatorname{row}_{S\cup\{i\}} .
$$
The same holds for columns. On the top degree, writing $j=|S\cap T|$, the entry is
$$
 \frac{(c)_{2r-j}}{(m)_{2r-j}}
 =\sum_{\ell=0}^j\binom j\ell
 \frac{(c)_{2r-\ell}(m-c)_\ell}{(m)_{2r}} .
$$
Indeed the coefficient is the $\ell$th forward difference at zero. For integral $0\le c\le m$, inclusion-exclusion counts the probability that $2r-\ell$ specified positions are included and $\ell$ other positions excluded by a uniform $c$-subset. Polynomial interpolation extends the identity to all $c$. Each coefficient is nonnegative by the padding bound. The kernels $\binom{|S\cap T|}\ell$ are Gram matrices of subset incidence vectors. This proves positivity, completing the replacement and the reduction.

There are polynomially many parts and options in $n,t,p$ after removing duplicate clauses. The number of entries is $N^{2h}$ and all tests and rational arithmetic have polynomial bit complexity in the explicit matrix and system sizes. Together with the marginal algorithm this gives the stated time bound.

## 4. Persistence under tensor products

The range statement has an exact multiplicative extension. In the unsatisfiable case every nonzero vector in the range of $\rho^{\otimes q}$, with copies grouped by party, has Schmidt rank at least $2^{dq}$ across every cut. In particular, for two parties the regularized logarithm of the Schmidt number (base two, per copy) is at least $d$. A positive ensemble has each of its nonzero components in the range, as seen by testing against the kernel. The satisfiable case retains a spanning family of pure powers after grouping copies. Taking a rational basis of the original range by elimination therefore also yields a promise about spaces spanned by pure powers versus spaces with an exponential rank lower bound under repeated tensor products.

To prove this, let $V$ be any complex matrix space in which each nonzero matrix has rank at least $R$. For an inconsistent system as above replace the scalar moments in $H_j$ by elements of $V$, imposing admissibility as vector equations. We claim that a nonzero block matrix of this form has rank at least $2^jR$.

At level one write $A=H_{00}$. If for some $i$ both $H_{0i}$ and $A-H_{0i}$ are nonzero, restriction to $x_i,1-x_i$ gives a block diagonal matrix of rank at least $2R$. Otherwise choose bits $a_i$ with $H_{0i}=a_i A$. If $A=0$, some off-diagonal block is nonzero and its two-index principal block has rank at least $2R$ because both diagonal blocks vanish and the two off-diagonal blocks coincide. If $A\ne0$, subtracting $a_i$ times the zeroth block row and likewise for columns splits off $A$. A nonzero residual block supplies the other $R$ ranks. If all vanish the moments are evaluation at $a$ times $A$, contradicting admissibility.

For $j>1$ the same idempotent restriction as in Section 2 doubles the inductive bound whenever both children are nonzero. Otherwise for each coordinate one child vanishes, so all moments through $2j-1$ are evaluation at one bit string times the constant block. A violated equation forces this block to vanish. Choose a nonzero top moment. The corresponding complementary submatrix gives $\binom{2j}j$ disjoint copies of that block up to a column permutation. This proves the claim.

Finally let $V$ be the space of cut matrices of the remaining $q-1$ copies, starting with scalars for zero copies. In any nonzero vector choose a nonzero slice fixing all but two first-copy indices, one free on each side. This is a submatrix after reordering rows and columns. It has precisely the block form just proved, since the tensor product range is spanned by simple tensors of range vectors. Induction on $q$ proves the result. This argument gives an exact rank bound for all powers. The quantitative distance estimate above is for a single copy.

## 5. A unital channel with a gap at every tensor power

Take $h=2$, and write $A,B$ for the two reduced densities of $\rho$. Double the local space at each side by a binary flag. Put the following operators in the four diagonal flag blocks of $J$, with no coherence between blocks, writing $U=I_N/N$.
$$
 J_{00}=\rho,\qquad J_{01}=(I_N-A)\otimes U,\qquad
 J_{10}=U\otimes(I_N-B),\qquad J_{11}=U\otimes U .
$$
All blocks are positive since $A,B$ have trace one. Both partial traces of $J$ are $I_{2N}$, by summing the two blocks at each fixed flag. Thus $J$ is the unnormalized Choi matrix of a trace-preserving unital channel. It is rational, symmetric under interchange of parties and invariant under either partial transpose. In particular the channel remains completely positive after transposition on the output.

For satisfiable inputs all blocks are separable, hence the channel is entanglement breaking. For unsatisfiable inputs, every Kraus representation of the $q$th tensor power contains an operator of rank at least $2^{dq}$. Indeed vectorizing the Kraus operators decomposes $J^{\otimes q}$ into rank-one positive summands, and projecting locally onto all-zero flags decomposes $\rho^{\otimes q}$. At least one term survives. Its Schmidt rank cannot have increased, so Section 4 proves the assertion. Conversely a separable Choi matrix decomposes into product vectors, hence rank-one Kraus operators. Such channels measure and prepare, and an entanglement-breaking channel necessarily has separable Choi matrix by testing on the maximally entangled vector.

The normalized Choi state also has a one-copy gap. Write $p=1/(2N)$ for its zero-flag probability and $P$ for the range projection of $\rho$. A competing state of Schmidt number below $2^d$ and zero-flag probability $s$ has joint probability at most $(1-N^{-40})s$ of zero flags and acceptance by $P$. Both event probabilities change by at most trace distance $\eta$, so
$$
 p-\eta\le (1-N^{-40})(p+\eta),\qquad \eta\ge N^{-40}/(4N).
$$
This gives a deterministic polynomial reduction at fixed $d$ with both channel normalizations imposed exactly.
