# Every affine scheme as a smoothability section of local Gorenstein algebras of socle degree three

**Theorem (proposed proof).** Let $X$ be any affine scheme of finite type over $\mathbb C$. There exist a vector space $B$ with a fixed unit vector and an affine-linear subspace of its multiplication tables such that

* every table in the entire subspace is commutative, associative, unital, standard graded, local and Gorenstein, of Hilbert function $(1,n,n,1)$ for one $n$,
* the scheme-theoretic intersection with the reduced closure of the split algebra orbit is isomorphic to $X$.

In fact the algebras at all complex points of the intersection are isomorphic to one another. The section can also be taken in the space of cubic forms parametrizing these tables. This existence argument makes no assertion about efficient construction of the constants.

[Ganz, *NP-hardness of smoothability of finite algebras and equations of the smoothable locus*](https://hexagonmath.org/2612.05056v1) gives scheme-theoretic sections using local algebras with radical cube zero. Here the Gorenstein condition holds throughout the family. We use weighted configurations related to [Eisenbud and Popescu's treatment of self-association](https://arxiv.org/abs/math/9807127). For smoothability of apolar algebras of cubics in six variables see [Jelisiejew](https://arxiv.org/abs/1611.04345).

We identify the scheme pulled back from smoothability with a reduced variety of cubic moments. Its dimension is small enough to find a space of perturbations meeting it in one reduced point. A family of linear changes of variables turns this point into the graph of all quadratic and cubic monomials. Linear sections of the graph retain arbitrary nilpotents.

## 1. The cubic family and its smoothability scheme

Let $V$ have dimension $n\ge2$ and write $L=2n+2$. For a cubic $F\in\operatorname{Sym}^3 V^*$ use the same letter for its symmetric polarization, normalized by $F(x)=F(x,x,x)$. On
$$
 B=\mathbb C1\oplus V\oplus V^*\oplus\mathbb C z
$$
in degrees zero through three put
$$
 xy=F(x,y,-),\qquad x\alpha=\alpha(x)z
 \quad(x,y\in V,\ \alpha\in V^*).
$$
Use the indicated unit, commutativity, and zero for products above degree three. Symmetry gives associativity on triples from $V$, the only nontrivial check. The positive part is a nilpotent maximal ideal and taking the coefficient of $z$ gives a perfect product pairing. Thus this is a local Gorenstein algebra. If $F$ is concise, meaning that the contractions $F(x,-,-)$ depend injectively on $x$, the products of degree-one elements span $V^*$ by duality, giving the asserted standard grading and socle degree. The table map $\iota$ is an affine-linear embedding.

Write $\mathcal S$ for the reduced closure in the space of bilinear maps of the $\mathrm{GL}(B)$ orbit of coordinatewise multiplication. The ambient closure permits the unit to vary. On our family the unit is fixed. One can also use the closure with fixed unit, by the unit-preserving degeneration below and the inclusion of that closure in $\mathcal S$.

Define $Z$ as the reduced closure of the cubics
$$
 \sum_{j=1}^L w_j p_j^3,\qquad
 w_j\in\mathbb C^\times,\quad p_j\in V^*,\qquad
 \sum_j w_j=\sum_j w_j p_j=\sum_j w_j p_j^2=0,
 \tag{1}
$$
requiring the affine functions on the list to have rank $n+1$. We claim
$$
                          \iota^{-1}(\mathcal S)=Z
 \tag{2}
$$
as schemes, without taking a radical on the left.

### From moments to a degeneration

In $\mathbb C^L$ take the functional $\tau$ with coefficients $w_j$ and let $u(x)=(p_j(x))_j$. The space $H=\langle 1,u(V)\rangle$ is maximal isotropic for the perfect form $\tau(ab)$ by (1) and the rank condition. Choose elements $v(\alpha)$ linearly in $\alpha\in V^*$ with
$$
 \tau(v(\alpha))=0,\qquad \tau(u(x)v(\alpha))=\alpha(x).
$$
This is possible because the pairing identifies $\mathbb C^L/H$ with $H^*$. Choose $z'$ with $\tau(z')=1$. These choices give a basis in four groups $1,u,v,z'$. Use instead $1,t u,t^2 v,t^3 z'$ for $t\ne0$. The product of two $u$'s has zero $z'$ coefficient by (1), and its $v$ coordinates are exactly the contraction of the moment cubic, by pairing with $u$. The top coefficient of $u(x)v(\alpha)$ is $\alpha(x)$. All products have output degree at most the sum of the input degrees. The tables therefore extend to $t=0$, with precisely the law $\iota(F)$ there. This proves the inclusion from the reduced scheme $Z$ by closedness.

### Recovering moments over the scheme pullback

Near the tables in our family the unit varies regularly on $\mathcal S$. Indeed left multiplication by the fixed vector $1$ is invertible on an open neighborhood. Solving $1\cdot e=1$ gives the true unit on the split orbit there and hence everywhere on this reduced open by density. The same argument gives commutativity and associativity.

