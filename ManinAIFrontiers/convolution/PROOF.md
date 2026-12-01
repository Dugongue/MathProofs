# Fifteen products for an eight-output, three-tap convolution

Let \(F_R(m,3)\) take an \((m+2)\)-entry signal and a three-tap filter over a commutative unital ring \(R\) to the \(m\) valid stride-one convolution outputs. Count products of a linear form in the signal and a linear form in the filter. Transposing the signal and output modes identifies this tensor with full polynomial multiplication of input lengths \(3\) and \(m\). In particular, an identity for the product transfers by transposing its linear signal and output transforms. [Lavin and Gray, Winograd filtering in CNNs](https://openaccess.thecvf.com/content_cvpr_2016/html/Lavin_Fast_Algorithms_for_CVPR_2016_paper.html)

**Theorem.** Over every commutative unital ring, \(F_R(8,3)\) takes at most **15** products with coefficients in \(\{0,1,-1\}\). If \(R\) has a quotient \(\mathbb F_2\), the minimum is exactly **15**. The minimum for \(F_R(9,3)\) under this same binary-quotient condition is **17**.

The eight-output theorem settles a specific size for which Barbulescu, Detrey, Estibals and Zimmermann's Table 1 lists a trial budget of 14 over \(\mathbb F_2\) and leaves the outcome blank. The fourteen-product lower bound from averaging is strict. The upper bound of 15 saves one product over two independently evaluated optimal four-output tiles. In two spatial dimensions, tensoring this identity gives a constructive count of **225** variable products for an \(8\times 8\) output tile with a general \(3\times3\) filter, down from **256** for sixteen \(2\times2\) tiles. These figures count bilinear products. [Barbulescu et al., Table 1](https://hal.science/hal-00640165) · [Published paper](https://doi.org/10.1007/978-3-642-31662-3_12)

## Signed merging identity

The following circuit multiplies \(a+bX+cX^2\) by \(d+eX+fX^2+gX^3\). The final column is the output polynomial multiplied by the gate product.

| Gate | Product | Output polynomial |
| --- | --- | --- |
| 0 | \(ad\) | \(1+X+X^2+X^3\) |
| 1 | \((a-b)(d-e)\) | \(-X-X^3\) |
| 2 | \(cf\) | \(X^2+X^4\) |
| 3 | \((a-c)(d-f)\) | \(-X^2-X^3\) |
| 4 | \((b+c)g\) | \(X^3+X^5\) |
| 5 | \((a-b-c)(d-e-f+g)\) | \(X^3\) |
| 6 | \(be\) | \(X+X^2\) |
| 7 | \(bg\) | \(X^4-X^5\) |

The table is verified by expansion. For the length-eight right input \((d,e,f,g,h,i,j,k)\), use this circuit for the first four coefficients. For the high block apply the same circuit to the reversed filter \((c,b,a)\) and reversed block \((k,j,i,h)\). Reverse the six output coefficients, then shift them by four places. Gate 7 of the high block is \(bh\) and its transformed output polynomial is \(X^5-X^4\). The two contributions combine as \(b(g-h)(X^4-X^5)\), leaving fifteen gates. [Lean coefficient identity](EightOutputConvolution.lean)

## Binary lower bound

Contraction with any of the seven nonzero filters over \(\mathbb F_2\) gives multiplication by a nonzero polynomial on the eight-dimensional right space. Its rank is eight. A nonzero left gate form is active on four of the seven filters. A circuit of at most fourteen gates would therefore use exactly fourteen, with exactly eight active on every nonzero filter. Each nonzero form \(u\) must appear twice. In fact, the sum of the four weights at which \(u\) is active is \(2\cdot14+2c_u=32\), since different forms are jointly active on two filters. Here \(c_u\) is its gate multiplicity.

For any filter \(a\), the eight active output vectors must be independent and span its image \(I_a=a\mathbb F_2[X]_{<8}\). For each \(u\), its two output vectors therefore span a two-dimensional subspace of \(\bigcap_{a:u(a)=1} I_a\). Changing basis within such a space only changes the corresponding right linear forms.

Let \(T\) be the eight-dimensional span in \(\mathbb F_2^{30}\) of the tensors obtained by inserting each right monomial into polynomial multiplication. A circuit would generate a span \(S\) of at most fourteen dimensions using its vectors \(u\otimes c\), with \(T\subseteq S\). Therefore the span of their images in \(\mathbb F_2^{30}/T\) has dimension at most six. The [binary checker](search-rank14.mjs) computes every possible two-dimensional output space in the seven intersections. Over \(\mathbb F_2\) a plane has three nonzero vectors; its two smallest vectors represent it uniquely. The checker extends a prefix one space at a time, requiring slice independence and quotient dimension at most six at every step. It computes the quotient by eliminating the eight pivots in the first output block of \(T\). There are eleven compatible prefixes at depth five, zero at depth six, and hence no circuit. The entire check uses binary arithmetic. A decomposition over any ring with binary quotient would reduce to one there, which completes the optimality proof.

For length nine, evaluation of all left gate forms embeds the three-dimensional filter space as a binary linear code with minimum distance at least nine. The residual-code bound gives at least \(9+\lceil9/2\rceil+\lceil9/4\rceil=17\) gates. To recall the argument, puncture the support of a shortest nonzero codeword of weight \(d\). The image has dimension one less, and every nonzero residual word has weight at least \(\lceil d/2\rceil\), since its two lifts disagree on precisely that support. Repeat.

For the matching upper bound, the length-three right operand \((d,e,f)\) can be processed by six products \(p_0=ad\), \(p_1=be\), \(p_2=(a+b)(d+e)\), \(p_3=(a-c)(d-f)\), \(p_4=(b-c)(e-f)\), and \(p_5=(a+b-c)(d+e-f)\). Their output vector is

\[
(p_0,\ -p_0-p_1+p_2,\ p_2+p_4-p_5,\ -p_0+p_2+p_3-p_5,\ -p_0-p_1+p_2+p_3+p_4-p_5).
\]

Applying this identity to two consecutive length-three blocks and using the mirrored orientation for the high block merges the two copies of \(p_3\), which have the same output vector after shifting. The merged product for right coefficients \((d,e,f,g,h,i)\) is \((a-c)(d-f+g-i)\). Thus the length-six block costs eleven products. Splitting the length-nine operand into lengths six and three gives the stated seventeen products by ordinary addition of shifted block outputs.

## Other exact residue sizes for the eight-output tile

| Smallest residue field of a nonzero finite commutative ring | 2 | 3 | 5 | 7 or 8 | at least 9 |
| ---: | ---: | ---: | ---: | ---: | ---: |
| Minimum products | 15 | 13 | 12 | 11 | 10 |

For the local upper bounds use polynomial residues and one leading coefficient at infinity. Over residue sizes three and four, take three finite points and three monic irreducible quadratic residue polynomials. They provide nine finite coefficients and cost twelve products. At size five, take five finite points and two quadratics, giving nine finite coefficients at cost eleven. At sizes seven and eight use seven finite points and one quadratic at cost ten. At size at least nine use nine finite points. In each case include the leading coefficient at cost one. In a local ring choose lifts with unit pairwise resultants, so that the finite coefficient reconstruction uses the Chinese remainder isomorphism. Each monic quadratic quotient uses three products. For a finite ring, assemble the local circuits componentwise, padding to the maximum count.

Over fields the ten coefficients furnish an output flattening lower bound of ten. At sizes seven and eight the \(q\)-ary residual-code bound is \(8+\lceil8/q\rceil+\lceil8/q^2\rceil=11\). The same puncturing argument works over \(\mathbb F_q\): the \(q\) lifts of a residual word have \((q-1)d\) nonzero entries in total on the deleted support, so its residual weight is at least \(\lceil d/q\rceil\). The kernel of puncturing consists of the multiples of the punctured word, since subtracting a multiple from any independent codeword supported there would yield smaller weight. At size three, Barbulescu and coauthors' Table 2 excludes a twelve-product circuit for this exact format. [Barbulescu et al., Table 2](https://doi.org/10.1007/978-3-642-31662-3_12)

At size five, suppose an eleven-product circuit exists, padding with zero products as necessary. For a projective filter \(a\), let \(w(a)\ge8\) count active gates. The projective plane has 31 filters; a direction \(u\) is active on 25, and two different directions share 20. Thus

\[
\sum_{a:u(a)\ne0}w(a)=5c_u+220,
\qquad \sum_a(w(a)-8)=275-248=27.
\]

It follows that \(5c_u+220\le 25\cdot8+27\), so the directions are distinct. Every projective line contains at most three of the eleven directions, since its annihilating filter needs eight active terms. At a filter with exactly eight active gates, the corresponding outputs span the slice image. Working homogeneously in \(X,Y\), the output at direction \(u\) is therefore divisible by the least common multiple of all such filters on which it is active. A gate with no saturated active filter can take a nonzero output vector even if initially zero, by using a zero right factor. Every other gate requires a nonzero output vector due to saturation.

The [quinary checker](search-rank11-f5.mjs) enumerates the subsets of eleven directions under the line constraint. It computes least common multiples by listing all linear factor pairs with multiplicity; the other projective quadratics are irreducible. Only 15 of the 65,100 supports admit nonzero vectors at all gates. For these supports it takes every possible output line and applies the same quotient-dimension test, now with cap \(11-8=3\). All branches die before nine of the eleven output choices have been made. This proves the lower bound 12. Reducing to the smallest residue field gives all the local lower bounds used in the table.

The work uses written proofs and exact finite enumeration for the binary and quinary exclusions. Lean checks the signed coefficient identity and the binary gate-count argument. The prior ternary exclusion is used with attribution. Priority for the new exact counts and lifts remains provisional.
