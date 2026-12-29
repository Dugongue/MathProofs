# Comparisons and their faithful recovery

We record the algebra needed from the earlier [cubic construction](../TensorIsomorphismAndSmoothFanoHypersurfaces/algebra.md) and [hypersurface comparison](../TensorIsomorphismAndSmoothFanoHypersurfaces/counting.md). We include details because the division into intrinsic pieces and the behavior of the difference of two equations matter here. All comparison assertions are on field points.

## 1. The comparison data

Fix a prime $p$, and write $k=\mathbb F_p$. A diagram has named finite dimensional spaces, specified vectors, linear maps and bilinear maps, with specified sources and targets. Isomorphisms are tuples of invertible linear maps preserving these data. Formats fix dimensions and arrow types, including zero arrows. Omit zero-dimensional spaces with their forced data.

For ordered three-tensors over a prescribed finite extension $K/k$, use a bilinear map into the dual of the third space, with the usual contragredient identification of the third change of basis. Restrict scalars and mark multiplication by a generator of $K$ on each vertex. A comparison over $k$ is precisely a comparison over $K$ of the original tensors.

To force the same comparisons over **every extension field**, use either enlargement below.

* Add $\operatorname{Sym}^j V$ for $2\le j\le p$, the multiplication arrows from $V$ and the previous power, and the linear arrow sending basis vector $e_i$ to $e_i^p$. The products span and force the symmetric powers of the vertex map. The last arrow forces each entry to equal its $p$-th power. For fixed $p$ this is polynomial in the format size.
* Add the algebra of functions on the finite set $V^*(k)$ with pointwise multiplication and the evaluation arrow from $V$ to this algebra. Over any field extension a bijective multiplicative linear map permutes the primitive idempotents. Thus the transpose of the vertex map permutes the original covectors. This forces its entries into $k$. The permutation is uniquely determined. This version is convenient for counting permutation labels.

Both constructions extend comparisons uniquely and respect composition. Use fixed bases and fixed auxiliary structures throughout a format. Only the original tensor table varies.

## 2. A cubic with separated slots

For each vertex use a primal and a dual slot. Multiply their evaluation pairing by a new scalar coordinate. For every occurrence in an arrow or vector use fresh copies of the pair with their own evaluation, also pairing the new primal with the original dual times another fresh scalar. Encode a bilinear arrow by $\phi(b(x,y))$ on its three occurrence slots. Encode a linear arrow the same way with a fresh scalar in place of the second input, and a vector by its evaluation times two fresh scalars. Use distinct occurrences even for repeated inputs.

Color primals and all current scalars red and duals blue. Add enough red scalars to have at least three, and one blue scalar. Include every product of two distinct red scalars and the blue scalar, once per unordered pair. For each scalar so far include its product with two new private scalar slots used nowhere else. Choose their colors so every term has two red factors and one blue. Let $t_T$ be the sum of all terms on the sum $U$ of slots $U_i$. Write $r_0$ for the slot count.

Use full polarization
$$
 \mathcal P_d F(v_1,\ldots,v_d)=[t_1\cdots t_d]F(\textstyle\sum t_i v_i).
$$
Every table is recovered with coefficient one by its three distinct slots. The polarization of $t_T$ has zero radical. To test an ordinary slot, use its opposite slot and the scalar of its own evaluation. Test a scalar by its private pair, and a private slot by its two partners. Each test sees only the intended slot and detects it injectively.

Any slotwise similarity of multiplier $c$ uses one common scalar $\lambda$ on the original red scalar coordinates and $\nu$ on the blue one, since each pair of distinct reds has product $c/\nu$. Thus $\lambda^2\nu=c$. Divide all red maps by $\lambda$ and all blue maps by $\nu$. Evaluation forces inverse duals, the extra pairings identify copies, and the remaining tables give a diagram comparison. Private scalar maps cause no ambiguity in this comparison. Conversely a comparison lifts with all scalar maps equal to one.

Put $d_0=\dim U$, $L=10(d_0+r_0+p+1)$, $M_i=2L(r_0+i)$. Enlarge each slot to $H_i=U_i\oplus Z_i\oplus U_i^\vee$ of dimension $M_i$, with split quadratic form $Q_i$ pairing the outer slots and pairing the two equal halves of $Z_i$. Let $B_i$ be its nondegenerate polar form. On $W=k^{r_0}\oplus H$, with $H=\bigoplus H_i$, define
$$
 C_T(a,h)=\sum_i a_i Q_i(h_i)+t_T(\pi h),
$$
where $\pi$ projects to the original slots. Color axes red, fresh duals opposite their slots and the halves of $Z_i$ in opposite colors. Preferred lifts act by the slot maps, inverse duals, and identities on padding and axes. They preserve the polynomial exactly and respect composition.

Let $S=\mathcal P_3 C_T$. Contraction at $(a,h)$ has rank within $d_0+2r_0$ of $\sum_{a_i\ne0}M_i$. Indeed the error on $H$ factors through $U$ and the axes add at most $2r_0$. The empty and singleton supports have mutually disjoint intervals separated from all larger supports. This detects $H$ and each quotient axis. Testing against axes and $H_i$ shows the radical is zero. The restriction to any hyperplane is nonzero, since otherwise each contraction there would have rank at most two and the hyperplane would lie in $H$.

Inside $H$ the radical of the restriction is $R=\ker\pi$. Pairing $R$ with $H$ against a lift of the $i$-th axis gives $B_i$ there up to scale. Intersecting the other left kernels gives $R_i=Z_i\oplus U_i^\vee$. Its internal radical is $U_i^\vee$, which detects the projection to $U_i$. Hence all slot projections on $H$ and the induced slotwise comparison on $H/R$ are intrinsic.

