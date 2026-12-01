# Exact denominator-free convolution tiles

Write \(F_R(m,s)\) for the bilinear map over a commutative unital ring \(R\) that takes a signal \(x_0,\ldots,x_{m+s-2}\) and a filter \(a_0,\ldots,a_{s-1}\) to the \(m\) outputs \(\sum_{i=0}^{s-1}a_ix_{j+i}\). Count products of one \(R\)-linear form in each input. Linear operations and multiplication by fixed scalars are free in this model. The quantity measures the bilinear circuit for a single-channel, stride-one valid tile. It applies to modular arithmetic and to integer arithmetic with exact accumulation.

Transposing the signal and output modes carries this tensor to the full polynomial product of lengths \(s\) and \(m\). Indeed, after pairing against \(b_0,\ldots,b_{m-1}\), the coefficient of \(x_k\) is \(\sum_{i+j=k}a_ib_j\). Transposition sends a polynomial product term \(\alpha(a)\beta(b)c\) to \(\alpha(a)(c^{\mathsf T}x)\beta\), with \(\beta\) now read as its vector of coefficients. The minimum product count is therefore the same.

**Three-tap theorem.** Every \(R\) admits an eleven-product formula for \(F_R(6,3)\) using coefficients \(0,1,-1\). If \(R\) admits a unital homomorphism to \(\mathbb F_2\), the first six positive tile lengths have these exact counts.

| Outputs \(m\) | 1 | 2 | 3 | 4 | 5 | 6 |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Minimum products | 3 | 5 | 6 | 8 | 10 | 11 |

This includes \(\mathbb Z\), \(\mathbb Z/2^k\mathbb Z\) for every \(k\ge1\), and any commutative ring of characteristic two with a quotient \(\mathbb F_2\). The length-six count improves the twelve-product construction obtained by splitting into two standard length-three tiles. Repeating the length-six formula reduces the cost to \(11n\) products for \(6n\) outputs. Tensoring the formula in two spatial dimensions gives a \(6\times 6\) tile with an arbitrary \(3\times3\) filter in 121 products, compared with 144 from nine \(2\times2\) tiles with 16 products each. These are arithmetic counts.

**Finite-ring classification.** For any nonzero finite commutative unital ring, the number for \(F_R(6,3)\) is determined by the smallest residue field, as follows.

| Smallest residue field cardinality | 2 | 3 | 4 | 5 | at least 7 |
| ---: | ---: | ---: | ---: | ---: | ---: |
| Minimum products | 11 | 10 | 10 | 9 | 8 |

## 1. The eleven-product integer identity

Use input coefficients \(a,b,c\) and \(d,e,f,g,h,i\), in ascending powers. Compute

\[
\begin{array}{ll}
p_0=ad,&q_0=ci,\\
p_1=be,&q_1=bh,\\
p_2=(a+b)(d+e),&q_2=(c+b)(i+h),\\
p_4=(b-c)(e-f),&q_4=(b-a)(h-g),\\
p_5=(a+b-c)(d+e-f),&q_5=(c+b-a)(i+h-g),\\
s=(a-c)(d-f+g-i).&
\end{array}
\]

The ascending output coefficients are

\[
\begin{array}{l}
p_0,\\
-p_0-p_1+p_2,\\
p_2+p_4-p_5,\\
-p_0+p_2-p_5-q_0-q_1+q_2+q_4-q_5+s,\\
-p_0-p_1+p_2+p_4-p_5-q_0+q_2-q_5+s,\\
q_2+q_4-q_5,\\
-q_0-q_1+q_2,\\
q_0.
\end{array}
\]

Expansion verifies each coefficient over the integers and hence over every commutative ring. The structure comes from an asymmetric six-product formula for a \(3\)-by-\(3\) product. For the first three right coefficients use the five \(p\)'s and \(p_3=(a-c)(d-f)\). Its output is the vector

\[
(p_0, -p_0-p_1+p_2, p_2+p_4-p_5,
 -p_0+p_2+p_3-p_5, -p_0-p_1+p_2+p_3+p_4-p_5).
\]

For the last three right coefficients reverse the operands, apply the same circuit with the \(q\)'s and \(q_3=(c-a)(i-g)\), then reverse its output and shift it by three places. Both marked products have the same output vector, supported precisely on degrees three and four. Since their left forms agree up to sign, their sum is the single product \(s\). This is the saving. It illustrates a transferable rule for tiling bilinear kernels. Before gluing adjoining tiles, retain the output vector of each product along with its left functional. Collinear output vectors and collinear left functionals allow the corresponding right forms to be combined into one product.

## 2. Binary lower bounds

Reduce a proposed decomposition along \(R\to\mathbb F_2\). For each nonzero three-coefficient filter \(a\), contraction of the product tensor gives multiplication by a nonzero polynomial, an injective map on the \(m\)-dimensional right input. Its rank is \(m\), so at least \(m\) product terms have nonzero left form at \(a\). Every nonzero binary left form is active on exactly four of the seven nonzero filters. Thus \(4g\ge7m\) for any circuit of length \(g\), giving eleven at \(m=6\).

