# Ordinary powers of high embedding ideals in fixed degree

**Theorem.** Fix integers $s\ge1$ and $d\ge2s$. Let $X$ be smooth and projective over a field and $L$ ample. For the complete embedding by $B=L^m$ with $m$ sufficiently large depending on $s,d$, write $V=H^0(X,B)$ and $I\subset\operatorname{Sym} V$ for the homogeneous ideal. Then
$$
 H^0(\mathbb P(V^*),\mathcal I_X^s(d))
     =(I^s)_d=(I_2)^s\operatorname{Sym}^{d-2s}V .
\tag{1}
$$
For an integral $X$ this identifies ordinary and symbolic powers in degree $d$. The characteristic is arbitrary.

There is also a relative assertion. For a smooth projective family over a Noetherian local ring with a relatively very ample $L$, the quotient
$$
 \operatorname{Sym}^d V\big/\big((I_2)^s\operatorname{Sym}^{d-2s}V\big)
\tag{2}
$$
is finite free and commutes with base change for all sufficiently large $m$, with the same convention on the fixed integers. Here $I_2$ is the kernel of multiplication into $H^0(X,B^2)$.

The key numerical feature of $d\ge2s$ is that a product of $s-1$ pair relations leaves at least two spare slots. These permit the integral splitting used in the [degree-four calculation](EmbeddingSquare.md) to operate independently on every pair. We give the proof because polarization by ordered directions alone can lose information in positive characteristic.

## 1. A calculation with monomials

Work over any commutative ring $C$. Introduce variables $t_a$ indexed by $a\in\mathbb N^r$, all of degree one and multidegree $a$. Write $Q$ for the ideal of pair relations
$$
                  q(a,b)=t_a t_b-t_{a+b}t_0 .
$$
Differences of any two pairs with equal total index belong to $Q$. Consider degree $D$ and multidegree $\alpha$. For $D\ge 2h$, the quotient by $Q^h$ in that component is free and injects under the substitution
$$
 t_a\longmapsto x^a+Z_a,\qquad
 Z_0=Z_{e_i}=0,\qquad\text{discard terms of total }Z\text{-degree}\ge h .
\tag{3}
$$
Here $e_i$ are the coordinate vectors and all other $Z_a$ are independent.

We prove this on the layers $Q^j/Q^{j+1}$ for $0\le j<h$. At $j=0$ all monomials agree after reducing pairs and the image is $x^\alpha$. For $j>0$, a product of $j$ pair relations times any residual monomial depends only on the residual multidegree, since changes by a pair relation give zero. There are $D-2j\ge2$ residual slots.

Freeze all but one of the $j$ relations. Denote by $g(a,b)$ the class obtained by using $q(a,b)$ there and filling the residual slots to the required multidegree. The permissible $a+b$ are precisely those below the remaining coordinate budget. We have symmetry, $g(a,0)=0$ and
$$
             g(a,b)+g(a+b,c)=g(b,c)+g(a,b+c).
$$
Indeed multiply out
$$
 q(a,b)t_c+q(a+b,c)t_0=q(b,c)t_a+q(a,b+c)t_0
$$
and put the balance in a spare slot. Define $H(0)=0$, $H(a+e)=H(a)-g(a,e)$ for unit steps $e$. The identity makes adjacent steps interchangeable and gives $g(a,b)=H(a)+H(b)-H(a+b)$ by induction on $|b|$.

Apply this expansion successively to each relation. More explicitly, the operation $H(u)$ on a given pair is a negative sum of terms $q(v,e)$ along a chosen unit path to $u$, with $v+e\le u$ and the unused index put into the residual monomial. On different pairs these operations commute because only the total leftover index matters. The resulting generators are indexed by multisets $u_1,\ldots,u_j$ with $|u_i|\ge2$ and $\sum u_i\le\alpha$. Their leading images under (3) are exactly
$$
                  x^{\alpha-\sum u_i}\prod_i Z_{u_i}.
$$
Indeed the degree-one part for $q(v,e)$ is $x^eZ_v-Z_{v+e}$ and the sum with the residual factors telescopes. Distinct multisets give independent monomials. This proves freeness on each layer and injectivity there in the indicated degree. Choosing lifts of the layer bases proves both assertions about (3).

## 2. A quotient on a product

Choose a very ample power $A=L^a$ and use the associated fixed embedding. For the relative assertion take $A=L$ with its given projective embedding. On $X^d$ let $K_s$ be the sum of products
$$
                 \prod_{\nu=1}^s I_{i_\nu j_\nu}
$$
over all matchings of $s$ disjoint pairs, using the pair diagonal ideals. Multiply the $d$ linear forms of the fixed embedding to get a finite map $\pi:X^d\to P$ into a projective space, as in the [degree-four calculation](EmbeddingSquare.md). For any line bundle $M$ put
$$
 \mathcal E=\left(\pi_*\big(M^{\boxtimes d}\otimes
                       (\mathcal O_{X^d}/K_s)\big)\right)_{\mathfrak S_d}.
\tag{4}
$$
Coinvariants mean quotient by the differences with permutations. We claim that $\mathcal E$ is flat over the base.

