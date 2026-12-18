# Comparing tensors over extension fields by rank profiles and color refinement

*Research note with informal proofs*

**Theorem.** Fix an integer $s\ge1$. Over $k=\mathbb F_q$ of odd characteristic $p$ in explicit field coordinates there is an invariant recognition test and a deterministic algorithm that compares any accepted trilinear form to any target and returns a witness on success. Its bit cost is polynomial in the total dimension $N$, $p$ and $\log q$, with degree depending on $s$. For each fixed odd characteristic this is polynomial in the input length even over growing extensions.

Paths are allowed as quotient graphs, as are connected graphs that become discrete by color refinement after marking at most $s$ vertices. The examples in §3 have unbounded quotient dimension and arbitrary core. The final section reduces square-root extraction to witness search even in side dimension 14.

[Brooksbank, Maglione and Wilson](https://doi.org/10.1016/j.jalgebra.2022.04.014) use derivation algebras and give a polynomial-time criterion involving a one-dimensional densor space. We use the image of the derived Lie algebra to recover quotient covectors. In our examples with a nonzero quotient block the space of trilinear forms annihilated by all the same derivations has dimension at least $a^3$, where $a$ is the quotient dimension.

## 1. Intrinsic recovery

Let $T$ be trilinear on labeled spaces $X_1,X_2,X_3$ over $k=\mathbb F_q$, with $q$ odd. We compare under independent invertible maps. In formulas indexed by $i,j,k'$ the indices are distinct and the original argument order is retained.

Solve for the space $\mathfrak d$ of triples satisfying

$$
 T(D_1x,y,z)+T(x,D_2y,z)+T(x,y,D_3z)=0 .
$$

It is closed under componentwise commutators by subtracting the two iterated identities. Form

$$
 \mathfrak h=[\mathfrak d,\mathfrak d],\quad
 W_i=\sum_{H\in\mathfrak h}H_iX_i,\quad
 L_i=\{x\in X_i:T(x,W_j,W_{k'})=0\},\quad Q_i=X_i/L_i .
$$

These are intrinsic since isomorphisms conjugate derivations. Each $W_i$ is stable under $\mathfrak h$ by the commutator identity. Require $W_i\subseteq L_i$, $\dim Q_i\ge3$, and $T(L_1,L_2,L_3)=0$. The latter defines quotient pencils $B_i(u)=T(s_i u,-,-)|_{L_j\times L_{k'}}$ independent of the choice of linear sections $s_i:Q_i\to X_i$.

Compute the commutant of $\mathfrak h$ on each $W_j$ by linear equations. Require that its simultaneous eigenspaces over $k$ sum directly to $W_j$. Write $q=p^f$. For each commutant basis matrix $A$ and each element $e$ of an $\mathbb F_p$-basis of $k$, refine current parts by intersections with the eigenspaces at all $p$ prime-field scalars of

$$
 \sum_{i=0}^{f-1}(eA)^{p^i}.
$$

Use repeated powering. Distinct eigenvalues of $A$ in $k$ are separated by these trace values by nondegeneracy of the field trace. Verify that the nonzero parts span and that each original matrix acts by a scalar on each part. This rejects defective or nonsplit cases. When a joint eigenbasis exists the tests recover exactly its joint eigenspaces, with at most $\dim W_j$ nonzero parts at any step.

For each $i$ take $j$ to be the next cyclic index. For each recovered part $U\subset W_j$ form the span of $T(-,U,W_{k'})$ in $Q_i^*$. Require that each such span be a line and that the distinct resulting lines form a basis up to scaling. The dual basis now determines an unordered set of independent lines in $Q_i$. In particular there is no enumeration of all projective points in $Q_i$.

## 2. Rank profiles and the remaining scalars

Write $w(x)=\operatorname{rank}B_i(x)$ on a quotient. On its recovered lines join two vertices when $w(x+t y)$ has a unique minimum on $k^\times$ for representatives $x,y$. Scaling or reversing representatives permutes the parameters, making this intrinsic.

Compute the generic rank $\rho$ over $k(t)$ and a nonzero minor $g$ of size $\rho$. Elimination is polynomial by the minor formulas for pivots and remaining entries, with degrees bounded by the matrix size after cancellation. A zero pencil gives no edge. All exceptional nonzero parameters are roots of $h=\gcd(g,t^{q-1}-1)$, obtainable by modular powering. This polynomial splits with simple roots. For positive degree use the trace splitting above on multiplication by $t$ on $k[t]/h$ to read off all roots. Evaluate only at them. The remaining $q-1-\deg h$ parameters have rank $\rho$. A unique minimum is below generic rank since there are at least two parameters.

Require connected graphs. Initially color vertices by rank, marking an ordered tuple of at most $s$ distinct vertices with individual additional colors. Repeatedly refine by the current color and multiset of neighbor colors. Require that some tuple yields singletons. Test all tuples, keeping one successful source tuple. For the target try every ordered tuple of the same length, refining the disjoint union with corresponding marks. Use common identifiers for equal signatures. At most one bijection survives per tuple since the source is discrete. Test adjacency and ranks explicitly. Paths pass by marking one endpoint.

Each surviving match gives a quotient map up to one common scalar. In matched bases write $A_i x_j=c_j y_j$. If the minimizing parameters on an oriented edge are $t,t'$ then $t c_v/c_u=t'$ for its endpoints $u,v$. Propagate along a spanning tree, normalizing the first scalar to one, and check all edges.

Finally require sections such that all blocks with two section arguments and one $L$ argument vanish. These are obtained by linear equations for changes $d_i:Q_i\to L_i$ of preliminary sections since all terms quadratic in the changes vanish on $L_1\times L_2\times L_3$. With successful sections the tensor is

$$
 T(s_1u_1+v_1,s_2u_2+v_2,s_3u_3+v_3)
 =C(u_1,u_2,u_3)+\sum_i B_i(u_i)(v_j,v_{k'}).
$$

The core $C$ is independent of the successful sections. For a change $d$ between two such choices put $b_i=B_i(u_i)(d_j u_j,d_{k'}u_{k'})$. The three new vanishing conditions with the remaining argument taken to be $d_i u_i$ give the three pair sums zero. Odd characteristic forces all $b_i=0$, so the change in $C$ is zero.

An isomorphism transports successful sections to successful sections after reparameterization. Thus it suffices to test the core under each candidate triple and solve

$$
 B_i(u)(v,w)=B'_i(A_i u)(P_jv,P_{k'}w)
$$

simultaneously for invertible maps $P_i:L_i\to L'_i$. Conversely these equations and core equality give an actual block diagonal witness in the chosen sections.

There is no scan over the remaining three scalar multipliers. If both cores are nonzero, core equality determines their product uniquely or rejects the triple. A zero versus nonzero core also rejects. Multipliers of product one can be absorbed by scaling entire modes, so a single representative per product suffices.

When both cores vanish one may scale the large spaces by $d_i$ and the quotient spaces by $(d_jd_{k'})^{-1}$ independently on the source as a block automorphism. The possible quotient scalar triples are exactly those with square product. Indeed if the desired scalars are $a_i$, take $D^2=(\prod a_i)^{-1}$ and $d_i=a_i D$. Thus try just two products, one and a nonsquare. Start at $-1$ and repeatedly take a square root whenever the quadratic character is positive, computed by powering. Each step doubles the multiplicative order, so at most $\log_2 q$ steps occur. Use the trace procedure on multiplication by $t$ modulo $t^2-z$ for a square $z$.

For each candidate choice use a direct sum of the $L_i$ with two private copies of each dual. Include six alternating forms given by pairing each primal summand against one private dual and using negative transpose on the reversed pair. For each pencil basis slice include its matrix and negative transpose between the two indicated primal summands. All unspecified entries vanish. The target uses the matched quotient basis images. The sum of the radicals of the two private forms for $i$ is the sum of all summands except $L_i$, so any simultaneous isometry induces the required primal quotient maps. Conversely extend such maps by inverse transposes. [Ivanyos and Qiao, Theorem 7(1)](https://arxiv.org/pdf/1708.03495) provide deterministic simultaneous isometry with a witness in time polynomial in the dimensions, the number of forms, $p$ and $\log q$.

This proves the claimed running time. Failure of any recognition test on the source means that the method declines. If the source passes, failure on the target or any mismatch in the dimensions of corresponding input or recovered spaces certifies inequivalence. The algorithm needs neither the model of §3 nor knowledge of any parameters in advance.

## 3. Two infinite families

Take $a\ge3$, $u_0\ge3$ copies per coordinate, and $Q_i=k^a$. In each $L_i$ take identical labeled blocks indexed by functionals $f$ on $k^a$.

* For each coordinate functional take a block of dimension $u_0$.
* For each sum of consecutive coordinates take a block of dimension one.

Optionally include one field block $F=\mathbb F_{q^m}$ with $m\ge a$. Choose a $k$-linear injection $\ell:k^a\to F$ whose image contains $1$ and an element generating $F$ as a field over $k$. Define a common symmetric pencil $B(u)$ on these copies by $f(u)$ times the dot product on each labeled block, and by $\operatorname{Tr}_{F/k}(\ell(u)xy)$ on the optional field block. Cross blocks vanish. Take $X_i=Q_i\oplus L_i$ and use the displayed expansion in §2 with this pencil in all three positions and **any** trilinear core $C$.

We prove that the algorithm recovers exactly the displayed $L_i$ and coordinate lines even after arbitrary independent changes of basis.

**Step 1. Every derivation preserves the displayed large spaces.** Fix a standard basis vector $x\in L_i$ and take the other two arguments equal in coordinates to a standard vector of a repeated coordinate block indexed by $f$. Choose that vector at a position where $x$ has zero entry. The derivation identity then gives $f((D_i x)_Q)=0$ because the other two terms contain the corresponding entry of $x$. It suffices to do this for each basis vector $x$ of $L_i$, so such a position always exists. Vary $f$ over all coordinate functionals.

Write $A_i$ for the induced quotient maps of a derivation, $E_i$ for its restrictions to $L_i$, and $d_i$ for its blocks from $Q_i$ to $L_i$. Evaluate the identity on one quotient and two matching standard vectors of any labeled block. It says $f A_i$ is a scalar multiple of $f$. The coordinates and their consecutive sums force $A_i=\alpha_i I$.

**Step 2. The shear blocks vanish.** On two quotient arguments $u,v$ and one standard vector in a labeled block the identity reads $f(v)d_i(u)_s+f(u)d_j(v)_s=0$, where $s$ denotes the tested coordinate. Hence the three coordinate maps are multiples of $f$ whose coefficients sum to zero in pairs. They vanish in odd characteristic. On the field block, nondegeneracy of the trace pairing gives the identical equation in $F$ with $\ell$ replacing $f$. Taking an input mapped to $1$ gives the same conclusion.

**Step 3. Compute the derived action.** Choose scalars $\beta_i$ with $\beta_j+\beta_{k'}=-\alpha_i$, possible in odd characteristic. Put $R_i=E_i-\beta_i I$. The one-quotient identities say

$$
 R_j^{\mathsf T}B(u)+B(u)R_{k'}=0
$$

for each pair. By symmetry the equations hold for both pair orders. Over the rational function field in the entries of $u$, $B(u)$ is invertible. Its determinant is a product of nonzero linear factors with multiplicities and, if present, a field-block determinant nonzero at $\ell(u)=1$. Subtraction shows all $R_i$ coincide with a single $R$ skew for every $B(u)$.

Between distinct labeled blocks the two independent linear functionals force both cross blocks of $R$ to vanish. Between a labeled and a field block, specialize at a nonzero input killing the label. The field block is then invertible, forcing one cross block zero, and the original equation kills the other. On $F$, skewness for the trace pairing and the pairing twisted by a field generator implies commutation with multiplication by that generator. Thus $R|_F$ is multiplication by a field element, self-adjoint for the trace pairing and hence zero. On the one-dimensional blocks skewness also gives zero.

What remains is one independent skew matrix on each repeated coordinate block, acting identically in all three modes. Conversely every such simultaneous skew action is a derivation for any core. The scalar parts commute with everything. Each skew algebra equals its derived algebra by taking commutators of elementary skew matrices through a third distinct index. Thus $W_i$ is exactly the sum of the repeated blocks. Pairing these blocks in two modes yields precisely the span of all coordinate covectors in the remaining quotient, recovering $L_i$.

The commutant on $W_i$ consists of independent block scalars. Each block's skew matrices have images spanning that block and vanish on the others, killing off-diagonal intertwiners. Products of elementary skew matrices through a third index give off-diagonal matrix units up to sign, forcing scalar commutant within each block. This proves the required joint eigenspace and covector recovery.

**Step 4. Check the path.** At nonzero $u$ the rank equals the optional field dimension plus $u_0$ times the number of nonzero coordinates plus the number of nonzero consecutive sums. On $e_i+t e_j$ for nonzero $t$, variation occurs exactly at adjacent indices, with unique minimum at $t=-1$. The displayed splitting passes the last test. Each family is concise since nonzero quotient slices restrict nontrivially and the pencil has zero common radical.

For $C\ne0$, evaluation on three quotient arguments gives $\sum\alpha_i=0$. Every trilinear form pulled back from the three quotients is therefore annihilated by all the derivations found above. This proves the $a^3$ lower bound from the introduction.

## 4. A fixed-size reduction for witness search

Use §3 with $a=3$, three copies per coordinate, no field block and every core coefficient one. Then $\dim L_i=11$ and $\dim X_i=14$. Given a promised nonzero square $z$, take the target with the same core and all three pencils multiplied by $z$. A witness exists by multiplying the large spaces by the inverse of a square root. Both inputs pass by invariance.

Any witness induces $A_i=c_i\Pi_i$ where $\Pi_i$ is a path symmetry, because each edge minimum is at $-1$. Core equality gives $\prod c_i=1$. The determinant polynomial of the common pencil is nonzero and unchanged by reversal. Taking determinants in the pencil identities and canceling this polynomial gives $(z c_i)^{11}\det P_j\det P_{k'}=1$. These are formal polynomial identities since the original matrix equations are linear in the quotient variable. Multiplication gives $z^{33}(\prod\det P_i)^2=1$. Hence $z^{17}\prod\det P_i$ is a square root of $z$.

Removing the characteristic dependence from deterministic witness generation would thus yield deterministic polynomial bit time for square-root extraction over arbitrary odd finite fields. This implication gives no lower bound for decision.

