# Arbitrary singularities of shortest unital multiplication algorithms

Let $k$ be a field of characteristic zero. Work with the scheme of ordered lists of nonzero rank-one terms in $A^*\otimes A^*\otimes A$ whose sum is the multiplication tensor. Use the incidence equations, with no reduction. In the symmetric version each term is invariant under exchange of the two input slots. Thus we count tensors, and do not include the redundant rescalings of factors.

**Theorem 1.** Given an affine scheme $P$ of finite type over $k$, there is a standard graded commutative local algebra $A$ with Hilbert function $(1,n,s)$, radical cube zero and socle equal to its radical square, with the following properties. Put $r=1+n+3s$.

* For every $K/k$, unrestricted and symmetric multiplication cost are at least $r$. Attainment in either model is equivalent to $P(K)\ne\varnothing$ and implies attainment in both.
* Each $p\in P(K)$ lifts to a **single** length-$r$ symmetric algorithm $a$. At $a$ the unrestricted and symmetric algorithm schemes over $K$ have completed local rings, respectively,
$$
       R[[t_1,\ldots,t_m,h_1,\ldots,h_{3s-n}]]
       \quad\text{and}\quad
       R[[t_1,\ldots,t_m]], \qquad R=\widehat{\mathcal O}_{P_K,p},
$$
for some $m$. The symmetric inclusion sets all $h$ to zero. More precisely the local construction is by open charts, products with smooth factors and a linear symmetry condition.

In particular breaking input symmetry introduces only smooth parameters at these algorithms, even when the chosen singularity is nonreduced. The algebra rank substitution in [the multiplication formula](../ExactRankAndFieldTests/Algebra39.md) supplies the lower bound. To control the **whole local ring** we replace the usual algorithm with a shared scalar product by groups of three, four and five evaluations. The proof uses the idea of varying frames from [the symmetric slice normal form](../ShortestListsAndSmoothPoints/Frames42.md), with different equations imposed by the unit.

## 1. A multiplication chart

Let $V$ have dimension $n\ge1$ and let $W\subseteq\operatorname{Sym}^2 V^*$ have dimension $s$ and zero common radical. Put $Z=W^*$ and define $A=k\oplus V\oplus Z$ by
$$
    (\alpha,x,z)(\beta,y,w)=(\alpha\beta,\alpha y+\beta x,
                   \alpha w+\beta z+\mu(x,y)),\qquad
    \mu(x,y)(Q)=Q(x,y).
$$
The product on positive degrees lands in $Z$ and annihilates the positive part on further multiplication. This proves associativity and the radical assertions by the two hypotheses on $W$.

Recall the lower bound. Eliminate $s$ left $Z$ slices by choosing $s$ list terms with independent projections in $Z^*$ there and mapping the left input dual to $k\oplus V^*$ by the identity there and the unique correction on $Z^*$ killing these terms. The right $Z$ slices are unchanged and can be eliminated in the same way. The scalar and $V$ outputs are still $\alpha\beta,\alpha y+\beta x$ and the restriction to $V\times V$ still gives $\mu$. Eliminate the $1+n$ lower output coordinates by the same pivot operation, which leaves this restriction unchanged. At least $s$ terms remain since the slices span $W$. At equality the remaining input products on $V\times V$ form a basis of $W$ and hence are proportional to squares by symmetry.

Write $Y=\{[\ell]\in\mathbb P V^*: \ell^2\in W\}$ with its inverse-image scheme structure. Let $\mathcal B$ be the open in $Y^s$ of ordered power bases, requiring also that the first $n$ lines form a basis of $V^*$. A power basis can always be reordered this way since the common radical is zero. Fix a frame and work on its normalization opens. For each $i$ choose a functional on $V^*$ normalizing $\ell_i$ to value one. Write
$$
       \mu=\sum_i \ell_i\otimes\ell_i\otimes F_i,\qquad
       F_i\in Z,\qquad M_i\in Z^*\ \text{dual to }F_i.
$$
Here the $F_i$ form a basis, and the $M_i$ are the corresponding squares in $W$. Use $e_i$ for the basis of $V$ dual to $\ell_i$ for $i\le n$, and $\mathbf 1$ for the unit of $A$.

We will exhibit an open of the unrestricted algorithm scheme isomorphic to the frame chart times open affine parameters. Assign labels to $s$ groups, with group $i$ of size $k_i+2$ where
$$
                k_1=3,\qquad k_i=2\ (2\le i\le n),\qquad
                         k_i=1\ (n<i\le s).
