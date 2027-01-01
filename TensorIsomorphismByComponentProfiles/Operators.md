# Using a space of operators instead of an entire commutant

Work first over a represented finite field $k$. Use the covariant action on a three-tensor $T$ with local spaces $V_1,V_2,V_3$. Pass to local supports, retaining determinant constraints at full sites, and compare ranks before doing so. A deficient site permits an arbitrary determinant by extension on a complement. Zero is immediate.

For a concise tensor put
$$
E_{ij}=\{(a,c):a_iT=c_jT\}
\ \subseteq\ \operatorname{End}(V_i)\times\operatorname{End}(V_j)^{\rm op}.
$$
Both projections are injective. The opposite convention follows by transferring successive actions in reverse order. The units act as paired stabilizers $\iota_{ij}(a,c)=(a,c^{-1})$ on the indicated sites with the identity elsewhere. Let $A$ be the first image of $E_{12}$.

A subspace $S(T)\subseteq\operatorname{End}(V_1)$ will be used only when it can be obtained by polynomial-time linear algebra over the input field, commutes with field extension and satisfies $S(gT)=g_1 S(T)g_1^{-1}$ for all geometric changes of basis. The following concrete choices suffice here. Compute the projection $P_1$ onto the first coordinate of
$$
\mathfrak d(T)=\{(X,Y,Z):(X_1+Y_2+Z_3)T=0\}.
$$
Use $P_1$ itself, $P_1\cap\operatorname{Cent}(A)$, or $\operatorname{Cent}(A)$. These choices meet the requirements by their equations. Derivation algebras in tensor comparison have been studied by [Brooksbank, Maglione and Wilson](https://arxiv.org/abs/2005.04046).

**Theorem.** Fix $b$. It suffices that one ordering of the sites and one of these choices satisfy
$$
\dim S(T)\le b,\qquad D=\operatorname{Cent}(S(T)),\quad U=D\cap A,\qquad
\dim D-\dim U\le b.
$$
On this class prescribed-determinant comparison is decidable in deterministic polynomial time in dense length and $\log |k|$. The dimensions of $D$ and of all three pair commutants may grow without bound. The conclusion also holds for the determinant equations and auxiliary roots used in [Profiles](Profiles.md). No basis for the displayed algebras is part of the input.

## Construction

We recall the input to the proof from [seven parameters for intertwiners](../TensorIsomorphismBySmallCommutants/Sections.md). Given linear equations for maps such that, whenever invertible solutions exist, the whole solution space is free of rank one over a known endomorphism algebra with generators precisely the isomorphisms, the construction produces a polynomial family in seven parameters. At every geometrically solvable instance the valid parameters contain a nonempty open, with invertibility and the rank test imposed. Its kernel construction also gives a list $h_i$ spanning the solution space on that open. For a pair algebra, its unit determinants factor as a projection to a torus of dimension at most two followed by a monomial map. The projection is defined over $k$ and geometrically is a product projection with irreducible fiber. Only the exponent matrix is needed to write the determinant equations.

Compute the same data on the target $T'$ and reject incompatible dimensions. Use a variable linear isomorphism $\alpha:S(T)\to S(T')$. Seek an invertible $P$ with
$$
P x=\alpha(x)P\qquad(x\text{ in a basis of }S(T)).
$$
An invertible solution identifies this solution space with the right regular module of $D$. Obtain $P_0,h_i$ as above. Put $D=U\oplus L$, $\ell=\dim L$, with projection $\pi:D\to L$ along $U$. Form
$$
P=P_0+\sum_{a=1}^{\ell(\ell+1)} b_a\sum_i t_a^i h_i,\qquad
\widehat P=P(1+d),\qquad d\in L.
$$
Here the $b_a,t_a$ and coordinates of $d$ are further variables. Require the rank test, invertibility of $P_0,P,1+d$, the intertwining equations and invertibility of
$$
L\longrightarrow L,\qquad z\longmapsto\pi((1+d)^{-1}z).
$$

Now apply the seven-parameter construction to the remaining pair. If $M_s$ are the slices after the first change $\widehat P$ and $N_s$ the target slices, solve $Q M_s=N_s H$ for an invertible pair. The endomorphism algebra is $E_{23}$ in the transpose convention for the second coordinate because the first change only remixes slices. The selected triple is $g^0=(\widehat P,Q,H^{-\mathsf T})$. Include the rank, equation and invertibility tests.

The final determinant tuple is that of $g^0$ multiplied by the two monomial maps for $E_{23}^\times$ and **$U^\times$** with independent torus variables. Use the inverse of the first projection of $E_{12}$ to give $U$ its paired action. This restriction is essential since the first correction must centralize $S(T)$. All the required paired modules are explicit, using the dual at the opposite site and negating its determinant exponent. Impose the requested determinant equations on this tuple. All denominators can be inverted with extra variables. The number of variables is bounded in terms of $b$ and the degrees are polynomial. Setting $\ell=0$ dispenses with the extra parameters and the last test on $L$.

## Why the parameters suffice

