# Full tensor isomorphism with indistinguishable proper slice restrictions

Let $k$ be a field. Use triples $A:L\to\operatorname{Hom}(U,V)$ with dimensions $(m,a,b)$. A transporter from $A$ to $B$ is a triple $(g,p,q)$ with

$$
 B(gx)p=q A(x)\qquad(x\in L).
$$

This is ordinary three-tensor isomorphism (TI) after dualizing the appropriate coordinates. Special-linear isomorphism (TI_SL) asks for all three determinants to be one. We keep track of the three determinants in this displayed convention. All group actions have labelled modes.

## Theorem 1. A simultaneous reduction for the two comparison problems

Let $3\le m$ and $1\le a\le b\le m$. On concise tensors of this format there is a polynomial-size transformation to concise tensors $T$ of format $(m,s,t)$ with $t>(m-1)s$. It has the following properties.

1. For **every** proper subspace $H\subset L$, the map $H\otimes k^s\to k^t$ defined by $T$ is injective. This holds geometrically. In particular every nonzero slice has full column rank. Every ordered independent list of fewer than $m$ slices, even from different outputs of the same format, is equivalent to the coordinate inclusions by a determinant-one change of target alone.
2. The transformation preserves and reflects both TI and TI_SL. It identifies the **whole transporter schemes**, including stabilizers. All three determinant coordinates change by a specified invertible integral monomial substitution. The comparison works after every field extension.
3. For either action, geometric orbit-closure membership is preserved and reflected between the indicated points. The pointed reduced orbit closures have the same singularities up to smooth factors.

Concise means that all three flattenings have full rank. Four successive reflections suffice, and four can be necessary for this particular iteration. The largest side of the output is at most $m^4b$. The number of slices is allowed to grow.

