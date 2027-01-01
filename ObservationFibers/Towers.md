# Isomorphic local towers and integral chains with no Borel choice

One fixed pair of covectors on one cubic reads an infinite binary input. Every finite prefix has an integral realization. At each prime, changing the **entire** input gives an isomorphic tower of integral models, with isomorphisms commuting with all truncations. Inverting any one prime gives a continuous choice of infinite solutions. Yet on a closed copy of Cantor space every input has an infinite integral realization and **no Borel rule can choose one**.

We describe the same phenomenon for differences of any fixed nonzero bilinear pairing and for the long-time end of a single velocity observation. The geometry belongs to the finite chain models. In particular, after arbitrary codimension-two deletions these models satisfy strong approximation away from each individual finite place.

## 1. The statements

Write $D=2^{\mathbb N}$ and $W=\mathbb N^{\mathbb N}$ with their product topologies, starting indices at zero. A stream is $\omega\in D$. Use the subobjects of fixed graded dimensions $1,h_0$ in the first positive rational Betti homology of a smooth geometrically integral, geometrically factorial rational affine cubic over $\mathbb Q$, with the twist giving weights $-2,0$. As in [Two consecutive pairings](../CubicChainsAndFluidTraces/Lifts.md), write $a(P),b(P)$ for the nonnegative generators of the images of the bottom intersection lattice under one primitive covector and its translate by an elementary transvection.

**Theorem.** One can fix the cubic, dimensions, transvection, covector and an odd prime $p_*$ so that the spaces $\mathscr P_\omega$ of infinite chains

$$
a(P_0)=p_*,\qquad b(P_i)=a(P_{i+1}),\qquad
b(P_i)\equiv 1+2\omega_i\pmod 4
\tag{1}
$$

have the following properties. The individual rational subobjects are discrete.

1. For each closed $C\subseteq D\times W$ there is a fixed stream $\tau$ such that for $\omega=0^\frown(\tau\oplus x)$, where $\oplus$ interleaves bits, the family of spaces $\mathscr P_\omega$ over $x\in D$ is homeomorphic over $D$ to the family
$$
C_x\times W,\qquad C_x=\{y:(x,y)\in C\}.
\tag{2}
$$
   Thus the possible existence sets on these slices are exactly the analytic subsets of Cantor space. On one slice with computable $\tau$ every fiber is homeomorphic to $W$, yet there is no Borel choice even of the third destination prime. On that same slice, extendibility of one fixed three-edge chain is complete analytic. On the eventually zero streams $1^{e+1}0^\infty$ the existence problem is lightface $\Sigma^1_1$-complete.
2. For each word $w$ of positive finite length there is a smooth affine $\mathbb Z$-scheme $\mathcal X_w$ with geometrically integral fibers and rational, geometrically factorial generic fiber. Its integral points are precisely the finite chains of (1) for $w$, compatibly with truncation. Every such set is nonempty. All towers are isomorphic over $\mathbb Z[1/2]$ and over $\mathbb Z[\sqrt{-7}]$, hence over every $\mathbb Z_p$. At every positive length, over every number field, each open of the generic fiber with complement of codimension at least two satisfies strong approximation off a finite set $S$ of places **exactly when $S$ contains a finite or a complex place**.
3. For every prime $p$ there is one choice of compatible $\mathbb Z[1/p]$-points simultaneously over the entire binary tree of words. Every finite prefix of these points depends only on that word. For each stream the infinite $\mathbb Z[1/p]$-points are dense in the inverse limit of the products of real points and integral points at all other primes.
4. For any fixed nonzero integral bilinear map $B$, the same integral chain spaces up to homeomorphism, including the projection to the input, occur for a repeated fixed pair of blocks of equations
$$
B(u,v)-B(u',v')=c .
\tag{3}
$$
   The bit chooses between two blocks. Offsets come from zero and one fixed pairing table. There are bounded occurrences and bounded pathwidth, independent of length. All finite truncations have integral solutions, and every strict localization admits a continuous choice of infinite solutions. For scalar multiplication, quotienting by a single unit frame gives the displayed schemes themselves.
5. The spaces in (1) occur as the spaces of unit directions modulo sign in a single small-data family for the unforced incompressible Navier–Stokes equations in three dimensions, subject to a pencil of hyperplanes and $u_3(t,0)=o(t^{-3/2})$ at infinity. This can be the long-time test in [Two ends](../CubicChainsAndFluidTraces/TwoEnds.md), retaining its simultaneous finite-excitation theorem at zero.

