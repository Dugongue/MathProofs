# Three places suffice globally

Let $K$ be a number field of unit rank $r$, with $w$ roots of unity. Write $M_b$ for the compositum of the signed ray fields of $K$ on at most $b$ places. A real sign counts as one place and every positive power of a finite prime counts as one. Supporting places may include places outside the conductor of a desired extension.

**Theorem.** The least $b$ with $M_b=K^{\mathrm{ab}}$ is two for $r\le1$ and three for $r\ge2$. If $r\ge2$, for every odd prime $\ell$ splitting completely in $K$ the group $\operatorname{Gal}(K^{\mathrm{ab}}/M_2)$ contains a closed subgroup isomorphic to $\prod_{j\ge1}\mathbf Z_\ell$. Thus even arbitrarily deep powers and arbitrary auxiliary pairs leave an infinite defect.

By the marked generation theorem of [Howe, Huffman, Kohlmeyer and Kruer](https://hexagonmath.org/2612.02201v1), one marked value per modulus with the indicated place bound suffices. Decreasing the bound fails even if all marked values at the smaller moduli are used.

## A prime realizing any prescribed unit character

Write $U=\mathcal O_K^\times$, $D=\mathbf Q_\ell/\mathbf Z_\ell$. Given a character $a:U\to D$ of finite order, infinitely many finite primes $\mathfrak p\nmid\ell$ admit a residue character $k(\mathfrak p)^\times\to D$ restricting to $a$.

To prove this including at $2$, put $F=K(\mu_{\ell^2})$ and let $s=v_\ell(|\mu(F)|)$. Choose $t>s$ with $\ell^{t-s}a=0$, and set $E=F(\mu_{\ell^t})$, $n=\ell^t$. We claim

$$
 U\cap E^{\times n}\subseteq U^{\ell^{t-s}} .
$$

Indeed $G=\operatorname{Gal}(E/F)$ acts on $\mu_n$ through the full subgroup $1+\ell^s\mathbf Z$ modulo $n$. Its image lies there and has an element $c$ with $v_\ell(c-1)=s$ by maximality of $s$. The binomial expansion gives $v_\ell(c^{\ell^j}-1)=s+j$ by induction since $s\ge2$. Thus $c$ generates the subgroup. Write $\sigma$ for the corresponding automorphism.

If $u=x^n\in U$ with $x\in E$, then $\sigma(x)/x\in\mu_n$ has norm one. On $\mu_n$ the norm exponent is $(c^{\ell^{t-s}}-1)/(c-1)$ of valuation $t-s$. Its kernel therefore equals the image of the $(c-1)$st power map. Dividing $x$ by a suitable $n$th root of unity gives $y\in F$ with $y^n=u$. For every $\tau\in\operatorname{Gal}(F/K)$ the ratio $\tau(y)/y$ is in $\mu_n(F)$, of exponent $\ell^s$. Hence $y^{\ell^s}\in K$ and is a unit by valuations, as claimed.

Identify $D[n]$ with $\mu_n$. The claim makes $a$ a character of the image of $U$ in $E^\times/E^{\times n}$. Kummer duality realizes it by an automorphism of $E(U^{1/n})/E$. This extension field is Galois over $K$. Chebotarev over $K$ gives infinitely many primes splitting in $E$ with a choice of prime above them having that Frobenius. Writing $q$ for the residue size, the map $z\mapsto z^{(q-1)/n}$, with roots identified by reduction at the chosen prime, restricts to the prescribed character. Indeed it computes the Frobenius quotient on $n$th roots of units. The local character may have larger order than its restriction. This freedom avoids any requirement to prescribe exact local degrees.

## From unit characters to triples

The ray exact sequence identifies the $\ell$-power order finite characters of $K^{\mathrm{ab}}/K$, modulo those of the ordinary Hilbert class field, with

$$
 B=\ker\left(\bigoplus_v X_v\longrightarrow\operatorname{Hom}(U,D)\right).
$$

Here $X_v$ consists of continuous characters to discrete $D$ of $\mathcal O_{K_v}^\times$ at finite places, of the sign group at real places, and is zero at complex places. The arrow sums the restrictions $\rho_v$ to $U$. Indeed at each modulus the principal subgroup of the ray group consists of residue and sign data modulo global units, by approximation. Its characters extend to the ray group by divisibility of $D$. Passing to the union gives the display since each local character factors through a finite level. The same argument gives a lift at the allowed places for every tuple supported there.

A tuple with $k>3$ nonzero entries can be shortened. Take two of them, $x_1,x_2$, and at a fresh prime choose $z$ with restriction $-\rho_1(x_1)-\rho_2(x_2)$ by the preceding lemma. Subtract the relation $(x_1,x_2,z)$, padded by zeros. At most $k-1$ entries remain. Iteration expresses the tuple as a sum of at most $k-2$ relations each supported on at most three places, adding at most $k-3$ fresh primes, all to exponent one. The unramified character left over can be absorbed into one lift. Character duality gives $M_3=K^{\mathrm{ab}}$.

If $r\le1$, a single fixed place $v$ over $\ell$ suffices to realize every restriction when its exponent is unrestricted. Let $P$ be the maximal pro-$\ell$ quotient of the local unit group. Its kernel in that group is the finite prime-to-$\ell$ torsion, by the local unit filtration and the residue field decomposition. Thus the $\ell$-primary torsion of $U$ embeds in $P$. When $r=1$ the free generator has infinite order in $P$, so its closed procyclic subgroup is $\mathbf Z_\ell$ and intersects that torsion trivially. The resulting image of the pro-$\ell$ completion of $U$ is a closed embedded copy. Any finite character on it extends continuously to $P$. Indeed choose an open subgroup of $P$ meeting that copy inside the kernel, pass to the finite quotient and use divisibility of $D$. Now cancel every tuple entry outside $v$ against $v$ by a two-place relation. The remainder lies at $v$ alone. This proves $M_2=K^{\mathrm{ab}}$ in these ranks.

For every $K$, choose a nonzero character of $U$ of order two, possible since the torsion has even order. Realize it and its negative at two different primes. This pair cannot be generated by singleton relations, since each singleton relation restricts to zero separately. Thus $M_1\ne K^{\mathrm{ab}}$.

## Exact primary classification by local unit rank

For an odd prime $\ell\nmid w=|\mu(K)|$ and $v\mid\ell$, let $r_v$ be the $\mathbf Z_\ell$-rank of the closure of the global units in the maximal pro-$\ell$ quotient of $\mathcal O_{K_v}^\times$. The pro-$\ell$ part of $\operatorname{Gal}(K^{\mathrm{ab}}/M_2)$ is

$$
\begin{cases}
0 & \max_{v\mid\ell}r_v=r,\\
\displaystyle\prod_{j\ge1}\mathbf Z_\ell & \max_{v\mid\ell}r_v<r .
\end{cases}
$$

In particular, for $r\ge2$ every odd prime splitting completely gives the second case. Indeed the completions then equal $\mathbf Q_\ell$, with principal units of rank one and no primitive $\ell$th root of unity. There are infinitely many such primes by Chebotarev. This proves the remaining global lower bound.

**Proof.** Use the notation of the ray sequence above. Identify $A=\operatorname{Hom}(U,D)$ with $D^r$ using free basis units. Let $B_2$ be generated by relations in $B$ on at most two places. By character extension and annihilator duality, $B/B_2$ is the discrete $\ell$-primary dual of the group in question. Indeed the annihilator of the intersection of the kernels of all the two-place restrictions is the sum of their character groups, since any continuous finite character factors through a finite subproduct on the compact image.

If $r_v=r$, the continuous map $\mathbf Z_\ell^r\to P_v$ to the local pro-$\ell$ unit quotient is injective, since its kernel has rank zero and is torsion free. The extension argument above gives every unit character at $v$ and cancellation against that single place proves $B=B_2$.

Now suppose every $r_v<r$. Necessarily $r\ge2$ by the rank-one argument. Each image $\rho_v(X_v)$ for $v\mid\ell$ lies in a proper rational linear subspace modulo the integral lattice, in the following precise sense. Choose a nonzero kernel vector $u_v\in\mathbf Z_\ell^r$ of the preceding map. Then $u_v\cdot x=0$ in $D$ for all $x$ in that local image, by continuity. We will exclude directions in the hyperplanes $u_v\cdot z=0$ over $\mathbf Q_\ell$. Away from $\ell$ the local images are cyclic, since the principal units are pro-residue-characteristic and the residue units are cyclic. Real signs give zero.

In the affine chart $z=(1,z_2,\ldots,z_r)$ with $z_i\in\mathbf Z_\ell$, choose a ball missing all these hyperplanes and $(1,0,\ldots,0)$. This exists since a nonzero polynomial over an infinite field cannot vanish on a product of infinite subsets, applied to the product of the linear forms and $z_2$. Continuity allows us to take the ball sufficiently small that for each $v$ the corresponding linear form is nonzero even modulo some fixed power of $\ell$ throughout the ball. Inside it choose countably many disjoint residue balls $W_j$ of precisions $N_j\ge1$, at least that fixed power's exponent. Such balls are obtained by repeatedly subdividing one ball, keeping one child and continuing inside another.

For $x\in D^r$ of order $\ell^m$ write $x=\ell^{-m}z$ modulo the lattice. Define $f_j(x)=\ell^{N_j}x_1$ if $m>N_j$, $z_1$ is a unit and the normalized vector $z/z_1$ belongs to $W_j$. Set it to zero otherwise. The test is independent of the lift. At most one output is nonzero. Each $f_j$ commutes with integer multiplication. Unit multiples preserve direction, and multiplication by $\ell$ preserves it while the order remains above the cutoff. At the cutoff the scaled output becomes zero. Thus $f=(f_j)_j$ is additive on every cyclic group and vanishes on all the local images above $\ell$ by the congruence exclusion.

Sum $f$ over the restricted local entries of a tuple in $B$. By local additivity this is a homomorphism to $\bigoplus_j D$. It kills $B_2$ by oddness. For any nonzero $y\in D$ choose $x_1$ with $\ell^{N_j}x_1=y$ and choose $x=x_1 z$ for a direction $z\in W_j$ with first coordinate one. Decompose zero as the sum of $x$, $-x_1 e_1$ and $x_1 e_1-x$. Realize these three restrictions at distinct fresh primes by the lemma. The last two give zero under $f$, so the tuple maps to $y$ in precisely coordinate $j$. This proves surjectivity.

Finally $B/B_2$ is divisible. Given a relation with restrictions $a_i$, take $c_i\in A$ with $\ell c_i=a_i$ and $\sum c_i=0$, adjusting one entry by the $\ell$-torsion sum. Realize the $c_i$ at distinct fresh primes to obtain another relation. Subtracting $\ell$ times this relation from the original leaves a sum of two-place relations pairing the corresponding entries. Multiplication by primes other than $\ell$ is already invertible. The quotient is countable because there are countably many finite levels. A countable divisible $\ell$-group is a sum of at most countably many copies of $D$. Indeed take a basis of its subgroup killed by $\ell$, extend each basis element to a chain of successive $\ell$-roots, and use induction on order to see the resulting copies are independent and span. The surjection above forces infinitely many copies, since the image of a sum of $h$ copies has $\ell$-torsion rank at most $h$ (any finite list of images comes from a finite subgroup generated by at most $h$ elements). Dualizing proves the formula. $\square$


Classical references are J. S. Milne, [*Class Field Theory*](https://www.jmilne.org/math/CourseNotes/CFT.pdf), Chapter V, and [*Fields and Galois Theory*](https://www.jmilne.org/math/CourseNotes/FT.pdf), section on Kummer theory.