Fix any actual geometric comparison $g$ satisfying the prescribed equations. Its first matrix determines $\alpha$. Write $e=g_1^{-1}P\in D$. To make $\widehat P^{-1}g_1\in U^\times$ we need
$$
\pi(e)+\pi(e d)=0.
$$
Require $z\mapsto\pi(e z)$ on $L$ invertible, so $d$ is uniquely determined and varies regularly. Both this test and invertibility of $1+d$ are open conditions on the linear data $(\pi(e),z\mapsto\pi(ez))$, and both hold at $e=1$. If $e(1+d)\in U$ is invertible, its inverse belongs to $U$ by Cayley–Hamilton.

For generic first parameters the $g_1^{-1}h_i$ span $D$. The values of the curve $\sum_i t^i g_1^{-1}h_i$ span $D$ over the infinite algebraic closure by coefficient comparison. Their images in the linear data space include a basis of the image using at most $\ell(\ell+1)$ samples. Thus the extra coefficients make the linear data dominant onto their image. The two open conditions hold generically, as does invertibility of $P$, which holds at $b_a=0$ for all $a$. These opens intersect in the irreducible parameter space.

The first correction $u=\widehat P^{-1}g_1$ now belongs to $U^\times$. Write $\iota_{12}(u)$ using the identification above. Removing this correction on the right leaves first matrix $\widehat P$, so the remaining pair construction succeeds on a nonempty open. There is then a unique factorization for the chosen parameters
$$
g=g^0\iota_{23}(v)\iota_{12}(u).
$$
Conversely in this expression $e=u^{-1}(1+d)^{-1}$. Left multiplication by $u^{-1}$ induces an automorphism of $D/U$ as a vector space. Thus the test on $L$ written in the construction is precisely the invertibility needed for unique reconstruction of $d$. No ideal assumption on $U$ is used. The reconstructed $\alpha$ also agrees because $u$ centralizes $S(T)$.

Replacing the two auxiliary torus points by unit lifts therefore identifies the lifted chart with an open in the original comparison variety times affine parameter space, meeting the fiber over each geometric comparison. All inverse operations use regular matrix inversions on the specified opens. The actual comparison variety is empty or a group translate with disjoint irreducible components. Each such component stays irreducible and nonempty on passing to this open. The unit projections have geometric product fibers as above. Hence the chart and the comparison variety have the same Frobenius set of geometric components. The [fixed-variable component lemma and Lang argument](../TensorIsomorphismBySmallCommutants/Components.md) decide the problem. The same reasoning works with additional multiplicative equations defining a group translate, since the factorization records the actual determinant tuple and leaves extra root coordinates unchanged.

## An infinite family with no small mode or pair commutant

Let $a,b\ge2$, and take the multiplication
$$
k[t]_{\le a}\times k[t]_{\le b}\longrightarrow k[t]_{\le a+b}
$$
in characteristic zero or characteristic greater than $\max(a,b)$. Regard the two input slots as duals for the covariant action. A derivation in map notation satisfies
$$
C(fg)=A(f)g+fB(g).
$$
Comparing the decompositions of $t^{i+j+1}$ at $(i+1,j)$ and $(i,j+1)$ gives
$$
A(t^{i+1})-tA(t^i)=t^i D(t),\qquad
B(t^{j+1})-tB(t^j)=t^j D(t)
$$
where $D=A(t)-tA(1)=B(t)-tB(1)$. Taking $i=a-1$ gives $\deg D\le2$. The recurrence yields $A(f)=A(1)f+D f'$, and the top degree gives $A(1)=c-aD_2 t$ for $D_2=[t^2]D$. Likewise $B(1)=c'-bD_2 t$. Conversely these formulas work, with $C(h)=(A(1)+B(1))h+D h'$. Thus the first projection has dimension four. Its commutant is scalar since $t\,d/dt$ has distinct eigenvalues and $d/dt$ links consecutive basis vectors. Passing to negative transposes preserves the conclusion.

A pair transfer is a derivation with one zero component, with the relevant sign convention. Vanishing of $A$ or $B$ forces $D=0$ from the first two monomials. Vanishing of $C$ does so as well. All pair transfers are therefore scalar. Multiplication is concise since it has no input kernel and the products span the output. Each pair commutant at a site is the entire matrix algebra. All mode dimensions and their complementary dimensions tend to infinity with $a,b$. The scalar common transfer algebra also precludes any nontrivial direct-sum decomposition. The theorem applies against arbitrary targets in arbitrary bases.

Even the raw derivation projections can all be large. Multiply this tensor sitewise by diagonal pairs of dimensions $d$ on sites $1,2$ and $e$ on sites $2,3$. The first image of $E_{12}$ is exactly the full matrix algebra on the $d$ register. Indeed an operator on site 2 transferred from site 1 must be trivial on the $e$ register by comparing coefficients at site 3. Comparing the two $d$ indices then leaves pair transfers on the original tensor in each block. The identical argument gives the $e$ algebra on $2,3$ and scalar transfers on $1,3$. In particular every pair commutant grows with the base dimensions.

Each raw derivation projection contains the matrix algebra on every incident register by the paired stabilizer equations. Yet $P_1\cap\operatorname{Cent}(A)$ consists exactly of the original first projection tensored with $I_d$. For inclusion in that space, write its elements as $X\otimes I_d$ and restrict the derivation equation to one matching label on each added pair. This gives an original derivation with first coordinate $X$. The reverse inclusion follows by tensoring the original derivation with identities. Consequently $D=A$ and the test again succeeds for arbitrary $d,e$.