$$
There are $r$ terms. Use group-local nodes $b_t$, with $b_1=0$, and all nodes distinct within each group. The other nodes vary freely. Take $\gamma=1$ in each group $i\le n$ and an arbitrary unit $\gamma$ independently in each group $i>n$. Choose the remaining coefficients freely in two quadratics per group as follows.
$$
               a_L(b)=\gamma b^2+u_L b+v_L,\qquad
               a_R(b)=\gamma b^2+u_R b+v_R.
$$
Group indices on their coefficients are suppressed. We take the input factors of term $t$ in group $i$ to be
$$
    M_i+D_i^L+b_t\ell_i+a_L(b_t)\alpha,\qquad
    M_i+D_i^R+\gamma b_t\ell_i+a_R(b_t)\beta,                       \tag{1}
$$
where $\alpha,\beta$ denote the unit-coordinate functionals in the two inputs, and $D_i^L,D_i^R\in V^*$. Call the output vector $w_t\in A$. In each group write $[f]=\sum_t f(b_t)w_t$. Impose
$$
 [1]=[b]=0,\qquad [b^2]=F_i/\gamma,\qquad
 G_i^L=\gamma[b a_L],\quad G_i^R=[b a_R],\quad H_i=[a_La_R].
$$
Thus $G_i^R-G_i^L/\gamma=(u_R-u_L)F_i/\gamma$.

For $i\le n$ prescribe $G_i^L=e_i+g_i$ with $g_i\in Z$ free. In groups of size three or four the moments specified so far uniquely determine the outputs by Vandermonde inversion. Indeed the functions $1,b,b^2$ and also $b a_L$ when needed have consecutive degrees with leading coefficient one. Thus $H_i$ for $i>1$ is determined and lies in $V\oplus Z$. Set
$$
                  H_1=\mathbf 1-\sum_{i>1}H_i .
$$
This fixes the last moment of group 1 by the same inversion in degree four. The outputs in group $i$ span a space $U_i$ of dimension $k_i$, generated by $F_i$, also $G_i^L$ if $i\le n$, and also $H_1$ if $i=1$. These spaces sum directly to $A$. The only relations among the outputs inside one group are the two generated by $1,b$. Every output vector is nonzero since no coordinate vector is in that span.

It remains to determine $D$. The equations for the inputs $x\beta$ and $\alpha y$ are
$$
 \sum_i(D_i^L\otimes F_i+\ell_i\otimes G_i^R)=\iota_V,\qquad
 \sum_i(D_i^R\otimes F_i+\ell_i\otimes G_i^L)=\iota_V,          \tag{2}
$$
where $\iota_V:V\to A$ is the inclusion. Both hold already modulo $Z$, so determine the $D$ uniquely. Expansion now gives precisely multiplication. The $Z$ input against a radical input vanishes by the two relations, against a unit it gives the identity since $[a_L]=[a_R]=F_i$, and the two $V$ inputs give $\mu$. Equation (2) and the sum of the $H_i$ give the rest. Taking all $\gamma=1$ and equal left and right quadratics makes the list symmetric.

## 2. Rigidity of the socle directions

We check that near every displayed algorithm **all** solutions take this form. The argument takes place in the local ring of the algorithm scheme at the point. Equivalently one can use these local arguments at arbitrary geometric points of the displayed family. Work with representatives of the two projective input directions and absorb the remaining scale into the output vectors.

In each input separately take the $Z^*$ directions of the first terms of the groups as a basis, with any fixed affine normalizations near the point. Normalize every factor in group $i$ to have $i$th coordinate one in that basis. Its other coordinates vanish at the given point, and are identically zero for the first term of each group. Let $I$ be the ideal generated by those off-diagonal entries and $\mathfrak m$ the maximal ideal. We prove $I=0$ by working modulo $\mathfrak m I$. For the residue calculation choose initial normalizations equal to $M_i$ at the point.

For distinct $i,j$ let $c_t$ be the left coordinate along $i$ of terms of group $j$, and $d_t$ the right coordinate along $j$ of terms of group $i$. The coefficient in the two socle slots $i,j$ vanishes. Only these groups contribute modulo $\mathfrak m I$, giving
$$
                 \sum_{t\in j}c_t w_t+\sum_{t\in i}d_t w_t=0
                        \quad\text{in }(I/\mathfrak m I)\otimes A_{\rm res}.
$$
Here and in this calculation $w_t$ denotes the residual output, and tensor products in this equation are over the residue field. The two groups are independent and their only relations are generated by $1,b$. The first coordinates $c_1,d_1$ are zero, hence $c_t=\lambda_{ji}b_t$, $d_t=\lambda'_{ij}b_t$ with coefficients in $I/\mathfrak m I$.

