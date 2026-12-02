# Sparse proof-size separations for concise pencils

Write \(s=r+q\) for integers \(r,q\ge1\), and \(n=r+s+1\). Consider the \(n\times n\times2\) pencils
\[
 A(x,y)=xI_n+y\,\operatorname{diag}(I_r,0_s,1),\qquad
 B(x,y)=xI_n+y\,\operatorname{diag}(I_s,0_r,1).
\]
They are concise in every mode. The identity slices have full rank, and the two slices of each pencil are linearly independent. Their determinant root multiplicity multisets are \(\{r+1,s\}\) and \(\{s+1,r\}\), which differ over every field. This proves geometric nonisomorphism. The literal equations below use the same two inputs in the same coordinates.

**Results.**

- For \(q=1\) over every field, the two-sided ordinary PC encoding has polynomial sparse size. The encoding with only the forward named inverse products has minimum ordinary sparse size \(n^{\Theta(n)}\). One initial block-diagonal inversion gives a polynomial-size PC+INV refutation of that encoding.
- In characteristic \(p>0\), take \(q=p^a\) and \(r\ge8q\). The two-sided ordinary PC sparse size \(S\) satisfies
\[
 \left(\frac{r}{5q}\right)^{2q}\le S \le n^{2q+O(1)}.
\]
In particular \(r=8q\) gives \(2^{\Omega(n)}\) ordinary lower bounds, while PC+INV has polynomial sparse size with all annotations charged. For \(q\le r^{1-\varepsilon}\) the bounds give \(S=n^{\Theta_\varepsilon(q)}\). For \(q\to\infty\) and \(q=r^{o(1)}\), they give \(\log S/(q\log n)\to2\).

