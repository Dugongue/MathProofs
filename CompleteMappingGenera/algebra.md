# Cubic genera, alternating forms and profinite completions

Over a number field $k$, write $\mathcal G(X)$ for the pointed set of isomorphism classes locally isomorphic to $X$ at every place. For a cubic use similarity. Write $C$ for its symmetric trilinear polarization with $C(v,v,v)=F(v)$. Assume $V$ has dimension $n>0$ and $C(v,-,-)=0$ forces $v=0$. Put $s=2n+2$.

**Theorem 1.** Each object below has genus naturally in pointed bijection with $\mathcal G(F)$.

* An ungraded commutative local Gorenstein algebra of dimension $s$ with Hilbert function $(1,n,n,1)$.
* For each $r\geq1$, an indecomposable two-step nilpotent Lie algebra of dimension $(2r+1)s$ with center equal to the derived algebra, of dimension $s$.
* For every $d\geq3$, an indecomposable alternating $d$-form with zero radical in dimension $ds$ under one general linear group, and a concise ordinary $d$-tensor of side $s$ under independent general linear groups.
* Their hyperbolic extensions in symplectic dimension $2ds$ and symplectic side $2s$, respectively, under the diagonal and independent symplectic actions.

Tensor equivalence here is exact. The converse directions apply to every locally isomorphic object in each ambient category, without any marking of a grading, coefficient algebra or subspace.

## Cubic recovery

Use the graded algebra
$$
R=k\oplus V\oplus V^*\oplus kz,
\qquad uv=C(u,v,-),\quad u\phi=\phi(u)z.
$$
Here $k$ supplies the unit and all other products of positive degrees vanish. Symmetry gives associativity. Concision makes $\operatorname{Sym}^2 V\to V^*$ onto by duality. Thus the positive part is the maximal ideal $J$, its powers are the degree filtrations, and the socle is $kz$. For $\ell$ the coefficient of $z$, the pairing $\ell(ab)$ is perfect. Every functional giving a perfect product pairing is uniquely $\ell(t\,{-})$ for a unit $t$.

The triple product on $J/J^2$ with values in $J^3$ recovers the similarity class. A similarity $C'(gu,gv,gw)=cC(u,v,w)$ acts by $g,c(g^{-1})^*,c$ on the three positive pieces.