The models in parts 2 and 3 are given below by affine coordinate equations. The congruence in (1) describes their integral points. At other rings the assertion uses the equations themselves, without assigning residue classes to ideals in a localized ring.

## 2. A binary graph and a slice with no selection

We first give a fixed effectively presented rooted graph with edges labelled by bits. An infinite path over a stream must follow its bits in order.

After initial bit zero, read alternately a table $\tau$ and a sequence $x$. At the end of each pair choose one natural number, recording a prefix of $y\in W$. Index all equal-length pairs of binary and natural strings, including the empty pair, in an effective list. At each stage reject if a table bit already read is zero and the pair it names is already an initial pair of $(x,y)$. Retain the entire finite history as the vertex. Infinite paths are exactly the $y$ passing all tests. For a closed $C$ let $\tau$ mark the pairs of cylinders meeting $C$. Passing is equivalent to membership, by closedness. All choices and recoveries through finite stages are continuous.

After initial bit one, count further consecutive ones until the first zero. If the count is $e$, thereafter require zeros, choosing one natural number at each step after the delimiter and testing the uniform recursive tree $T_e$ of [the chain construction, §2](../CubicChainsAndFluidTraces/Lifts.md). These trees test avoidance of a universal enumeration of forbidden cylinders by rejecting a prefix when a forbidden initial string has appeared by its length. This gives the asserted effective completeness. An endless count of ones may simply continue forever.

At the root also allow a choice of any finite nonempty binary word followed along its own isolated path, ending at a dead end. This ensures every finite input is realizable without adding any infinite paths. Assign the root the prime $p_*$ and every other vertex a different odd prime congruent to $1+2c$ modulo four, where $c$ is its incoming bit. Use the two increasing lists of primes in the two classes, omitting $p_*$, and effective indices of finite histories. Both lists are infinite by Dirichlet's theorem on primes in progressions. Thus the edge relation on primes is computably enumerable and a path records its input in the successive output primes.

Here is a direct nonselection example for which the fixed table can be **computable**. Assign two bits of a code $x\in D$ to each finite natural string, with four possible labels. A countable union node activates all children, a complement node activates only child zero, an empty node denotes the empty set, and an atom at a nonroot node denotes the clopen cylinder indexed by the last entry of its address. A root atom denotes the empty set. Only nodes reached from the root by active edges count. A code is valid if this active tree is well founded. Every Borel subset of $D$ has a valid code. Indeed a union root with one atomic child at the desired index and all other children empty gives any basic cylinder. Codes with non-atomic roots can then be grafted under complement and countable union without changing any atomic index.

On input $x$ permit either bit if the code is invalid. Otherwise require the bit to be the truth value of membership of $x$ in the set coded by $x$. The relation has full domain, but a Borel selecting bit $f$ would fail at any valid code for $\{x:f(x)=0\}$. Present the relation by a closed witness set $C\subseteq D\times W$ with the bit in the first witness entry. Subsequent entries specify either an infinite active branch or an assignment of truth values to nodes satisfying the local evaluation rules on $x$, with the specified bit at the root. For each true union include an index of a true child. For a false union require every child false. Ignore inactive nodes. Each violation is witnessed by finite information, with an effective enumeration of forbidden cylinders. For a valid code evaluation exists and is unique on active nodes by well-founded recursion, proving exactness.

For any such effective closed presentation, the table may mark pairs of length $l$ when no forbidden initial pair has appeared by stage $l$. A violation is eventually detected, so the infinite paths are unchanged. We use also the general closed projection characterization of analytic sets in Kechris, *Classical Descriptive Set Theory*, §14.

We can strengthen this example on a single computable slice. Use the first bit of $x$ as a tag and write $x'$ for the tail. At tag zero use the closed relation just obtained on $x'$. At tag one always allow $y=1^\infty$, and also allow $y=0^\frown z$ precisely when every prefix of $z$ has bit one in the table $x'$ indexed by finite natural strings. This extra relation is again effectively closed. Existence of such a $z$ is complete analytic, since for any closed relation on Baire space one can fix the first input and use its finite prefixes to give the allowed bits of second prefixes, as in [Signal, §4](../CubicChainsAndFluidTraces/Signal.md).

