# Semisymmetric graphs preserving automorphisms modulo a 2-group

Let $b:X\times Y\to U$ be a concise bilinear map over $k=\mathbb F_2$. Its values span $U$ and neither input has a nonzero annihilator. Assume $\dim X\ge\dim Y$, transposing both inputs in a comparison if necessary. Write $\mathcal I(b,b')$ for the triples of linear isomorphisms intertwining the two maps.

**Theorem.** There is a polynomial-size bilinear equation describing an uncolored connected semisymmetric graph $\Gamma_b$ of diameter four with a class-at-most-two group regular on edges. Its log order is linear in $1+\dim X+\dim Y+\dim U$. There is a composition-preserving surjection
$$
 \operatorname{Iso}(\Gamma_b,\Gamma_{b'})\longrightarrow\mathcal I(b,b')
$$
with a composition-preserving section. Its kernel on automorphisms is a 2-group of derived length at most four with polynomial-time computable order and generating list in short coordinates. In particular
$$
 \operatorname{Aut}(\Gamma_b)/O_2(\operatorname{Aut}(\Gamma_b))
 \simeq \operatorname{Aut}(b)/O_2(\operatorname{Aut}(b)).
$$
The same holds with solvable radicals in place of the 2-cores.

For these equation inputs, testing whether the entire abstract graph automorphism group is a 2-group belongs to $\mathrm{SPP}$. On this class one can recover its generators, the full comparison count, and a comparison when present by signed bits. No action or colors are stipulated on the expanded graphs.

The starting point is *Uncolored semisymmetric graphs with a tensor comparison quotient*, Sections 2–6. Its free evaluation directions contribute two general linear groups to the kernel. To remove both, we impose linear relations among the evaluation operators while keeping independent evaluation on up to three directions.

## 1. Rigid evaluation spaces

Use a fixed seven-dimensional space $T$. On its seven coordinate positions take the complement of the tree with one branching vertex and arms of lengths one, two and three. This graph has trivial automorphism group, since in the tree the branching vertex and the arms are distinguished. Its minimum degree is three. For each edge $e$ let $S_e\le T^*$ be the coordinate space on the five positions outside $e$. A linear map permuting the $S_e$ permutes the edges preserving all intersections. In fact it permutes the coordinate lines. Every coordinate line is the intersection of all $S_e$ containing it, since for each other position there is an edge through that position avoiding the given one. All one-dimensional intersections are coordinate lines. The induced permutation preserves the graph. Thus an invertible map preserving the family is the identity over $k$.

Take $D=\bigoplus_e D_e$ with $\dim D_e=5$. For each $e$ let $r_e\in T^*\otimes D_e$ identify the five indicated coordinates with the corresponding basis of $D_e$ by the sum of paired basis tensors. Put
$$
 R_0=\langle r_e\rangle,\qquad H^*=(T^*\otimes D)/R_0.
$$
A nonempty sum of distinct $r_e$ has first-factor support the sum of their $S_e$, by disjointness in $D$. Thus the least nonzero rank is five, attained exactly by the individual $r_e$. The stabilizer of $R_0$ in $\mathrm{GL}(T^*)\times\mathrm{GL}(D)$ is trivial. Its first map is forced by the preceding paragraph, and fixing each $r_e$ then fixes every basis vector in $D$.

Regard $D$ as a space $\mathcal D$ of maps $T^*\to H^*$ by $d\mapsto(t\mapsto[t\otimes d])$. Every nonzero such map has rank seven since $R_0$ contains no rank-one tensor. The stabilizer of $\mathcal D$ under independent changes of $T^*,H^*$ is trivial. Indeed a preserving pair induces a change on $D$ such that the tensor product map preserves the kernel $R_0$ of evaluation. Both input maps are then identities, and evaluation spans $H^*$.

Set $Z=U\oplus H$. Embed $\mathcal D$ in $T\otimes Z^*$ by the indicated inclusion of $H^*$. Let
$$
                 \mathcal M=\mathcal D^\perp\le\operatorname{Hom}(T,Z)
$$
under the natural perfect pairing. It contains $\operatorname{Hom}(T,U)$. Restriction $\mathcal M\to\operatorname{Hom}(T_0,Z)$ is onto for every subspace of dimension at most six. Otherwise a nonzero functional killing the image would yield a member of $\mathcal D$ supported in $T_0\otimes Z^*$ of rank at most six.

## 2. The graph and recovery of its base

Use $L=X\oplus\mathcal M$, $P=Y\oplus T$ and
$$
 \beta((x,M),(y,t))=b(x,y)+Mt,\qquad
 \Gamma_b: \quad u+v=\beta(l,r),\qquad z+w=g(r)+j(l).
$$
The sides have coordinates $(l,g,u,z)\in L\times P^*\times Z\times k$ and $(r,j,v,w)\in P\times L^*\times Z\times k$. Write $m=\dim L$, $n=\dim P$, $a=\dim Z$. Then $m>n$ since the constant summand in $\dim\mathcal M=7a-\dim D$ exceeds seven. The graph order is $2^{m+n+a+2}$.

We detail why the base recovery of the earlier result applies unchanged. The map $\beta$ is concise by evaluation and conciseness of $b$. Its nonsurjective right arguments form exactly $Y$. Its values over any right argument with nonzero $T$ coordinate cover $Z$. Thus the full pair of equations realizes every output by one pair of inputs. As in Section 2 of the earlier result, the input translations with the corresponding output corrections give an edge-regular central extension of an elementary abelian group by the output group. Every opposite pair has distance at most three by realizing the required output difference as a product. Different vertices with identical input coordinates and different outputs have no common neighbor. This gives connectedness and diameter four.

The intrinsic spectral projector in Section 3 there still recovers the fibres of the last scalar. Indeed for the bipartite incidence matrix $A$, on characters of the output having nonzero last coefficient the scalar pairing of the inputs is nondegenerate. The operator $AA^*$ on each such character summand is $2^{m+n}$ times identity by character orthogonality. For zero last coefficient the pairing has a nonzero left kernel, so the nonzero eigenvalue is larger by its kernel size. The projector onto eigenvalue $2^{m+n}$ is exactly subtraction of the average on each scalar fibre. The analogous statement holds on the other side. After collapsing those fibres, the twin classes of equal neighborhoods are precisely the redundant $g$ and $j$ coordinates by conciseness. Their different sizes distinguish the sides, proving semisymmetry. The degree, order and twin sizes recover all original dimensions.

The base is now $u+v=\beta(l,r)$. By the scalar-fibre star calculation in Section 4 there, each comparison acts affinely on the neighbor indices $r$ of each left vertex and $l$ of each right vertex. In fact comparing two choices of $g$ against the same right vertex shows that the differences of the resulting functionals evaluated on the changed $r$ equal the original evaluations up to a constant. Here every scalar permutation is a translation. These differences span the dual, giving the assertion on both sides.

The global affinity step there requires only independent prescription of $\beta(l,r_1),\beta(l,r_2)$ when the $T$ components are independent. This holds by restriction surjectivity. Explicitly a scalar output coordinate $\phi(r,v)$ is affine on the stars and at each fixed $v$. The identity
$$
 \phi(r_1+r_2,v_1+v_2)=\phi(r_1,v_1)+\phi(r_2,v_2)-\phi(0,0)
$$
for arbitrary $v_1,v_2$ under this independence makes the dependence on $v$ additive with a common linear part for all nonzero $T$ components. These arguments affinely span $P$, so the right map is affine everywhere.

After translating the image of the zero base edge back, the right map has form $(Br+Jv,Cv)$. Directions of the left stars determine $l$ uniquely, so the left first coordinate is $Al$ by affinity at the zero right vertex. The direction identity is
$$
 C\beta(l,r)=\beta'(Al,Br+J\beta(l,r)).
$$
For $s$ with $\beta(s,r)=0$ subtract the identities at $l,s$ from the one at $l+s$. This gives $\beta'(As,J\beta(l,r))=0$. For $r$ equal to either of two independent pure $T$ directions the maps onto $Z$ are surjective and their kernels together span $L$ by simultaneous evaluation. Thus $J=0$. The left second coordinate is $Cu$ by adjacency at $r=0$. Conversely these base comparisons lift using inverse dual actions on $g,j$, and the base translations lift by the same full equation translations with dual and final scalar parameters zero.

## 3. The 2-group kernel

The linear comparison $(A,B,C)$ of $\beta$ preserves $Y$, its left annihilator $\mathcal M$, and its joint image $U$. Thus it induces a comparison $(A_0,B_0,C_0)$ of $b$. Write
$$
 B(y,t)=(B_0y+Ft,Et),\qquad C|_U=C_0 .
$$
The image of $(0,M)$ has second coordinate $CME^{-1}$. Hence $C\mathcal M E^{-1}=\mathcal M'$ and by duality the induced maps on $T^*$ and the annihilator of $U$ must preserve $\mathcal D$. Section 1 forces $E=1$ and the identity on $Z/U$. Conversely all maps
$$
 C(u,h)=(C_0u+Qh,h),\qquad
 A(x,M)=\big(A_0x,CM-b'(A_0x,F(-))\big)
$$
work. The correction lies in $\operatorname{Hom}(T,U')$ and the formula is forced by evaluation. The choices are exactly the independent shears $F:T\to Y'$ and $Q:H\to U'$. They give an elementary abelian kernel since the action on $A$ is forced by the other data. Taking both zero gives a composition-preserving section.

For precision, the additional kernel over the base graph is elementary abelian. By the star equations its maps are translations of the dual and scalar coordinates by functions of the base vertices. Their parameters are equivalent to scalar functions $f(l,r,u)$ on base edges affine in $r$ at fixed $l,u$ and affine in $l$ at fixed $r,v=\beta(l,r)-u$. Indeed write
$$
 f(l,r,u)=P(l,u)-G(l,u)(r)=J(r,v)(l)-Q(r,v).
$$
Translation by $(G,P)$ on the left and $(J,Q)$ on the right gives exactly these maps. The constant and linear coefficients recover the parameters uniquely.

Each $f$ has reduced polynomial degree at most four. Here is the difference argument to check the modified evaluation space. Let $X_s$ translate $l$ by $s$ and $u$ by $\beta(s,r)$, and $Y_t$ translate $r$ by $t$. Two differences of the same kind kill $f$. For arbitrary $c_1,c_2,c_3\in Z$ choose three independent pure $T$ directions $t_j$ and evaluation inputs $s_i$ with $\beta(s_i,t_j)=\delta_{ij}c_i$, possible by Section 1. Different pairs of operators commute. In each pair the difference of the two orders of multiplying their differences is a translation times the central difference in $u$ by $c_i$. Expand the product of these three commutator differences. Two of the three rightmost differences in their respective pairs have the same kind and can be commuted to the right, annihilating the term. Hence all third central differences vanish. The squarefree representation of functions over $k$ gives degree at most two in $u$. At fixed $r$ the second affine expression for $f$ then has degree at most three in $l,u$, by evaluating its coefficients at zero and basis values of $l$. Affinity in $r$ at fixed $l,u$ gives degree at most four overall.

Compute the dimension $\delta$ and a basis by imposing these two affinity conditions on reduced monomials of degree at most four. After the substitution $u=\beta(l,r)-v$ the degree is at most eight. This takes polynomial linear algebra. Thus this kernel has order $2^\delta$. The base edge translation group has order $2^{m+n+a}$ and class at most two by the bilinear translation formulas. In particular the full kernel of projection to tensor comparisons has order
$$
              2^{\delta+m+n+a+7\dim Y+\dim H\dim U}
$$
and derived length at most $1+2+1=4$. The polynomial basis, translations on basis parameters, and individual shears give generators by lifting along the successive projections. The composition-preserving section and the conclusions on normal 2-subgroups and solvable radicals follow.

## 4. Signed selection and realization

By *Recovering hidden tensor automorphisms by relative subgroup counts*, Theorem A and Section 5, the defining-characteristic subgroup test for the tensor stabilizer modulo block scalars is a signed bit, and on success one can recover the subgroup and comparisons by signed coordinates. Here every invertible block scalar is one. By the kernel theorem this test is exactly whether the **full** graph automorphism group is a 2-group. Lift the recovered generators and adjoin the kernel generators above. Multiply the tensor comparison count by the displayed kernel order. This proves the signed conclusions, with the usual meaning of a signed bit as an integer zero-one gap verified over polynomial-length witnesses.

For an ordinary graph $D$ take the algebra over $k$ with orthogonal vertex idempotents and a square-zero ideal of arrows in both directions on edges, as in Section 7 of the semisymmetric graph construction. Its two-sided multiplication tensor is concise and square in its inputs. The algebra comparison projects onto graph comparisons with kernel conjugation by one plus the arrow ideal, since there are no arrow scalings over $k$. Multiplication isotopies project onto algebra comparisons with kernel two copies, up to opposite group, of the unit group. All units are one plus an arrow-ideal element. Thus the final automorphism group surjects onto $\operatorname{Aut}(D)$ with a 2-group kernel and a section. This is a single comparison-preserving reduction even when the input graph has isolated vertices.

In particular every finite group $F$ occurs as a split quotient by a normal 2-subgroup of the full automorphism group of an uncolored semisymmetric graph of diameter four. For a direct construction of $D$, take the right Cayley arcs of $F$ for a generating list, with each generator a separate color. The color-preserving permutations are exactly left translations. Replace each arc by a path of length three with separate tail and head colors indexed by the generator and give original vertices their own color. To remove colors without introducing any kernel, attach to every vertex three pendant paths with distinct positive lengths encoding its color by a fixed triple. The old vertices are exactly those of degree at least three. Deleting them reveals the attached paths, which permit unique extension because their lengths are distinct at each vertex. The trivial group uses one original vertex. For $O_2(F)=1$ the quotient is exactly the quotient by the full 2-core, and for radical-free $F$ it is exactly the quotient by the solvable radical.

The signed assertions concern the specified equations, with no action prescribed on the expanded graphs. The argument does not require or provide a signed generator algorithm for unrestricted tensor stabilizers.
