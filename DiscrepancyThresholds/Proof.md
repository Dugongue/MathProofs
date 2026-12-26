# Three-block projections of divisorial discrepancy encode every linear rank cone

In characteristic zero, projecting a divisor to pairs of coordinate blocks gives an elementary system of inequalities. Allow triples containing just one marked block and the situation changes. Even three fixed linear forms in the resulting discrepancies can distinguish halting from nonhalting by an attained gap of one. In positive characteristic there is a polynomial-time validity test, even with projections of unrestricted size.

The main construction gives an **integral linear retraction** onto the rank vectors of any number of subspaces. It works on individual divisors as well as on closed cones. An error in enforcing a sum of subspaces is paid for by adding explicit one-dimensional arrangements. This avoids imposing auxiliary equations or taking a face.

## 1. The statements

Let $k$ be algebraically closed. Partition affine coordinates into a finite set $N$ of nonempty blocks, allowing arbitrary block sizes $d_i$. For normalized order $v$ along a prime divisor over the affine space with center the origin, put
$$
 A(S)=A_{\mathbb A^{d(S)}}(v|_{k(x_i:i\in S)}),
 \qquad d(S)=\sum_{i\in S}d_i,\qquad A(\varnothing)=0 .
$$
Here $x_i$ is the entire block and $A$ denotes log discrepancy. Use the actual restricted values, so a restriction equal to $e$ times order at a divisor has $e$ times its log discrepancy.

An observation list consists of specified subsets $S$. Its discrepancy cone is the closed conical hull of the lists of values $A(S)$. A linear form is **balanced** if it vanishes on every modular profile $S\mapsto\sum_{i\in S} c_i$. Write $\mathcal R_n(k)$ for the closed conical hull of the vectors
$$
 r(S)=\dim_k\sum_{i\in S} L_i,\qquad
 \varnothing\ne S\subseteq[n],
$$
for finite-dimensional subspaces of a common vector space. Call these individual vectors rank vectors.

**Theorem 1.** For each $n\ge1$ one can construct an observation list of sets of size at most three and an integral linear map $L$ with balanced rows, with either of the following restrictions.

1. All triples contain one marked label. The pairs left by deleting this label form a bipartite graph of maximum degree at most three.
2. Every label occurs in at most seven triples.

In characteristic zero $L$ maps the discrepancy cone exactly onto $\mathcal R_n(k)$, with an integral linear right inverse taking that rank cone into the discrepancy cone. Moreover the set of images of individual divisors is **exactly** the set of rank vectors.

Over every characteristic the same statements hold when the source is restricted to monomial orders of weights in $\{1,2\}$ after invertible linear coordinate changes. Equal block sizes suffice for the surjectivity assertions.

**Theorem 2.** Fix an output dimension $d$. On one fixed list of either kind in Theorem 1, every finite conic hull of a computably enumerable set of rational vectors in $\mathbb R^d$ is the exact image of the characteristic-zero discrepancy cone by a balanced integer matrix. Here finite conic hull allows an infinite generating set but each combination must be finite. No closure of the image is needed. The same matrix works on the restricted cones of Theorem 1 in every characteristic. Every listed nonzero ray has a single-divisor witness there.

In particular, fix a computably enumerable complete set $K$ of positive integers. There are three fixed balanced integral forms $X,Y,Z$ in the observations, with $X\ge0$, such that for every positive integer $m$ and every rational $q$,
$$
 \max_{A\mid X(A)>0}
 \frac{qX(A)-Z(A)+2mY(A)-m^2X(A)}{X(A)}
 =
 q+\mathbf 1_{\{m\in K\}} .
 \tag{1}
$$
The maximum holds over individual divisors in characteristic zero and already over the restricted divisors in every characteristic. Two fixed forms cannot support a polynomial test of this kind.

