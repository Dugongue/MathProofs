# Uniform complexity of Manin’s extension theorem and the Whitehead pairing in dimension three

## Results

Fix $d\ge2$. The input consists of a finite simply connected simplicial complex $Y$, a finite simplicial pair $(X,A)$ and a simplicial map $f:A\to Y$. The target is part of the input. Assume its rational Postnikov section through $d$ is a product of Eilenberg–Mac Lane spaces. Equivalently, all the integral Postnikov invariants through $d$ have finite order. Indeed rationalization carries the tower to its rational tower, the rational class vanishes exactly when the integral class is torsion by finite type, and trivial rational invariants split the successive principal fibrations. Write $\mathrm{cd}$ for relative cohomological dimension with respect to all constant abelian groups. Take $N$ to be the total number of explicitly listed simplices, including faces, with standard incidence and vertex labels. We use binary integer arithmetic.

**Theorem 1.** Under these promises the following bounds hold.

1. For $\mathrm{cd}(X,A)\le d+1$, deciding extension is in P at $d=2$ and NP-complete for every fixed $d\ge3$. The reductions to this promise problem always return promised instances.
2. For $\mathrm{cd}(X,A)\le d$, one can compute $[X,Y]^f$ in the finite-orbit format of [Manin, Theorem A and §1.3](https://arxiv.org/abs/2007.10632) in $2^{\mathrm{poly}(N)}$ bit time, or $2^{O(N)}$ for fixed $Y,d$. The output includes an action of $G=\bigoplus_{j=2}^d H^j(X,A;\pi_jY)$, a complete irredundant list of orbit representatives in Postnikov coordinates, and their finite stabilizers. The action itself is induced by a map of spaces computed in polynomial time for fixed $d$.
3. For each fixed $Y,d$, a polynomial-size explicit orbit list for an action induced by a unital map $K_{\le d}\times P_dY\to P_dY$ on all such inputs exists exactly when $P_dY$ splits **integrally** as a product of Eilenberg–Mac Lane spaces. Otherwise the worst-case number of orbits is exponential or larger for every such action.

No bound on $\dim X$ other than finiteness is needed. The construction uses the polynomial-time **ordinary** Postnikov theorem. It avoids any additional polynomial-time hypothesis on Moore–Postnikov towers of maps between infinite models or on a relative homotopy testing subroutine.

**Theorem 2.** Take $d=3$. In the action constructed below, restrict $G$ to any free complement of its torsion subgroup. The resulting action is free with finitely many orbits. Counting these orbits is in #P uniformly. For each fixed $Y$ it is in FP if the Whitehead product

$$
\beta:\pi_2Y\times\pi_2Y\longrightarrow\pi_3Y
$$

vanishes, and #P-complete under polynomial-time Turing reductions otherwise. Hardness holds already for $A=\varnothing$ and three-dimensional sources. The count is independent of the complement. If $\pi_2Y,\pi_3Y$ are finite this is the ordinary number of relative homotopy classes. The criterion extends to infinite groups with torsion Postnikov class, where ordinary cardinality may lose all the information it detects.

The free-complement count can be read in polynomial time from the full orbit list and stabilizers. In particular at $d=3$ a polynomial algorithm for that format in general would give $\mathrm{FP}=\#\mathrm P$.

**Theorem 3.** At $d=3$ a different, more economical action admits a polynomial-size index for the full orbit list, with polynomial-time random access to representatives and stabilizer generators. It gives a polynomial-delay listing algorithm. Its scalar primary multipliers are characterized exactly in §6. The counting dichotomy of Theorem 2 continues to hold for its free-complement orbits.

The proofs below are mathematical arguments, without formal verification.

## 1. Cochains and the relative calculation

Put $L_j=\pi_jY$, $K_j=K(L_j,j)$, $K_{\le j}=\prod_{i=2}^j K_i$. Use normalized simplicial cochains. The ordinary Postnikov stage $P_j$ adds to a map $y$ into $P_{j-1}$ one coordinate $z_j$ with

$$
\delta z_j=k_j(y),\qquad k_j\in Z^{j+1}(P_{j-1};L_j).
$$

Here $P_1=*$, $k_2=0$. Denote by $q_j$ the order of $[k_j]$, with order 1 for zero. Choose $b_j$ with $\delta b_j=q_j k_j$ and $b_2=0$. This gives a map $v:P_d\to K_{\le d}$ with coordinates

$$
v_j(y)=q_j z_j-b_j(y_{<j}).
$$

The notation for cochains on spaces also denotes their pullbacks along simplicial maps.

We detail the computational input because uniformity matters. [Čadek, Krčál, Matoušek, Vokřínek and Wagner, Theorems 3.16 and 4.1 and §3](https://arxiv.org/abs/1211.3093) supply the groups, ordinary Postnikov stages with polynomial-time homology, polynomial-time $k_j$ and maps $Y\to P_j$, and polynomial-time homology for $K_j$. These statements apply in each fixed degree, including when $Y$ varies. Products of a bounded number of factors use Eilenberg–Zilber and tensor products of the chain equivalences. In particular no enumeration of the simplices of $P_j$ is required.

Here and below a polynomial-time chain equivalence to a polynomial-size free complex in the required degrees gives maps $F:C\to C^{\rm ef}$, $J:C^{\rm ef}\to C$ and $S$ with $1-JF=\partial S+S\partial$. A cocycle $c$ there has effective representative $J^*c$. If $\delta a=J^*c$, then $F^*a+S^*c$ is a primitive of $c$. Integer normal forms on the effective complexes thus compute $q_j$ and polynomial-time evaluators for $b_j$, with polynomial-bit coefficients. We use the polynomial Smith and Hermite algorithms with transformations, including solution of integral systems, by [Kannan and Bachem](https://doi.org/10.1137/0208040). Finite cyclic coefficients use integer representatives and slack variables for congruences. All matrix sizes, transformation bit sizes and evaluation times remain polynomial since only a fixed number of constructions are composed.

The same procedure works for the cochain complex

$$
D_q^r(T,B;L)=C^r(T,B;L)\oplus C^{r-1}(T,B;L),\qquad
D(a,b)=(\delta a,qa-\delta b).
$$

It satisfies $D^2=0$ and multiplication by $q$ is null-homotopic by $(a,b)\mapsto(b,0)$. Chain equivalences act on both summands and the induced cochain homotopy uses opposite signs on the two summands. We will only need relative pairs

$$
(U\times V,0\times V),\qquad
((U\times V)\times I,\ (U\times V)\times\partial I\ \cup\ (0\times V)\times I),
$$

where $U$ is a product of simply connected $K_i$ and $I=\Delta^1$. For the first, one may solve absolutely and subtract the pullback of the restriction by the retraction onto $0\times V$. For the second, the natural Eilenberg–Zilber reduction for the interval descends to the relative quotient, since all its maps and homotopies preserve the displayed subspaces by naturality. It gives the first relative chain complex tensored with $C_*(I,\partial I)$, a shift by one. Thus the relative computations also take polynomial time. Extending prescribed cochains to start a differential equation simply uses zero on the other nondegenerate simplices. Membership and degeneracy tests in these product models are polynomial in fixed degrees.

**Power lemma.** On $H^r(D_q)$ of either displayed pair, multiplying $U$ by

$$
s(q)=q\lfloor(d+1)/2\rfloor!
$$

induces zero for $r\le d+1$. One may take $s(1)=1$.

To see this, pull the class back by addition of $s=s(q)$ copies of $U$. On that product let $p_i$ set the $i$th copy to zero. Expand the identity as the product of the commuting sums $p_i^*+(1-p_i^*)$. The term with no active coordinate vanishes by relativity. The piece active on $t$ coordinates, after projecting out all other copies, is supported on the reduced tensor factors of those $t$ copies. Indeed the chain splitting by the basepoint and natural Eilenberg–Zilber identify the simultaneous kernel of the resets with this direct summand, also for the two-term coefficient complex above. Each reduced factor starts in degree 2 in the simplicial cocycle models. Hence $2t\le r$ is necessary for a nonzero piece. Pull back by the diagonal. By permutation symmetry the contributions for a given $t$ are equal and occur $\binom{s}{t}$ times. For $1\le t\le\lfloor(d+1)/2\rfloor$ this integer is a multiple of $q$, by $\binom{s}{t}=(s/t)\binom{s-1}{t-1}$. The null-homotopy for $q$ finishes the proof. The large product in this argument is never built by the algorithm.

## 2. A triangular action with an explicit multiplier

Write $Q=\prod_{j=2}^d q_j$. We construct a map $T:K_{\le d}\times P_d\to P_d$ strictly unital in the first variable, associative up to homotopy fixed when both parameters are zero, and cochains $e_j$ vanishing for zero parameter such that

$$
v_j(T(u,y))=v_j(y)+m u_j+\delta e_j(u,y),
\qquad
m=Q\prod_{j=2}^d s(q_j)^2.
\tag{1}
$$

Its first $j$ coordinates depend only on $u_{\le j},y_{\le j}$. When $u_{<j}=0$, all coordinates below $j$ are unchanged and its $j$th coordinate is exactly $z_j+(m/q_j)u_j$.

Start with multiplier $M=Q$. At stage $j$ the lower map $T_{<j}$ is already constructed with current multiplier $M$. Seek output $z'$ and correction $e$ on $K_{\le j}\times P_j$ solving

$$
D(z',e)=\big(k_j(T_{<j}),\ b_j(T_{<j})+v_j(y)+M u_j\big)
\tag{2}
$$

with $q=q_j$. This right side is closed because $\delta b_j=q_j k_j$. On the subspace $u_{<j}=0$ prescribe $(z_j+(M/q_j)u_j,0)$, a solution there. Subtracting the differential of any extension of these data leaves a relative cocycle. Its class vanishes after scaling **all** parameters by $s(q_j)$, by the power lemma on $K_{<j}$ and functoriality on the remaining factor. The pulled-back lower map and corrections now have multiplier $s(q_j)M$, and the pulled-back boundary data are exactly the required ones at that multiplier. Solve the relative equation by §1 and continue with the new multiplier. This establishes (1) and the triangular formula before the last round of scalings.

For associativity, take the two endpoint maps

$$
T(u,T(w,y)),\qquad T(u+w,y).
$$

Both have corrections in (1) relative to $v_j(y)+M(u_j+w_j)$, respectively $e_j(u,T(w,y))+e_j(w,y)$ and $e_j(u+w,y)$. At $u=w=0$ they agree with $y$ and the corrections are zero. Build the homotopy and its corrections one stage at a time on $(K_{\le d}^2\times P_d)\times I$. Use (2) with the lower homotopy in place of $T_{<j}$ and $u_j+w_j$ in place of $u_j$. Prescribe the endpoint data just given and the constant data at $u=w=0$. This is exactly the second relative pair. Scale both parameters by $s(q_j)$ to kill its obstruction and solve, retaining the already constructed lower homotopy by pullback. At every scaling the new endpoints and corrections are those for $T_{\rm new}(u,y)=T_{\rm old}(s(q_j)u,y)$, including at the composite endpoint. Thus the final multiplier is the displayed $m$. All maps, corrections and homotopies so obtained are polynomial-time evaluable on fixed-dimensional simplices. In particular this proof controls the relative homotopy required for the group law.

On maps extending a fixed boundary, $u$ is a relative cocycle and $T$ fixes that boundary strictly. The unit and the homotopy just proved give an action of $G$ on relative homotopy classes. For two extensions $y,y'$ the difference $v(y')-v(y)$ defines a class in $G$ invariant under relative homotopies by the prism formula. By (1) translation by $g$ changes that class by $mg$. Stabilizers are therefore contained in $G[m]$.

## 3. The finite search and its cost

First work with the boundary map into $P_d$. The comparison $Y\to P_d$ has $d$-connected homotopy fibre. Relative lifting obstructions start in degree $d+2$, with constant coefficients since $P_d$ is simply connected. Consequently extension to $P_d$ is equivalent to extension to $Y$ under the bound $d+1$ on cohomological dimension. Homotopy lifting on the relative cylinder gives a bijection of relative homotopy classes under the bound $d$, since the cylinder pair shifts relative cohomology by one. Use a fibration replacement and the homotopy extension property for the prescribed boundary. For the Kan model $P_d$, simplicial maps and simplicial relative homotopies compute these classes, by the realization comparison and the mapping-space fibration for a cofibration.

At a node of the search the coordinates through $j-1$ are fixed. Solve the linear equations for $z_j$ with prescribed boundary. If inconsistent, discard the node. Otherwise take a particular solution and add representative cocycles for

$$
G_j/((m/q_j)G_j),\qquad G_j=H^j(X,A;L_j).
\tag{3}
$$

Every full extension can be moved into this list stage by stage, up to its $G$-orbit. Indeed the difference from a suitable candidate represents a multiple of $m/q_j$ in $G_j$. Use a parameter in the $j$th factor alone and the triangular property to remove that multiple without changing any lower coordinate. The remaining relative coboundary is removed by a vertical homotopy in the principal $K_j$-fibre. This homotopy lifts through the remaining stages relative to the boundary, because the tower consists of fibrations. This proves the assertion by induction, without needing to compute any higher coordinates during the reduction of a lower one.

Each choice in (3) has polynomial bit length by normal forms, as does a particular solution at every step by induction on the fixed depth. The cochain equations only use simplices of dimension at most $d+1$. Thus a nondeterministic path is a polynomial certificate. At $d=2$ the one linear test suffices. Deterministically there are at most $\prod_j |G_j/(m/q_j)G_j|$ full candidates, and at most $d$ times this bound for all the nonroot nodes. Each $G_j$ has polynomially many generators and $m$ has polynomial bit length. For fixed $Y$ there are $O(N)$ generators and $m$ is constant. This proves the two claimed exponential bounds for the enumeration.

To compare two candidates, solve

$$
mg=[v(y')-v(y)]\quad\text{in }G.
$$

The possible parameters form an empty set or a coset of $G[m]$. Enumerate them by normal forms with polynomial-bit representatives. There are at most $m^{\#\text{generators of }G}$ possibilities. For each, test the existence of a relative homotopy between $T(g,y)$ and $y'$ by the **same** extension algorithm into $P_d$ on the marked cylinder with both ends fixed. This use of the algorithm only asks for a map into the stage itself, so no cohomological dimension hypothesis is needed. Through degree $d+1$ the cylinder has $O_d(N)$ simplices by the prism decomposition, enough for every test. Pairwise comparisons remove duplicates, and comparison to oneself returns the stabilizer. Products of a fixed number of these exponential costs obey the original bounds.

### The explicit orbit-list threshold

For any unital map $K_{\le d}\times P_d\to P_d$ take its first axis $a:K_{\le d}\to P_d$ at the basepoint of $P_d$. On homotopy groups the action sends $(g,x)$ to $a_*g+x$, by the product formula. If $a_*$ is surjective in every degree, then it is an isomorphism in every degree, since surjective endomorphisms of finitely generated abelian groups are invertible. The Whitehead theorem gives the integral splitting. If $P_d$ does not split, take a wedge of $n$ copies of $S^j$ for each $2\le j\le d$, with the common point marked. At some degree $j$, the image of $a_*$ has index at least two, so the coordinatewise cosets on the $n$ spheres of that degree distinguish at least $2^n$ orbits. This single family works even if the target map is chosen anew for each input. The number of simplices is $O_d(n)$. Conversely a split stage has $q_j=1$ throughout. The coordinate change $z_j\mapsto z_j-b_j(y_{<j})$ is triangularly invertible and reduces extension to independent linear systems. If they are solvable the classes form one free transitive orbit. This is polynomial uniformly on split stages. The lower bound is specific to target-induced actions and explicit listings.

### The NP lower bound

For completeness take $M=S^2\cup_3 e^3$, a Moore space with a fixed finite simplicial model. It is simply connected and rationally contractible by the rational Hurewicz theorem. Its first two groups are $\pi_2=\pi_3=\mathbf F_3$. Indeed Hurewicz gives the first, and Whitehead’s certain exact sequence gives $\pi_3=\Gamma(\mathbb Z/3)$ since $H_4=H_3=0$. A universal quadratic map from the cyclic group is generated by its value at 1, killed by 3 because $2=-1$ and the square multiplier is 4. Squaring modulo 3 realizes order 3. Its third invariant is a nonzero multiple of the square of the fundamental class on $K(\mathbf F_3,2)$. To see this, the same exact sequence for that Eilenberg–Mac Lane space gives $H_4=\Gamma(\mathbb Z/3)$ and $H_3=0$, so mod-3 cohomology in degree 4 is one-dimensional. Pullback to $\mathbb{CP}^2$ detects the square. A zero invariant would retain this square on $P_3M$, impossible since $M\to P_3M$ is 4-connected and hence injective on pullback in degree 4, with $H^4(M;\mathbf F_3)=0$.

For a graph take a wedge of 2-spheres indexed by its vertices and one marked sphere $0$ mapping by the generator to $M$. For each edge $uv$ attach a 4-cell by

$$
(\iota_u-\iota_v)\circ\eta-\iota_0\circ\eta
$$

with $\eta:S^3\to S^2$ the Hopf map. On the wedge a choice of classes $a_i\in\mathbf F_3$ with $a_0=1$ describes the map up to homotopy. The attaching obstruction is $(a_u-a_v)^2-1$ in $\Gamma(\mathbb Z/3)$ by naturality of the universal quadratic map, given by composition with $\eta$. Thus extension is equivalent to proper 3-colourability. Each attaching template is fixed, so simplicial approximation of the attaching map, a triangulated mapping cylinder and a cone, glued along fixed sphere models, give polynomial size and dimension 4. This standard replacement is relative to the wedge. Equivalently use a finite simplicial mapping cylinder of dimension at most source dimension plus one or target dimension, whichever is larger, and subdivide the glued finite cell models. Only finitely many local templates are needed. Hence the same reduction works for every $d\ge3$. This proves Theorem 1.

## 4. A formula for three-dimensional orbit counts

Set $L=\pi_2Y$, $B=\pi_3Y$, $q=q_3$, $k=k_3$, and write

$$
C=H^2(X,A;L),\qquad E=H^3(X,A;B),\qquad R=H^1(X,A;L).
$$

Assume $\mathrm{cd}(X,A)\le3$. If there is no primary cocycle extending the boundary, return zero. Otherwise the primary relative homotopy classes form a torsor for $C$. Every primary class $x$ lifts, since the obstruction group $H^4(X,A;B)$ vanishes. Over a fixed representative of $x$ the vertical lift classes form a torsor for $E$. Allowing arbitrary relative homotopies identifies exactly the orbits of the monodromy homomorphism

$$
\partial_x:R\longrightarrow E.
$$

Indeed the loop group of the primary mapping space at $x$ is $R$ by suspension, and lifting a loop translates the vertical classes by its image. Two lifts over $x$ joined in the total mapping space differ by this translation, and conversely a lifted loop followed by a vertical homotopy joins any such pair.

For an explicit calculation put $Z=X\times I$ and $D=X\times\partial I\cup A\times I$. If $h\in R$ is represented on the cylinder by its relative suspension $H\in Z^2(Z,D;L)$ and $x$ also denotes the stationary primary map, then up to the common choice of prism sign

$$
\partial_x(h)=[k(x+H)-k(x)]\in H^4(Z,D;B)=E.
\tag{4}
$$

Subtract the stationary lifted cochain from a proposed lift along the loop to obtain this obstruction to ending at the starting lift. A change of endpoint changes the obstruction by precisely the vertical difference under the suspension isomorphism. This proves (4) and also gives a polynomial-time algorithm on generators by evaluating $k$ on prisms. Since $qk=\delta b_3$, the difference in (4) multiplied by $q$ is a relative coboundary. Thus $I_x=\operatorname{im}\partial_x\subset E[q]$ is finite.

The polarization identity is

$$
\partial_x(h)=\partial_0(h)+\beta_*(x\smile h).
\tag{5}
$$

Here $\partial_0$ means the calculation at the constant map with constant marking, and in the cup product we use the absolute class of $x$ with the relative class $h$. To verify (5), on $K=K(L,2)$ the mixed cocycle $k(u+v)-k(u)-k(v)$ vanishes on $K\vee K$. The Künneth and universal coefficient theorems identify $H^4(K^2,K\vee K;B)$ with $\operatorname{Hom}(L\otimes L,B)$ because the reduced factors begin in degree 2. On a product of two 2-spheres the obstruction to extending from the wedge is the Whitehead product of the two images, by the attaching map of the top cell. Each sphere lifts, with lift unique up to homotopy. Thus the mixed class corresponds to $\beta$, with the attaching orientation determining the sign. The cup product paired by $\beta$ represents the same relative class, as it has those evaluations. Pull back along $(x,H)$ and desuspend to obtain (5). This also shows $q\beta=0$.

Choose splittings $C=C_f\oplus C_t$ and $E=E_f\oplus E_t$ into free and torsion summands. Restrict the action of §2 to $C_f\oplus E_f$. It is free by (1). Choose an origin $x_0$ of the primary torsor. The number of its orbits on the full relative mapping set is

$$
\boxed{\displaystyle
\mathcal N_m=(m/q)^{\operatorname{rank} E}
\sum_{c\in C/m C_f}
\frac{|E_t|}{|I_{x_0+c}|}.}
\tag{6}
$$

Indeed the $C_f$-parameter translates the primary class by $m C_f$ freely. After fixing one primary representative in each coset the remaining translations are exactly $(m/q)E_f$ on the secondary quotient $E/I_x$, by triangularity. Formula (5) also shows that $I_x$ is unchanged under $m C_f$. More generally each full $G$-orbit with stabilizer $S$ contributes $|\operatorname{Tor}G|/|S|$ free-complement orbits since $S$ is torsion. This proves complement independence and the assertion about reading the count from an orbit list. If $C,E$ are finite, (6) counts the classes themselves.

In (6) all the groups, a primary origin and the maps on generators can be computed in polynomial time for each selected $c$. A #P machine guesses the canonical normal-form coordinates of $c$, then a binary integer strictly below the corresponding summand including the prefactor, rejecting out-of-range strings. Fixed lengths determined by the computed bit sizes give one computation for each admissible choice. Thus the count lies in #P. For $\beta=0$ all summands coincide by (5), proving the FP assertion. Vanishing of $\beta$ itself can be tested by the mixed evaluations above on a finite list of pairs of generators.

## 5. Graph partition functions already in dimension three

For a finite loopless graph $\Gamma$ take the wedge of a 2-sphere for each vertex and a circle for each edge. For an oriented edge $e=uv$ attach a 3-cell using the product attaching map of $S^1\times S^2$ followed on the wedge by the $e$th circle and the difference $\iota_u-\iota_v$ of the two spheres. Equivalently, glue the top cell by the Whitehead product of these maps in degrees 1 and 2. Again this uses fixed templates of linear total size. Denote the result by $X_\Gamma$. Cellular differentials vanish, since the degree on the spheres of each attaching map is zero. Hence

$$
C=L^{V(\Gamma)},\quad R=L^{E(\Gamma)},\quad E=B^{E(\Gamma)}.
$$

Each generator of $R$ supported on one circle comes by pullback from $S^1$ by collapsing the other wedge factors and extending over the 3-cells. Consequently $\partial_0=0$ by naturality and additivity. The map $S^1\times S^2\to X_\Gamma$ for edge $e$ sends its top cell onto that edge cell with degree 1 and reads $x_u-x_v$ on $S^2$ and $h_e$ on $S^1$. Thus (5) reads

$$
\partial_x(h)_e=\beta(x_u-x_v,h_e).
$$

Write $L=L_f\oplus L_t$ and $D_0=L/mL_f$. Formula (6) becomes $(m/q)^{|E(\Gamma)|\operatorname{rank} B}$ times the graph partition function with spin set $D_0$ and symmetric positive integer matrix

$$
W_{ab}=\frac{|\operatorname{Tor} B|}{|\beta(a-b,L)|}.
$$

This is well defined by $q\beta=0$ and $q\mid m$. Every diagonal entry is $|\operatorname{Tor} B|$. If $\beta\ne0$, some off-diagonal entry is strictly smaller, giving a positive two-by-two principal determinant. The matrix is connected and nonbipartite by positivity. The [Bulatov–Grohe dichotomy](https://doi.org/10.1016/j.tcs.2005.09.011) for nonnegative symmetric matrices therefore gives #P-hardness. Equivalently see [Grohe and Thurley, Theorem 3.2](https://arxiv.org/abs/1104.0185). Self-loops, if allowed in the graph convention, can be deleted with a known constant factor. Parallel edges simply have separate circles and cells. The prefactor has polynomial bit length and can be divided out. This proves Theorem 2.

For the Moore target of §3 the product is twice multiplication up to a unit by polarization. In this case (6) is the elementary identity

$$
|[X_\Gamma,M]|=\sum_{x:V(\Gamma)\to\mathbf F_3}
3^{\,\#\{uv\in E(\Gamma):x_u=x_v\}}.
$$

Replacing every edge by $|V(\Gamma)|+1$ parallel edges and reducing this count modulo $3^{|V(\Gamma)|+1}$ recovers the number of proper 3-colourings in one call. In particular the three-dimensional counting obstruction coexists with the polynomial primary extension test for the same sources.

For the same target every unital action as in Theorem 1 fixes the primary class on a wedge of $n$ two-spheres. In fact its $K(\mathbf F_3,2)$ axis has zero map on $\pi_2$ because a nonzero scalar pulls the third invariant back to a nonzero square. All $3^n$ classes occur, forcing $3^n$ orbits on a complex of linear size. One may wedge on a 3-sphere to attain dimension exactly 3. For arbitrary finite abelian orbit lists the counting argument gives the complexity-theoretic obstruction independently of how the action was chosen.

## 6. Sharp scalar actions and indexed orbit representatives

We finish by constructing a particularly simple action at $d=3$. For $r>0$ ask that the primary coordinate be $x+r a$ for parameters $(a,b)$ into $K(L,2)\times K(B,3)$. Then the exact conditions are

$$
q\mid r^2,\qquad r\beta=0.
\tag{7}
$$

For necessity, restriction to the $K(L,2)$ axis must lift multiplication by $r$ through the third invariant. Whitehead’s certain exact sequence for $K(L,2)$ gives $H_4=\Gamma(L)$ and $H_3=0$, so $[k]\in\operatorname{Hom}(\Gamma(L),B)$. Multiplication by $r$ acts on the universal quadratic group by $r^2$, proving the first condition. For the second, a Whitehead product between different factors in the domain vanishes. Its image is $\beta(r a,x)$ on arbitrary elements of the two second homotopy groups, using the unit.

For sufficiency (5) at the level of the universal mixed class and (7) imply that $k(x+r a)-k(x)$ is exact on $K(L,2)^2$. Choose a degree-three primitive $c(a,x)$, vanishing at $a=0$ by subtracting the pullback of its restriction. Then set

$$
T_r((a,b),(x,y))=(x+r a,\ y+b+c(a,x)).
$$

This is a simplicial map by the equation for $c$, with strict unit. The associativity difference in the last coordinate is the closed cochain

$$
c(a',x)+c(a,x+r a')-c(a+a',x).
$$

It vanishes on $a=0$ or $a'=0$. The relative third cohomology of the product of the three $K(L,2)$ factors relative to these two faces is zero, since both reduced parameter factors start in degree 2. A relative primitive therefore gives a vertical homotopy fixed there. This proves the group law on classes. The uniform choice $r=q$ works, and §1 computes $c$ in polynomial time. No factorization of $q$ is needed for this choice.

For nonempty primary torsor choose an origin. The full orbits are indexed exactly by $C/rC$, since the secondary parameter acts by all translations in $E$. Given any normal-form index, produce the corresponding primary cocycle $x$ and solve for one lift $y$ by linear algebra. To obtain its stabilizer, the primary projection must lie in $C[r]$. Every element there has a stabilizing lift because the secondary action is transitive over a primary class. The kernel is exactly $I_x$ by §4. For each generator $a$ of $C[r]$, take the image of $(x,y)$ under $(a,0)$ and choose a primary relative homotopy back to $x$ by solving the linear cylinder equations. Lift it from the new map, prescribing the starting end and the boundary. This is another linear system with a solution by homotopy lifting. The final lift differs from $y$ by a relative cocycle representing some $b'\in E$. The pair $(a,-b')$ stabilizes the original class, since constant secondary translation commutes with this transport. These pairs together with $(0,I_x)$ generate the stabilizer. This is polynomial in the input and index sizes. Normal-form traversal now gives polynomial delay, including the tests for the first and last index.

For a free complement the same argument as (6) applies with $m$ replaced by $r$ in the primary quotient and prefactor 1. Condition $r\beta=0$ ensures the summand is well defined. The graph partition argument works unchanged with spin set $L/rL_f$. This proves Theorem 3 and explains how an efficiently indexed orbit list can still have a hard sum of orbit sizes.
