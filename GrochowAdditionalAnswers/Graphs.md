# The five graph-to-alternating-space constructions

**Theorem.** The five graph-isomorphism reductions to alternating matrix-space isometry listed in Grochow–Qiao, §10.2, have pairwise nonisometric outputs on every sufficiently large cycle, using the explicit constructions specified below with no discretionary padding. This answers the question with change-of-basis equivalence as the comparison. It strengthens the earlier comparison of the direct and monomial-code routes to all ten pairs. This is an informal proof over a characteristic-zero field, where the cited semisimple Lie construction applies. [Grochow–Qiao, §10.2](https://arxiv.org/html/1907.00309#S10.SS2).

An isometry of alternating matrix spaces is a congruence by a square invertible change of basis on the form space. Thus outputs on vector spaces of unequal dimension are never isometric. Write \(C_n\) for the cycle with \(n\) vertices and \(n\) edges. The ambient matrix sizes of the five outputs have the following orders on \(C_n\).

| Route | Ambient matrix size |
| --- | --- |
| Direct | \(n^2+n\) |
| Semisimple matrix Lie conjugacy | \(189n^2+O(n)\) or \(216n^2+O(n)\) |
| Permutation code equivalence and diagonal matrix Lie conjugacy | \(28n^2+O(n)\) or \(32n^2+O(n)\) |
| Monomial code equivalence | \(O(n)\) |
| Grigoriev's graph algebra | \(\Theta(n^3)\) |

The two alternatives in each Lie-conjugacy row reflect the choice of tensor axes in Grochow–Qiao's final reduction. None of these choices changes the conclusion.

## The direct and monomial-code routes

The direct route applies the gadget in Lemma 7.2 to the \(n\times n\) elementary alternating matrices of the graph. Its size is \(n+n^2\). For the monomial-code route, the Petrank–Roth generator is \([I_m\mid I_m\mid I_m\mid D]\), where \(D\) is the edge–vertex incidence matrix and \(m\) is the edge count. It has dimension \(m\) and length \(3m+n\). Grochow–Qiao Proposition 3.6 sends a code of dimension \(a\) and length \(b\) to a tensor of format \((a+2b,b,1+2b)\), all linear in \(n\) on a cycle. Proposition 7.3 sends a tensor with first two modes \(\ell\leq r\) to forms on a space of dimension \(\ell+7r+3\). It follows that the fourth output has ambient dimension \(O(n)\). [Grochow, Lemma 2.4](https://arxiv.org/pdf/1112.2012), [Grochow–Qiao, Propositions 3.6 and 7.3](https://arxiv.org/html/1907.00309).

## The two routes through matrix Lie conjugacy

A Lie subspace of \(r\times r\) matrices with \(d\) independent generators gives \(d\) slices. Append the identity \(I_r\) as a separately marked single-slice stratum. Block equivalence of the resulting array, with its first two modes unrestricted and the last mode split into these two strata, is precisely matrix-space conjugacy. Indeed the scalar transformation on the marked identity implies that the two matrix-side changes of basis are mutual inverses up to a nonzero scalar, and this scalar can be absorbed in the unrestricted change of the \(d\) original slices.

For this partition of type \((d,1)\), the Futorny–Grochow–Sergeichuk construction removes the slice partition by adding a private identity of size \(r+1\) to each original slice and one of size \(2(r+1)\) to the marked identity. The padded tensor thus has format \((R,R,d+1)\), where
\[
R=r+(d+2)(r+1).
\]
It is concise. Every slice has a distinct private identity block, and on the old matrix subspace the marked identity is injective in each of the two matrix modes. The final Grochow–Qiao reduction uses ambient size either \(8R+3\) or \(7R+d+4\), according as both or just one of its two matrix modes have length \(R\). [Futorny–Grochow–Sergeichuk, Lemma 2.2 and §2.4](https://arxiv.org/pdf/1810.09219).

In the second route, Grochow's incidence construction represents \(\mathfrak{sl}_2^n\). For each edge its two incident factors act via the tensor product of their three-dimensional adjoint representations. On the direct sum of these edge spaces the representation is faithful, since every vertex is incident to an edge. Thus \(r=9n\), \(d=3n\), and \(R=27n^2+30n+2\). In the third route, use the Petrank–Roth code followed by its diagonal-matrix representation, giving \(r=4n\), \(d=n\), and \(R=4n^2+13n+2\). Substituting these values gives the two rows of the table. [Grochow, §2 and Lemma 3.5](https://arxiv.org/pdf/1112.2012).

## The graph algebra route

Use Grigoriev's graph algebra with one idempotent for each vertex and one radical basis element for each oriented edge, treating every edge of the undirected graph as two opposite arrows. Its radical has square zero. As a bimodule over the quotient by the radical, its dimension from one vertex idempotent to another is one precisely for the arrows of the graph. It follows that algebra isomorphism recovers graph isomorphism, since an isomorphism permutes the coordinate idempotents of the quotient. The algebra is unital and has dimension \(a=3n\) on a cycle. [Grigoriev's construction in Grochow–Qiao, Theorem 9.6](https://arxiv.org/html/1907.00309#S9.SS1).

Apply the multiplication-tensor construction in Futorny–Grochow–Sergeichuk Corollary 3.3. Their two marked identity planes give format \((a+1,a+1,a)\), with \((a,1)\) partitions on the first two modes. Removing the first such partition expands the other two modes by \(B=(a+2)(a+1)=\Theta(a^2)\). The second partition still has two blocks, now on a mode of total dimension \(a+1+B\). The dimensions of the two complementary modes are \(a+1\) and \(a+B\), so removing that partition expands each complementary mode by \(\Theta(a^3)\). Indeed §2.4 adds one identity block per removed-mode slice with size between \(\min\{a+1,a+B\}+1\) and twice that number. No further partition remains. The three resulting modes have one dimension of order \(a^2\) and two of order \(a^3\).

The initial multiplication tensor is concise because the algebra has a unit, and adding the two separate marker planes preserves this. Each identity-padding step preserves conciseness in the two enlarged modes. A relation in either enlarged mode restricts on the old tensor to a relation in its old coordinates, so those coefficients vanish. The fresh identity blocks then force the remaining coefficients to vanish. The removed mode is supported independently by its private identity blocks. Thus the final tensor retains the displayed dimension orders even after the nondegeneracy check in Proposition 7.3. Any choice of two modes includes one of order \(a^3\), so the final ambient size has order \(n^3\). [Futorny–Grochow–Sergeichuk, Corollary 3.3 and §2.4](https://arxiv.org/pdf/1810.09219).

The growth orders and leading quadratic coefficients distinguish every pair in the table. They also distinguish the outputs after adjoining any number of common zero directions. Indeed the common radical of the direct route is zero because every coordinate belongs to some elementary alternating edge. In Proposition 7.3 the elementary alternating padding forms likewise involve every coordinate, so the common radical is zero in the other four outputs. The dimension modulo the common radical is unchanged by adjoining zero directions and still gives the indicated distinction. The comparison here concerns congruence and this zero extension, with the published nonzero auxiliary forms present.

## An alternate construction for affine padding to concise tensors

**Theorem.** Over any field, every three-tensor admits a coordinate-projection embedding into concise three-tensors with each new mode dimension linear in the sum of the original mode dimensions, with functorial maps on isomorphisms in both directions and a left inverse on every original isomorphism. In particular, the reductions of Grochow–Qiao Propositions 7.3 and 8.1 can be made coordinate projections and algebraic containments on all input tensors, while retaining their stated functorial properties on isomorphisms. An earlier answer constructs the two target matrix-space outputs directly using eight rank-band markers. The construction here instead gives a concise intermediate tensor using one square-zero marker at each of three stages. [Earlier matrix-space projection proof](https://github.com/Dugongue/MathProofs/blob/main/ArbitraryTensorMatrixSpaceProjections/Proof.md), [Grochow–Qiao, Remark 6.6 and Propositions 7.3 and 8.1](https://arxiv.org/html/1907.00309#S6.SS2).

Write the input tensor as an array of maps \(A(y):V\to U\), linear in \(y\in W\). Set \(r=\min\{\dim U,\dim V\}\), \(s=\max\{0,r+1-\dim W\}\), and \(E=W\oplus\mathbb F\oplus\mathbb F^s\). Define the square-zero operator \(N(y)\) on \(E\) by \((w,c,z)\mapsto(cy,0,0)\). It has rank at most one. The map \(y\mapsto N(y)\) is injective and equivariant for \(R\in GL(W)\) acting on \(E\) by \(\widehat R=R\oplus1\oplus I_s\). Define the new tensor by
\[
\widehat A(y,x)=
\begin{bmatrix} A(y)&0\\0&x I_E+N(y)\end{bmatrix}
  : V\oplus E\longrightarrow U\oplus E,\qquad
(y,x)\in W\oplus\mathbb F.
\]
Its coordinates are original coordinates, zeros or ones.

Write \(p=\dim E\). If \(x\neq0\), the second diagonal block is invertible, so \(\operatorname{rank}\widehat A(y,x)=p+\operatorname{rank}A(y)\). For \(x=0\) the rank is at most \(r+1<p\), since \(p\geq r+2\). Thus the old parameter hyperplane \(W\oplus0\) is exactly the locus of parameter vectors giving rank less than \(p\). The matrices of rank exactly \(p\) have \(x\neq0\) and \(A(y)=0\). Such matrices exist by taking \(y=0,x=1\), and all have image \(0\oplus E\) in \(U\oplus E\) and kernel \(V\oplus0\) in \(V\oplus E\).

For a transporter between two padded arrays, preservation of rank now gives three restrictions on its component isomorphisms. The parameter isomorphism preserves the indicated hyperplane, the codomain isomorphism preserves \(0\oplus E\), and the domain isomorphism preserves \(V\oplus0\). Restrict the parameter and domain isomorphisms to the indicated subspaces and pass to the indicated quotient on the codomain. Evaluating the transporter identity at \(x=0\) and taking that restriction and quotient gives the original transporter identity on \(A(y)\). These extraction maps commute with composition because the relevant subspaces and quotients are preserved.

Conversely a transporter \(P A(y)Q^{-1}=B(Ry)\) lifts to \((P\oplus\widehat R,Q\oplus\widehat R,R\oplus1)\) since \(\widehat R N(y)\widehat R^{-1}=N(Ry)\). The lift is functorial and extraction gives back precisely \((P,Q,R)\). The padded tensor is concise on the parameter side because \(x I_E+N(y)=0\) implies \(x=0\) and \(y=0\). If the input tensor was already concise on either matrix mode, it remains so on the corresponding enlarged mode. The original block detects all old directions, and the \(x=1,y=0\) slice detects all new directions on both matrix modes.

Perform this construction successively with each of the three axes as parameter side, interpreting the duals through the standard three-tensor action. Each step makes the designated mode concise and preserves conciseness on modes already processed. Each step increases the sum of the dimensions by at most a constant factor plus a constant, so the three stages have linear mode-dimension growth. All entries remain coordinate projections or constants. The extraction and lift compose to give the stated split on isomorphisms. Composing with the two published reductions on concise inputs gives the claimed properties on arbitrary inputs. For alternating matrices, use independent upper-triangular coordinates to describe the output, as usual for the alternating matrix space. The embedded tuple of forms has independent slices in the resulting reduction, so passing to the stated matrix spaces preserves the encoded tensor isomorphism. The concise intermediate tensor has linear mode dimensions. The subsequent application of Proposition 7.3 uses quadratically many slices in general.
