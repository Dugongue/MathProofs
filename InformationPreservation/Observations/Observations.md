# Recovering finite-ring witnesses and the exact cost of deleting a probe

All rings are commutative with unit and all ring maps are unital. A finite local ring is nonzero. Use one representative per isomorphism class. For a scheme $X$ of finite type over $\mathbb Z$ write

$$
 W_X(R)=X(R),\qquad n_X(R)=|X(R)|.
$$

A probe is a finite test ring. A numerical observation gives only $n_X(R)$. A diagram observation keeps the sets of witnesses together with their maps along specified ring homomorphisms.

**Main result.** The numerical observations on all finite local rings determine the entire finite-ring witness functor up to natural isomorphism. With diagrams, it suffices to keep only finite Gorenstein local rings with all maps between them. The distinction is sharp at every size. The following statements hold at size $N$.

* Every local ring of size $N$ can be the unique first numerical distinction, even if all probes of smaller size have been counted.
* Exactly the Gorenstein local rings of size $N$ can remain indispensable after receiving the **full diagram** on smaller probes.

Here indispensable means that the count at that ring can differ while the smaller observations and the counts at all other rings of the same size agree. The separating examples can be flat normal affine complete intersections over $\mathbb Z$, with geometrically integral rational fibres, a common dense smooth open, and singular loci of arbitrarily high codimension. For a nonfield probe the two examples agree on every finite field as well.

