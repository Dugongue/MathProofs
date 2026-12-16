# Algebraic classes of sensor failures

Let $D$ clear the denominators of all lengths and probe locations. Put $k=Dt$ and $w=\tan(t/2)$. On each edge use coefficients of $\cos(kx),\sin(kx)$. Every sensor and every boundary condition is a row in these coefficients. At position $x=j/D$, clearing $(1+w^2)^j$ gives polynomial coefficients in $t,w$. Values and derivatives use exactly the angle formulas in the [joint spectrum proof](../EngineSpectra/Proof.md). The implementation brings all library rows to the same denominator before mixing them. At $t=(2n+1)\pi$ use $\cos(jt)=(-1)^j,\sin(jt)=0$ directly.

## One zero test for a family of probes

Stack the boundary conditions and a selected subset of probe rows into a real matrix $M$. At a finite half-angle coordinate, the probes fail to be injective on the solution space exactly when the cleared matrix has deficient column rank, equivalently
$$F(t,w)=\det(M^*M)=0.$$
The entries here are real polynomials, so the star is ordinary transpose. At each actual point the equivalence follows from $\|Mx\|^2=x^*M^*Mx$. The polynomial $F$ is nonzero because the boundary rows alone already have full rank off the discrete spectrum.

Let $H$ be the first square-free noninvariant quotient of the original boundary determinant in the [spectral calculation](../EngineSpectra/Proof.md), or one if absent. Every finite positive mode satisfies $H=0$. Two coprime rational polynomials in $(t,w)$ cannot vanish together on this graph at $t>0$. Indeed elimination would force $t$ algebraic, then $w$ algebraic, contradicting [Lindemann's theorem](https://encyclopediaofmath.org/wiki/Lindemann_theorem) applied to $e^{it}$. An identically zero specialization of both polynomials would already give them a common factor. Thus the exact failure set on the chart is the zero set of $\gcd(H,F)$ there.

At the antipodal points $M$ has entries polynomial in $t$ of degree at most one. No nonzero rational polynomial vanishes at these transcendental points. Therefore rank deficiency holds at every antipodal point or at none. With $m$ columns every maximal minor has degree at most $m$. Testing column rank at $m+1$ distinct rational arguments of the antipodal polynomial matrix detects whether all these minors vanish identically.

## Faults and prices

Let $d=2a+b$. Correcting $a$ arbitrary changed readings and $b$ erasures is equivalent to the nonzero reading vectors of every nonzero mode having support size greater than $d$. Indeed if two readouts coincide outside at most $d$ positions, erase up to $b$ of the differences and split the remainder between two corruption sets of size at most $a$, giving a common received word. Conversely two explanations of one received word agree outside the union of both corruption sets and the erasures. By linearity subtract their modes. This also gives a decoder by trying all putative corruption sets, solving the surviving linear equations and retaining consistent solutions.

Accordingly check every survivor set obtained by dropping $d$ channels, or all channels if fewer were selected. Take the least common multiple of their failure gcds, with a Boolean disjunction for the antipode. The lcm remains a square-free divisor of $H$. By the spectral recurrence theorem each unit of its $w$-degree contributes $K/(2\pi D)+O(1)$ distinct failing frequencies through $K$. An antipodal failure contributes the same amount once. No vertical factor contributes isolated positive failures. This proves the output formula and the implication from even one failure to positive density.

For fixed prices consider all maximal insufficient subsets of the library. The code finds them in decreasing cardinality, skipping subsets of known insufficient ones. A sufficient menu must meet the complement of each maximal insufficient set, and this condition suffices by monotonicity. Build one artificial all-zero world and one additional world per maximal insufficient set, whose bits indicate its complement. Ask the Engine to distinguish the all-zero world from all other worlds. The questions on the zero branch necessarily hit every complement. Conversely querying any hitting set in order until a one appears gives a tree of price at most the price of that set. The two optima agree. The program returns the corresponding fixed subset. The auxiliary bits are a finite optimization device, not physical sensor values.

## A bounded simultaneous mixing construction

Write $r$ for the size of a separating library. Partition the positive spectrum into the distinct irreducible nonvertical factors in $H$ and the antipodal class if present. No frequency belongs to two classes. Each class has a fixed multiplicity by the spectral quotient counts. More importantly, **the injectivity of any rational mixture of library rows is constant on each class**, by the gcd criterion. The number of classes is at most
$$L=\deg_w H+\mathbf1_{\text{antipodal mode}}.$$
This is also $D$ times the sum of the positive spectral density coefficients. The implementation need not factor $H$ to obtain it.

Choose one actual frequency per class for the existence proof. At a representative of multiplicity $m$, the library restricted to its mode space spans the dual space by injectivity. Let $\mu$ be the maximum $m$ and $n=\mu+d$. Fewer than $n$ reported channels cannot work. After dropping $d$ positions fewer than $\mu$ remain, giving a nontrivial kernel at a maximum multiplicity.

For sufficiency consider rows of mixing coefficients
$$(1,z,z^2,\ldots,z^{r-1}).$$
Choose integer parameters successively. Maintain independence of every subset of at most $m$ selected rows restricted to each representative of multiplicity $m$. For a fixed earlier subset of size $j<m$, failure of a new row to enlarge its span requires the vanishing of a nonzero polynomial of degree at most $r-1$. Indeed apply a nonzero functional on the dual space annihilating the old span. At least one library coefficient survives because the library spans. Thus at most $r-1$ integer choices are excluded. Across all representatives and subsets at a single stage the number of exclusions is at most

$$B=(r-1)L\sum_{j=0}^{\mu-1}\binom{n-1}{j}.$$

The grid $0,\ldots,B$ therefore suffices at every stage. For $\mu>1$ the parameters are automatically distinct at a representative of maximum multiplicity. When $\mu=1$ one successful row can be reused on separate channels. Every subset of $\mu$ chosen rows is injective at every representative and hence everywhere by rationality. This is precisely the required fault condition. Exhaustive grid search checking just the final property finds a solution. If the full library fails even without faults, no linear combinations can restore the lost direction.

## Polynomial stability

Fix a successful survivor set. There exist $C>0$ and a finite exponent $p$ such that for every positive mode of wave number $k$,
$$\|f\|_{L^2}\le C(1+k)^p\|\text{surviving readings}\|_2.$$

For finite half-angle modes remove vertical content from $H$, obtaining $H_0$. Its gcd with $F$ over $\mathbb Q(t)[w]$ is one. Otherwise a positive-degree common factor would give infinitely many failures. Clearing denominators of a Bezout identity gives polynomials $U,V$ and a nonzero univariate polynomial $A$ with
$$UH_0+VF=A(t).$$
For large $t$, every root of $H_0(t,w)$ has $|w|$ bounded by a polynomial in $t$ by the elementary root bound using the ratio of the other coefficients to the leading coefficient. Thus $|V|$ is polynomially bounded, while $|A(t)|$ is bounded below by a positive constant for all large $t$. At actual modes $F$ therefore has an inverse polynomial lower bound.

The largest singular value of the cleared matrix is polynomially bounded by its entries. Since $F$ is the product of the squared singular values, the smallest singular value has an inverse polynomial lower bound. Undoing the row clearings costs only polynomial factors. On mode coefficients the boundary rows vanish, and the function norm is bounded by a constant times the coefficient norm on the fixed finite intervals. This gives the inequality. At the antipodes the same argument uses the nonzero polynomial Gram determinant in $t$ alone. The finitely many remaining positive frequencies are covered by enlarging the constant.

Taking a maximum over the finitely many survivor sets yields a uniform bound. In particular if two candidate modes each fit the received data to Euclidean residual at most $\eta$ after declaring at most $a$ corruptions among the unerased positions, their distance is at most $2C(1+k)^p\eta$. Use the common surviving coordinates and subtract the candidates. The proof gives polynomial growth, without asserting uniform conditioning independent of frequency.