For the small sizes, the seven vectors of active terms are the nonzero codewords of a linear binary code of dimension three and minimum distance at least \(m\). The elementary residual-code argument gives length at least \(m+\lceil m/2\rceil+\lceil m/4\rceil\). To see this, take a shortest nonzero word of weight \(d\) and delete its support. The image loses one dimension, since any other nonzero word supported there would have weight at least \(d\) and must equal the selected word. For any nonzero image, two lifts differ by the selected word. Their weights sum to \(d\) plus twice the image weight, yielding image weight at least \(\lceil d/2\rceil\). Repeat for the residual code. This proves the lower bounds for lengths one, three, five and six. Length one uses the three products with the right scalar. At length two, exchange the roles of the two polynomial inputs. The two-tap theorem below then gives exactly five products.

At length four, suppose seven gates suffice. Then every nonzero filter slice must use exactly four gates. Let \(c_u\) be the count for nonzero left direction \(u\in\mathbb F_2^3\). For every direction the total of the four slice weights in which it is active is \(2\sum_v c_v+2c_u\): distinct nonzero forms are simultaneously active on two filters, and a form is active on four. As the slice weights are all four and \(\sum c_u=7\), each \(c_u=1\). For a slice of rank four supported on four gates, their four output vectors have to span its image. The gate with left form \(a_0+a_1+a_2\) is active on \(Y^2, X^2\) and \(X^2+XY+Y^2\) in the homogeneous polynomial model. Its output vector must be a homogeneous polynomial of degree five divisible by all three. Their least common multiple has degree six. Hence this gate has zero output vector, contradicting saturation. This proves the length-four lower bound.

The six-product length-three formula is displayed above. At length four, recover the product from its leading coefficient and its residues modulo \(X^2,X-1,X^2-X+1\). For length five use \((X-1)^2\) in place of \(X-1\). In each case the finite factors are pairwise comaximal already in \(\mathbb Z[X]\). This follows by reducing the quadratic \(X^2-X+1\) at \(0,1\), where it equals one, and using invertibility modulo the appropriate powers of the linear factors. After removing the leading term, the remaining coefficients are uniquely reconstructed by the Chinese remainder isomorphism. A monic quadratic quotient uses three products by the two-coefficient Karatsuba identity followed by linear reduction. The leading coefficient and each linear factor cost one product. The totals are eight and ten.

## 3. Six outputs over all finite rings

The length-six product has eight independent output coefficients. Its output flattening therefore gives the lower bound eight over any field. Over \(\mathbb F_q\), the \(q\)-ary residual-code bound gives \(g\ge6+\lceil6/q\rceil+\lceil6/q^2\rceil\), which yields nine at \(q=5\). The argument is the same as for the binary code: on the deleted support of a minimum-weight word of weight \(d\), the \(q\) lifts of a residual word contain \((q-1)d\) combined nonzero coordinates. The residual weight is therefore at least \(\lceil d/q\rceil\). The projection loses one dimension because any independent word supported there could be altered by a multiple of the minimum-weight word to have a smaller nonzero weight. The binary case was settled above. For \(q=3,4\) the ten-product lower bound uses the following finite argument. The \(q^2+q+1\) projective quadratic filter slices all have rank six, and each nonzero first form is active on \(q^2\) of them.

Suppose a nine-product decomposition exists, padding a shorter decomposition with zero products if necessary. Let \(c_u\) count gates with a given projective first-form direction \(u\), and let \(w(a)\) count active gates at filter \(a\). Distinct directions share precisely \(q(q-1)\) active filters. For every \(u\) we have

\[
\sum_{a:u(a)\ne0}w(a)=q c_u+9q(q-1),\qquad
\sum_a(w(a)-6)=9q^2-6(q^2+q+1).
\]

Since each \(w(a)-6\) is nonnegative, replacing the first sum's excess by the total excess yields \(q c_u\le9q-6(q+1)\). This forces \(c_u\le1\) for both fields. The first forms are consequently a nine-element subset of the projective plane.

Use homogeneous binary polynomials for the output as in the length-four proof. At a filter with exactly six active gates their output vectors must span the six-dimensional image. For each gate with first form \(u\), its output is divisible by the least common multiple \(G_u\) of all such active filters. A gate with no such filter can be assigned a nonzero output vector even if its original output was zero, by giving it a zero right factor. All other gates must have nonzero output. If the degree of any \(G_u\) exceeds seven, the profile is impossible. Otherwise the possible outputs are \(G_u\) times homogeneous polynomials of degree \(7-\deg G_u\), up to nonzero scaling. For an output choice \(c_u'\) at each gate, a right factor exists exactly when the span of \(u\otimes c_u'\) contains the six coefficient vectors obtained by inserting right monomials into the full product. This span test includes dependent choices.

