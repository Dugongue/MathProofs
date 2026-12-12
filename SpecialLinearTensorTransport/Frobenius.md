# Frobenius multiplication tensors and the diagonal pieces of the radical filtration

Fix a finite field $k=\mathbb F_q$. Write a cube as a bilinear map $T:X\times Y\to Z$ and compare by $hT(x,y)=T'(fx,gy)$. Consider raw cubes equivalent under three independent basis changes to the multiplication of a finite-dimensional **commutative Frobenius algebra** over $k$. Here we mean a commutative associative algebra with identity admitting a linear functional $\lambda$ such that $(x,y)\mapsto\lambda(xy)$ is a perfect pairing. Equivalently each local factor has one-dimensional socle over its residue field. No algebra coordinates, local factors, field identifications or functional need be supplied.

**Theorem.** In characteristic two there is a deterministic polynomial-time reduction to ordinary TI decision over the same field for finding the full set of comparison determinant triples on this class. The target is arbitrary. In odd characteristic the same holds if the diagonal spaces $E_{ii}$ defined below each have dimension $O(\log N)$ **over the corresponding residue field**, where $N$ is the side length. There is no limit on the number of such spaces, their combined dimension, or the degrees of the residue fields. More generally the cost in odd characteristic is $2^{O(b)}\operatorname{poly}(N)$ with $b$ the maximum such dimension.

This gives a positive case for [Chen et al., Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5) close to the [minimum border rank restriction](Smooth.md). There the many independent socle directions are essential to the construction. The positive result here does not require smoothability. In particular a commutative local multiplication tensor has an invertible contraction in the output dual exactly when its algebra is Frobenius, directly by the definition. Each of the other two modes already admits one by the identity.

For a local factor $A$ write $J$ for its maximal ideal, $F=A/J$ and $J^0=A$. Use
$$
 B_{ij}=J^i\cap\operatorname{Ann}(J^{j+1}),\qquad
 E_{ij}=B_{ij}/(B_{i+1,j}+B_{i,j-1})\qquad(i,j\ge0)
