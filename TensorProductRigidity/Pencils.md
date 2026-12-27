# Unique factorization of products of simple pencils with arbitrary catalysts

Work over $\mathbb C$ with labeled legs, grouping corresponding legs in products. Degeneration means membership in the Zariski closure of the local GL orbit. For a set $X$ of $n\ge3$ distinct projective-line points take representatives $v_i$ and put
$$
P_X=\sum_i e_i\otimes e_i\otimes v_i.
$$
The choice of representatives affects only local bases. These are regular square pencils of simple spectrum. Their individual classification is classical, see [Chitambar, Miller and Shi](https://arxiv.org/abs/0911.1803).

**Theorem.** For two finite products of these pencils of equal grouped format the following are equivalent.

1. The multisets of projective equivalence classes of the point sets agree.
2. The products are locally equivalent.
3. After adjoining some common nonzero three-party tensor of arbitrary dimensions one product degenerates to the other in either direction.

Thus unequal multisets remain incomparable at all equal positive powers with every common nonzero catalyst. The individual sizes in the two factorizations need not be specified in advance.

## Intrinsic subspaces

Compress each leg to its support. For the image $U\subset A\otimes B$ obtained by contracting the third leg take the algebra
$$
\mathcal A(U)=\{(F,G):(F\otimes1)u=(1\otimes G)u\text{ for all }u\in U\}
$$
with opposite composition on the second side. Closure follows by commuting opposite-leg actions. Both projections are faithful by full supports. Primitive central idempotents give matched decompositions of both legs since the center is finite-dimensional commutative and the two idempotent actions agree on the tensor. Record the list $(W_s)$ of third-leg supports of the resulting nonzero block tensors, retaining repetitions. Equivalence transports this list up to permutation and a common third-leg transformation.

Write $N=\prod_i |X_i|$, $V=\bigotimes_i\mathbb C^2$ and let $L_x\subset V$ be the line of the product vector $v_x$ for a tuple of labels. These $N$ lines are distinct. If $(W_s)$ comes from a catalyst $C$ with concise spaces $A,B,D$, the product has list
$$
(L_x\otimes W_s)_{x,s}\quad\text{inside }V\otimes D.
$$
Indeed test the algebra equation on contractions by $\alpha\otimes\beta$ on the third leg. At a mismatch $(x,y)$ it equates a first-side block acting on $C_\beta$ times $\alpha(v_y)$ with a second-side block acting on $C_\beta$ times $\alpha(v_x)$. The evaluations are independent, forcing both blocks zero by full supports. Every diagonal block is unrestricted within $\mathcal A(U_C)$. This gives an $N$-fold direct product of algebras and the asserted list, even though a pencil's paired image need not be the entire diagonal span.

## Counting configurations

For an ordered configuration $H$ of $a\ge3$ distinct projective-line points count ordered choices of $a$ distinct list indices whose spaces, in their span, are isomorphic by one linear map to the lines of $H$ tensored with a common nonzero space. Write $c_H$ for this count. The ordered projective type is unambiguous. Normalize the first two lines to the axes and the third to the diagonal. A map preserving these acts by the same invertible map on both axes, so every further scalar slope is preserved.

Let $b_H$ count ordinary ordered copies of $H$ among the $L_x$. Let $m_W$ be the multiplicity of each distinct catalyst space $W$. Then
$$
c_H(\text{product})=N c_H(C)+ b_H\sum_W m_W^a .
$$
If all first labels coincide we obtain exactly the first term. Otherwise choose two distinct first lines. Every further selected space must project isomorphically onto each of the two chosen spaces in their direct sum. Its first line therefore lies in the span of the two lines and differs from both. Projecting onto the two axes forces its second space to equal both chosen second spaces. Now all first lines are distinct since identical subspaces cannot be complementary. Conversely every ordinary copy works with any common second space, with independent choices of its block index. This proves the formula.

Equality of product orbits with common catalyst therefore gives all the same $b_H$. Three distinct collinear product lines vary in only one coordinate: if two differ in at least two positions, a combination with both coefficients nonzero has matrix rank two across one differing coordinate versus the rest. Thus every counted configuration lies on a unique coordinate line. Writing $e_H(X)$ for ordered copies in $X$ gives
$$
b_H/N=\sum_i e_H(X_i)/|X_i|.
$$
For two candidate lists take the largest size present. A test of that size detects exactly one projective type of that size with positive coefficient. Its multiplicity agrees. Subtract all such contributions and descend to size three. Conversely factor permutations, projective maps and label rescalings implement equivalence.

## Strict degenerations

Equal format gives equal $N$ and equal numbers of factors by the third dimension. In an infinitesimal stabilizer the first two operators are block diagonal by label. At a mismatch the third action contributes zero and the two remaining vectors $v_x,v_y$ are independent. The third operator $Z$ must preserve every $L_x\otimes D$ by projecting the diagonal equation off this space and using full third support. Choose two labels as a basis in each factor. Then $Z$ is block diagonal in the product basis. A third label with both coefficients nonzero equates the blocks on neighboring basis words. Hence $Z=1_V\otimes Z_0$.

The remaining equations are exactly
$$
(F_x\otimes1\otimes1+1\otimes G_x\otimes1+1\otimes1\otimes Z_0)C=0
$$
for $N$ labels with shared $Z_0$. The solution dimension depends only on $C,N$. Columns on unused catalyst dimensions are free and used-to-unused components vanish by concision, adding the same dimension on both sides. Stabilizer dimension equals Lie algebra dimension in characteristic zero. Proper orbit boundaries have smaller dimension. Thus a degeneration here must be an equivalence.

## A free continuum in format four by four by two

Use representatives $(1,z)/\sqrt2$ for $z=1,-1,u,-u$ with $|u|=1$, $u\ne\pm1$. Divide the tensor by two. The one-leg densities are $I_4/4,I_4/4,I_2/2$ by orthogonality of labels and cancellation of slopes. All cuts have identical flat spectra across products of a fixed length. An ordered cross-ratio is $((1-u)/(1+u))^2$. Every unordered type gives at most six cross-ratio values. Taking one representative per type yields continuum many generators with the asserted unique factorization. Restricting to rational points on the unit circle gives infinitely many algebraic examples.
