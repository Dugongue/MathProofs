# Integral companions with an exact simultaneous localization cost

**Theorem.** Fix order $h\ge3$, dimension $n=2r+s$ with $r,s\ge1$, family size $M\ge2$ and threshold $X\ge2$. There exist $M$ concise integral multilinear forms in one $\mathrm{SL}_n^h$ orbit over the rationals and over every $\mathbb Z_p$. For every subfamily of size $b\ge2$ and every common Kronecker power $k\ge1$, the minimum number of rational primes to invert for a single orbit is

$$
(b-1)(h-1)r.
$$

This holds for both GL and SL acting independently in each slot. At least this many primes above $X$ are necessary. For each subfamily one optimal set works for all powers and can avoid any prescribed finite set. At fixed format $3\times3\times3$ the simultaneous cost thus grows without bound. The tensors and field may depend on $M,X$.

## Independent square classes of order two

Choose $M(h-1)r$ successive distinct primes $p_i>X$ each congruent to one modulo eight, all odd primes at most $X$ and all earlier chosen primes. Write $P=\prod p_i$. Choose a prime $d>4P$ congruent to three modulo eight and to minus one modulo each $p_i$, with $-d$ nonsquare modulo each odd prime at most $X$. Use CRT and Dirichlet's theorem.

The field $K=\mathbb Q(\sqrt{-dP})$ has discriminant $-dP\equiv5\bmod8$. Every prime at most $X$ is inert. In its integers $O$ the ramified primes $\mathfrak p_i$ over $p_i$ have independent classes of order two. A principal nonempty subproduct would have a generator of squarefree norm between two and $P$. A nonrational integer has norm at least $dP/4$, and a rational integer has square norm.

Each $p_i$ is a rational norm. Put $D_i=dP/p_i$. The conic $p_i u^2+D_i v^2=w^2$ has local points everywhere. The first coefficient is square at infinity, at two and at odd primes dividing $D_i$ by reciprocity and the congruences. At $p_i$ the second is square. Elsewhere use a smooth finite-field point and Hensel lifting. By Hasse–Minkowski take a rational point, necessarily with $w\ne0$. Then $(p_i u+\sqrt{-dP}v)/w$ has norm $p_i$. Its principal ideal divided by $\mathfrak p_i$ has norm one and therefore equals $B/\bar B$ by factorization. Hence each assigned class is a square in the class group.

For any fractional ideal $I$ of square class choose a degree-one prime ideal $\mathfrak l$ in a square-root class outside any finite exclusions, avoiding ramification, by Chebotarev in the Hilbert class field. Then

$$
(a)=I\bar{\mathfrak l}/\mathfrak l,\qquad N(a)=N(I)
$$

for some $a$, since the right-hand ideal is principal and the field imaginary quadratic.

## Construction

In $A=K^r\times\mathbb Q^s$ use $R=O^r\times\mathbb Z^s$. Assign a distinct $\mathfrak p_i$ to each member, slot $j<h$ and quadratic coordinate. Let $I_{aj}$ be the resulting product lattice for member $a$, using $\mathbb Z$ on rational coordinates. Set $I_{ah}=(\prod_{j<h}I_{aj})^{-1}$. Take the form $\operatorname{Tr}_{A/\mathbb Q}(x_1\cdots x_h)$ on those lattices in positively oriented bases relative to fixed bases of $R$. Integrality follows from the product condition and concision from trace nondegeneracy.

Fix a reference member. For each other member, each slot before the last and each quadratic coordinate apply the preceding construction to the target ideal divided by the reference ideal. Multiply by the resulting elements, using identity on rational factors. After inverting the selected rational primes these maps carry the reference lattices onto the target lattices. Each determinant is one since the norm equals the target-to-source covolume ratio. In the final slot use the reciprocal product, with the required lattice image and determinant by multiplicativity. The form is preserved. Choose all primes distinct. Tensoring the maps preserves determinant one. Avoiding any given prime proves the local assertion.

## Necessity even after taking powers

Use $E=A^{\otimes k}$ with its trace and lattices $I_{aj}^{\otimes k}$. Each map in a rational equivalence is a unit multiplier followed by an algebra automorphism. Indeed keep three slots free, setting all other inputs to one. The product of their fixed images is a unit since a zero component would contradict concision of the resulting trilinear form. Absorb it into the third map and take the inverse trace adjoint to obtain $f(x)g(y)=L(xy)$ for invertible $L$. Setting either argument to one shows $f(1),g(1)$ are units and $L/(f(1)g(1))$ a unital multiplicative bijection. This applies to any slot.

Take module spans of the lattices over the maximal order of $E$, preserved by automorphisms even when the tensor product order is smaller. Since $K\otimes K\simeq K\times K$, simple factors are rational or quadratic. On each quadratic factor the resulting ideal is the product of the selected coordinate ideals or their conjugates, by projecting pure tensors and taking their span. Every original quadratic ideal occurs alone by selecting that coordinate once and a rational coordinate in all remaining positions.

Let $V_a$ be the elementary two-group spanned by the assigned classes of member $a$. Its projected classes across all slots span exactly $V_a$. Let $H_S$ be generated by prime ideal classes above the inverted rational primes. Localization kills precisely this subgroup by ideal factorization. Equivalence over $\mathbb Z[S^{-1}]$ therefore gives identical images of the $V_a$ modulo $H_S$, since automorphisms permute factors and conjugation fixes two-torsion.

Their sum has dimension $b(h-1)r$ by independence and its image has dimension at most $(h-1)r$. Hence $H_S$ contains an elementary two-group of dimension at least $(b-1)(h-1)r$. A rational prime supplies at most one generator since conjugate classes are inverse. Inert primes supply none. The finite abelian group structure theorem finishes the proof.

**Spectral comparison.** The algebra $E$ has between $n^k/2$ and $n^k$ field factors of dimension at most two. Each trace block has a nonzero scalar restriction and rank at most $2^h$ by expansion. Direct sums give subrank at least $n^k/2$ and rank at most $2^h n^k$. Taking roots gives rational asymptotic rank and subrank both $n$. Complex splitting gives a diagonal tensor up to invertible changes. Thus the localization cost is invisible even to the full rational orbit.