Use the completed local description for finite maps in §1 of the degree-four calculation. One may pass to a complete faithfully flat local extension splitting the chosen closed point and all ordered tuples over it, then compute at one tuple with coinvariants by its stabilizer. Use the same formal coordinates and local line frame for all occurrences of the same point. If the largest multiplicity is at most $d-s$, there are $s$ disjoint pairs of distinct points, so $K_s$ is the unit ideal there. Indeed, if the largest multiplicity exceeds $d/2$ match every outside point to that group. Otherwise put equal entries consecutively and pair slot $i$ with $i+\lfloor d/2\rfloor$ for $1\le i\le\lfloor d/2\rfloor$.

Otherwise write $D=d-\ell$ for the largest multiplicity, with $0\le\ell<s$. Call these $D$ slots the main group. Locally $K_s$ is exactly the ideal of matchings of $h=s-\ell$ pairs in the main group. Every matching has at least this many internal pairs. Conversely any such internal matching extends by matching all outside slots to unused main slots, since $D-2h\ge\ell$. The added factors are units.

The stabilizer independently permutes the main slots and each other equal-point group. In formal coordinates on the main group, monomials modulo permutations in total multidegree $\alpha$ correspond to degree $D$ monomials $\prod t_{a_i}$ in §1. The images of the matching products are precisely $(Q^h)_{D,\alpha}$. Indeed on each pair the diagonal ideal consists in each multidegree of sums of monomial differences, and all pairs are disjoint. Since $D\ge2h$, §1 gives a free module in each multidegree. The outside factors merely identify monomials in the same permutation orbit. These calculations pass to formal power series by products over multidegrees, since the defining matching ideals have finite homogeneous generators and the permutation differences preserve multidegrees. Products of free modules over a Noetherian ring are flat, as seen by testing finitely presented ideals. This proves the claim.

Write $m=aq+r$ with $0\le r<a$ and take $M=L^r$. Twisting by $\mathcal O_P(q)$ replaces $M$ by $B$ in (4). The fixed presentation by permutation differences and matching ideals gives the corresponding cokernel on sections for all large $q$ by Serre vanishing on the kernel and image of the presentation. As in §3 of the degree-four calculation, a matching ideal is the exterior product of $s$ diagonal ideals and $d-2s$ structure sheaves after reordering. Its sections after twisting are the tensor product of $s$ copies of the kernel of $V\otimes V\to H^0(X,B^2)$ and the remaining copies of $V$. This follows by flatness and the product formula, since the individual twisted factors have no higher cohomology for large $q$. Passing to the permutation quotient gives precisely (2). The flatness claim and cohomology and base change therefore prove the relative assertion, including base change of the multiplication kernel by high-degree surjectivity. The section identification holds also over a field in every residue class of $m$.

## 3. Detecting classes by repeated-point restrictions

Work now over an algebraically closed field, which suffices for (1). For $0\le j<s$ restrict a tensor in $d$ slots to $j$ separate direction slots and a common point $y$ in all remaining slots. Sum over all subsets of $j$ slots used as directions, in increasing order within the subset, taking coinvariants in the direction slots. This defines a morphism from $\mathcal E$ to
$$
 \left((\tau_j)_*
       (M^{\boxtimes j}\boxtimes M^{d-j})\right)_{\mathfrak S_j},
 \qquad \tau_j(x_1,\ldots,x_j,y)=\pi(x_1,\ldots,x_j,y,\ldots,y).
\tag{5}
$$
It respects permutations and kills each matching product, since some pair has both its entries at $y$. The convention for $j=0$ is restriction to the full diagonal.

These maps together are injective. Check at completed stalks as in §2. At a tuple with $\ell$ outside slots the repeated point is forced to be the main one since $d-j>d/2$. In a nonzero restriction all $\ell$ outside slots must be among the directions. For $j=\ell+t$ there remain $t$ directions from the main group. The outside monomials are carried unchanged modulo their stabilizer. On the main group a monomial of row indices $a_1,\ldots,a_D$ contributes precisely the sum over $t$-subsets of the corresponding direction monomials, unordered, times the monomial of the remaining indices at $y$. Indeed one can represent an element of the source coinvariants by a section supported at a single ordered tuple in the completed finite direct image. There is exactly one choice of the full set of outside slots. Passing to coinvariants in the target identifies orderings without any extra factorial.

In these coordinates the result is the degree-$t$ part of $\prod_i(x^{a_i}+Z_{a_i})$, using $x$ for the common point and $Z_a$ for a direction monomial with index $a$. Even discarding every direction of index zero or a unit vector leaves an injective collection by (3), since $0\le t<h$. This proves injectivity.

Finally, a polynomial of degree $d$ vanishing to order at least $s$ along $X$ has zero image under every map (5) after twisting. Indeed the coefficient of $z^j$ in the polynomial evaluated at $y+z w$ on the affine cone is zero for $j<s$ at every nonzero lift $y$ of a point of $X$, for arbitrary ambient direction $w$. This follows from local membership in the ideal power. The coefficients form the zero section in $\operatorname{Sym}^j V\otimes H^0(X,B^{d-j})$ by reducedness. Their images on replacing the symmetric direction factors by sections on the separate slots modulo permutations are exactly (5) on global sections, by expansion of a product of linear forms. Thus the class of the polynomial in (2) is zero by injectivity. The opposite inclusions in (1) follow from multiplication. For integral $X$, vanishing to order $s$ on the smooth punctured cone agrees with symbolic vanishing, since the successive conormal powers are locally free there. This finishes the proof. $\square$
