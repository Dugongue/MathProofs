# A single bideterminant straightening coefficient is GapP-complete

We address [Grochow and Natarajan, Open Question 9.2](https://arxiv.org/pdf/2510.11212#page=93). Work over the integers, or read the integer coefficients in characteristic zero. Write a bitableau as a pair of tableaux of the same shape. A pair of corresponding columns specifies the row and column lists of a minor of a generic matrix. The bideterminant is the product of these minors. In the standard basis each tableau has strictly increasing columns and weakly increasing rows. We use the classical [straightening law of Désarménien, Kung and Rota](https://doi.org/10.1016/0001-8708(78)90077-4).

Given one bitableau $B$ and one standard bitableau $S$, both explicit cell by cell, let $c(B,S)$ be the coefficient of $[S]$ in the standard expansion of $[B]$.

**Theorem.** The following classifications hold for general inputs and even when both products consist entirely of maximal minors of a $3\times N$ matrix and all individual minors have their indices sorted.

| Task | Complexity |
| --- | --- |
| Compute $c(B,S)$ | $\mathsf{GapP}$-complete under value-preserving polynomial-time reductions |
| Test $c(B,S)=0$ | $\mathsf C_{=}\mathsf P$-complete |
| Test $c(B,S)\ne0$ | $\mathsf{coC}_{=}\mathsf P$-complete, hence $\mathsf{NP}$-hard |
| Test $c(B,S)>0$ | $\mathsf{PP}$-complete |

The decision reductions are polynomial-time many-one reductions. The sign belongs to $\mathsf{FP}$ exactly if $\mathsf P=\mathsf{PP}$. If the absolute value belongs to $\#\mathsf P$, then $\mathsf{PH}=\Sigma_2^{\mathsf P}$. Already with two matrix rows a specified coefficient is $\#\mathsf P$-hard under polynomial-time Turing reductions.

This gives the conjectured counting hardness at the level of **one requested coefficient**. Any polynomial-time procedure returning the full explicit list of nonzero coefficients would in particular compute this coefficient in polynomial time. The list may have exponential length. The theorem concerns direct access to coefficients and does not rule out an output-sensitive enumeration bound.

## 1. Extracting an ordinary monomial by straightening

For a $3\times N$ matrix, denote by $[u,v,w]$ the maximal minor using columns $u<v<w$. An ordinary monomial in a product of $m$ such brackets is specified by giving each matrix column label $v$ three quotas $q(v,i)$, counting occurrences assigned to matrix row $i$. Assume that they total the number of occurrences of each label and that each row totals $m$. Its coefficient is the signed sum over assignments of rows $1,2,3$ to the three positions of each bracket in some order, respecting all quotas. Each assignment has sign the product of the signs of those permutations.

**Isolation lemma.** Any such ordinary coefficient equals one specified straightening coefficient of a product of $5m$ brackets.

Add four labels ordered
$$
 L_1<L_2<\text{all old labels}<H_2<H_3.
$$
Multiply the original product by
$$
 [L_1,L_2,H_3]^{2m}[L_1,H_2,H_3]^{2m}.
$$
Prescribe that each added label is always assigned to the row of its subscript. This is the diagonal term of each new bracket. It leaves the required ordinary coefficient unchanged.

Let $U_i$ be the sorted list of old labels with multiplicities $q(v,i)$. The target standard tableau of matrix column labels has rows
$$
\begin{array}{ccccc}
 L_1^m & L_1^m & L_1^m & L_1^m & U_1\\
 L_2^m & L_2^m & U_2 & H_2^m & H_2^m\\
 U_3 & H_3^m & H_3^m & H_3^m & H_3^m .
\end{array}
$$
Here superscripts indicate repetitions. The other tableau has $(1,2,3)$ down every column.

Straightening a product of maximal minors uses only products of maximal minors. We give a verification in Section 4. Consider a standard product contributing the prescribed ordinary monomial. The smallest label $L_1$ must occupy the first $4m$ positions of the top row, and the largest $H_3$ the last $4m$ positions of the bottom row. Label $L_2$ cannot occur in the bottom row and at most $m$ copies can occur in the top row. At least $m$ copies therefore occupy the start of the middle row. Symmetrically at least $m$ copies of $H_2$ occupy the end of that row.

If $L_2$ occurred in the top row, it would lie over an $H_2$. Both must be assigned matrix row 2, an impossibility in a determinant. Likewise $H_2$ cannot occur in the bottom row. This forces all four new labels into their displayed positions. At most one old label remains in any column. Whenever present it is forced to its displayed row since the other two labels already have their assignments. Sorting now forces the displayed tableau, and its ordinary coefficient is $+1$. Comparing this ordinary monomial on the two sides of the straightening identity proves the lemma, including when the coefficient vanishes.

## 2. Signed counting with three rows

Use $\mathsf{GapP}$ in the form of differences of two counts of polynomial-length binary witnesses verified in polynomial time. For any such function and given input we can construct a polynomial-size Boolean circuit with inputs $s$ and witness bits, so the desired value is
$$
 \sum_{\text{accepting assignments}}(-1)^s .
 \tag{1}
$$
Use $s$ to choose the verifier. Equalize witness lengths by requiring unused bits to be zero. The ordinary polynomial-time computation-to-circuit construction applies separately to both verifiers.

We first write the accepting assignments as solutions to signed exact-one clauses. Each clause insists that exactly one of three listed literals is true, allowing repetitions. A variable $F$ is pinned to zero by $(F,F,\neg F)$. Negation is handled by literal signs. An AND gate $z=x\wedge y$ uses fresh $a,b,c$ and the clauses
$$
 (\neg x,z,a),\qquad(\neg y,z,b),\qquad(a,b,c).
$$
Indeed $a=x-z$, $b=y-z$ and $a+b\le1$ force $z=xy$ and uniquely determine the extension. Require the output by a clause with two $F$'s. Insert $(x,\neg x,F)$ for any otherwise unused input. Thus there is exactly one extension per accepting assignment.

We now realize (1) as an ordinary coefficient. All labels below are ordered in three consecutive groups $A<B<C$, with one additional label after them. Use a bracket for each of a number of positions, with one label from each group in order. Their allowed matrix rows will be
$$
 A\ \in\ \{1,2\},\qquad B\ \in\ \{2,3\},\qquad C\ \in\ \{3,1\}.
$$
These are enforced by zero quotas on the excluded rows. The only possible row permutations are
$$
 (1,2,3)\quad\text{and}\quad(2,3,1),
$$
both even. Call the corresponding values 0 and 1.

For each variable make a pair of positions, called positive and negative, for each occurrence. Also make one extra pair for $s$. In cyclic order list the positive then negative position of each pair. Use a fresh $B$ label shared by the two members of each pair, with quota one each in rows 2 and 3. Use a fresh $C$ label shared by each negative position and the next positive position cyclically, with quota one each in rows 3 and 1. On both kinds of link the two values must differ. Thus the positive positions all have the variable's value, and the negatives its opposite. For a single pair the two links are still distinct and give precisely the same rule.

For each clause use a fresh $A$ label on its three literal positions, choosing positive or negative according to the signs. Prescribe two occurrences in row 1 and one in row 2. This enforces the clause. Give the three unused partners another fresh $A$ label with the reverse quotas. This latter prescription follows automatically from the former. Repeated literals cause no issue since positions belong to occurrences.

The extra positive and negative positions for $s$ receive two fresh labels $A_+$ and $A_-$ with $A_-<A_+$. Include one additional bracket
$$
 [A_-,A_+,D]
$$
with the final fresh label $D$ assigned row 3. Each of $A_-,A_+$ has quota one in each of rows 1 and 2 across its two appearances. If $s=0$ the extra negative position uses row 2 and the extra positive position uses row 1, so the additional bracket takes the identity permutation. If $s=1$ it takes the transposition of rows 1 and 2.

All quotas balance. Each clause pair of $A$ labels requires three of each of rows 1 and 2. The selector labels together require two of each. Each pair of positions uses one $B$ and one $C$ link, each contributing its two prescribed rows, and $D$ contributes one row 3. Thus the row totals equal the number of brackets, regardless of satisfiability.

Every solution of the clauses gives exactly one allowed expansion term and conversely. Its sign is precisely $(-1)^s$. Applying Section 1 proves the value-preserving reduction. The construction uses linearly many brackets and labels in the number of literal occurrences. It also works modulo any prime when the requested value is the same signed count modulo that prime.

## 3. A two-row reduction

Let a bipartite graph have $n$ vertices on each side and $m$ edges. Return zero directly for an isolated vertex. Place all left labels before all right labels and take one two-row bracket per edge. Call an edge chosen when its left end uses row 1. At every left vertex require exactly one occurrence in row 1, and at every right vertex exactly one in row 2. All remaining occurrences use the opposite rows. The assignments are exactly the perfect matchings and their signs are all $(-1)^{m-n}$.

Multiply by $m$ copies of a bracket on a new least and a new greatest label, assigning them rows 1 and 2 respectively. In a standard product the least label occupies the first half of row 1 and the greatest the last half of row 2. Thus every old position has its assignment forced, and sorting the two quota lists in the remaining places gives the unique contributing standard product with ordinary coefficient one. The desired matching count is its straightening coefficient times the known sign. Now use [Valiant's permanent theorem](https://doi.org/10.1016/0304-3975(79)90044-6).

## 4. Shape and a counting upper bound

We give the details for general bitableaux. A repeated label inside one list of a minor makes the input zero. Otherwise sort each list within a minor and retain the sign. Different row or column contents between input and target imply zero by multihomogeneity. Compress the two label alphabets separately in order to at most $d$ symbols each, where $d$ is the number of cells in one input tableau. The empty product is immediate.

Substitute $X=YZ$ with $d$ intermediate indices. For a term in this substitution use the two additive weights given on variables by
$$
 y_{ik}\longmapsto(-k,ik),\qquad z_{kj}\longmapsto(-k,kj),
$$
maximizing lexicographically. The Cauchy–Binet expansion of a height-$r$ minor uses a subset of $r$ intermediate indices. Its unique first-weight maximizing subset is $1,\ldots,r$. For that subset the second weight is maximized uniquely by the increasing assignments on both sides, by strict rearrangement. Thus a standard bitableau $T$ has unique top monomial $m_T$ with coefficient $+1$, obtained by multiplying
$$
 y_{i,p}z_{p,j}
$$
for every pair of corresponding entries $i,j$ at tableau row $p$. Its exponents recover the sorted lists of each row on both sides and hence the whole bitableau. These monomials are pairwise distinct.

In particular, if the generic matrix has $h$ rows and the input uses only height-$h$ minors, its first maximum weight is $-(h+1)d$. The first maximum weight of a product of heights $r_i$ is $-\sum_i r_i(r_i+1)$, strictly larger if any height is below $h$. Among standard products with nonzero coefficient the largest pair of weights cannot cancel, since their top monomials are distinct. This proves that straightening uses only maximal minors in Sections 1 and 3.

For the general upper bound, range $T,U$ over all standard bitableaux of the prescribed contents. Let
$$
 A_{T,U}=[m_T]\,[U]\,(YZ),\qquad b_T=[m_T]\,[B]\,(YZ)
$$
with the input sign included. The notation $[m_T]$ here denotes ordinary monomial extraction. Then $A=I+N$, where a nonzero entry of $N$ requires the weight of $m_T$ to be strictly less than that of $m_U$. Both weights have polynomially bounded integer ranges since each product has $2d$ variables and indices at most $d$. Let $L$ be the number of possible pairs in these ranges. The desired coefficient vector is
$$
 \sum_{r=0}^{L}(-1)^r N^r b .
$$
Indeed $N^L=0$, and taking the ordinary coefficients of the substituted straightening identity gives the system $Ac=b$.

Each entry of $A,b$ is a signed witness count. Specify the intermediate subsets and the two permutations in each Cauchy–Binet term. Test the resulting monomial and multiply the signs. For the desired component of the displayed sum, specify a length, a strictly increasing chain of weights with its standard bitableaux starting at the target, and one such witness for each consecutive entry and the final input entry. Take the product of signs and the factor $(-1)^r$. All objects have polynomial size and can be checked in polynomial time, using unique encodings with fixed zero padding. This is a $\mathsf{GapP}$ computation. It gives the upper bound without materializing an exponentially large matrix.

## 5. Decisions and absolute values

Recall that $\mathsf C_{=}\mathsf P$ tests equality of two $\#\mathsf P$ counts, and $\mathsf{PP}$ tests strict inequality. The value-preserving reduction and the upper bound therefore give all the decision classifications. Nonzero testing includes $\mathsf{NP}$ by comparison with a zero count. The sign can be found using two strict comparisons. In the other direction, even if a sign procedure promises correctness only at nonzero coefficients, applying it to the realization of $2g-1$ decides positivity of any $\mathsf{GapP}$ function $g$.

If the absolute coefficient belonged to $\#\mathsf P$, nonvanishing would be in $\mathsf{NP}$. We recall the collapse argument used for related counting problems by [Ikenmeyer, Pak and Panova](https://arxiv.org/abs/2207.05423). We would have $\mathsf C_{=}\mathsf P\subseteq\mathsf{coNP}$. Exact answers to counting queries could then be verified in $\mathsf{coNP}$ by comparing the count to the proposed binary number, itself a count by a threshold test on guessed strings. By [Toda's theorem](https://doi.org/10.1137/0220053), each language in $\mathsf{PH}$ has a polynomial-time algorithm with a $\#\mathsf P$ oracle. Guess the entire polynomial-length transcript, simulate the adaptive queries, and check all answers by the preceding $\mathsf{coNP}$ tests. This puts $\mathsf{PH}$ in $\Sigma_2^{\mathsf P}$ as claimed. The same conclusion follows whenever support testing belongs to $\mathsf{NP}$.