The [raw input reduction](#raw-inputs) below also handles deficient modes. In particular, over every fixed finite field unrestricted TI and unrestricted TI_SL each reduce by a single polynomial-time many-one reduction to **their respective versions** with the condition in part 1. The reverse promise reductions simply forget the promise. On the concise sorted branch one can even recognize the ordinary saturation of the outputs in polynomial time. Invert four surjective rows with positive complementary dimensions, check the size ordering and test concision of the resulting seed. The inverse step below proves that acceptance is equivalent to membership. This also recognizes the special-linear saturation when all oriented choices and all concise seeds of the sorted format are allowed. The statements do not identify the two unrestricted problems with each other.

## One oriented reflection

Write $D=L^\vee\otimes V$. Assume the column $i_A:U\to D$, sending $u$ to $(x\mapsto A(x)u)$, is injective, and $c=mb-a>0$. Take $C_A=D/i_A(U)$. Give it the unique volume for which the columns of $i_A$ on the ordered source basis followed by lifts of a volume-one basis of $C_A$ have determinant one in $D$. Here and below use fixed tensor product basis orders. Choose such a quotient basis by completing the columns and rescaling one added column. Let $\pi_A$ be the quotient map. The reflected triple is

$$
 R A:L^\vee\longrightarrow\operatorname{Hom}(V,C_A),
 \qquad (R A)(y)v=\pi_A(y\otimes v).
$$

For a transporter put $h=g^{-\mathsf T}$. Then $(h\otimes q)i_A=i_Bp$. The induced quotient isomorphism $w$ satisfies $w\pi_A=\pi_B(h\otimes q)$. Thus the next transporter is $(h,q,w)$. Conversely such a transporter identifies the two kernels and gives a unique $p$. Both rules are morphisms, inverse over every commutative $k$-algebra since the sequences are split on modules. They respect composition. For $(x,y,z)=(\det g,\det p,\det q)$ the rule is

$$
 (x,y,z)\longmapsto (x^{-1},z,x^{-b}z^m/y). \tag{1}
$$

This follows by taking determinants in the two oriented sequences. The substitution has an integral monomial inverse. Consequently even prescribed determinants can be translated in either direction. Arbitrary unnormalized quotient bases would introduce a ratio of two volume factors.

In reverse, start from a surjective row $\pi:D\to C$ with $0<\dim C<\dim D$. Use an ordered basis of its kernel such that this basis followed by lifts of the ordered target basis has determinant one. This recovers the preceding column up to a determinant-one source change. No original bases or reflection certificates are needed.

## The rank argument

For a triple $M$ with injective column, write $M_i=R^i M$ when defined. Two observations explain the number of iterations.

* The row of $RM$ restricted to $H\otimes V$ is injective for all proper $H\subset L^\vee$ if and only if every nonzero slice of $M$ is injective. Indeed an element of the column space inside $H\otimes V$ vanishes on an annihilating direction of $H$, and conversely one may take the annihilating hyperplane of a direction.
* Every nonzero slice of $RM$ is injective if and only if the column space of $M$ contains no nonzero tensor of rank one in $L^\vee\otimes V$. This is the kernel description of $\pi_M$.

Set $M_0=A$ and $S=i_A(U)$. The column of $M_1$ is injective. A vector $0\ne v$ in its kernel would give $L^\vee\otimes v\subset S$. Since $a\le m$, this forces equality and $V$-support one, contrary to concision and $b\ge a=m\ge3$.

Next the column of $M_2$ is injective and contains no nonzero rank-one tensor. In fact, for every nonzero $w\in C_A$, the map

$$
 L\longrightarrow (L\otimes C_A)/i_{M_1}(V),
 \qquad x\longmapsto [x\otimes w]
$$

has kernel of dimension at most one. If independent $x_1,x_2$ were in the kernel, there would be independent $v_1,v_2\in V$ with $i_{M_1}(v_j)=x_j\otimes w$. The definition of $M_1$ implies $x_j^\perp\otimes v_j\subset S$. These two subspaces are disjoint, so $a\ge 2(m-1)>m$, a contradiction. The map therefore has rank at least $m-1\ge2$.

The second observation now gives injectivity of every nonzero slice of $M_3$. The first gives part 1 for $M_4$. These arguments hold over the algebraic closure. At each step the dimensions change by $(a,b)\mapsto(b,mb-a)$. From $a\le b$ the new target is at least $2b$, and thereafter the new target strictly exceeds $m-1$ times the new source. Each row is onto. On the final triple the independence property ensures the other two flattenings have full rank. An independent list gives a concatenated matrix of full column rank with at least one target dimension left over. This last dimension allows a determinant correction when completing the image columns to a basis.

For sharpness let $a=b=m\ge3$, and take the column image

$$
 \langle e_1,\ldots,e_{m-1}\rangle\otimes v_1
 \quad+\quad k\left(\sum_{j=2}^m e_j\otimes v_j\right)
$$

in bases of $L^\vee,V$. This has full support in both factors. Some slice of $M_0$ has a kernel, $S$ contains a rank-one tensor, and $i_{M_1}(v_1)$ has rank one. The observations show that $M_1,M_2,M_3$ each fail part 1.

## Orbit closures

Work over an algebraically closed field. For a single step use the open set of injective columns and the open set of surjective rows. For GL the two maps to $\operatorname{Gr}(a,D)$ take image and kernel. They are locally trivial frame bundles with fibres $\mathrm{GL}_a$ and $\mathrm{GL}_c$. For SL the common base is the nonzero decomposable cone in $\bigwedge^a D$. Map a column to its ordered exterior product. Map a row to its exterior product in $\bigwedge^c D^\vee$ identified with $\bigwedge^a D$ by the ambient volume, using the orientation above. The maps have fibres $\mathrm{SL}_a,\mathrm{SL}_c$ and trivialize over nonzero minor charts. The remaining label and endpoint groups have matching actions via $g\mapsto g^{-\mathsf T}$, since the ambient determinant is one in the SL comparison.

On each side the orbit is the full inverse image of the corresponding base orbit. Local product charts show that the same holds for its reduced closure inside the open set. Restricting a closure to this open set loses no information at the comparison points. In particular after taking a product with the other smooth fibre the germs are locally isomorphic. Apply this step four times. This comparison concerns membership of one specified point in a closure. It does not assert preservation of intersections occurring entirely at the boundary of the open sets.

## Raw inputs

Here are the elementary preliminary steps for decision. Ranks and support bases are computed by linear algebra. First reject unequal corresponding flattening ranks and handle zero tensors directly. Compress to intrinsic supports, keeping the original ordered bases on modes of full support. A deficient SL factor becomes an unrestricted GL factor on its support, since a complementary direction permits an arbitrary determinant correction. In the GL problem all support factors are unrestricted. Mode permutations merely fix conventions and are made on both inputs.

If all three factors must still be special linear, sort as in Theorem 1. The only omitted case is largest side at most two. Over a fixed finite field one can decide that bounded case by a constant table, or over the real or complex numbers on rational input by fixed-variable algebraic decision. No such decision assumption is needed for the large formats.

If at least one factor is unrestricted and at least one is special linear, use an unrestricted mode as labels and a special-linear mode as source. Restore two zero label coordinates, and one unused target coordinate if its factor is unrestricted. Now use SL in all three modes. The lifted problem is equivalent by the same support argument. The source column is injective and its image lies in $L_0^\vee\otimes V$ for a coordinate subspace of codimension two in the label dual. Here $m$ denotes the enlarged number of labels. For each $v\ne0$ the map $y\mapsto[y\otimes v]$ has rank at least two, by projecting the label dual onto its two unused coordinates. Thus $M_1$ has injective column with no nonzero rank-one element, $M_2$ has every nonzero slice injective, and $M_3$ satisfies part 1. Dimensions are positive with strict slack at the last step since $a\le(m-2)b$ gives $mb-a\ge2b$.

If all factors are unrestricted, even when the desired output comparison is SL, apply the framed construction in [Alternating.md](Alternating.md) and take its rectangular triple before doubling. It uses exactly the same three-step argument. This includes ordinary TI over any field. Fixed yes and no instances when needed can be obtained by normalizing two concise triples of the same format with different ranks of slice combinations. For example use the three diagonal coordinate matrices of order three versus a basis of alternating matrices of order three. Only the former contains a rank-one slice. For a yes instance repeat one output.

All matrices require polynomially many field operations. Over the rationals choose pivot complements, using determinants and ratios of minors with polynomial bit lengths at each of the boundedly many steps. The same applies over explicitly presented finite fields. Small-format decision for SL over an arbitrary field is left in its original form if no such routine is available.

## Context

For the two comparison problems see [Chen, Grochow, Qiao, Tang and Zhang](https://arxiv.org/abs/2306.03135). The reflection is a form of [castling](https://doi.org/10.1017/S0027763000017633). For constant-rank Kronecker representations and relative projectivity see [Bissinger](https://arxiv.org/abs/1610.01377) and [Bissinger and Farnsteiner](https://arxiv.org/abs/2403.00079). The point here is to retain the free change of slice basis and the three independent volume constraints together. The rank argument treats arbitrary concise sorted inputs and the orientation is essential for the special-linear comparison.

This is a written proof. No claim of priority or formal verification is made.