Over this open adjoin a functional $\tau$ killing $e$ for which $\tau(ab)$ is perfect, and ordered vectors $u_1,\ldots,u_n$ such that $e,u_1,\ldots,u_n$ form an isotropic frame. These choices give a smooth morphism. The functional is an open choice in a vector bundle. In $e^\perp/\langle e\rangle$ the form is nondegenerate, and the equations of an isotropic frame have surjective differential onto symmetric matrices by varying the frame in dual directions and dividing by two. The lifts to $e^\perp$ are free choices along $e$.

This enlarged scheme is reduced, and the inverse image of the split orbit is dense by openness of the smooth map. The regular cubic
$$
                     x\longmapsto\tau\big((\sum_i x_i u_i)^3\big)
$$
takes values in $Z$ on the split locus by (1), using split coordinates. The weights there are nonzero by perfectness. Hence this map factors through $Z$ scheme-theoretically on the entire enlarged scheme. Over $\iota^{-1}(\mathcal S)$ the fixed unit, top coefficient functional and original basis of $V$ give a section of the auxiliary choices, even over nonreduced bases. Its recovered cubic is the original cubic identically. This proves the other scheme inclusion in (2).

## 2. Geometry of the moment locus

The variety $Z$ is invariant under linear changes of variables and
$$
                      \dim Z\le L(n+1)=2(n+1)^2
$$
by the number of parameters in (1). It is irreducible. To see this, write $w_j=t_j^2$ and form the matrix with columns $t_j(1,p_j)^{\mathsf T}$ in coordinates. Its rows form a maximal isotropic frame for the standard symmetric form on $\mathbb C^L$. Conversely any such frame with no zero in its first row gives the data in (1) by division. The orthogonal group acts transitively on the frames, since one may complete each frame to a hyperbolic basis. For instance take dual vectors for the pairing and subtract half their Gram matrix times the original frame to make the dual vectors mutually isotropic. One column sign change has determinant minus one and leaves the recovered moment unchanged. Thus one special orthogonal orbit, restricted to the indicated open, suffices for the whole image. The special orthogonal group over $\mathbb C$ is irreducible, also seen by writing every element as a product of exactly $2L$ reflections in nonisotropic vectors by Cartan–Dieudonné and padding by equal pairs. This proves irreducibility.

A general $F\in Z$ has some $b\in V$ for which $F(b,-,-)$ is nonsingular. Indeed take the $n+1$ linear forms
$$
 x_1,\ldots,x_n,\quad -\sum_i x_i
$$
and their negatives with respective weights $1/2$ on the first list and $-1/2$ on the second. They satisfy (1) and the rank condition. Their cubic is $\sum x_i^3-(\sum x_i)^3$. At a vector $b$ of coordinate sum zero with all coordinates nonzero the contraction is invertible diagonal. This proves the nonempty open assertion. For such $F$ the map
$$
                     a\longmapsto F(a,a,-)
$$
is dominant, since its differential at $b$ is invertible. The image of the open where $F(a)\ne0$ therefore contains a dense open of $V^*$ by constructibility.

## 3. A small space of perturbations with a unique intersection

Fix an integer $m\ge1$. Put $r=m+2$, $s=60r^2$ and $n=rs$. We will choose $F\in Z$ and an $(m+1)$-plane $E'\subset V^*$ with the following properties.

