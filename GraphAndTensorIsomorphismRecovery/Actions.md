# Quotients, frames and permutation degrees

## Canonical forms through a normal subgroup

Suppose $N\triangleleft G$ acts on $X$, and $c$ chooses one representative of each $N$-orbit, taking values in $X$. No equivariance or splitting is needed for the **induced** quotient action on $Y=c(X)$. It is

$$
(gN)*y=c(gy).
$$

Normality makes this well-defined and gives the action law, since $c(gc(hy))=c(ghy)$. Two points of $X$ are $G$-equivalent exactly when their representatives lie in a common quotient orbit. A canonizer for this action composed with $c$ is a $G$-canonizer. If $c(x)=n_x x$ and a quotient transporter from $c(x)$ to $c(x')$ has lift $g$, choose $n$ taking $gc(x)$ to $c(x')$. The desired transporter is $n_{x'}^{-1}ngn_x$. The product formula for stabilizers is

$$
|G_x|=|N_x|\cdot |(G/N)_{c(x)}|.
$$

Indeed the projection has kernel $N_x$ and is onto the displayed stabilizer by adjustment inside $N$. A section need not exist, as the trivial action of a cyclic group of order four with its index-two subgroup shows. If $G=N\rtimes H$ and $c$ is $H$-equivariant, the quotient action is the ordinary $H$-action and $h\mapsto n_x^{-1}h n_x$ splits the sequence. An $H$-invariant cross-section meeting each $N$-orbit once guarantees this equivariance.

The compositions preserve deterministic or total unambiguous polynomial time when the indicated subroutines and group operations have that bound and all intermediate lengths are polynomial. Simulate in sequence and reject on any failed subcall. The unique successful prefix fixes the next input. For finer time bounds add the actual costs including lifts and group operations. Representing the quotient action explicitly can be the main difficulty.

For instance let two lower block triangular groups act on a marked matrix $B$ by $B\mapsto g_1 B g_2^t$ and on accompanying tensors by their prescribed representations. For matching block sizes and invertible leading principal block submatrices, block elimination using the two lower unitriangular radicals gives a unique block diagonal representative of the matrix. At the first pivot use left elimination $-B_{21}B_{11}^{-1}$ and right elimination $-B_{11}^{-1}B_{12}$ with the trailing blocks grouped together, then recurse on the Schur complement. Pivot invertibility follows by the leading determinant identities. Uniqueness follows at each step because zero cross blocks force the eliminating blocks, and hence the pair of radical transformations, uniquely. Transform every accompanying tensor too. The block diagonal section is Levi invariant, and the radical stabilizer is trivial. This reduces to the Levi problem in every characteristic and does not solve an arbitrary Levi orbit problem.

## Monomial equivalence over large explicit fields

We use colored finite relational structures of bounded arity. An ordered tuple is encoded by a tuple vertex of the appropriate color with private position vertices joining it to its entries, each position with its own color. This preserves repetitions. When tuples are sets of distinct records every isomorphism on the entries extends uniquely. For decision, replace colors by disjoint degree ranges using private leaves on all vertices, with at least two leaves each and a spacing greater than the original vertex count. Compress color labels jointly across the input pair. This gives ordinary graph isomorphism in polynomial time.

For independent monomial changes of three bases one may give each index a fiber labeled by the nonzero field elements with ordered pairs colored by their ratio. A fiber marker keeps the fibers distinct, with mode colors. A map is exactly a permutation of the indices in each mode with multiplication by a scalar on each fiber. For an entry $T_{ijk}\ne0$ insert the ordered triples of fiber elements with product $T_{ijk}$. Preservation says exactly that the entry transforms by the product of the three multipliers. This takes polynomial time in the dimensions and $q$, suitable for polynomially bounded $q$. For given signed bases use two-element fibers with colors $T_{ijk}/(abc)$ for all sign choices $a,b,c$, keeping the position order. This covers the signed permutation action, shared or independent, in odd characteristic. If only orthogonal lines of square norm are given, obtaining unit bases also requires normalization. Below we remove this issue.

For a simultaneous monomial action given a nonzero anchor vector in the sense that **every** coordinate is nonzero, scale it to all ones and transform the tensor with it. Only a permutation remains. The following case needs no such anchor.

### Diagonal normalization without a root oracle

**Theorem.** For fixed order $r$, equivalence under the same monomial matrix in every mode, when every pure diagonal entry is nonzero, reduces deterministically to GI in time polynomial in the dimensions and $\log q$. No congruence restriction on $q$ is required. The same proof applies to an accompanying nonzero scalar tag $d_i$ at each index which transforms by the $r$th power of the multiplier. The tensor entries themselves may then be arbitrary.

Use $d_i=T_{i\cdots i}$ in the diagonal case. In an algebraic closure choose $r$th roots $b_i$ of the tags, coherently for both inputs. Give index $i$ the color of the class of $d_i$ modulo $(K^\times)^r$, where $K=\mathbb F_q$ and equality of these colors is tested by the power $(q-1)/\gcd(r,q-1)$. We will choose the roots so that $b_j/b_i$ lies in $K$ whenever these colors agree. Define the normalized entries

$$
R_{i_1\ldots i_r}=T_{i_1\ldots i_r}/\prod_j b_{i_j}.
$$

A permissible permutation must preserve tag colors. At matched positions every possible multiplier is the ratio of the target root to the source root times an element of $\mu_r(K)$. Thus the remaining comparison on $R$ is just the monomial problem with the scalar group $\mu_r(K)$ of size at most $r$. Use the fiber construction, with the color $R_{i_1\ldots i_r}/\prod_j a_j$ on every ordered tuple of fiber labels $a_j$. Equivalently one may use the same fibers for every slot. It suffices to compute equality of colors, even when their values are formal.

Here are elementary details for constructing all the necessary formal products. Factor off from $m=q-1$ the prime powers $\ell^e$ with $\ell\mid r$. Separate these factors and the remaining coprime part in each nonzero input value by powering with the Chinese remainder idempotents modulo $m$. On the remaining part take the inverse exponent to $r$. No factorization of that remaining part is needed.

For each selected prime let $\ell^a$ be the largest order among the corresponding components of all entries and tags in the pair, determined by repeated $\ell$th powering. Choose one component $h$ attaining the maximum. By cyclicity all those components lie in the cyclic group $H$ of order $\ell^a$ generated by $h$, possibly trivial. Put $r=\ell^b c$ with $c$ coprime to $\ell$. Adjoin a formal generator $z$ to $H$ subject to $z^{\ell^b}=h$. Thus $z$ has order $\ell^{a+b}$. Store elements as $v z^i$ with $v\in H$ and $0\le i<\ell^b$. Products use carries into $H$. This group embeds over $H$ into the roots of unity in the algebraic closure by choosing a primitive root above $h$ (a primitive $\ell^b$th root when $a=0$). Its field-rational subgroup has order $\ell^{\min(e,a+b)}$. The roots of unity of interest are generated by $z^{\ell^{a+b-\min(b,e)}}$, so they are available as formal labels.

For a tag component $d$ first take its $c$th root $w$ inside $H$ by the inverse exponent. To take an $\ell$th root at a step with group generator $g$ of order $\ell^j$, use the following recursion. For $j=0$ or input one return one. Otherwise choose the unique $0\le i<\ell$ with $(w g^{-i})^{\ell^{j-1}}=1$. The residual belongs to $\langle g^\ell\rangle$, so recurse on that smaller group and multiply the result by $(g^{1/\ell})^i$ using the prescribed formal root. Repeating the procedure $b$ times along the formal tower gives an $\ell^b$th root. The work is polynomial in $\log q$ for fixed $r$.

If $a+b\le e$, all choices here are field-rational. Otherwise, when two tag components have quotient an $r$th power in the field, that quotient has a field-rational root. The formal group contains the whole field $\ell$-part in this case. If $b\le e$, every $\ell^b$th root of the quotient of the $c$th roots is then field-rational. If $b>e$, the two tag components must be identical and the deterministic procedure makes identical choices. This proves the required coherence. Zero entry colors are handled separately. Formal equality in the product of the groups is equality in the algebraic closure by coprime orders. This finishes the proof.

Taking quadratic tags given by inverse squared norms of frame representatives handles orthogonal frames of square norm in odd characteristic, without extracting their square roots. Indeed if an isometry sends $v_i$ to $\lambda_i v'_j$, then $B'(v'_j,v'_j)^{-1}=\lambda_i^2 B(v_i,v_i)^{-1}$. Use tag exponent two in the proof and the actual tensor arity in the tuple colors. The argument works independently for each mode.

### Unanchored independent modes with dense support

Here is a separate deterministic reduction in time polynomial in the dimensions and $\log q$. Assume fixed order at least two, with more than two thirds of each axis-parallel line nonzero. This suffices for independent monomial equivalence, without any diagonal or frame norms.

Record the support as a relation. Color each supported rectangle in a mode flattening by the cross ratio of its four entries (product of opposite corners divided by the product of the other two, in the indicated order). These records have bounded arity. Clearly the colors are unchanged by independent scalings. Suppose a permutation of the modes' index sets respects the data, and take the entrywise ratio $R$ of the matched tensors on the support. For indices $i,j$ in one mode, there exists a choice of all other indices for which both are supported, by the density bound averaged over the other indices. The value $R_i/R_j$ is independent of that choice by the rectangle records. For three indices there is a common choice as well, so these values satisfy the multiplicative triangle identities. They are therefore ratios of vertex labels in that mode. Divide $R$ by the product of all the resulting mode labels. The answer is constant along supported changes of one coordinate.

The support is connected by such changes. Use induction on the order. At order one the assertion is immediate. Each fixed-first-coordinate slice is connected by induction, and every pair of such slices has a common supported trailing tuple. Thus a path always exists. Absorb the resulting global constant into one mode. This proves sufficiency. The three actual support requirements in this proof (pair and triple overlap of parallel slices, and connectivity) are enough even without the density condition. On nonempty support with these properties the kernel of the index action in the monomial stabilizer consists exactly of the global scalar tuples of product one, by the same ratio argument.

## Permutation degree and its precise scope

For $d\ge3$, every nontrivial permutation action of $\mathrm{SL}_d(q)$ has degree at least $q^{d-1}$. Indeed the abelian subgroup $E$ of matrices with ones on the diagonal, arbitrary entries to the right of the first diagonal entry in row one and zero elsewhere off the diagonal, has order $Q=q^{d-1}$. Its nonidentity elements are conjugate by the lower-right $\mathrm{SL}_{d-1}(q)$, which is transitive on nonzero row vectors (extend a basis and adjust a spare vector for determinant). The normal closure of $E$ contains every elementary transvection by signed coordinate permutations, hence the entire group by elimination. No descent through the center is needed.

If $m$ points are acted on and $f$ points are fixed by any given nonidentity member of $E$, Burnside's lemma gives $m-f=Q(t-f)$ where $t$ counts $E$-orbits. This is positive by normal generation, so $m\ge Q$. It follows also for a faithful action of the projective quotient. In fact every nonabelian simple section $S$ of a subgroup of $S_m$ has a faithful action on at most $m$ letters. Take a subgroup of minimum order mapping onto $S$ inside the group defining the section, with kernel $D$. On any nonsingleton orbit the kernel is intransitive, since otherwise a point stabilizer would still map onto $S$. The action on the kernel orbits there is transitive, nontrivial and factors through $S$, hence faithful on $S$.

The bound gives a direct example with linear exponent on **concise indecomposable cubic tensors**. For $n\ge4$ take the algebra $B=K\oplus K^{n-1}$ with

$$
(a,x)(b,y)=(ab,ay+bx).
$$

Its multiplication tensor is concise by the unit. Its centroid on the two arguments and the output consists of simultaneous multiplications by one algebra element, by setting one argument at a time to the unit in $f(x)y=xg(y)=h(xy)$. On dual modes use transposes. Its only idempotents are zero and one, also after field extension, so the tensor is absolutely indecomposable. Every $A\in\mathrm{SL}_{n-1}(q)$ acts by the algebra automorphism $(a,x)\mapsto(a,Ax)$, giving a faithful subgroup of the special-linear tensor stabilizer (dual inverse actions on the two input modes). Therefore representing this stabilizer faithfully needs at least $q^{n-2}$ points. The tensor is also easy to describe and compare within this single family.

For matrix multiplication, the changes $(X,Y,Z)\mapsto (AXB^{-1},BYC^{-1},CZA^{-1})$ on the three arguments preserve $\operatorname{tr}(XYZ)$. The diagonal scalar kernel on parameter triples gives a central quotient. It does not justify separately dividing each parameter by its center. Restricting only $A$ to $\mathrm{SL}_d(q)$ and setting $B=C=I$ already embeds a copy of $\mathrm{SL}_d(q)$, which suffices for the degree bound. Neither argument limits arbitrary many-one reductions that are free to discard or change the symmetry group.

## Exact transfer to symplectic orders

Let $T$ be a concise tensor in $\bigotimes_i V_i$. Put it into the first half of every hyperbolic space $V_i\oplus V_i^*$ with its standard alternating form, including in characteristic two. In a symplectic transporter of two such embeddings the first halves must map to the first halves, because they are the mode supports. A symplectic matrix preserving that half has the unique form

$$
\begin{pmatrix}A&0\\0&A^{-t}\end{pmatrix}
\begin{pmatrix}I&S\\0&I\end{pmatrix},\qquad S^t=S,
$$

by multiplication with the form matrix. Hence the transporter projects onto the ordinary one, every fiber having size

$$
q^{\sum_i \dim(V_i)(\dim(V_i)+1)/2}.
$$

This proves the counting transfer required for amplification, which a decision equivalence alone would not imply. In particular any unambiguous estimate with the [coarse logarithmic accuracy for ordinary tensors](../IsomorphismOrdersAndOrbitCharacters/Tensor.md) on these hyperbolic images suffices for ordinary tensor comparison in $\mathsf{UP}\cap\mathsf{coUP}$, since the dimensions only double and the multiplier is known. The same holds for comparing widely separated orders at equal formats, since the multiplier cancels. The images here have proper supports in the symplectic spaces.
