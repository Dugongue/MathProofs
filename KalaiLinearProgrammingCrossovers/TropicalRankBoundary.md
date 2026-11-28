# A rank-one constraint makes tropical linear feasibility NP-complete

Use max-plus arithmetic. A tropical affine inequality compares two maxima of shifted coordinate variables and constants, with rational shifts in binary. A finite matrix \(Z\) has tropical rank one when \(Z_{ij}=a_i+b_j\) for finite real vectors \(a,b\). In this finite setting this is equivalent to every tropical two-by-two minor being singular.

**Theorem.** Feasibility of tropical affine inequalities in the entries of a finite matrix subject to tropical rank one is NP-complete. This holds for symmetric matrices with \(Z_{00}=0\), all coordinates in \([0,2]\), and shifts and constants in \(\{-1,0,1,2\}\). In the reduction, the tropical affine inequalities alone always have a solution. The same hardness holds if the coordinates are required to be valuations of the displayed coefficients of an alternating tensor with geometric border partition rank \(d-1\) and ordinary partition rank \(d\) in the [normalized affine-linear tensor slice](RankAndLP.md).

## Proof

For a finite rank-one matrix with zero pivot, write \(x_i=Z_{i0}\) and \(y_j=Z_{0j}\). Then \(Z_{ij}=x_i+y_j\). Symmetry gives \(x_i=y_i\). Let a 3-SAT instance have two distinct labels \(i,\bar i\) for each Boolean variable and its negation, in addition to \(0\). For each nonzero label impose the tropical affine equality
\[
Z_{i0}=\max(Z_{00},Z_{ii}-1).
\]
Under rank one and symmetry this becomes \(x_i=\max(0,2x_i-1)\). If the maximum is zero the equality forces \(x_i=0\), and if the maximum is \(2x_i-1\) the equality forces \(x_i=1\). Both values work. Impose \(Z_{i\bar i}=1\) for each pair of complementary labels. This becomes \(x_i+x_{\bar i}=1\). For each clause with literals labelled \(i,j,k\) impose
\[
\max(Z_{i0},Z_{j0},Z_{k0})\ge1.
\]
The solutions are now in bijection with satisfying assignments, since a Boolean assignment uniquely fixes all the matrix entries. Those entries belong to \(\{0,1,2\}\). Conversely, without rank one, set the nonzero labelled diagonal entries equal to two, all off-diagonal entries equal to one, and the distinguished pivot equal to zero. This satisfies every displayed constraint and the box regardless of the input formula.

For NP membership in the general rational system substitute the additive representation \(Z_{ij}=a_i+b_j\). For each inequality guess an attaining term on the right and require it to dominate all the terms on both sides. These are ordinary real linear inequalities with rational coefficients. Their feasibility is decidable in polynomial bit time by linear programming. This also covers the stated normalization, symmetry, and bounds by adding the corresponding linear constraints. Thus the certificate is polynomial in the system description.

For the alternating tensor version use the coefficient positions of the [affine-linear slice](RankAndLP.md), with no arithmetic gates, and include its copied extra fixed column. Work over the ordered Hahn field \(\mathbb R((t^{\mathbb R}))\) with max valuation \(\operatorname{val}(t^a)=-a\). Use the integral normalization \(z_{00}=1\) on the ordinary rank-one chart and require its displayed matrix entries to be nonzero. Every solution on that chart gives a finite tropical rank-one matrix by taking valuations of \(z_{ij}=z_{i0}z_{0j}\). Conversely every such tropical matrix with pivot zero lifts by setting
\[
z_{i0}=t^{-x_i},\qquad z_{0j}=t^{-y_j},\qquad z_{ij}=z_{i0}z_{0j},
\]
and copying the pivot column into the extra column. For a symmetric tropical matrix the lift is symmetric on the square block. All listed valuations are therefore realized exactly. In the alternating chart the decomposable reciprocal two-form and the two fixed disjoint pairs still force geometric border rank \(d-1\) and ordinary partition rank \(d\), as in the companion proof. The coefficient directions use integral basis vectors up to sign, so their valuations are unaffected by the coordinate identification. The decision problem is equivalent to the finite tropical matrix problem, including membership in NP. \(\square\)

## Scope

The rank-one requirement is the entire extra nonlinearity. A given finite tropical matrix can be checked for rank one by the additive identities, so the hardness is in searching for a compatible matrix under the given inequalities. Standard tropical feasibility has no such additional identities. Akian, Gaubert, and Guterman relate its support problem to deterministic mean-payoff games, and the November 24 LP preprint states a strongly polynomial algorithm for that problem. Quadratic tropical systems already exhibit hardness in other presentations. Here all the supplied constraints remain tropical affine and always feasible on their own, while the extra rank condition is realized at an exact ordinary versus border partition-rank gap. The tensor input uses the sparse list of displayed coefficient positions and the normalized slice template. There are quadratically many positions in the number of labels. This is an informal proof and priority for the specific rank-constrained formulation remains provisional. [Akian, Gaubert and Guterman](https://arxiv.org/abs/0912.2462) · [OpenAI, Corollary 12](https://github.com/openai/math/blob/main/preprints/Strongly-polynomial-linear-programming-November-24-2026/build/closing.tex) · [Prior work on quadratic max-plus systems](https://sciact.math.nsc.ru/public/article/6039/en).