The base pencil construction and two-sided variable substitution also appeared in the earlier linear-degree theorem. The results here concern expanded sparse size and the effect of deleting reverse inverse equations. [Earlier pencil degree proof](https://github.com/Dugongue/MathProofs/blob/main/TensorPCRankBounds/MatrixPencils.md) · [Rank Principle sparse lower bound](https://github.com/Dugongue/MathProofs/blob/main/ExactMatrixProofDegrees/RankPrinciple.md)

## Two-sided upper bounds

Use the two-anchor partition of unity in the companion pencil proof. Here the two minimal polynomials are \(T(T-1)\) in every characteristic, and the selectors and all their scalar certificates have constant degree and constant support in the eight small entries. A branch repeating a target root has a constant-degree refutation from \(Z'Z=I\). In the other branches, the entrywise preparation under each assumed correspondence gives both rectangular products equal to their respective identities for a mismatched eigenspace. In the displayed bases these rectangles are submatrices of the original first-mode map and its inverse. This preparation takes constant degree because there is no nonzero nilpotent block. Either the branch preserves the labels and gives a rectangle with side gap \(q\), or it swaps the labels and gives a rectangle with side gap \(1\). The last conclusion uses the extra \(1\) in both pencils.

For a rectangle \(P,Q\) with sides \(b,c\), the coefficient of \(t^j\) in \(\det(I_b+tPQ)\) agrees identically with the coefficient in \(\det(I_c+tQP)\), by Cauchy–Binet. If \(PQ=I_b\), \(QP=I_c\), replacing each factor in each expanded determinant term by the corresponding identity entry derives the difference \(\binom bj-\binom cj=0\). Each replacement is a telescoping product identity from the rectangular equations. There are at most \(2n^j\) determinant terms. Each term is a product of \(j\) entries with at most \(n\) quadratic monomials per entry. Termwise multiplication and balanced binary sums give \(n^{2j+O(1)}\) monomial occurrences. For a unit gap use \(j=1\). For a gap \(q=p^a\) use \(j=q\), since \((1+t)^{b+q}-(1+t)^b=(1+t)^b t^q\) in characteristic \(p\). Gate these ordinary PC branch refutations by the constant-support selectors, then sum the resulting selector equations to refute. This proves the upper bounds.

## Two-sided lower bound in positive characteristic

Use one \(r\times s\) rectangle of Boolean matching variables \(X=(x_{ij})\). Set the forward maps in both large modes to
\[
W=\operatorname{diag}(X^\mathsf{T},X,1)
\]
with rectangular block conventions, their named inverses to \(W^\mathsf{T}\), and the forward and inverse slice maps to \(I_2\). Thus all variables are sent to single variables, zero, or one. In the quotient by Boolean and collision axioms alone, the surviving monomial basis consists of partial matchings. The identity-slice and inverse equations become row or column totalities on the board or zero. The second-slice equation gives the column totalities of the first block, again with remaining entries zero. Hence a projected proof, normalized after each multiplication, is a calculation from row and column totalities. No extra monomial occurrences have to be counted for deriving projected axioms.

Pin a random matching outside \(2q\) live rows and \(3q\) live columns. Choose the live sets independently and uniformly and the bijection of their complements uniformly. Set its entries to \(1\), set all other nonlive entries to \(0\), and retain live entries. Initial totalities become zero or the corresponding live totality.

The live board has no immediate-normal-form refutation with matching degree at most \(j=q-1\). The needed input from Riis is the normalized design of order \(j\) and extension of every order-\((j-1)\) design to order \(j\) on the live board with one row and column deleted. The design hypotheses hold because the gap is \(q\), and \(2j\le2q-1\). A design pairs to zero with the totalities by its row and column recurrences. For a multiplication by an edge \(e\), condition a design \(\psi\) by taking the values \(\psi(T\cup\{e\})\) on the board with both endpoints removed at order \(j-1\). Extend these values to order \(j\), then lift by forcing \(e\). The pairing of the lifted design with a line \(f\) equals the pairing of \(\psi\) with the normal form of \(x_e f\) whenever both have degree at most \(j\). Indeed, a degree-\(j\) matching of \(f\) disjoint from the endpoints of \(e\) would give a surviving degree-\((j+1)\) term with a unique parent, so its coefficient must be zero. All other terms satisfy the pairing identity by construction. Thus every line pairs to zero with every order-\(j\) design, excluding the conclusion \(1\). For \(j=0\) the nonzero totalities already exceed the cutoff, and a multiplication of a constant line by a retained edge only stays in the cutoff if that line is zero. This proof allows arbitrarily large pre-normalization degrees in the original calculation. [Riis, Lemma 14.1 and Section 14.4](https://arxiv.org/html/2611.07280v1#S14.SS4) · [Prior normalized restriction argument](https://github.com/Dugongue/MathProofs/blob/main/GeneralCongruenceSparseConjugacy/SparseConjugacy.md)

Therefore for every pinning there is an original monomial occurrence whose image survives with at least \(q\) live edges. To bound the probability of this event for a fixed occurrence, its projected support must be a matching. Powers do not affect support. If that support has fewer than \(2q\) edges, choose any \(q\) live edges from its support. A union bound over the choices gives probability at most
\[
4^q(2q/r)^q(3q/s)^q\le(5q/r)^{2q}.
\]
Indeed the specified row and column sets must be included in their respective live sets. If the support has at least \(2q\) edges, track \(2q\) fixed edges from it and require that all survive. Specify which \(h\) of their rows are live. Those row inclusions cost probability at most \((2q/r)^h\). Conditional on the live row set, each of the other prescribed edges must belong to the uniform pinned matching. Their joint probability is at most \(1/(r-2q)_{2q-h}\le(2/r)^{2q-h}\), where the falling factorial bound uses \(r\ge8q\). This upper bound discards any penalty from column eligibility. Summing over patterns gives \((2q/r+2/r)^{2q}\le(5q/r)^{2q}\). Since the union of the events over all original occurrences has probability one, \(S\ge(r/(5q))^{2q}\).

## One-sided factorial lower bound in all characteristics

Take \(q=1\). In the original tensor notation the two forward matrix factors act by \(U A T^\mathsf{T}\). Retain only \(UU'=I\) and \(TT'=I\), and retain the forward inverse equation in the slice mode as well. Let \(P,Q\) be the independent rectangular variables of the Rank Principle \(PQ=I_s\), of shapes \(s\times r\) and \(r\times s\), respectively. For the losing block let \(L=[I_r\ \ 0]\), of shape \(r\times s\). Substitute
\[
 U=\operatorname{diag}(P,L,1),\qquad V=\operatorname{diag}(Q,L^\mathsf{T},1),\qquad
 T=V^\mathsf{T},\quad U'=V,\quad T'=U^\mathsf{T}.
\]
Substitute \(I_2\) for the two slice witnesses. The written inverse products are \(UV\) and \((UV)^\mathsf{T}\), whose residual entries are literal \(PQ-I_s\) entries or zero. The identity-slice action has the same residual. The second slice selects the first block and the common last coordinate, so its residual also has only \(PQ-I_s\) entries or zeros. This is a direct monomial projection, with no expansion or axiom-derivation cost. Consequently every one-sided proof has size at least the \(r^{\Omega(r)}\) sparse lower bound for the literal Rank Principle of sides \(r,r+1\) in every field. That lower bound is obtained by projection to bounded-degree graph functional pigeonhole on a boundary expander after a random relabeling of columns. [Literal Rank Principle proof](https://github.com/Dugongue/MathProofs/blob/main/ExactMatrixProofDegrees/RankPrinciple.md) · [Graph functional pigeonhole lower bound, Mikša–Nordström](https://doi.org/10.1145/3675668)

For the matching upper bound, derive the omitted inverse equations by the ordinary degree-\(O(n)\) inversion derivation using the determinant and adjugate, then use the two-sided proof above. A PC derivation of degree \(O(n)\) in \(O(n^2)\) variables can be written with at most \(n^{O(n)}\) monomial occurrences. Keep a basis of the bounded-degree consequence space and record a new basis line by one variable multiplication of a linear combination whose top part cancels as needed, and then binary linear combinations. The dimension is at most \(\binom{O(n^2)+O(n)}{O(n)}\). Alternatively the polynomial sparse PC+INV proof restores all omitted products by a single block-diagonal substitution, charging all annotations and references, then follows the two-sided unit-gap proof. [Ordinary inversion upper bound, Galesi–Grochow–Pitassi–She, Section 3.2](https://arxiv.org/html/2305.19320#S3.SS2)

These results concern the specified original polynomial encodings on concise pencils. The derivations and lower-bound reductions are written proofs.