For a local companion $B$, the kernel of the regular trace $b\mapsto\operatorname{Tr}(m_b)$ recovers $J_B$ by extension of scalars. Ideal, power and perfect-pairing assertions descend by linear algebra. Choose a generator $z_B$ of $J_B^3$, a complement $W$ of $J_B^3$ in $J_B^2$, and linear lifts $u$ from $J_B/J_B^2$. Multiplication identifies $W$ with the dual of this quotient. If $b(u,v)$ is the $z_B$ coefficient of $uv$, replace each lift $u$ by $u-b(u,-)/2$, using $W$. The new products have vanishing $z_B$ coefficient since $J_B^4=0$. This gives the displayed model for the recovered cubic, locally similar to $C$. Compare the inverse-system classification of [Elias and Rossi](https://arxiv.org/abs/0911.3565).

## Alternating and ordinary tensors

Take $\omega(x_1,\ldots,x_d)=\ell(\det_R[x_1\ \cdots\ x_d])$ on $R^d$. Testing against coordinate vectors with arbitrary coefficients gives zero radical. Its center consists of endomorphisms $T$ whose action can move between any two slots without changing the value. These linear equations commute with extension. See [Centers of Multilinear Forms and Applications](https://arxiv.org/abs/2110.07915).

The center equals scalar multiplication by $R$. Insert $ae_i,e_i$ and all basis vectors except $e_i,e_j$ for $i\ne j$. Moving $T$ from the first slot to a third gives zero because the first two vectors are $R$-dependent. Vary the coefficient of a third vector arbitrarily to detect the $j$ component of $T(ae_i)$ by perfectness. Hence $T$ is diagonal with entries $f_i:R\to R$. Inserting distinct basis vectors with coefficients $a,b$ in slots $i,j$ and varying a third coefficient gives $f_i(a)b=af_j(b)$. Thus $T$ is a common scalar. Locality of the center excludes a direct sum, whose projection would be a nontrivial idempotent.

For any local companion the center under composition is therefore an algebra $B$ in $\mathcal G(R)$. The module is free of rank $d$ over $B$. Its quotient by the maximal ideal has dimension $d$ by base change, and lifted generators give an isomorphism by Nakayama and dimension. Balancing factors the form through $\bigwedge_B^d B^d=B$, since the induced map on the tensor product kills repetitions. The resulting functional has perfect product pairing by zero radical. Scaling one basis vector by a unit absorbs its choice.

For independent factors take $P(a_1,\ldots,a_d)=\ell(a_1\cdots a_d)$ on $d$ copies of $R$. The center now consists of tuples $(T_i)$ whose actions in their respective slots give equal values. Varying a third entry gives $T_i(a)b=aT_j(b)$, so it is exactly the diagonal copy of $R$. For a local companion each factor is free of rank one over its recovered center by the same generator argument. Balancing factors the tensor through the product over that center. Again its perfect functional is absorbed by one unit.

For each underlying space $U$ pull back along $U\oplus U^*\to U$ with the evaluation symplectic form. In the alternating case use the same projection in every slot. The radical in each slot is exactly $U^*$, a Lagrangian. For any local companion these radicals remain Lagrangian by the kernel equations and isotropy. Passing to quotients recovers a local companion of the original tensor. Conversely any quotient isomorphism lifts symplectically by choosing Lagrangian complements and applying the inverse dual on the radicals. This upgrades hyperbolic padding to a bijection of genera.

## Lie transfer

Take $L=R^{2r}\oplus R$ with central last factor and bracket the standard $R$-valued symplectic pairing $b$ on $E=R^{2r}$. Its derived algebra and center both equal $R$. The bracket on the central quotient has intrinsic scalar algebra
$$
\{(T,S)\in\operatorname{End}_k(E)\times\operatorname{End}_k(R):
 b(Tx,y)=b(x,Ty)=S b(x,y)\}.
$$
Testing $x=ae_i$ against all basis vectors other than its symplectic partner shows $T(ae_i)=f_i(a)e_i$. Against multiples of the partner it gives $f_i(a)c=S(ac)$, so $S$ and every $f_i$ multiply by $S(1)$. A direct sum would induce complementary projections in this local algebra, since no nonzero direct summand can be central when the center equals the derived algebra.

For a local companion the scalar algebra recovers $B\in\mathcal G(R)$. Quotient and center are free of ranks $2r,1$ over $B$ as before. The bracket is $B$-bilinear and perfect by base change. Over the local ring $B$ a perfect alternating matrix has a unit entry. Split off a hyperbolic plane, rescaling one vector, and iterate on the free orthogonal complement. A vector-space splitting of the central quotient gives the asserted Lie model. This finishes Theorem 1.

## An integral consequence

**Theorem 2.** Over $\mathbb Q$, for each $r\geq1$, the genus indexes a family of finitely generated torsion-free nilpotent groups of class two and Hirsch length $(2r+1)s$ with isomorphic profinite completions and a common simply connected real Lie group in which they are uniform lattices. Distinct members are abstractly noncommensurable. Among **all** uniform lattices in this real group, the common profinite completion determines exactly this set of commensurability classes.

**Proof.** Choose orders in $R$ and each companion $B$ using the unit and basis vectors scaled to clear denominators. At almost all primes these orders are locally isomorphic. Indeed the rational scheme of algebra isomorphisms is a torsor under the smooth algebraic group of automorphisms of $R$. Quotienting by its identity component gives a finite étale scheme of components. Away from finitely many primes this diagram extends to the integral isomorphism scheme, a torsor under a smooth group with geometrically connected fibers over the finite étale component scheme. To see this, spread out the finite presentation data for the quotient map, group law and torsor isomorphism with its inverse, shrinking to ensure smoothness, surjectivity and geometric connectedness of the identity group fibers by constructibility. A local rational point gives an integral point of the finite scheme by properness. The fiber above its reduction has a residue-field point by Lang's theorem for connected groups. Smooth lifting gives an integral isomorphism. This argument permits disconnected automorphism groups.

At the finitely many bad primes transport the fixed order of $R$ by local rational isomorphisms. Intersect these prescribed lattices and the unchanged good lattices inside $B$ via the diagonal embedding. This is an order $O$ with exactly the specified completions. Indeed all lattices lie between $m$ times and $1/m$ times the preliminary order locally for a single integer $m$, reducing the assertion to the Chinese remainder theorem.

Use the group on $O^r\times O^r\times O$ with law
$$
(x,y,z)(u,v,w)=(x+u,y+v,z+w+x\cdot v).
$$
Its central extension of free abelian groups gives finite generation, torsion-freeness and the stated Hirsch length. Its commutator is the Lie pairing above. The real group with this law is simply connected, and reduction of the first two coordinates followed by central reduction gives a compact fundamental domain up to boundary. Coordinate reduction modulo integers computes the full profinite completion. In any finite quotient of exponent $m$, each individual coordinate subgroup kills multiples of $m$, and these generate the congruence kernel modulo $m$. Thus the completion is the product of the groups over the completed orders, including at $2$.

To verify exhaustiveness, let $\Gamma$ be any uniform lattice in this real group. Its projection to the central quotient spans that vector space over $\mathbb R$ by cocompactness. Thus its commutators span the real center, and its intersection with that center is a full lattice there and equals $Z(\Gamma)$ by nondegeneracy. Its projection is discrete since pairing against a finite spanning list of projected elements embeds the quotient linearly into a product of copies of the center and takes projected lattice elements into a discrete subgroup. Hence the projection too is a full lattice.

Choose ordered lifts of a basis of the projection and a basis of the center lattice. Each element has a unique expression as an ordered product of their integer powers. Collecting products gives a group law with integral bilinear correction in the central coordinates, entirely determined by the commutators of the lifts. As before, reduction modulo integers computes the profinite completion. At each prime the completed center is exactly the center of the pro-$p$ factor because the injective matrix of the commutator against a basis stays injective over $\mathbb Z_p$.

The rational commutator pairing up to basis changes is a complete abstract commensurability invariant. Indeed passing to finite index replaces both lattices by finite-index sublattices. Conversely, for equivalent rational pairings identify their spaces, take a common finite-index sublattice in each of the two spaces by intersection, and lift the same ordered basis of the quotient sublattice in each group. All pairwise commutators belong to the common central sublattice. The generated subgroups including this central sublattice are finite index and isomorphic by the ordered product law.

A profinite isomorphism preserves each pro-$p$ factor as the unique Sylow pro-$p$ subgroup. Its maps on center and central quotient are $\mathbb Z_p$-linear by continuity. Thus the rational pairing of $\Gamma$ is locally equivalent to the prescribed one at every finite place, and the real equivalence follows from the full lattices above. The corresponding two-step Lie algebra therefore belongs to the genus in Theorem 1. Equivalence of these brackets is precisely equivalence of their pairings, by splitting the central quotients. Every such class has already been realized, proving the assertion. $\square$

For the residue-field step see S. Lang, *Algebraic Groups Over Finite Fields*, American Journal of Mathematics **78** (1956), 555–563.

## Growth

For the trace cubics of dimension $n=4q$ with $q=2^a$, $a\geq2$, let $C(q)$ denote the number of complete mappings of the elementary abelian group of order $q$. Applying the trace-cubic genus formula, $s=8q+2$ gives exactly $C(q)$ classes for each genus of Theorem 1. At $r=1$ and $d=3$ the Lie dimension, alternating dimension and Hirsch length all equal $h=24q+6$. Consequently $C(q)=q^{(1+o(1))q}$ yields
$$
h^{(1/24+o(1))h}
$$
pairwise noncommensurable uniform lattices in a common real group with a common profinite completion. The ordinary tensor genus has size $s^{(1/8+o(1))s}$.

## Smaller dimensions without indecomposability

Apply the constructions directly to the degree-$n$ étale algebra of Theorem A with the trace functional. The same exact counts hold with $s=n$ for the Lie algebra, lattices, alternating forms and their symplectic extensions, dropping indecomposability. Indeed the scalar calculations only used perfectness. A local companion of the coefficient ring is étale by nondegeneracy of its regular trace pairing. On each field component the recovered modules have the required ranks by extending to an algebraic closure, so are free over the product. Alternating pairings split into hyperbolic planes componentwise. The lattice proof uses only the genus of the pairing and the integral orders and applies unchanged. Thus for Hirsch length $h=12q$ the exact number of commensurability classes in the prescribed real group and profinite fibre is
$$
C(q)=h^{(1/12+o(1))h}.
$$
By scalar recovery the simultaneous field threshold of Theorem B holds for the resulting Lie algebras and alternating forms as well.