Now use the left socle input $i$ against the right $V$ input. Project the output modulo the span of $k_i$ independent output vectors in group $i$, using a free complement. The other two vectors in the group have projected images $O(\mathfrak m)$, where $O(J)$ denotes membership in the indicated ideal times the free module. The diagonal socle equation gives $\sum_{t\in i}w_t=O(I^2)$ since all other groups have two off-diagonal factors. The mixed equation against $V$ gives $\sum_{t\in i} w_t\otimes v_t=O(I)$ where $v_t$ are the actual right $V^*$ parts. Apply a functional taking value one on the residual $\ell_i$. The two resulting coefficient rows on the two omitted labels are independent modulo $\mathfrak m$ since their nodes are distinct. Hence both projected outputs are in fact $O(I)$.

Consequently modulo $\mathfrak m I$ the projected contribution from group $i$ is a multiple of the residual $\ell_i$, since the constant part $D_i^R$ disappears by the diagonal equation. The projected contributions of all groups $j\ne i$ are
$$
                 \sum_{j\ne i}\lambda_{ji} F_j\otimes \ell_j
                           \pmod{U_i},
$$
by the first three moments, including the factor $\gamma$ in the right $V^*$ part. Quotienting also by $\ell_i$ in the covector slot forces every $\lambda_{ji}$ to vanish. Indeed the $F_j$ are independent modulo $U_i$ and the lines $\ell_j$ are distinct. Interchanging the two inputs gives $F_j/\gamma_j$ in place of $F_j$, and kills every $\lambda'$. Nakayama's lemma proves $I=0$. In particular the calculation controls nilpotent variations as well.

## 3. Recovery of all parameters

The $Z^*$ projections are now common within each group on either side. Use these possibly different left and right bases. The diagonal socle and mixed equations give two relations in each group, the all-ones relation and one more given by applying a functional to the right $V^*$ parts with distinct resulting values. Their coefficient rows have an invertible two-column minor and $k_i$ output vectors remain independent. Thus the outputs span a direct summand of rank $k_i$ and the indicated relations generate their entire kernel. These summands give a direct sum decomposition by the residue determinant.

The $V^*$ parts on both sides therefore have the form
$$
               D_i^L+c_t L_i,\qquad D_i^R+c_t N_i
$$
with common $c_t$, normalized provisionally by $c_1=0,c_2=1$. Here $L_i,N_i$ are differences between the second and first factors and are nonzero modulo the maximal ideal. Before final normalization the $V\times V$ tensor is consequently
$$
                  \mu=\sum_i L_i\otimes N_i\otimes [c^2].
$$
The third factors are independent by reduction. Contract against a dual family to see $L_i\otimes N_i$ belong to $W$. Symmetry makes $L_i,N_i$ proportional by a unit, by normalizing in a common affine chart. Their products form a basis of $W$ since this is so at the point. It follows in turn that the $[c^2]$ form a basis of $Z$.

The left socle against the right unit shows that the basis of $Z$ dual to the present left $Z^*$ basis has its $i$th vector in the output span of group $i$. The same holds for the other side. Since the group spans sum directly and $Z$ has a basis consisting of the $[c^2]$, each intersection with $Z$ is exactly the corresponding line. Thus the projected directions in both input slots are the dual lines of this same basis of $Z$.

Choose $\ell_i$ in the normalized line of $L_i$ and hence the basis $F_i$ determined by $\mu$. Normalize every input projection to $M_i$, dual to $F_i$. These changes of representative are constant within each group on each side. Taking the first $V^*$ part on either side as origin, the left parts define nodes $b_t$ by their differences along $\ell_i$, and the right differences are $\gamma b_t\ell_i$ for one unit $\gamma$ per group. The nodes have pairwise unit differences near the point. With this normalization
$$
         [1]=[b]=0,\quad \gamma[b^2]=F_i,\qquad [a_L]=[a_R]=F_i,
$$
where $a_L,a_R$ here initially denote just the arrays of scalar parts. Thus $a_L-\gamma b^2$ and $a_R-\gamma b^2$ are relations and so are affine in $b$. This recovers the two prescribed quadratics uniquely.

Equations (2) hold with the moments defined in §1. For groups $i>n$ all moments lie in $Z$ since $k_i=1$. Projecting (2) modulo $Z$ and using the first $n$ lines as a basis gives $G_i^R\equiv G_i^L\equiv e_i$ for $i\le n$. But $G_i^L\equiv\gamma G_i^R$, forcing $\gamma=1$ in these groups. The remaining parameters $g_i$ are now read off. The unit against itself gives $\sum H_i=\mathbf 1$. All other equations and variables have been accounted for by the unique Vandermonde and linear solutions of §1.