On this slice no Borel rule can even choose the **third destination prime** of some infinite solution. That vertex records the first chosen natural number and hence, at tag zero, the required diagonal bit. At tag one the first three bits of $\omega$ are fixed, and the initial three edges choosing first witness entry zero are fixed. They occur for some input, for example the all-one tail. Fix any integral completions of these three edges. The set of inputs on which this one finite chain extends is complete analytic, although every input on the slice has a solution. Moreover each fiber (2) on the slice is individually homeomorphic to $W$. Indeed above each pair of equal-length prefixes admitting a continuation there are countably infinitely many such child pairs, since the auxiliary $W$ coordinate is free. Numbering these children at each node identifies the branch space with $W$, using closedness. This numbering is for one fiber at a time.

## 3. Giving an edge two integral descriptions

Use the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www.mathnet.ru/eng/im1910) and four squares for nonnegative unknowns to obtain an integral polynomial $P(M,A,B',\mathbf x)$ whose zeros in integers project precisely to the triples

$$
(2^c,A,B')\quad\text{for edges } A\longrightarrow B'\text{ labelled }c.
$$

Use $B'$ for the destination to distinguish it from the bilinear map. Take $r\ge6$ and introduce the affine edge equation

$$
6t^2-5t+3s^2+s+(ab-1)^2+
a^2P\big(T(1+4h),A,B',\mathbf x\big)^2+\sum_{j=1}^r z_j^2=0 ,
\tag{4}
$$

with one additional free coordinate $k$. This is the quadric construction of [Approximation, §2](../CubicChainsAndFluidTraces/Approximation.md) with a modified progression. At integers all terms are nonnegative, so $t=s=0$, $ab=1$ and the polynomial vanishes. Since the only divisor of either $1$ or $2$ congruent to one modulo four is $1$, one has $h=0$ and $T=2^c$. Conversely any edge occurs by taking a polynomial witness and $a=b=1$, $t=s=h=z_j=0$.

Take the projective closure over $\mathbb Q$ of this entire affine equation with $T,A,B'$ variable. Write $Z_0$ for the homogenizing coordinate and $Z_A,Z_{B'}$ for the indicated numerator coordinates. Embed by all cubic monomials, and take the two coordinate rows

$$
\alpha=Z_0^2 Z_A,\qquad \beta=Z_0^2 Z_{B'} .
$$

These are successive tests by an elementary transvection since $\alpha,\beta-\alpha$ extend to an integral basis of the dual lattice. For a primitive representative $Z$, the monomial vector is primitive by its pure powers. If $|\alpha|$ is prime, then $|Z_0|=1$. Normalize to $Z_0=1$. Equation (4) forces an actual directed edge with both endpoints positive primes. Induction starting at $p_*$ never leaves this chart.

Apply [the cubic construction, §§1–8](../EverywhereLocal/Cubics.md) preserving this embedding and use the saturated bottom lattice comparison in [Pairing spectra, §5](../OneCubicAndOneSensor/Spectra.md). In the stated graded dimensions the bottom line of the unique subobject at $Z$ is the original monomial line in a coordinate summand, so its intersection lattice is generated by that primitive vector. Extend the covector by zero and transvection by identity. This also gives the same test on rational Betti subspaces transported to Galois representations at any one coefficient prime over any number field.

For $w$ of length $n$ take $n$ copies of (4), setting

$$
A_0=p_*,\qquad B'_i=A_{i+1},\qquad T_i=2^{w_i}\qquad(0\le i<n).
\tag{5}
$$

Here $A_n$ denotes the final output. This defines $\mathcal X_w$. The bit condition has passed from an output congruence to a linear section on the chart, with exactly the same integral witnesses. For each fixed edge there are countably infinitely many integral completions because of $k$. Enumerating them without repetition identifies the integral chains over each path with $W$, continuously in both directions and simultaneously for all streams. This proves (2) and part 1. Every finite level even admits choices depending on its word alone by the isolated finite paths. Those choices need not commute with truncation.

## 4. Isomorphisms of the entire local towers

The two edge equations at $T=1,2$ are isomorphic **over the endpoints**. Over $\mathbb Z[1/2]$ the substitution $h'=2h+1/4$, $k'=k/2$ pulls the first equation back to the second.

Over $\mathbb Z[\lambda]$ with $\lambda^2=-7$, set $z_1=x+t$ and $z_2=y+\lambda t$ on both sides. The equations become $Dt+R_T(h)=0$ with $D=-5+2(x+\lambda y)$ and $R_T$ independent of $t,k$. In the quotient by $D$, the element $x+\lambda y-2$ is inverse to $2$. Thus the affine substitution just given exists modulo $D$. Lift it in $h,k$ as a determinant-one polynomial automorphism over $\mathbb Z[\lambda,x,y]$. Indeed $\operatorname{diag}(c,c^{-1})$ is the product of
$E_{12}(c)E_{21}(-c^{-1})E_{12}(c)$ and the corresponding product for $-1$. Lift the elementary shear coefficients and the translation individually. Complete the lift by the translation

$$
t'=t+(R_2(h)-R_1(h'))/D .
$$

The numerator vanishes modulo $D$, so this is polynomial. It is invertible by reversing the translation and the lifted substitution. Undo the initial square substitutions. The endpoints are fixed and the ambient Jacobian is one throughout. Since $-7$ is a square in $\mathbb Z_2$, the two rings cover every local assertion. Applying the appropriate transformation separately at each edge identifies each tower with the all-zero tower, commuting with every truncation and fixing every intermediate endpoint.

For smoothness one can fix even $A,B',T,h,\mathbf x,k$ arbitrarily. In characteristics two and three the $t$-derivative is a unit. Elsewhere vanishing of the derivatives in $t,s,z$ gives $t=5/12$, $s=-1/6$, $z=0$ and would require $(ab-1)^2+a^2P^2=9/8$. The $b$-derivative forces $a=0$ or $ab=1$. These give values one or zero respectively, the latter by the $a$-derivative. Neither works. Geometric integrality follows from linearity in $t$ in characteristics two and three and elsewhere from rank at least three of the quadratic block and a unit leading coefficient, also over the function field of the remaining variables. Applying these arguments successively gives smoothness and geometric integrality for (5).

Over the field of rational functions in the endpoint variables and the free data $h,\mathbf x,k$ of all edges, substitute $u=ab-1$ on each $a\ne0$. Each new quadric has a smooth point $t=s=u=a=z_j=0$ on the enlarged chart, so projection by lines gives rationality of their product. For geometric factoriality split two squares per edge over $\overline{\mathbb Q}$ to write $u_i v_i=f_i$ in new variables. Localizing at all $u_i$ gives a Laurent polynomial ring over a polynomial ring. Each $u_i$ is prime, since the remaining equation $f_i=0$ still has a quadratic block of rank at least three with unit leading coefficient. More explicitly, over the domain of the common endpoint variables one can adjoin the remaining blocks successively, using irreducibility over the successive fraction fields and monicity in a remaining square variable to keep each quotient torsion free. Factoriality follows by the divisor class localization sequence.

## 5. Arithmetic purity for all truncations

Fix a number field $L$. We give the fibration argument because deleting codimension two in a product need not delete a product of such sets.

Suppose $f:X\to Y$ is dominant between smooth geometrically integral varieties over $L$. Assume every geometric fiber is integral of the same dimension $d$ and $f$ is smooth over a dense open of $Y$. Fix a place $v$. Suppose the base satisfies strong approximation off $v$ after any deletion of codimension at least two. Suppose that over a dense open of the base every rational fiber has a point at $v$ and, when adelically soluble, satisfies the same approximation statement. Then $X$ satisfies it too. We only need the case of positive-dimensional base and positive-dimensional fibers.

Indeed let $Z\subset X$ have codimension at least two. The closure $C$ of the locus where $\dim Z_y=d$ has codimension at least two, by stratification and the dimension of fibers. Over a dense open one even has $\dim Z_y\le d-2$. Spread out these data over the integers of $L$ away from finitely many primes. At all remaining primes, over the complement of the model of $C$, the geometric fibers are integral of dimension $d$ and $\dim Z_y\le d-1$. These statements follow by constructibility of the fiber conditions and omission of the generic point from the image of the bad locus in the one-dimensional arithmetic base. We use flat models of the morphism here. Indeed the smooth source and target and the constant fiber dimension give flatness by miracle flatness, which spreads out after further localization.

For every sufficiently large residue field and every such reduced base point there is a smooth point of the fiber outside the deletion. Lang–Weil gives $q^d+O(q^{d-1/2})$ points while the excluded locus and singular locus together have $O(q^{d-1})$, uniformly by bounded presentations in this fixed family. Smoothness here is relative by flatness. Thus every integral lift of the base point has an integral lift to the required open by Hensel's lemma.

Take a nonempty basic adelic open of $X\setminus Z$ away from $v$. Among the specified places include all exceptional places other than $v$, the remaining archimedean places and at least one place in all. At each, perturb inside the open to lie over the good dense open where the morphism is smooth, the rational fiber hypotheses apply and the deletion has codimension at least two in the fiber. This uses local density of a Zariski open in a smooth geometrically integral variety. The images contain local neighborhoods by smoothness. Approximate these on $Y\setminus C$, requiring integral reduction outside $C$ elsewhere. At the unspecified places this is possible by Lang–Weil and smoothness, enlarging the original exceptional list if needed. Shrinking one neighborhood keeps the rational base point in the good dense open. The resulting fiber has local points away from $v$ meeting the prescribed opens and integral conditions by the preceding paragraph, and has a point at $v$. Apply the fiber hypothesis. This proves the assertion.

Apply this argument first to products of smooth affine quadrics

$$
6(t-5/12)^2+3(s+1/6)^2+\sum z_j^2=c,\qquad c\ne0 .
\tag{6}
$$

For $v$ finite or complex the form is isotropic over $L_v$ by the local isotropy theorem in at least five variables, hence represents every scalar there. For one factor use [Cao, Huang and Zhang, Theorem 1.2](https://arxiv.org/pdf/2509.23320#page=2), which gives the required arithmetic purity for adelically soluble nonzero levels of nondegenerate forms in at least four variables isotropic at the omitted place. For an adelically soluble product, every factor is adelically soluble. Project off one factor and use induction.

Now project (5) to affine space with coordinates $A_1,\ldots,A_n$ and all $a,b,h,k,\mathbf x$ of the edges. Affine space has the required purity by the monic projection argument of [Approximation, §3](../CubicChainsAndFluidTraces/Approximation.md). Briefly, project the deletion finitely onto a proper closed subset by making a polynomial in its ideal monic in the last variable. Additive strong approximation off $v$ chooses the first coordinates off this image. Outside the prescribed and exceptional primes only finitely many reductions can now meet the deletion. Avoid the roots of the monic polynomial there by a second additive approximation, including all small residue fields in the initial exceptional list. The fibers of (5) are products of (6) with right sides $9/8-(ab-1)^2-a^2P^2$, allowing zero. Even the zero fibers remain geometrically integral of the same dimension by rank. All right sides are nonzero on a dense open. This proves sufficiency off $v$, hence off a larger $S$ by filling the additional places with local points. These exist after deletion by smoothness and existence of integral chains at each finite length.

Conversely, if only real places are omitted, at every real embedding the first edge satisfies $|12t-5|\le\sqrt{27}$ and hence $|t|<1$. Require $|t|<1$ at every complex place, integrality at all finite places, and $t$ a unit at one place above five. These conditions are locally soluble by setting $a=b=s=z_j=0$ and $t=1/2$ or $1/3$ at every edge, choosing the denominator to be a local unit. After deletion, perturb at finitely many places and impose reduction outside the deletion at the rest by Lang–Weil and smoothness. A global point in this adelic open would give a nonzero algebraic integer of norm strictly less than one in absolute value. This proves the exact converse.

For the infinite assertion, over $\mathbb Z[1/p]$ any pair of endpoints is allowed. Take $a=b=s=0$, choose $j\in[p/3,p/2]$ integral and use $t=j/p$. The interval contains an integer by length for $p\ge 6$ and directly for $2,3,5$. Represent $-(2j-p)(3j-p)$ by four squares and divide their roots by $p$ in the $z$ slots. The other data may be zero. This gives a compatible section over all words by taking every endpoint equal to $p_*$. It also extends **any** localized prefix. In the inverse-limit topology a basic open constrains only finitely many levels, hence can be imposed at the largest one. Strong approximation off $p$ at this level followed by extension proves the density in part 3. The same proof works over the integers of any number field with a complex place, using the displayed rational edge at $t=1/2,1/3$ to see local solubility of the constant quadric at $a=b=0$ and applying strong approximation off a complex place to obtain a fixed integral completion. In this version the density concerns the finite integral factors.

## 6. Any fixed nonzero bilinear map

We use the frame construction of [Differences, §§1–4](../ComputationalUniversality/Differences.md). We recall the algebra to explain both compatibility of successive blocks and why *every* localization lifts.

Divide the two input lattices by their saturated radicals, with splittings for lifting. Choose bases $e_i,f_j$ and append zero vectors indexed by zero. Use unknown frames $a_i,b_j$ and impose

$$
B(a_i,b_j)-B(a_0,b_0)=B(e_i,f_j).
$$

Over the integers or any localization in $\mathbb Q$ the common origin is zero. Otherwise a scalar component nonzero there would give a table with rank one greater than the corresponding scalar form by subtracting row and column zero, impossible by factorization through that form. The two positive frames therefore give invertible rational matrices $P,Q$ preserving $B$, by nondegeneracy on the quotients. They are invertible over the given localization as well. For an eigenvector of $P$ with eigenvalue $\lambda$, some scalar component of pairing against it gives a nonzero left eigenvector of $Q$ with eigenvalue $\lambda^{-1}$. Thus $\lambda$ and its inverse are integral over the localization. The determinant and its inverse are rational and integral there, hence units. Interchange the two sides for $Q$. The zeroth vectors now vanish in the quotients. Normalize by the inverse frames.

A wire consists of columns of $X,Y$ satisfying $B(Xe_i,f_j)=B(e_i,Yf_j)$ for all positive indices. The product of two adjoint pairs is $(XX',Y'Y)$, read by $B(X'e_i,Y f_j)$. Thus equality, multiplication and successor of wires use only (3). Require commutation with a fixed additive basis of the adjoint ring to work in its center $R$. The basis pairs can be installed by prescribing their readings, walking from zero in steps of the basis table with intermediate first arguments paired against the same frame column. Reversing an equation reverses a step. Nondegeneracy identifies the prescribed columns. Formation of adjoints and of the center commutes with localization since these are kernels of fixed linear systems. Addition $x+y=z$ in this commutative ring is forced by

$$
(zx+1)(zy+1)=z^2(xy+1)+1
$$

and the same identity at $(x+1,y,z+1)$. Indeed the two differences are $z(x+y-z)$ and $(z+1)(x+y-z)$. This uses no division.

The center is finite free additively and contains the scalars. A field quotient of $R\otimes\mathbb Q$ gives a number field $K$ and a homomorphism $R\to\mathcal O_K$. On an integral basis of $\mathcal O_K$ the evaluation $R^{[K : \mathbb Q]}\to\mathcal O_K$ is onto since the image contains $\mathbb Z$. Use tuples, the integral multiplication table and equality modulo a fixed finite list of generators of the kernel. This is an existential translation into the wire operations and remains exact on localization by clearing denominators.

Here one must take care with the integer predicate. Let $D_K(u)$ be an existential polynomial definition of the integers in $\mathcal O_K$ from [Koymans and Pagano, Theorem 1.2](https://arxiv.org/pdf/2412.01768#page=2). For **each coordinate** $u$ of the chain equations use the additional requirements

$$
D_K(l),\qquad D_K(d),\qquad du=l,\qquad df=1 .
\tag{7}
$$

Over $\mathcal O_K$ these say exactly $u\in\mathbb Z$, since the integer $d$ must be $\pm1$. Conversely every element of every localization of $\mathbb Z$ lifts after the same localization of $\mathcal O_K$, by choosing an ordinary integer numerator and denominator and using their original integral witnesses for $D_K$. We need no interpretation of $D_K$ on arbitrary newly available elements. Thus the decoded integral solutions are precisely (5), and **every localized solution of (5) lifts**, including infinite compatible solutions.

Use fresh frames at each step and equate their reduced columns against the preceding opposite frames. Pass the endpoint across a cut by equality of the represented elements of $\mathcal O_K$. All other wires are internal to the step. Initialize with $p_*$ and set $T=1$ or $2$ by one of two fixed instructions. Constants use the stated table by the walk construction. Adjacent blocks give bags of bounded size, and no variable is used beyond them. For a continuous localized choice use the standard frames and select fixed witnesses for the two possible steps of the constant-endpoint section in §5.

Integral solutions project continuously to their prime paths. Given any valid prefix and any permitted next edge, the extension fiber is countably infinite. Indeed the already chosen frames can be reused, any representatives of the same boundary value admit the equality witnesses by the kernel description, and $k$ is free. Enumerating extensions without repetition at each prefix identifies the solution spaces over the paths with the same product by $W$ as in §3. This proves the claimed homeomorphism over streams, with every finite truncation respected. It transfers the failure of Borel choice.

For $B(u,v)=uv$ work directly over $\mathbb Z$ without (7). Over any test ring the four origin equations give $(a_1-a_0)(b_1-b_0)=1$, forcing $a_0=b_0=0$ and $a_1b_1=1$. A scalar $x$ is represented uniquely by $(a_1x,b_1x)$ with common reading $x$. Use deterministic product and successor gates and the two displayed tests for addition, determining every intermediate value. Boundary and frame equalities identify copies uniquely. Thus the scalar models are $\mathcal X_w\times\mathbb G_m$ as schemes, compatibly with truncation. Dividing by change of unit frame recovers the entire tower. For arbitrary $B$ the purity and isomorphism assertions are for the decoded models only.

## 7. One observation, including the failure of choice

Use the closed-code construction of [Signal, §§1–4](../CubicChainsAndFluidTraces/Signal.md) with the simultaneous initial data of [Two ends, §§1–3](../CubicChainsAndFluidTraces/TwoEnds.md). We specify the change of compact code, since a projection equality alone would not transfer nonselection.

On the Cantor component use the stream as the slope label

$$
r(\omega)=\tfrac14+\tfrac12\sum_{i\ge0}2\omega_i3^{-i-1}.
$$

Enumerate without repetition all integral completions of single edges by their finite integral tuples from (4). This is effective by testing the polynomial equation and listing tuples in increasing boxes without duplication. At each position use a unary row of bits consisting of as many ones as the index followed by zeros, allowing also its all-one limit. On completed rows require the first source to be $p_*$, each destination to have the specified residue, and adjacent completed rows to match. Every violation is recognized from finite information, so these are effectively closed restrictions. To carry the bottom lines use, at index $l$, the vector

$$
2^{-l}\frac{v_3(Z(l))}{\|v_3(Z(l))\|_\infty}
$$

and zero at the all-one limit, with $v_3$ the cubic monomial vector. Use positive and negative parts, and give the whole block at position $i$ the additional weight $2^{-i-1}$ as in [Lifts, §4](../CubicChainsAndFluidTraces/Lifts.md). This is continuous on the compact code, with a uniform tail bound. For the pencil use logical coordinates $r/(1+r),0$.

The convergence test lists every row entry multiplied by $2^{-i-1}$ for its row $i$, exactly once. The sequence tends to zero precisely when every row is finite. Thus the little-oh directions on the Cantor component recover exactly the chains, including their actual bottom lines. The correspondence is continuous in the stream and the chain by the compact graph construction. Conversely the normalized directions modulo sign recover the stream and every finite row continuously, by fixing the sign of the nonzero constant coordinate and reading the bits up to each first zero. Unused coordinates are fixed, so there is no extra choice. The homeomorphism is over the input, and the slice of §2 therefore gives a compact set of slopes with witnesses everywhere and no Borel choice of witnessing direction.

One may keep the even integer component relative to any decision oracle exactly as in *Two ends*. On odd slopes $2e+1$ use these same chain rows with stream $1^{e+1}0^\infty$, testing finite violations once the unary integer row is completed and testing convergence on that row too. The disjoint big-oh component with tested coordinates all one still covers all real slopes. All added constraints are of the closed form allowed there. The short-time list and oracle permissions are unchanged. By the estimates in §3 of that construction the compact short-time summand changes the normalized late reading by $O(t^{-1/2})$, preserving both late tests. Thus these conclusions use the same horizontal linear family, arbitrarily small in $B^1_{2,\infty}$ on the unit sphere, with global solutions smooth for positive times. Nonselection concerns choices over a space of inputs and does not prevent an individual stream from having explicit witnesses.

These are written proofs. The geometric approximation input is the cited purity theorem for quadrics. The general bilinear assertion uses the cited number-field theorem, and the velocity assertion uses the cited small-data constructions.