We need that these projections work even on arbitrary vectors when axes shift. Write an axis image as $\delta_i e_i+b_i$, $b_i\in H$, and the map on $H$ as $h$. Comparing on $(e_i,R_i,H_j)$ shows for $j\ne i$ that the $H_i$ component of $hH_j$ lies in $U_i^\vee$, and likewise for the inverse. In the comparison on $(e_i,v,w)$ take $hv,hw$ in the two distinct testing slots for slot $i$, both outside $H_i$. The source $B_i(v,w)$ is zero since both components lie in $U_i^\vee$. Thus the test forces the $U_i$ projection of $b_i$ to vanish. Testing $(e_i,e_j,R_i)$ forces the $H_i$ component of $b_j$ into $U_i^\vee$ for $j\ne i$. Consequently all $b_i$ lie in $R$. In particular all slot projections of an arbitrary vector transform by their decoded slot maps before scalar normalization.

## 3. Degree and orthogonal decomposition

Set $P_T=C_T$ if $p=2$ and $P_T=s^{p-2}C_T$ otherwise, using one new scalar. Let $E$ be its space of variables and $n_0=\dim E$. Its full polarization $S_T$ has zero radical. For odd $p$ a nonzero test on pure blocks uses $p-2$ scalar arguments and three $W$ arguments and gives $(p-2)!\,S$. The zero-restriction hyperplane $W$ is unique. Any other would contain a vector with nonzero scalar coordinate and a hyperplane of $W$, contradicting the preceding nonvanishing by repeating that vector $p-2$ times. A similarity therefore has the form $(s,w)\mapsto(\beta s,hw+sb)$. Testing with $p-1$ scalar arguments and two $W$ arguments gives $(p-1)!\beta^{p-2} S'(b,h-,h-)=0$, so $b=0$. The overall multiplier is $\beta^{p-2}$ times the cubic multiplier.

In every case similarities decode functorially to diagram comparisons. Rescaling the whole matrix leaves the decoded comparison unchanged. Preferred lifts are polynomial isometries with inverse obtained by lifting the inverse. A useful consequence for a self-similarity $h$ with multiplier $c$ decoding to the identity at $T$ is
$$
                    (P_{T'}-P_T)(h v)=c(P_{T'}-P_T)(v)                \tag{1}
$$
for every other input of the format. Only the variable tables change, and on their slots the unnormalized maps are red and blue scalars. The preceding axis argument and, if present, the scalar $\beta$ give exactly the indicated multiplier.

For a symmetric $d$-tensor with $d\ge3$ first divide by its radical. Its centroid consists of endomorphisms movable between any two arguments. It is a commutative algebra. To commute two maps, put their actions on two distinct slots, move one through a spare third slot, and combine them in the other order. Zero radical gives equality of endomorphisms. Moving the product also proves closure. Projections of orthogonal direct summands are exactly idempotents in this algebra. Its primitive idempotents give an intrinsic unordered decomposition, preserved under similarities. Equivalently commuting decompositions refine each other by intersections. This argument is valid after any field extension.

We record why $S_T$ is indecomposable. For the cubic, let $D$ be in its centroid. For distinct axes $i,j$, comparing $S(e_i,e_j,Dv)=0$ with $S(De_i,e_j,v)$ forces all $H_j$ components of $De_i$ to vanish for $j\ne i$. Comparing on $(e_i,e_i,v)$ in the same way kills its remaining $H_i$ component. Comparing on $(e_i,H_j,H_j)$ for $j\ne i$ kills off-diagonal axis entries. Thus $De_i=d_i e_i$, and tests $(e_i,H,H)$ force the $H_i$ component of $Dv$ to be $d_i v_i$ on $H$. On $(H_l,H_i,H_i)$ for $l\ne i$ the lack of repeated-slot terms forces the $i$-axis coefficient of $D H_l$ to vanish. On $H_i^3$ the remaining functional $f$ must satisfy $f(v) B_i(w,u)=f(w) B_i(v,u)$, forcing $f=0$ by rank. Each nonzero table now equates its three $d_i$. The evaluations, scalar triples and private pairs connect every slot, so $D$ is scalar.

In odd characteristic, moving a centroid element between two of four $W$ arguments with $p-3$ scalar arguments shows its scalar projection $\ell$ on $W$ satisfies $\ell(v)S(w,y,z)=\ell(w)S(v,y,z)$. Thus $\ell=0$. Moving it from a scalar argument to $W$ on a list of $p-1$ scalars and two $W$ arguments shows the $W$ component of its scalar image is zero. The nonzero pure-block tests give the same scalar on $W$.

## 4. From abstract geometry

All our hypersurfaces have dimension at least four. Over an algebraic closure their Picard group is generated by the hyperplane class by [Grothendieck, SGA 2, XII, Corollary 3.7](https://arxiv.org/pdf/math/0511279#page=129). Thus every isomorphism preserves this ample generator. Descent follows since a line bundle trivialized by field extension has a one-dimensional space of sections by flat base change, and a nonzero section trivializes it. Linear forms give the complete linear system by the hypersurface exact sequence. Consequently every abstract isomorphism extends uniquely to a projective matrix, and in coordinates gives $F'(gv)=cF(v)$ for some $c\ne0$. Uniqueness also follows since a spanning irreducible hypersurface cannot lie in the finite union of eigenspaces of a nonscalar matrix.