These inverse operations use only regular functions on determinant opens. The vanishing proved in the local rings in §2 holds on neighborhoods since there are finitely many entries. Hence the charts are product charts after restriction to opens. The symmetric condition, in the normalized factors (1), is exactly $\gamma=1$ and equality of the two pairs of linear and constant coefficients in each group. Necessity follows by comparing normalized factors at distinct nodes. Sufficiency follows also for the $D$ from (2). This removes $s-n+2s$ free coordinates.

## 4. From affine schemes to multiplication

Use [the smooth boundary construction, §1](../WaringAndCurveArithmetic/Waring41.md) with exponent two and input $P$, writing $V^*$ for its space of linear forms. Recall its conclusions. The inverse-image scheme $Y$ has an open isomorphic to $P$ times a torus and affine space. The powers outside this open lie in a hyperplane $W_0$ of $W$ with a basis of squares of smooth rational boundary points. The directions on that boundary span $V^*$, so $W$ has zero common radical. The smooth points used to span $W_0$ can be taken on rational opens. Indeed on each single zero-block locus in that construction one solves for one slack variable per equation with a nonzero coefficient, and on the indicated general open this locus agrees locally with $Y$.

Any power basis has to include a line from the displayed open. Conversely given $p\in P(K)$, lift using any rational values of the torus and free coordinates and adjoin this line to the boundary basis. Reorder as in §1. The frame chart around the result is an open in the product of the input with a torus and rational smooth factors. Choose nodes and coefficients as in §1 with equal left and right factors. Sections 1–3 prove Theorem 1, including the simultaneous assertion on completions. This gives more than the reconstruction of a witness from a minimum algorithm. It describes all infinitesimal deformations at the specified algorithm, with the algebra held fixed.

**Component consequence.** For every integral affine variety over $k$, both schemes of shortest multiplication algorithms for one algebra have an irreducible component stably birational over $k$ to that variety. In fact a dense open of the variety times an affine space, after further open restriction, occurs in each case. To see this, use the rational boundary opens just described, fix the normalization and ordering near the generic input point and use the product parameters in §1. These give nonempty integral opens in both algorithm schemes, so their closures are irreducible components and their function fields are purely transcendental extensions of the prescribed field. This works even without a rational point on the input variety. In this case minimum refers to geometric rank. Taking instead the product of the input with $\operatorname{Spec}k[z]/(z^a)$ for $a\ge2$ gives components with generic local ring $L[z]/(z^a)$ for such a function field $L$, by the same open description.

## 5. Known optimum and an arithmetic application

Let $\mathcal U$ in either algorithm scheme be the union of the opens of §§1–3, over the indicated orderings and normalization charts. These are opens since at any point in the parameter construction the first projections and the indicated output minors are invertible, §2 makes the off-diagonal entries vanish on a neighborhood, and the regular inverse of §3 then reconstructs the parameters there. The same argument applies after scalar extension, or one may take normalizing functionals defined over the infinite ground field that are nonzero at the given geometric point. For every $K/k$,
$$
         \mathcal U\text{ has a smooth }K\text{-point}
                \quad\Longleftrightarrow\quad
               P\text{ has a smooth }K\text{-point}.
$$
For the forward direction, each chart projects to a power frame. At least one line belongs to the open over $P$. The projection to $P$ there admits a local section through the point by freezing the other entries and free coordinates, shrinking to keep all determinants invertible. Smoothness descends to this pointed retract by the infinitesimal lifting criterion. The converse follows from Theorem 1.

Use now the affine test with smooth fibres from [the elliptic smooth-list problem, §§1–2](../ShortestListsAndSmoothPoints/Smooth42.md), including its disjoint thickened rational point. For each integer parameter the algebra has a known minimum $r$ over $\mathbb Q$ and a rational symmetric optimum as in §1. The predicate of a smooth shortest algorithm **in $\mathcal U$** over $\mathbb Q(E)$, $E:y^2=x^3+x$, is computably enumerable complete for both models. Over every completion at a nontrivial absolute value it always holds. On negative inputs every rational point of these opens over $\mathbb Q(E)$ has the prescribed truncated polynomial ring as a retract of its completed local ring by the same local section. The format and cost stay fixed. Only one multiplication table entry need vary, since in [the parameter construction, §5](../WaringAndCurveArithmetic/Waring41.md) just one square coefficient changes in a single basis quadric of $W$, hence just one output coefficient in the product of one degree-one basis vector with itself.

The scope of the arithmetic assertion is the displayed opens. The chart argument does not exclude other components of the full algorithm scheme. The rank equivalence in Theorem 1 applies without any chart restriction.