The [exact enumerator](check-small-fields.mjs) checks these finite sets from field arithmetic and projective coordinates. It generates the quadratic factorizations by listing all products of two projective linear factors, so the remaining quadratics are irreducible. It finds the following counts. The relaxed span uses the entire allowed output space at each direction before enumerating individual projective output choices.

| Field | Support profiles meeting the slice ranks | Admit nonzero output spaces | Pass the relaxed span | Output choices checked | Decompositions |
| --- | ---: | ---: | ---: | ---: | ---: |
| \(\mathbb F_3\) | 13 | 0 | 0 | 0 | 0 |
| \(\mathbb F_4\) | 11,480 | 100 | 80 | 210,000 | 0 |

For upper bounds over a local ring, evaluation at infinity gives the leading coefficient. With residue-field size at least seven, seven additional finite points give ordinary interpolation and cost eight products in total. With size five, take five finite points and one monic quadratic lifting an irreducible residue polynomial. The total is nine products, since the quadratic contributes two dimensions at cost three. With residue-field size three or four, take three finite points and two distinct monic lifts of irreducible residue quadratics, yielding ten products. There are \((q^2-q)/2\) monic irreducible quadratics over \(\mathbb F_q\), by pairing the degree-two elements of the quadratic extension into conjugate pairs. All finite factors in these interpolation constructions are pairwise comaximal in the local polynomial ring. To see this, their resultant reduces to a nonzero scalar, so the Sylvester matrix is invertible and a Bézout identity exists. Remove the leading term, take residues, and use the Chinese remainder isomorphism. The binary upper bound is the integer identity. For a general finite ring compute in its finite local factors and combine gate coefficients slot by slot by the Chinese remainder theorem, padding shorter circuits to the maximum length. The lower bound follows by reducing to the smallest residue field.

## 4. Two-tap filters over finite rings

Let \(R\) be a nonzero finite commutative unital ring and let \(q\) be the smallest cardinality of any residue field. The exact cost of \(F_R(m,2)\) is

\[
m+\lceil m/q\rceil.
\]

Over the smallest residue field, the \(q+1\) projective left slices all have rank \(m\) by injectivity of polynomial multiplication. Each nonzero left form is active on exactly \(q\) projective points, giving \(qg\ge(q+1)m\). For the matching upper bound first take a local ring with residue-field cardinality \(q'\ge q\). Split the right operand into \(\lceil m/q\rceil\) contiguous chunks of at most \(q\) coefficients. For a chunk of length \(t\), evaluate the product at \(t\) lifts of distinct field elements and at infinity, meaning its degree-\(t\) coefficient. The latter is one product. Subtract it before finite-point interpolation. The Vandermonde determinant on the finite points is a unit because every difference reduces to a nonzero field element. Thus all the coefficients of that chunk product are recovered from \(t+1\) products. Shift and add chunk outputs. A finite ring is a product of finite local rings. Combine the coefficients of the component circuits slot by slot by the Chinese remainder theorem to obtain one circuit of the same length over \(R\).

The binary-size two-tap identity lifts to every commutative ring by using only the points \(0,1,\infty\) on chunks of length two and ordinary multiplication by a scalar coefficient on a singleton. Consequently any ring with a unital map to \(\mathbb F_2\), including \(\mathbb Z\), has exact two-tap count \(m+\lceil m/2\rceil\).

## Comparison and verification

Winograd filtering and its use for CNNs are classical. Barbulescu and coauthors already report the six-output values 11 over \(\mathbb F_2\) and 10 over \(\mathbb F_3\), and the positive lengths two through five over \(\mathbb F_2\), in Tables 1 and 2. The comparison for the integer identity is against independent division-free tile assembly. The contributions here are the explicit integer gluing identity, the exact \(\mathbb F_4\) calculation, and the finite-ring classification. The smaller binary computations give short proofs of previously tabulated counts. Priority for the stated finite-ring and \(\mathbb F_4\) results remains provisional. [Lavin and Gray, *Fast Algorithms for Convolutional Neural Networks*](https://openaccess.thecvf.com/content_cvpr_2016/html/Lavin_Fast_Algorithms_for_CVPR_2016_paper.html) · [JáJá, finite-field bilinear pencils](https://doi.org/10.1145/322217.322231) · [Brockett and Dobkin, bilinear forms](https://doi.org/10.1016/0024-3795%2878%2990020-X) · [Kaminski and Bshouty, polynomial multiplication](https://doi.org/10.1145/58562.59306) · [Barbulescu et al., exact search](https://doi.org/10.1007/978-3-642-31662-3_12) · [Finite-field tensor-rank bounds](https://arxiv.org/html/2603.07280)

The exact counts use written proofs and finite enumeration as indicated. [ThreeTapConvolution.lean](ThreeTapConvolution.lean) formalizes the eleven-product identity and supporting lower-bound arithmetic. The [standalone binary search](search_binary.py) replays the residue-field discovery, while [check.py](check.py) verifies the integer coefficient identities directly.