Lovász-type homomorphism counting is an important precedent. See [Dawar, Jakl and Reggio](https://arxiv.org/abs/2105.03274) and [Reggio, §6.2, Theorem 6.3](https://arxiv.org/pdf/2110.11061#page=27), which treats profinite algebras, in particular the affine reconstruction mechanism. We give a finite calculation for local jets, a distinction between numerical and diagram probes, and geometric separating examples. No claim of priority is made.

## 1. Finite inversion and reconstruction

Work first over any fixed finitely generated base ring $B$, with finite local $B$-algebras and maps over $B$. For positive integers $Q,h$, keep the closed points $x$ of $X$ of residue cardinality at most $Q$. There are finitely many, even for a nonaffine finite-type scheme, by finite affine covers and the finiteness of the rational point sets over each finite field. Use the multiset

$$
 \mathcal J_{Q,h}(X)=\{\mathcal O_{X,x}/\mathfrak m_x^h : \ |\kappa(x)|\le Q\}
$$

of local $B$-algebras up to isomorphism. They are finite since their successive layers are finite-dimensional vector spaces over finite fields. All finite-residue points are closed. This follows by checking in affine neighborhoods that an image subring in a finite field is a field.

**Finite inversion theorem.** Suppose $X,Y$ have embedding dimension at most $e$ at these points, counting all generators of $\mathfrak m_x/\mathfrak m_x^2$ over the residue field. The following conditions are equivalent.

1. Their jet multisets at $(Q,h)$ agree.
2. Their point functors are naturally isomorphic on finite local $B$-algebras with residue size at most $Q$ and $\mathfrak m^h=0$.
3. Their counts agree on just the rings of (2) with embedding dimension at most $e$.

It suffices in (3) to test rings occurring as nonzero quotients of one of the jets on either side. A uniform upper bound on the size of every test in (3) is

$$
 Q^{\binom{e+h-1}{e}}.
$$

**Proof.** A point with values in a test ring $R$ in (2) selects a closed point of the stated residue size and a local map from its jet. Indeed every open of the local spectrum containing its closed point is the entire spectrum. The local map kills $\mathfrak m_x^h$, and conversely a map from a jet suffices. Every homomorphism between finite local rings is local because nonunits are nilpotent. Thus the decomposition

$$
 W_X(R)\cong\coprod_{A\in\mathcal J_{Q,h}(X)}\operatorname{Hom}_B(A,R)
$$

is natural on the stated category. This proves (1) implies (2), and (2) implies (3).

The successive layers at level $i$ are spanned by degree-$i$ monomials in $e$ generators, including one monomial at $i=0$. Summing the dimensions through $h-1$ gives the size bound. This includes $e=0$, with all higher layers zero. The specified bounded class is finite up to isomorphism because the ring tables and images of generators of $B$ have finitely many choices. It is closed under nonzero quotients. Each jet satisfies the same bounds.

Take either that class or the smaller quotient-closed list just described, indexed by increasing cardinality. The square matrix of counts is

$$
 H_{A,R}=\#\operatorname{Hom}_B(A,R)
   =\sum_L \frac{\#\operatorname{Sur}_B(A,L)\ \#\operatorname{Inj}_B(L,R)}
                        {|\operatorname{Aut}_B L|}.
$$

Every image occurs in the list as a quotient of the source, and each identification of an image with $L$ contributes one factorization. The surjection and injection matrices are respectively lower and upper triangular with automorphism counts on the diagonal. Thus $H$ is invertible over the rationals. The row of observed counts is the row of jet multiplicities multiplied by $H$. This proves (3) implies (1). $\square$

**Full reconstruction.** Equality of all local counts now gives natural isomorphisms over every bounded class (2), by taking the larger of the two finite embedding dimension bounds. It gives an isomorphism on the full local category by compactness. Specifically, for each object take the finite set of bijections between its two witness sets. Each naturality equation is a closed condition on the product of these sets. Finitely many equations are satisfied together inside some bounded class, so all are simultaneously satisfiable. Finally every finite ring is a product of finite local rings. Each map to a nonzero local factor factors through exactly one local factor of the source, by the idempotents. This extends the isomorphism to all finite rings. The zero ring gives a singleton.

This proof gives existence of a natural isomorphism. It gives neither a preferred identification nor a uniform algorithm to choose a coherent infinite family. A fixed finite comparison allows exhaustive finite search.

**Positive factors cancel.** Suppose two translations have witness functors $W_X\times H$ and $W_Y\times H$ on finite rings, with $0<|H(R)|<\infty$ on every finite local probe. Then equality of the two translated count sequences is equivalent to natural isomorphism of $W_X,W_Y$ on finite rings. The same holds with different known factors after dividing each sequence first. This applies to the affine, unit and general linear factors in the tensor-restriction product theorem of GeometricConstraintSolvers/Arithmetic.md. In particular count recovery there suffices for the whole finite-ring functor up to isomorphism. It cannot by itself recover integer witnesses, as the example of ArithmeticSpectra/Periodic/Periodic.md shows.

## 2. Which maps can replace numerical probes?

For a finite local ring $A$, its socle is the annihilator of its maximal ideal. It is a vector space over the residue field. Call $A$ Gorenstein if that dimension is one, the usual Artinian local criterion. Every nonzero ideal contains a nonzero socle element by taking the last nonzero power of the maximal ideal acting on that ideal. Hence $A$ is Gorenstein exactly when its nonzero ideals have a common nonzero intersection.


**Single-size theorem.** The full diagram at smaller sizes determines the count at any non-Gorenstein $A$ of size $N$. Indeed, choose distinct socle lines $I,J$. They are ideals with zero intersection, so

$$
 A=(A/I)\times_{A/(I+J)}(A/J)
$$

by the two-ideal Chinese remainder identity. All rings on the right are smaller nonzero quotients. The point functor takes this pullback to a pullback. Points to be glued have the same closed point, so use an affine neighborhood of that point to reduce to the universal property for rings. This calculation only needs the displayed surjections. Iterating it does not automatically supply the maps to other quotients.

**Full diagram theorem.** Restriction of covariant set-valued functors from finite local $B$-algebras to the full subcategory of Gorenstein ones is fully faithful. An isomorphism on the Gorenstein probes through size $N^2$ gives one on all local probes through size $N$. This holds even for nonrepresentable functors. For a non-Gorenstein probe $A$ the minimum size of a Gorenstein ring admitting $A$ as a ring retract is exactly $|A|^2$.

**Proof.** Put $D(A)=\operatorname{Hom}_{\mathbb Z}(A,\mathbb Q/\mathbb Z)$, with $(a\lambda)(x)=\lambda(ax)$. The trivial extension

$$
 G_A=A\oplus D(A),\qquad
 (a,\lambda)(b,\mu)=(ab,a\mu+b\lambda)
$$

has size $|A|^2$ by finite abelian duality. It is local with maximal ideal $\mathfrak m_A\oplus D(A)$ and has the evident $B$-algebra inclusion $i_A$ and projection $p_A$. Its socle is $0\oplus D(A/\mathfrak m_A)$. Indeed annihilation by every $(0,\mu)$ forces $a=0$ since characters separate points. The remaining condition on $\lambda$ is to kill $\mathfrak m_A$. This dual has dimension one over the residue field. This is the classical idealization construction. Compare [Ananthnarayan on Gorenstein colength](https://arxiv.org/abs/0705.2186), where a cover need only surject. Here a section is required.

For a transformation $\eta$ between the restrictions of $F,H$, define

$$
 \widetilde\eta_A=H(p_A)\,\eta_{G_A}\,F(i_A).
$$

For Gorenstein $A$ use $G_A=A$ and identity maps instead. Naturality on $i_{A'} f p_A:G_A\to G_{A'}$ gives naturality on $f:A\to A'$ using $p_A i_A=1_A$. Any extension must obey this formula and inverses extend as well. This proves the bounds and full faithfulness. For schemes use the local factorization of §1 to treat products. Retaining maps matters. Adding one exactly when the residue field has size four is an automorphism of the affine line point functor on the surjection category, but does not commute with $\mathbb F_2\to\mathbb F_4$.

Finally suppose $A$ is a retract of a finite Gorenstein local ring $G$. As an $A$-module $G$ contains $A$ as a direct summand. It is also isomorphic to its character dual. Indeed choose an additive character nontrivial on the socle. Pairing by multiplication and this character has zero kernel, since every nonzero principal ideal contains the socle. Equal cardinalities give the isomorphism. Thus $D(A)$ is also a direct summand over $A$. Both $A$ and $D(A)$ are indecomposable by locality and duality. They are nonisomorphic when $A$ is non-Gorenstein since their socle dimensions differ. By Krull–Schmidt for finite-length modules both summands must occur in the same decomposition of $G$. Thus $|G|\ge |A|^2$. This is a sharp retract bound. A different method for special families might require smaller probes. $\square$

**Optimality for general functors.** For a non-Gorenstein $A$, consider the finite-valued functor $R\mapsto\operatorname{Hom}_B(A,R)$ and its subfunctor of maps factoring through a Gorenstein local ring of size strictly less than $|A|^2$. They agree identically on all those Gorenstein rings. Yet at $A$ the identity is absent from the subfunctor by the retract bound. Thus no smaller cutoff suffices to predict this value for all finite-valued functors. The subfunctor need not come from a finite-type scheme.

## 3. Moving arbitrary numerical comparisons to integral complete intersections

Return to base $\mathbb Z$. Present any affine scheme $P$ of finite type by $s\ge1$ equations $F_i(x)=0$ in $m$ variables. Choose integers $c\ge s+2$ and $h\ge1$. In variables $x,t_1,\ldots,t_c$ and an $s\times c$ matrix $Z$ define $U(P)$ by

$$
 F_i(x)=\sum_{j=1}^{c} t_j^h Z_{ij}\qquad(1\le i\le s).
$$

Dependence on the presentation is understood.

**Geometry.** This is a flat normal integral affine complete intersection over $\mathbb Z$. All its geometric fibres are normal integral rational complete intersections. It is smooth over $\mathbb Z$ outside $t=0$, and the exceptional set has codimension at least $c-s$ both absolutely and fibrewise.

On $t_j\ne0$ eliminate one column. Each chart is a principal open in affine space of relative dimension $m+c+sc-s$, and the charts have nonempty pairwise intersections over every field. The locus $t=0$ in the ambient space has codimension $c>s$. No component of $s$ equations is contained there, by the height bound. This works over $\mathbb Z$ itself as well as after passage to every algebraically closed field. Hence there is one component and its codimension is $s$. In the regular ambient ring the equations of that height form a regular sequence locally along the zero locus, by Cohen–Macaulayness. There are no embedded primes. The dense smooth charts give generic reducedness, hence reducedness. The absolute ring is a domain containing $\mathbb Z$ and so is flat over $\mathbb Z$. The codimension estimate follows by subtracting $s$ from the ambient bound. Regularity in codimension one and the Cohen–Macaulay property give normality by Serre's criterion. No assumption on bad fibres of $P$ is used.

**Counts.** For every finite ring $R$ put $J_t=(t_1^h,\dots,t_c^h)$. Then

$$
 n_{U(P)}(R)=
 \sum_{t\in R^c} |J_t|^m
 \left(\frac{|R|^c}{|J_t|}\right)^s
 n_P(R/J_t). \tag{1}
$$

Indeed $x$ must lift a solution modulo $J_t$ and each row map $R^c\to J_t$ is surjective. Use $n_P(0)=1$. The terms with $J_t=0$ contribute a positive total coefficient of $n_P(R)$. Every other probe is a smaller quotient. Thus counts are interconvertible by triangular inversion on each quotient-closed list containing zero. Compare presentations with the same $m,s,c,h$ by padding with dummy variables fixed to zero and redundant equations.

For local probes of size at most $N\ge2$, take $h\ge\lfloor\log_2 N\rfloor$. Then every nonunit has $h$-th power zero by the length bound on the strictly decreasing chain from $R$ through powers of its maximal ideal to zero. Thus if all $t_j$ are nonunits the witnesses are products of $P(R)$ with free choices of $Z$ for each such $t$. Otherwise the first unit $t_j$ permits elimination. These descriptions are natural along maps of local probes since these preserve and reflect units. On this range the count difference for equal presentation shapes is the original difference times $|\mathfrak m_R|^c |R|^{sc}$.

## 4. Every probe can be essential

Fix a finite local ring $A$ of size $N$ and residue characteristic $p$. Use the lattice of ideals with Möbius function $\mu$. For every finite local $R$,

$$
 \#\operatorname{Inj}(A,R)
 =\sum_{I\subsetneq A}\mu(0,I)\,\#\operatorname{Hom}(A/I,R). \tag{2}
$$

Each map from $A$ is counted with coefficient $\sum_{I\subseteq\ker f}\mu(0,I)$, which is one for zero kernel and zero otherwise. Put the positive and negative parts separately into two finite disjoint unions $P_+,P_-$ of spectra of these quotient rings with repetitions. They are affine, allowing the empty scheme. Local rings have connected spectra, so their counts subtract to (2).

Give the two schemes presentations of the same shape. Include as a common first equation the constant $\operatorname{char} A=p^a$ set equal to zero. With $h\ge\lfloor\log_2 N\rfloor$ apply §3 to both.

1. All smaller local counts agree. At size $N$ the only local count difference is at $R\cong A$, where it equals $|\mathfrak m_A|^c N^{sc}|\operatorname{Aut} A|$. All nonlocal counts at sizes at most $N$ agree by products. If $A$ is a nonfield, it cannot inject into any field, since it contains a nonzero nilpotent. Formula (1) gives equality on **all** finite fields. A difference on a finite local $R$ requires an embedding of $A$ in some $R/J_t$.
2. The schemes have a common dense smooth open $t_1\ne0$ under the chart identification. They are even isomorphic after inverting $p$. Keep the first row $Z_1$ and add $(F_i^--F_i^+)Z_1/p^a$ to row $i>1$ to pass from the plus to the minus presentation. The inverse subtracts the same expression.
3. If $A$ is Gorenstein and is not a field, one may take $P_+=\operatorname{Spec} A$ and $P_-=\operatorname{Spec}(A/\operatorname{soc} A)$, since every noninjective map kills the socle. For a field take $P_-$ empty. The point functors are naturally isomorphic on smaller local probes, since no injection exists there. The same is true after applying §3, by its natural charts. They are naturally isomorphic on smaller finite rings by decomposition. This holds up to size $N$ with the single class $A$ omitted.
4. For non-Gorenstein $A$ the full diagram on smaller local probes must already distinguish the pair by §2, even though no smaller numerical test does.

This proves the two sharp assertions. Increasing $c$ confines the exceptional locus to arbitrarily high codimension.

## 5. Tensor application and checks

Each pair can also be put into matched tensor presentations as in §1. Keep every coefficient slot, including zeros, in a common monomial list. The two auxiliary factors are identical. The raw count difference at $A$ is multiplied by the positive size of that factor. Natural agreement below $N$ in the Gorenstein case is preserved by products, and the pullback argument still applies to the resulting affine witness schemes. This application uses the separate tensor product theorem. The preceding geometric examples require no tensor input.

Run the adjacent Check.py with assertions enabled for small examples of inversion, a separating pair at size eight with identical smaller counts but different smaller diagrams, and direct checks of the suspension formula. These are finite consistency checks.