1. The scheme $(F+\operatorname{Sym}^3 E')\cap Z$ is the single reduced point $F$.
2. Some $b$ annihilated by $E'$ gives $F(b,-,-)$ invertible.
3. Some $a$ satisfies $\ell=F(a,a,-)\in E'$ and $\ell(a)=F(a)\ne0$.

First take a smooth point of $Z$. There is an $r$-plane $E\subset V^*$ such that
$$
                  T_F Z\cap\operatorname{Sym}^3 E=0.
 \tag{3}
$$
Indeed identify $V^*$ with $\mathbb C^r\otimes\mathbb C^s$ and choose $\binom{s+2}{3}$ vectors $v$ whose cubes are independent, possible by polarization. For $E_v=\mathbb C^r\otimes v$ the subspaces $\operatorname{Sym}^3 E_v$ form a direct sum. The natural map to $\operatorname{Sym}^3\mathbb C^r\otimes\operatorname{Sym}^3\mathbb C^s$ is injective on each and separates the summands by the independent cubes. As
$$
            \binom{s+2}{3}>2(n+1)^2,
$$
meeting each summand nontrivially would exceed the dimension of $T_F Z$. This proves (3), an open condition on smooth points and planes.

For a fixed plane satisfying (3) at one smooth point, projection with kernel $\operatorname{Sym}^3 E$ is generically finite on $Z$. Indeed the fiber has zero tangent space there, hence local dimension zero. By the dimension theorem the closure of the image has dimension $\dim Z$, and over a dense open of that image the fibers are finite. This remains true for every $r$-plane by linear invariance.

We can therefore take a general pair $(F,E)$ for which (3) holds and the entire fiber is finite. In detail, the pairs with positive-dimensional fiber are constructible by the fiber dimension stratification for the map from $Z$ times the Grassmannian to the universal quotient bundle sending $(F,E)$ to the class of $F$ modulo $\operatorname{Sym}^3 E$ over $E$. Their fibers over every plane have dimension less than $\dim Z$. Thus the bad pairs are not dense.

We can also require a nonsingular contraction at some $b\in E^\perp$ and that $E$ contain a point of the open image described in Section 2. Indeed for general $F$ both requirements hold for general $E$. A general plane and its annihilator each meet any prescribed dense open of their respective ambient spaces, by the incidence of vectors and planes. Now choose a general hyperplane $E'$ of $E$. It still meets the indicated open in $V^*$, and $b$ still annihilates it. For each of the finitely many other fiber points $F+H$, the condition $H\in\operatorname{Sym}^3 E'$ is proper closed on the hyperplane space. In fact for $H\ne0$ some evaluation on $E^*$ is nonzero, so the kernel of that evaluation vector as a functional on $E$ is a hyperplane whose third symmetric power misses $H$. Avoiding all these conditions leaves only $F$. By (3) the intersection has zero tangent space there, so its maximal ideal vanishes by Nakayama's lemma. This proves all three properties.

## 4. Turning the point into a graph

Set $U=E'\cap a^\perp$, so $\dim U=m$ and $E'=U\oplus\mathbb C\ell$. Put $c=F(a)\ne0$ and $Q(x)=F(a,x,x)$. For independent coordinates $u\in U$, $q\in\operatorname{Sym}^2 U$, $h\in\operatorname{Sym}^3 U$ form the affine-linear family
$$
               P(u,q,h)=F+3uQ+3\ell q+c h.
 \tag{4}
$$
This map is injective. Differentiation of the varying part in direction $b$ gives $6u(x)F(a,b,x)$ because $E'$ annihilates $b$. The second factor is nonzero as a linear form by invertibility of $F(b,-,-)$ and $a\ne0$. Thus one recovers $u$. The last two terms then separate by their different degrees in $\ell$.

Let $g_u(x)=x+u(x)a$, with inverse $g_{-u}$ because $u(a)=0$. The only operations used below are polynomial in the parameters. Taylor expansion gives
$$
 F\circ g_u=F+3uQ+3\ell u^2+c u^3.
$$
Since $g_{-u}$ fixes all forms in $U$ under substitution and sends $\ell$ to $\ell-cu$, we get
$$
 P(u,q,h)\circ g_{-u}
   = F+3\ell(q-u^2)+c(h-3u q+2u^3).
 \tag{5}
$$
The perturbation in (5) belongs to $\operatorname{Sym}^3 E'$. In particular contraction at $b$ is unchanged, so the transformed cubic and hence every cubic in (4) is concise.

The scheme $Z$ is preserved by these substitutions even with variable $u$. Indeed the action on the product of the parameter space with the cubic space is an isomorphism, preserving the reduced product with $Z$ in both directions. By property 1 in Section 3, to pull back $Z$ along (5) one sets exactly the coordinates of the perturbation equal to zero. The independent terms with and without $\ell$ then give the ideal
$$
                     (q-u^2,\ h-u^3)
$$
where the notation denotes all coefficient equations. In the second component one uses $h-3u q+2u^3=(h-u^3)-3u(q-u^2)$. By (2) this is precisely the ideal cut out by smoothability in the affine-linear family of tables $\iota(P(u,q,h))$.

## 5. Arbitrary finite type schemes

Present $X$ by finitely many generators and polynomial equations. Introduce intermediate variables for arithmetic gates evaluating those equations and set the final outputs equal to zero. Eliminating the new variables in order recovers the original coordinate ring exactly. Thus we may present $X$ by equations of degree at most two in $m$ variables, adding a variable fixed to zero if needed.

Identify these variables with the coordinates of $u$. Every quadratic equation is the restriction to the graph above of an affine-linear equation in $u,q$, since the coefficients of $u^2$ supply all products of coordinates up to nonzero scalar factors. Intersect the parameter space of (4) with those affine-linear equations. If $X$ is nonempty this is a nonempty affine-linear subspace, and its image in the multiplication tables is again an affine-linear subspace by injectivity. For the empty scheme simply use a single point of (4) with $u=0$ and $q\ne0$.

The scheme intersection has the required coordinate ring by Section 4. On the graph all cubics are $F\circ g_u$, hence all the graded algebras are isomorphic by the corresponding linear substitutions and dual changes of basis. Associativity and the local Gorenstein property already hold everywhere on the ambient sectioning space. This proves the theorem.

