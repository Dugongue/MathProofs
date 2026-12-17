# Polynomial tensor comparison from commutators and slice ranks

*Research note with informal proofs*

We give an isomorphism-invariant test on trilinear forms over odd finite fields. On accepted sources we decide isomorphism to any target and return a witness in deterministic time polynomial in the dimensions and the numerical field size. The examples include arbitrary cubic arrays as a quotient block, with unbounded quotient dimensions. The surrounding blocks constrain the maps allowed on this array. Consequently this does not solve unrestricted tensor isomorphism.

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

Compute the commutant of $\mathfrak h$ on each $W_j$ by linear equations. Require that its simultaneous eigenspaces over $k$ sum directly to $W_j$. Refine by a basis of the commutant, intersecting each current subspace with the kernels of $A-\lambda I$ for every $\lambda\in k$. The nonzero final intersections are the joint eigenspaces. Reject if their dimensions do not sum to $\dim W_j$. At each step at most $\dim W_j$ nonzero parts survive.

For each $i$ take $j$ to be the next cyclic index. For each recovered part $U\subset W_j$ form the span of $T(-,U,W_{k'})$ in $Q_i^*$. Require that each such span be a line and that the distinct resulting lines form a basis up to scaling. The dual basis now determines an unordered set of independent lines in $Q_i$. In particular there is no enumeration of all projective points in $Q_i$.

## 2. Recovering the remaining choices

Write $w(x)=\operatorname{rank}B_i(x)$ on a quotient. On its recovered lines join two vertices when $w(x+t y)$ varies with $t\in k^\times$ for representatives $x,y$. Require a path and a unique minimizing $t$ on each edge. Scaling representatives or reversing the orientation permutes the parameters, so these tests are invariant. Each path admits at most two matches to the target. In an oriented match write $A_i x_j=c_j y_j$ for the quotient map in matched bases. The minimizing parameters $t,t'$ on an edge satisfy $t c_{j+1}/c_j=t'$. Thus each mode has at most $2(q-1)$ candidate maps.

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

Use a direct sum of the $L_i$ with two private copies of each dual. Include six alternating forms given by pairing each primal summand against one private dual and using negative transpose on the reversed pair. For each pencil basis slice include its matrix and negative transpose between the two indicated primal summands. All unspecified entries vanish. The target uses the matched quotient basis images. The sum of the radicals of the two private forms for $i$ is the sum of all summands except $L_i$, so any simultaneous isometry induces the required primal quotient maps. Conversely extend such maps by inverse transposes. [Ivanyos and Qiao, Theorem 7(1)](https://arxiv.org/pdf/1708.03495) provide deterministic simultaneous isometry with a witness in time polynomial in the dimensions, the number of forms and $q$.

This proves the claimed running time. Failure of any recognition test on the source means that the method declines. If the source passes, failure on the target or any mismatch in the dimensions of corresponding input or recovered spaces certifies inequivalence. The algorithm needs neither the model of §3 nor knowledge of any parameters in advance.

## 3. Two infinite families

Take $a\ge3$, $p\ge3$ copies per coordinate, and $Q_i=k^a$. In each $L_i$ take identical labeled blocks indexed by functionals $f$ on $k^a$.

* For each coordinate functional take a block of dimension $p$.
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

**Step 4. Check the path.** At nonzero $u$ the rank equals the optional field dimension plus $p$ times the number of nonzero coordinates plus the number of nonzero consecutive sums. On $e_i+t e_j$ for nonzero $t$, variation occurs exactly at adjacent indices, with unique minimum at $t=-1$. The displayed splitting passes the last test. Each family is concise since nonzero quotient slices restrict nontrivially and the pencil has zero common radical.

For $C\ne0$, evaluation on three quotient arguments gives $\sum\alpha_i=0$. Every trilinear form pulled back from the three quotients is therefore annihilated by all the derivations found above. This proves the $a^3$ lower bound from the introduction.

## 4. Size and limitations

With $p=4$ and $m=\lceil a^{3/2}\rceil+2a+1$, the side length is $n=m+6a-1$. A scan of all quotient lines costs $q^{\Theta(n^{2/3})}$ here. The derived action eliminates that scan. Without the field block and with fixed $p$, the side length is only $(p+2)a-1$ and the algorithm remains polynomial in $n,q$. This second family can violate a threshold of rank greater than $2a$ on all nonzero quotient slices, since a coordinate slice has rank at most $p+2$.

The improvement concerns this recognition and comparison method. A general worst-case lower bound for these examples is not asserted. The dependence on the numerical field size includes scanning nonzero scalars and the deterministic simultaneous-isometry bound. It does not give polynomial bit complexity for arbitrary growing $q$.

**Finite check.** Over $\mathbb F_3$ with $a=3$, no field block and one nonzero core for each of $p=3,4$, a linear-algebra check after independent changes of basis gave the following dimensions.

| Side | Derivation space | Each derived image | Each recovered large space |
|---|---|---|---|
| 14 | 11 | 9 | 11 |
| 17 | 20 | 12 | 14 |

In all six modes the recovered spaces agreed with the transported originals. The predicted derivation dimension is $2+a p(p-1)/2$, with two independent scalar parameters. This checks the recovery step only.