**Theorem 3.** Validity of one homogeneous integer linear inequality on individual divisors in characteristic zero is co-recursively-enumerable complete, even on a fixed list as above and for balanced inequalities. With only singleton and pair observations, the full cone in any characteristic is given by
$$
 A(i)\ge0,\qquad A(ij)\ge A(i)+A(j).
 \tag{2}
$$
In every positive characteristic, validity on unrestricted divisors for **any** observation list is decidable in polynomial time in the explicitly listed inequality. The algorithm is independent of the prime.

Theorem 2 uses [Ruiyang Chen, *Universal linear images of entropy and rank cones*, Theorems 1 and 4](https://arxiv.org/pdf/2612.24922), including their finite witnesses. Compare [Chen's undecidability theorem for linear rank inequalities, Corollary 7](https://arxiv.org/pdf/2612.24918). The geometric arguments underlying the ordinary discrepancy cones are included here. Section 6 gives a direct application to fractional Haemers bounds.

## 2. Differential ranks and two weights

For a characteristic-zero profile there is a positive integer $b$ such that
$$
 h(S)=b d(S)-A(S)
 \tag{3}
$$
is a linear rank vector on the blocks.

Here are details of the valuation calculation. Every nonempty restriction is divisorial up to integral scale. Its value group is nontrivial since its coordinates have positive value. Its residue transcendence degree is at least $d(S)-1$, since adjoining the omitted coordinates can raise residue transcendence degree by at most their number. Indeed lifts of independent residues over the smaller residue field are independent over the smaller function field, by dividing any relation by a coefficient of least value and reducing. Conversely independent residue lifts together with a uniformizer are independent by taking least values, giving the opposite bound. To obtain a divisor, normalize the affine model on such a transcendence basis of lifts and a uniformizer in the finite extension to the restricted function field. The valuation dominates the discrete valuation ring at a prime above the uniformizer divisor, hence equals it as a valuation ring. The original coordinates are regular near this generic point. One may compactify and close the graph to obtain a proper birational model.

At the full divisor use the differential lattice with logarithmic pole, freely generated by $dt/t$ for a uniformizer and by differentials of lifts of a separating residue transcendence basis. This follows on a smooth neighborhood of the generic point over the perfect base. The order of the coordinate volume in this lattice is log discrepancy since passing from $dt$ to $dt/t$ adds one. Use the analogous lattices on all restrictions, measuring orders in the original scale.

Form the square matrix $B$ of all coordinate differentials in the full logarithmic basis. On every subset of blocks the minimum order of the maximal minors of the selected columns equals $A(S)$. Indeed the projected volume is a scalar of this order times the projected logarithmic basis wedge. The latter stays primitive upstairs. Modulo $t$, the logarithmic differential of the downstairs uniformizer has coefficient $e\ne0$ on $dt/t$, since that uniformizer becomes a unit times $t^e$. The remaining basis differentials stay independent on residues by characteristic zero.

Complete the full valuation ring, writing it as $K[[t]]$ with residue field $K$ by the equicharacteristic coefficient field theorem. Choose $b$ larger than all Smith orders for the finitely many column selections. In the target modulo $t^b$ take, for each block, the image of its columns acting on the corresponding block domain over $K[[t]]/(t^b)$, as a $K$-space. By Smith form its sum with other selected images has dimension (3), since a Smith entry $t^a$ contributes $b-a$. This simultaneous rank pattern descends to $k$ by the finitely many defining minor equalities and inequations and algebraic closedness.

For the converse let $h$ be any rank vector on the blocks, represented by spaces $U_i$ spanning $W$. Choose $a\ge\max(1,\dim W)$ and use a space $V_i$ of $a$ coordinate linear forms per block. Map $V_i$ onto $U_i$ and let $H$ be the kernel of the combined map to $W$. In a basis adapted to $H$, give weight two to its basis vectors and one to the others. For nonzero $h$ these weights are primitive. On $V_S$ choose a basis beginning with a basis of $V_S\cap H$. The remaining vectors have independent weight-one parts and the high-weight forms are independent in separate variables. Hence all these initial forms are algebraically independent. The restriction is monomial with the indicated weights since the terms of least weight in a polynomial cannot cancel. Thus
$$
 A(S)=d(S)+\dim(V_S\cap H)=2a|S|-h(S).
 \tag{4}
$$
For $h=0$ the normalized all-one order suffices whenever only balanced forms are evaluated. Conversely every linearly changed order with weights one and two has this description with possibly unequal block sizes, by taking $H$ to be the subspace of high-weight forms and $W$ the quotient. This argument is characteristic-free.

We used the elementary monomial formula. Positive integral weights give a scaled divisor with discrepancy their sum. Divide by the gcd and complete the primitive weight column to a unimodular matrix. Express the coordinates as monomials using its rows as exponents, the first new variable a parameter and the rest invertible. This is birational and gives the stated order at the parameter divisor because the terms of equal weight have distinct Laurent monomials in the other variables. The logarithmic volume changes by determinant $\pm1$, giving the formula. Polynomial coordinate changes with constant nonzero Jacobian preserve the calculation.

## 3. From local measurements to ranks

Use a rank vector $h$ as in (3) or (4), represented by spaces $U_a$. The following are balanced forms readable directly from singles, pairs and triples. Concatenation denotes union of labels.
$$
\begin{aligned}
 x_{ab}&= A(ab)-A(a)-A(b)=\dim(U_a\cap U_b),\\
 p_{ab|c}&=A(abc)+A(c)-A(ac)-A(bc),\\
 t_{abc}&=x_{ab}-p_{ab|c}.
\end{aligned}
$$
The second form is the dimension of the intersection of the images of $U_a,U_b$ modulo $U_c$. The third is symmetric in its labels. Mapping $U_a\cap U_b$ to that quotient gives
$$
 0\le \dim(U_a\cap U_b\cap U_c)-t_{abc}\le p_{ab|c}.
 \tag{5}
$$

A pair $ac$ will represent the space $U_a\cap U_c$. For two such spaces sharing $c$ the quantity
$$
 s_{ab|c}=x_{ac}+x_{bc}-t_{abc}
$$
estimates their sum dimension from above, with error at most $p_{ab|c}$. Also
$$
 \delta_{ab|c}=x_{ac}+x_{bc}-2t_{abc}
$$
bounds their distance from above, where
$$
 d(U,V)=\dim U+\dim V-2\dim(U\cap V).
$$
This distance satisfies the triangle inequality by intersecting inside the middle space. It does not increase when a common summand is added to both spaces, since neither directed quotient dimension increases. It dominates the absolute dimension difference.

### The observation lists

Introduce names $W_S$ for every nonempty $S\subseteq[n]$. For $|S|>1$ choose $i=\max S$ and request the equality
$$
 W_S=W_{S\setminus\{i\}}+W_{\{i\}}.
 \tag{6}
$$
For each request $W=U+V$ ask for the three sum dimensions of the pairs $(U,W),(V,W),(U,V)$. Make separate occurrences for each endpoint of each query. Order the occurrences of each name and link consecutive ones to express equality. A name with no occurrences receives one isolated occurrence.

For the first list use a common label $c$ for the whole construction, and a fresh label $a$ at each occurrence, representing the pair $ac$. For each query use the triple $abc$ of its endpoints and the common label, recording $s_{ab|c},p_{ab|c}$. For a link use the analogous triple, recording $\delta_{ab|c}$. The graph on occurrence labels has degree at most three. Make it bipartite by first coloring the endpoints of each query oppositely. Subdivide each link whose endpoints have the same color with one extra occurrence of the same name, colored oppositely. The links of each name still form a path.

For the second list give each query its own label $c$ in place of the common one. An isolated occurrence has a private second label too. Join consecutive occurrences $ac,bd$ of a name by comparing $ac$ with $ad$ and then $ad$ with $bd$, paying the two corresponding $\delta$ terms. The query labels $c,d$ here are distinct since each query compares different names. Every occurrence label is in at most four triples, counting its query, two at its outgoing link and one at its incoming link. A query label is in its own triple and at most three link triples per endpoint. Thus seven suffice. In each construction observe the indicated triples and their subsets, including the pairs of isolated occurrences. The empty set needs no observation.

### Quantitative enforcement

Let $T$ be the sum of all query $p$ terms and all link $\delta$ terms. Choose one actual occurrence as the representative of each name. In the rest of the proof let $W_S$ denote this representative space and $x_S$ its measured dimension. Every occurrence is within distance $T$ of its representative. Thus each reported sum $\widehat s(U,V)$ differs from the sum dimension of the representatives by at most $3T$, using (5) and the triangle inequality.

For each request define
$$
 E=2\widehat s(U,W)+2\widehat s(V,W)
       -\widehat s(U,V)-3\dim W+15T .
$$
This bounds $d(U+V,W)$ from above. Indeed with exact sums and no $15T$ term the expression is
$$
 2\dim(U\mid W)+2\dim(V\mid W)+\dim W-\dim(U+V),
$$
where $\dim(U\mid W)$ is the dimension of the image modulo $W$. The first two terms total at least $2\dim(U+V\mid W)$. The allowance $15T$ pays all three estimation errors.

Put $P=T+\sum E$. It is a nonnegative integer on the individual profiles under consideration. Write $r(S)$ for the rank of the sum of the singleton representatives indexed by $S$. Following the chain (6) down to a singleton and using nonexpansion under addition gives
$$
 |x_S-r(S)|\le P
 \tag{7}
$$
because no request occurs twice on that chain.

### Correcting the entire vector

For each nonempty $B\subseteq[n]$ let $v_B(S)$ be one if $S$ meets $B$, zero otherwise. It is the rank vector of one line shared by the labels in $B$. These vectors form an integral basis. Indeed if $e=\sum_B c_Bv_B$, then
$$
 \sum_{\varnothing\ne B\subseteq J}c_B=e([n])-e([n]\setminus J).
$$
Boolean inversion gives unique integer coefficients for every integer vector $e$ extended by zero at the empty set. If $|e(S)|\le P$ the coefficients have magnitude at most $2^{n+1}P$.

Define the desired linear map by
$$
 L(A)_S=x_S+2^{n+1}P\sum_B v_B(S).
 \tag{8}
$$
All its rows are balanced and integral. Apply the preceding inversion to $e=x-r$. The output is $r$ plus a nonnegative integer combination of the $v_B$, hence itself an actual rank vector by direct sums.

Conversely take a desired nonzero rank vector $r$ and use the sum of its spaces as the ambient space. Represent every occurrence label by the indicated sum of original spaces and every query or common auxiliary label by the whole ambient space. Link distances are then exact zeros, since the triple excess in (5) is zero for the comparisons, including the intermediate pairs with two ambient labels. All query $p$ terms vanish. The sums in (6) hold exactly, so $P=0$ and (8) returns $r$. Use (4) with $a=r([n])$. This gives a linear section on the input vectors since each $h(S)$ is a coordinate of $r$, either the rank on the union of the names involved or the full rank. For zero the linear section takes value zero in the cone, and an all-one valuation separately gives the individual zero output.

By continuity the map takes the closed discrepancy cone into the closed rank cone and the linear section goes in the other direction. Their composition is the identity on the rank cone. This proves Theorem 1. $\square$

## 4. Exact images and the decision threshold

Chen's Theorem 4 gives, for each $d$, a fixed $n$ such that every cone of finite nonnegative combinations from a computably enumerable $D\subseteq\mathbb Q^d$ is an integer linear image of $\mathcal R_n(k)$, simultaneously over all fields. The construction gives finite subspace witnesses on the listed nonzero rays, as described with Theorem 1 of that paper. Compose with (8). Both directions of Theorem 1 above are needed since closing the final image could add unwanted rays.

Take $d=3$ and list the following vectors for positive integers $j$:
$$
 (1,j,j^2)\quad\text{for all }j,\qquad
 (1,j,j^2-1)\quad\text{for }j\in K .
$$
Write $X,Y,Z$ for the three resulting forms. On the listed rays the quotient in (1) is $q-(j-m)^2$ or $q+1-(j-m)^2$. On any nonzero output it is a weighted average of such values. The required maximum is attained by the ray with $j=m$ and the best last coordinate. The finite witnesses and (4) give actual divisors. In particular $X=0$ implies $Y=Z=0$.

No polynomial family of inequalities in just two fixed forms can give this validity test. Its validity amounts to membership of a polynomial curve in the polar, with the appropriate sign convention, of a subset of the plane. Every closed convex cone in the plane is semialgebraic, allowing arbitrary real constants. Its inverse image on the real line is a finite union of points and intervals. At positive integer arguments its truth is eventually constant. The same proof works if the tested set is first restricted to a fixed positive-denominator domain. This proves Theorem 2.

Validity of $2mY-m^2X-Z\le0$ is precisely nonmembership in $K$. For the matching upper bound in characteristic zero, consider arbitrary observation lists. For **balanced** tests alone one can ignore all modular parts, by (3) and (4). Enumerate just the rank vectors by enumerating matrices over the algebraic numbers. This suffices by descent for simultaneous minor conditions. For a general form $F$ to be tested as $F(A)\ge0$, first test nonnegativity on the modular rays. Each is a limit of positive multiples of orders with one weight tending to infinity and all others one. If any test fails a violating divisor exists.

For the rest of this upper bound use $h$ in (3) with $H_i$ its representing spaces. In the construction of (3) they satisfy $\dim H_i\le b d_i$. Thus
$$
 A(S)=\sum_{i\in S}(b d_i-\dim H_i)
       +\left(\sum_{i\in S}\dim H_i-h(S)\right).
 \tag{9}
$$
The second summand is itself in the closed discrepancy cone. In the construction of (4) take the coordinate domain at $i$ to have dimension $\dim H_i$ and map it isomorphically to $H_i$, temporarily omitting zero-dimensional blocks. Give kernel vectors weight $M+1$ and complementary vectors weight one. The restricted discrepancy equals the number of coordinates plus $M$ times the dimension of the selected kernel intersection, which is the parenthesized expression. Add one dummy weight-one variable per block to ensure nonempty blocks and primitive weights. Division by $M$ and passage to the limit prove the assertion. Consequently after testing the modular rays we need only search for a negative value on the parenthesized expressions for enumerated rank vectors. This proves the claimed upper bound.

## 5. Positive characteristic and the algorithm for sparse inputs

We give the geometric argument as well as the algorithm. The key functions are indicators of upward-closed families of sets having a common label. Their conical combinations are precisely the functions
$$
 g(S)=\sum_{i\in S} b_i(S),\qquad
 0\le b_i(T)\le b_i(S)\quad(i\in T\subseteq S).
 \tag{10}
$$
Indeed decompose each allocation into its upper level sets weighted by successive level differences, or assign each indicator entirely to its common label. Compare [Sprumont's allocation schemes](https://www.sciencedirect.com/science/article/pii/089982569090006G).

In all characteristics every discrepancy profile satisfies (10). Fix an ordering of the labels. For each $S$ work in its own logarithmic differential lattice as in Section 2. For $i\in S$ quotient the lattice by the saturated span of the coordinate differentials of earlier blocks in $S$, meaning the intersection with their fraction-field span. The quotient is free over the valuation ring. Take $b_i(S)$ to be the exterior order of the block wedge in this quotient, namely the minimum value of its exterior coordinates. These nonnegative orders sum to $A(S)$, since the wedge of earlier blocks is a scalar times a primitive generator of the top wedge of the earlier saturated span.

Under $T\subseteq S$, regular differentials stay integral and so does the logarithmic differential of a uniformizer since it becomes the logarithmic differential of a unit times a power of another uniformizer. The map therefore induces an integral map on the indicated quotients, by containment of the earlier spans over the fields and saturation upstairs. Wedge orders cannot drop. This proves (10) even in the presence of inseparability.

In positive characteristic the entire cone (10) occurs. To obtain one generating indicator, fix its common label $h$. If the family contains $\{h\}$ use the modular ray above. Otherwise membership means that $h$ is present and a nonempty minimal qualifying set of other labels is present in full. The empty family contributes zero.

Choose a formal linear variable $t$. Assign linear forms to labels other than $h$ so that the available forms span $t$ exactly when a minimal qualifying set is present. For each minimal set use independent new variables for all but its last label, assigning to the last $t$ minus their sum. Use separate variables between sets. An incomplete set cannot contribute to a representation of $t$ because either its last term is absent or a missing variable forces the coefficient of that term to vanish. Give unused labels independent dummy forms.

Use one coordinate for each assigned form. Split the linear map from these coordinate forms onto their assigned span. Write $\tilde t$ for the lift in the split image. Add a coordinate $y$ at $h$. For $P$ a growing power of the characteristic give the split basis weight one, a kernel basis weight $P$, and the polynomial coordinate $y-\tilde t^P$ weight $P^2$.

On selected nonanchor blocks, a basis adapted to the kernel intersection gives independent initial forms and contributes $O(P)$ in total. If $h$ is selected and $t$ is unavailable, $y$ adds weight $P$ since $\tilde t^P$ is algebraically independent of those initial forms. If $t$ is available, take a selected linear combination $u=\tilde t+w$ lifting it, with $w$ in the kernel. Replace $y$ on this projection by
$$
 y-u^P=(y-\tilde t^P)-w^P.
$$
This has weight $P^2$ and independent initial form because the new full-space variable occurs linearly. The substitution has polynomial inverse. Dividing the resulting profile by $P^2$ gives the indicator in the limit. This proves equality of the closed cone with (10).

Now let the input be $\sum_S c_S A(S)\ge0$, with binary integer coefficients on an explicit finite list. For each occurring label $h$ take the listed sets containing it, ordered by inclusion. Minimize the sum of their $c_S$ over upward-closed subsets. Every such choice is the trace of a full upward-closed family with common label $h$, by taking upward closure in the full Boolean lattice. Hence all minima are zero exactly for valid inequalities, since the empty choice costs zero. This is a minimum cut problem. Direct every inclusion from smaller to larger with capacity $1+\sum_S|c_S|$. Attach a source arc of capacity $-c_S$ for negative costs and a sink arc of capacity $c_S$ for positive costs. A minimum cut respects inclusions and has value the constant sum of the source capacities plus the selected cost. This takes polynomial time without generating unlisted coalitions.

Finally (10) implies (2) in every characteristic. Conversely (2) is generated on these coordinates by modular rays and the vectors supported on just one pair. For such a pair take two copies of the same line and zero spaces elsewhere in the large-weight construction after (9). Its parenthesized vector on singles and pairs is precisely the requested pair vector. This works in every characteristic. This proves Theorem 3. $\square$

## 6. A pair of forms for every fractional Haemers number

Here is a direct transfer independent of the universal image theorem of Chen. Let $G$ be any nonempty finite simple graph. For $l\ge1$ a fitting matrix has square blocks of size $l$, indexed by the vertices, with diagonal blocks $I_l$ and zero blocks at distinct nonadjacent pairs. The fractional Haemers bound $\mathcal H_f(G;k)$ is the infimum of rank divided by $l$. See [Bukh and Cox](https://arxiv.org/abs/1802.00476).

**Theorem 4.** One can construct from $G$ two balanced integral forms $X_G,Y_G$ on a list of either kind in Theorem 1 for which
$$
 \mathcal H_f(G;k)=
 \inf_{X_G(A)>0}\frac{Y_G(A)}{X_G(A)},\qquad Y_G(A)\ge0 .
$$
The infimum runs over individual divisors in characteristic zero, or over the restricted divisors in arbitrary characteristic. The same formula holds on the corresponding closed cones. Attainment by an individual divisor is equivalent to finite attainment in the matrix problem. In particular comparison $\mathcal H_f(G;k)\ge q$ for any rational $q>0$ becomes one unconditional balanced inequality.

Write $N_i$ for the set of distinct nonneighbors of $i$. A fitting matrix of rank at most $b$ exists exactly when there are $l$-dimensional subspaces $U_i$ of $k^b$ satisfying
$$
 U_i\cap\sum_{j\in N_i} U_j=0 .
$$
Indeed factor the matrix through $k^b$ and use the images of the block columns of the right factor. The block rows of the left factor separate these spaces from their required neighbors in the zero pattern. Conversely choose bases of the spaces and linear maps taking each own basis to the standard one while killing the required other spaces.

For a pair $U,V$ introduce a further space $W$ and use the following sum of four rank expressions, writing $r$ for sum dimension.
$$
 B(U,V,W)=
 \big(r(U,V,W)-r(U,W)\big)+\big(r(U,V,W)-r(V,W)\big)
 +\dim(U\cap W)+\dim(V\cap W).
$$
This bounds $|\dim U-\dim V|$ from above since the first two terms pay the absolute difference of the image dimensions modulo $W$. For equal dimensions it can vanish. Split off $U\cap V$, choose respective complements $U',V'$ and let $W$ be the graph of any isomorphism $U'\to V'$ inside $U'\oplus V'$. Then $U+W=V+W=U+V$ and both intersections with $W$ vanish.

Choose vertex 1 as a reference. On a rank vector of the $U_i$ and auxiliary $W_i$ put
$$
 Y_G=r(\text{all vertex labels}),\qquad
 X_G=\dim U_1-\sum_{i\ne1} B(U_1,U_i,W_i)
       -\sum_i\dim\left(U_i\cap\sum_{j\in N_i}U_j\right).
$$
Every term is an integer linear combination of sum dimensions. Compose with (8). If $X_G>0$, every $U_i$ has a subspace of dimension $X_G$ avoiding the original sum of its nonneighbors by the bounds just proved. Shrink all spaces to these choices. This realizes a fitting matrix of rank at most $Y_G$ at block size $X_G$. Conversely for any fitting representation choose the auxiliary common complements above. Then $X_G=l$ and $Y_G$ is the dimension spanned by the representing spaces. Theorem 1 lifts the arrangement to a single divisor. These two directions prove both the infimum and the attainment assertions. The inequality $Y_G\ge\mathcal H_f(G;k)X_G$ is valid even where $X_G\le0$, so it extends to the closed cone. $\square$

There is also a version on a **fixed** observation list independent of the graph in characteristic zero. Enumerate all positive pairs $(l,b)$ with a fitting matrix of rank at most $b$ by listing matrices over the algebraic numbers, using descent as before. Including all larger $b$ guarantees a spanning pair of directions even for one vertex. Apply the exact image theorem with output dimension two. The infimum of second coordinate divided by first is unchanged by finite conic combinations. Every listed direction has a finite witness, and any attaining combination with positive first coordinate uses an attaining listed direction. The construction is effective using the full-dimensional case of Chen's Theorem 1 and its exact version in Theorem 4. This last encoding fixes the field regime as well as the observation list, whereas the direct rank expressions above work simultaneously across characteristics.
