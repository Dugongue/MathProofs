# Additivity and arithmetic descent for truncated multiplication tensors

## 1. Rank additivity for disjoint blocks outside the zero residue class

Fix a field \(F\), integers \(d\ge 2\) and \(k\ge 2\) with \(d\nmid k\), and positive integers \(n_1,\ldots,n_t\) with \(k\le n_i(d-1)\) for every \(i\). Assume \(F\) has \(d\) distinct \(d\)-th roots of unity. In each block let
\[
 A_i=F[x_{i,1},\ldots,x_{i,n_i}]/(x_{i,1}^d,\ldots,x_{i,n_i}^d),
 \qquad
 h_{i,j}=[z^j](1+z+\cdots+z^{d-1})^{n_i}.
\]
Let \(M_i:(A_{i,1})^k\to A_{i,k}\) be multiplication as a \(k\)-linear tensor with one output. Ordinary tensor rank is additive on this possibly heterogeneous list:
\[
 R_F\!\left(\bigoplus_i M_i\right)
 =\sum_{i=1}^t R_F(M_i)
 =\sum_{i=1}^t\ \sum_{\substack{0\le j\le k\\j\equiv k\pmod d}} h_{i,j}.
\]
For arbitrary fields the displayed sum is still a lower bound. If \(d\mid k\), the same argument gives a lower bound smaller than the displayed sum by \(t-1\). Over a field with all \(d\)-th roots, the gap between the sum of the individual ranks and the rank of the direct sum is therefore at most \(t-1\) in that residue class. For \(d=2\) the exact case includes every odd number of inputs in odd characteristic; mixed-block summands are permitted in the rank minimization. [Liu, Lemma 2.1 and Theorem 3.1](https://hexagonmath.org/pdf/2611.01113v1) · [Context for rank additivity](https://arxiv.org/abs/1902.06582)

**Proof.** Join the block algebras at their scalar unit. More explicitly, form the graded algebra \(A=F\oplus\bigoplus_{i=1}^t A_{i,+}\). Products within each positive-degree ideal are as in its block; all cross-block products are zero. The degree-zero space is one-dimensional. The degree-\(k\) multiplication tensor for \(A\) is exactly the direct sum in the statement. For every \(j>0\), \(\dim A_j=\sum_i h_{i,j}\).

We check both hypotheses in Liu's evaluation-space lower bound. For a nonzero homogeneous element in degree \(1\le j\le k\), choose a nonzero monomial coefficient in one block, say on exponent vector \(\alpha\). Its residual coordinate capacities \(d-1-\alpha_r\) sum to \(n_i(d-1)-j\ge k-j\). Choose an exponent vector within these capacities of size \(k-j\). Multiplying by that monomial preserves the chosen coefficient because any other monomial that survives has a different exponent, and other blocks cannot contribute. If \(j=k\) use the scalar unit. A nonzero degree-zero scalar has a nonzero product with any nonzero degree-\(k\) monomial.

For the second hypothesis, work over an algebraic closure. Any nonzero pure tensor of \(d\) covectors that annihilates the kernel of \(d\)-fold multiplication is symmetric under every slot transposition, since exchanges preserve the product. Equality of two nonzero pure products forces their factors to be pairwise proportional in each slot. Therefore all \(d\) covectors are proportional to one common nonzero covector. For each coordinate generator \(x\), the input \(x^{\otimes d}\) has zero product, but at a coordinate where that common covector is nonzero its evaluation is nonzero. This contradiction works in every characteristic.

Liu's lemma gives the sum of \(\dim A_j\) for \(0\le j\le k\) in the specified residue class. When \(d\nmid k\), every \(j\) in the sum is positive. When \(d\mid k\), its degree-zero term is one instead of \(t\). By Liu's upper bound for an individual block, over a field with all \(d\)-th roots of unity the sum of the individual ranks is exactly the stated upper bound in either case. This proves both assertions. [Liu, evaluation-space argument](https://hexagonmath.org/pdf/2611.01113v1)

The block restriction concerns the input tensors. Their minimizers may use arbitrary linear forms on all blocks. For example, two square-free blocks with \(3\) and \(4\) variables and \(3\) inputs have joint rank \(4+8=12\), even though their combined output has dimension \(1+4=5\). The parity condition accounts for the missing independent degree-zero terms in the joined algebra.

## 2. Exact extension spectrum and counts for étale twists of optimal tensors

Let \(E\) be a finite étale algebra of degree \(n\ge 2\) over a field \(F\), let \(d\ge2\) be invertible in \(F\), and exclude \((n,d)=(2,2)\). Put \(N=n(d-1)\), and index split coordinates by the \(n\) embeddings of \(E\) into a separable closure. For \(v_1,\ldots,v_N\in E\), define the tensor \(D(E,d)\) by the coefficient of \(\prod_i X_i^{d-1}\) in
\[
 \prod_{j=1}^{N}\left(\sum_i \sigma_i(v_j)X_i\right).
\]
This expression descends because permuting the embeddings permutes the variables and fixes the selected monomial. Geometrically it is Liu's tensor \(D_{n,d}\). Its geometric rank is \(d^{n-1}\). Let \(\pi(g)\) be the permutation of the embeddings induced by \(g\) in the absolute Galois group of \(F\), and let \(\chi_d(g)\in(\mathbb Z/d)^\times\) be its action on the \(d\)-th roots of unity.

**Theorem.** The rank over \(F\) attains the geometric minimum exactly under the following tests:

- If \(n\ge3\), \(E\) is split and \(F\) contains all \(d\)-th roots of unity.
- If \(n=2\) and \(d>2\), \(\chi_d(g)=\operatorname{sgn}(\pi(g))\) in \((\mathbb Z/d)^\times\) for every \(g\).

In particular let \(F=\mathbb F_q\), and let \(\pi\) denote its Frobenius permutation. Over \(\mathbb F_Q\) with \(Q=q^m\), the rank is \(d^{n-1}\) exactly when
\[
 \begin{cases}
 \pi^m=1 \text{ and } Q\equiv1\pmod d,&n\ge3,\\
 Q\equiv\operatorname{sgn}(\pi^m)\pmod d,&n=2,\ d>2 .
 \end{cases}
\]
On these yes instances the number of unordered optimal decompositions, identifying rescalings of factors that leave each rank-one tensor unchanged, is
\[
 \begin{cases}
 ((Q-1)/d)^{n-1},& E\otimes_F\mathbb F_Q\text{ split},\\
 (Q+1)/d,& n=2,\ E\otimes_F\mathbb F_Q\text{ a field}.
 \end{cases}
\]
These formulas apply to the displayed étale twists. For a nonsplit quadratic algebra, the rank can attain its geometric minimum even though neither the algebra nor the roots of unity split separately. For example \(E=\mathbb F_{25}\) over \(\mathbb F_5\) with \(d=3\) already has rank \(3\) over \(\mathbb F_5\), with exactly two optimal decompositions. [Liu's classification of minimum-rank supports, Theorem 4.1](https://hexagonmath.org/pdf/2611.01113v1)

**Proof.** Over a separable splitting extension the geometric torus of projective covectors with every coordinate nonzero is \(U=\mathbb G_m^n/\mathbb G_m\), where the denominator scales all coordinates together. Its \(d\)-torsion subgroup is \(C=\mu_d^n/\mu_d\). Liu's Theorem 4.1 says that each optimal decomposition has common termwise projective factor vectors, and their support is one translate \(aC\subset U\). Conversely every such translate occurs, and the coefficients for the chosen projective support determine the rank-one summands uniquely.

For completeness, the uniqueness used for descent also follows from a direct independence check. Fix the first coordinate and express the other coordinate factors as \(\epsilon_i\in\mu_d\) times a fixed nonzero scalar. Evaluating the pure powers on basis words having counts \(0,\ldots,d-1\) independently in the last \(n-1\) coordinates gives all characters of \(\mu_d^{n-1}\), with nonzero row factors. The remaining first-coordinate count is nonnegative because the total word length is \(N=n(d-1)\). Character orthogonality, since \(d\) is invertible, gives independence. This checks uniqueness even when the characteristic divides \(N!\).

An optimal decomposition over \(F\) has every support point individually fixed, so every ratio of two support points is fixed. The ratios give all of \(C\). Conversely, if \(C\) is pointwise fixed, take the translate through \([1:\cdots:1]\), a point fixed by permutations and by coefficient conjugation. Its points are individually fixed. A fixed projective point of a vector space over \(F\) is represented by an \(F\)-vector, as one sees by normalizing a nonzero coordinate in an \(F\)-basis. The rank-one summands descend by uniqueness and the fact that \(D(E,d)\) is defined over \(F\). Thus the condition is exactly that the action on \(C\) be trivial.

Identify \(C\) with \((\mathbb Z/d)^n/\langle(1,\ldots,1)\rangle\). The action sends each coordinate vector \(e_i\) to \(\chi_d(g)e_{\pi(g)i}\). If \(n\ge3\) and some \(i\) moves, the difference from \(e_i\) vanishes in a third coordinate, while its \(i\)-th coordinate is \(-1\). It cannot be constant. Hence \(\pi(g)=1\), and the same singleton test now forces \(\chi_d(g)=1\). If \(n=2\), the quotient is cyclic and the transposition acts by negation. This gives the quadratic test. Over a finite field it suffices to test the indicated generator of its Galois group.

Under the test every optimal support over \(\mathbb F_Q\) is a coset of the rational subgroup \(C\) in \(U(\mathbb F_Q)\), and every such coset occurs. Indeed a coset whose points are fixed can be represented by any of its rational points. Rational projective points of \(U\) are units of the étale algebra modulo common scalars. For a split algebra their number is \((Q-1)^{n-1}\), and for a quadratic field algebra it is \((Q^2-1)/(Q-1)=Q+1\). Divide by \(|C|=d^{n-1}\); there is exactly one unordered decomposition per support by the preceding independence test. For the example \(5\equiv-1\bmod3\) and the nonsplit permutation is a transposition, so the criterion and count give \(3\) and \(6/3=2\).

The split tensor and its classification are Liu's results. The new deductions are the disjoint-block additivity bound and the descent test and witness counts for the specified forms. They concern ordinary rank, with arbitrary rank-one terms. Both are written proofs. Publication priority for the two deductions remains to be checked.