$$
with $B_{i,-1}=0$.
This is the double filtration underlying the symmetric decomposition of a local Artinian Gorenstein algebra. See [Iarrobino and Macias Marques](https://arxiv.org/abs/2112.14664). For related uses of filtrations in the December tensor work see [OpenAI, *Adelic comparison for tensors and Hodge filtrations*](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Adelic-comparison-for-tensors-and-Hodge-filtrations-December-11-2026/paper.pdf). Here the needed identity is an exact determinant calculation over finite fields.

## 1. Recovering the algebra from the raw entries

Compute the centroid by linear equations
$$
   T(ax,y)=T(x,by)=cT(x,y),\qquad
    (a,b,c)\in\operatorname{End}(X)\times\operatorname{End}(Y)\times\operatorname{End}(Z).
$$
On a multiplication tensor, inserting the identity in each position shows that all three are multiplication by a common element. Thus the centroid under componentwise composition is the algebra itself. On an arbitrary input require this to be a commutative unital algebra of dimension $N$, with the three actions giving its unital modules.

We detail the elementary finite-algebra computations. Decompose the algebra by finding the fixed space of $x\mapsto x^q$. In a finite commutative algebra this fixed space is a product of copies of $k$, one per local factor. Indeed the algebra is a product of local Artinian algebras by the Chinese remainder theorem applied to high powers of its maximal ideals. In each local factor the fixed elements reduce to $k$ and no nonzero nilpotent is fixed. For each fixed basis element split by all its possible scalar values using the idempotents $1-(x-c)^{q-1}$ for $c\in k$. Refine one element at a time, retaining only nonzero products. This recovers the individual factors. On each factor $J$ is the kernel of $x\mapsto x^{q^a}$ for $q^a\ge N$, since $J^N=0$ and Frobenius is injective on the residue.

On each factor of each input module require its quotient by $J$ times that module to have dimension one over $F$. Lift any generator of the quotient. This generates the module by iterating the equality modulo $J$ until the ideal power is zero. Summing the chosen generators gives a surjection from the centroid to the module, hence an isomorphism by dimension. Choose such generators $x_0,y_0$ for $X,Y$ and use $T(x_0,y_0)$ for $Z$, requiring it to generate as well. Check the resulting multiplication coordinates directly. This test passes on every promised tensor. The three coordinate changes are recorded to correct the determinants at the end.

In a local factor the socle is $S=\operatorname{Ann}J$. It is one-dimensional over $F$ exactly in the Frobenius case. Indeed for a perfect product pairing $S$ is the orthogonal complement of $J$, by testing also against all multiples of elements of $J$. Conversely, every nonzero ideal meets $S$ nontrivially by multiplying by the last power of $J$ giving a nonzero product. Thus if $S$ is a simple module, any $k$-linear functional nonzero on it has perfect product pairing. Test this condition and compute the layers by linear algebra. A target failing required tests cannot compare to a passing source since the centroid and its actions transport. Side length zero can be handled separately.

## 2. Local isomorphisms

Take two local factors $A,A'$ with the same dimension and residue degree $d$. A unital algebra isomorphism $\phi$ induces a residue isomorphism $\sigma:F\to F'$. Try each of the $d$ choices. They can be found deterministically without enumerating the field.

Indeed for each prime power $p^a$ exactly dividing $d$, choose in the fixed space of the $p^a$th iterate of the $q$-Frobenius an element not fixed by its $p^{a-1}$th iterate. These are ordinary linear tests. The sum of the chosen elements has degree $d$, since for each $p$ the $(d/p)$th iterate moves the corresponding term and fixes all others.
For $d=1$ use the identity on $k$. Otherwise compute the minimal polynomial of this generator by linear dependence of powers. The quotient of $F'[x]$ by the polynomial is a split product since the polynomial splits with distinct roots in $F'$. The decomposition just described over $k$ gives all the roots by restricting $x$ to each factor and using the embedded $F'$. Each root gives one residue map.

Fix $\sigma$. On the socle lines choose $F,F'$ bases $s,s'$ and write $\phi(s)=u s'$ with $u\in F'^\times$. Each $E_{ij}$ is an $F$-space since $JB_{ij}\subseteq B_{i+1,j}$. The $E_{ij}$ together give the successive quotients of an invariant filtration. Indeed filter $J^i/J^{i+1}$ by the images of $B_{ij}$ in increasing $j$. The kernel when passing from $B_{ij}$ to its new quotient is precisely the stated denominator.

Multiplication gives a perfect pairing
$$
                       E_{ij}\times E_{ji}\longrightarrow S .
                       \tag{1}
$$
For representatives $x\in B_{ij},\, y\in B_{ji}$ the product is killed by $J$ since $xJ^{j+1}=0$. Both denominators give zero. To verify perfection take the product pairing from a Frobenius functional. The orthogonal of any ideal is its annihilator, since an ideal in the kernel of the functional is zero. Thus
$$
 B_{ji}^{\perp}=\operatorname{Ann}(J^j)+J^{i+1},
 \qquad
 B_{ij}\cap B_{ji}^{\perp}=B_{i,j-1}+B_{i+1,j}.
$$
For the second identity decompose a vector in the intersection as a sum in the two terms of the orthogonal. The first summand must also be in $J^i$ and the second must annihilate $J^{j+1}$. Exchanging the indices proves both radicals vanish. The pairing in (1) is residue-bilinear and so is perfect over $F$.

Choose residue bases of the layers, in the same filtration order at the two ends. Write $r_{ij}=\dim_F E_{ij}$ and let $M_{ij}$ denote the matrix of the induced semilinear map in these coordinates, acting by $v\mapsto M_{ij}\sigma(v)$. Write $P_{ij}$ for the pairing matrix in (1) relative to $s$. Require matching layer dimensions on the target. Then
$$
               M_{ij}^t P'_{ij} M_{ji}=u\,\sigma(P_{ij}).
               \tag{2}
$$
Put $D=\prod_{ij}\det M_{ij}$. With the original chosen $k$-bases of $A,A'$ one has
$$
                \det_k\phi = c_\sigma\,\operatorname{Norm}_{F'/k}(D).
                \tag{3}
$$
Here $c_\sigma$ is computed by lifting the layer bases, expanded using fixed $k$-bases of the residue fields, and taking the determinant of the $k$-map given by $\sigma$ on all layer coordinates with identity matrices. Indeed adapted bases make the actual map triangular in the layers. A residue-linear matrix contributes the norm of its determinant, as follows from elementary elimination and the norm of a single multiplication. This proves (3) with the actual change-of-basis factors included.

For $i<j$, equation (2) computes the product of the two determinants as
$$
           u^{r_{ij}}\,\sigma(\det P_{ij})/\det P'_{ij}.
$$
For $i=j$ it computes the **square** of the individual determinant by the same formula. Thus in every characteristic the norm of $D^2$ is a known constant times a known power of the norm of $u$. In characteristic two this determines the entire determinant in (3), since squaring in $k^\times$ is bijective. In odd characteristic the only remaining factors are the determinants of the $M_{ii}$ themselves.

## 3. Testing norms without enumerating elements of an extension

All the needed conditions are compiled together with algebra multiplication as ordinary tensor-system isomorphism over $k$. Include the residue projection and pin the chosen $\sigma$ on a $k$-basis.
Include socle and layer spaces via inclusion and quotient arrows, with their residue actions as bilinear maps. All induced maps are forced by the algebra isomorphism.

For a pair of one-dimensional residue spaces with chosen bases, suppose the forced semilinear comparison has unknown multiplier $a\in F'^\times$. We can test any specified norm value $z\in k^\times$ as follows. Build the tensor power over the residue field of exponent
$$
                     1+q+\cdots+q^{d-1}
$$
by repeated squaring and binary multiplication. Each step on two lines includes the canonical product into the resulting line as a $k$-bilinear map. In chosen bases its multiplier is the product of the input multipliers since $\sigma$ preserves field multiplication. Only $O(d\log q)$ steps are required and all lines have $k$-dimension $d$. Mark the final unit basis vector at the source and $z$ times the corresponding basis vector at the target. This is exactly the required norm condition. No initial generator of a moving line is marked.

In characteristic two just apply this to $S$, trying all $q-1$ norm values and using (2) and (3). In odd characteristic also build the lines
$$
                  \bigwedge_F^{r_{ii}} E_{ii}
$$
for positive $r_{ii}$ by successive exterior multiplication by one vector over $F$, and likewise at the target. These bilinear arrows over $k$ force the induced semilinear maps since the products span. Each full list of powers uses $d2^{r_{ii}}$ coordinates over $k$. Multiply all the resulting top lines over the residue field to obtain one line with multiplier $\prod_i\det M_{ii}$. An empty product has multiplier one. Try the norm on this line together with the socle norm in a **single system** for each pair of values. This ensures simultaneous attainability. Equations (2) and (3) now give the exact determinant for that pair, retaining it exactly on a positive ordinary decision.

For clarity, these systems have polynomially many named arrows in the total constructed dimensions. Use the direct sum encoding of [Operators, Section 3](Operators.md), with distinct occurrence copies tied by identities and an indexing algebra whose primitive idempotents are fixed by a first vector and a shift. This yields a constant number of tensors of order at most three. [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4) then gives the stated cost with one ordinary TI decision per system. All calculations use only the base field in the oracle.

## 4. Combining local answers

An algebra isomorphism permutes primitive idempotents and restricts to local isomorphisms. Group the local factors at the two ends by isomorphism type, using the nonemptiness tests above also between factors on the same side. If multiplicities disagree reject. Choose any matching by type. Multiply the local determinant sets, correcting for reordering and bases of the local factors at the two ends. This gives precisely the set for isomorphisms respecting that matching.

To account for other matchings include in the determinant subgroup of the source a factor $(-1)^a$ whenever there are two isomorphic local factors of $k$-dimension $a$. Indeed interchange them via an isomorphism and its inverse. The block maps have cancelling determinants, leaving exactly this sign. Such interchanges generate every permutation by type, and composing with them reduces any comparison to the chosen matching. All operations on determinant sets are in $k^\times$.

Finally any three-map comparison of unital commutative multiplications is $(u\phi,v\phi,uv\phi)$ for units $u,v$ and an algebra isomorphism $\phi$, by evaluating on the two identities as in [Smooth, Section 4](Smooth.md). On a local factor $A_i$ with residue $F_i$ multiplication by a unit of residue $x$ has determinant
$$
                \operatorname{Norm}_{F_i/k}(x)^{\dim_k A_i/[F_i:k]} .
$$
Indeed every radical layer sees residue multiplication. The norm is onto, so the determinant subgroup $H\subseteq k^\times$ of multiplications by global units is generated by the corresponding power subgroups over all factors.

Thus for each algebra determinant $c$ take all triples $(ac,bc,abc)$ for $a,b\in H$ independently. Transport each triple by the recorded coordinate changes in Section 1. More explicitly if $P_X:A\to X$ and $P'_X:A'\to X'$ are the recorded maps, multiply the first entry by $\det P'_X/\det P_X$, and likewise on $Y,Z$. This gives exactly the claimed output. The algorithm only decides determinant attainability and does not require an ordinary TI witness.

For an example with large layers, take a local algebra graded over its residue field, generated in degree one with socle the entire top degree $s$ and no socle below it. Assume the top degree has dimension one. Then $J^i$ consists of the degrees at least $i$ and $\operatorname{Ann}(J^{j+1})=J^{s-j}$ for $0\le j\le s$. Indeed every homogeneous nonzero element multiplies nontrivially into the socle, by taking a complementary homogeneous part of a multiplier, and one can test the lowest nonzero degree in a sum. Consequently only $i+j=s$ contributes. For odd $s$ there are no diagonal terms at all, even when the two central layers are large. In odd characteristic and even $s$, a large central layer still presents the orientation problem.

