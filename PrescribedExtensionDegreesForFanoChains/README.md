# Prescribing the finite extension degrees that connect a pair of marks

**Theorem.** Fix $D\ge1$ and any nonempty finite list of integers $m_1,\dots,m_t\ge2$. Let

$$
 \mathcal A=\bigcup_i m_i\mathbb Z_{>0}.
$$

There is one smooth Fano hypersurface over $\mathbb Q$ with the computable rational marks of *An exact change in rational chain connectivity at any prescribed degree*, having these properties.

* Over $\mathbb Q$, connectivity on the marks for every positive step bound at most $D$ is a universal computably enumerable equivalence relation.
* For every pair disconnected over $\mathbb Q$ and every such step bound, the degrees of finite extensions **over which a connection exists** form exactly $\mathcal A$. For each $n\in\mathcal A$ a single degree-$n$ extension connects every pair by at most two lines.
* Over every completion of $\mathbb Q$ all marks are connected by at most two lines. Over $\mathbb Q$ any two distinct marks lie on a rational normal curve of degree $D+1$.

The field of a prescribed degree is allowed to vary. The negative assertion holds for every field of each excluded degree. The Fano index can be arbitrarily large.

## 1. Forms detecting failure of prime-power divisibility

Put $M=\operatorname{lcm}(m_1,\ldots,m_t)$. Fix $\ell^a\Vert M$ and $k=\ell^b$ with $b\ge a$. Write $h=\ell^{b-a+1}$. There exists a homogeneous form $G_{\ell,k}$ of degree $k$ on $h^2$ variables over $\mathbb Q$ which remains anisotropic over every number field $L$ with $\ell^a\nmid [L : \mathbb Q]$.

Fix a prime $p$ and a monic polynomial of degree $k$ over $\mathbb Z$ irreducible modulo $p$. Write $N_k$ for its power-basis norm, restricted to vectors supported on $1,\theta,\ldots,\theta^{h-1}$ for a root $\theta$. Use $h$ blocks of length $h$ and put

$$
 G_{\ell,k}(U)=\sum_{j=0}^{h-1}p^j N_k(U_j).
$$

For the indicated $L$, choose $v\mid p$ with $v_\ell(e_v f_v)<a$, using $\sum_{v\mid p}e_v f_v=[L : \mathbb Q]$. Over its residue field every irreducible factor of the chosen reduction has degree $k/\gcd(k,f_v)\ge h$, by the Frobenius orbit lengths. A nonzero polynomial of degree below $h$ is therefore a unit modulo the reduction of the defining polynomial. Its multiplication determinant is nonzero. Thus for the normalized valuation at $v$,

$$
 v(N_k(z))=k\min_i v(z_i)
$$

on every nonzero block, even when the norm algebra splits. Since $k/\gcd(k,e_v)\ge h$, the nonzero summands of $G_{\ell,k}$ have distinct valuations modulo $k$. This proves the assertion. Restriction to any smaller number of variables by padding with zeroes retains anisotropy.

## 2. Separating terms on a bounded-degree curve

The following variation of the Wronskian bound in *Preserving bounded-degree rational curves inside a smooth Fano hypersurface* permits several different tests in one equation. Suppose at most $R$ polynomials have the form

$$
 a_j(t)b_j(t)^{d-k_j},\quad
 \deg b_j\le D,\quad b_j(0)\ne0,\quad
 \deg a_j\le D k_j,\quad 1\le k_j\le K,\quad d\ge K+R .
$$

If their sum is nonzero its order at zero is at most

$$
 W(K)=RD(K+R)+R.
$$

Indeed take a basis of $r\le R$ summands and its nonzero Wronskian. Factor $b_j^{d-k_j-r+1}$ from each column. The residual entries have degree at most $D(k_j+r-1)$ and the removed factors are units at zero, bounding the order by $rD(K+r-1)$. Replace one column by the sum, preserving a basis, and expand along that column to get the displayed bound.

## 3. A hypersurface confining curves over all fields of degree not divisible by $M$

Let $S\subset\mathbb P^{s-1}$ be any fixed projective subscheme over $\mathbb Q$, defined by homogeneous equations $E_j(x)$ of positive degrees $a_j$. Add $T^2$ normal coordinates $U$, with $T$ an arbitrarily large integer, and distinguish $s$ of them as $u_i$. Build an ordered list of terms

$$
 x_i^{d-k_j} A_j(x,U).
$$

Here the subscript on $A_j$ indexes the terms of this list, and $k_j$ is its degree. Include the following terms in successive groups.

1. For each $i$, use $A=u_i$, $k=1$.
2. For each pair of an index $i$ and a prime $\ell\mid M$, use $A=G_{\ell,k}(U)$ with a separately chosen power $k$ of $\ell$. All these tests use the same $T^2$ variables.
3. For each pair of an index $i$ and an equation $E_j$, use $A=E_j(x)^b$ with a separately chosen exponent $b$, so $k=a_j b$.

Let $R$ be the total number of terms, which is independent of $T$. After the first group choose the degrees one term at a time. If the maximum previous degree is $K$, choose in group 2 the smallest power $k$ with $k>W(K)$ and $k\ge T\ell^{a-1}$ where $\ell^a\Vert M$. Then $h\ge T$ in Section 1. In group 3 take $b=W(K)+1$. These choices make the maximum final degree $K_*$ only $O(T)$, because there are a fixed number of terms, $W$ is affine and rounding up to a power of each fixed prime costs a bounded factor.

Take $d=K_*+W(K_*)+R+2$ and add to the sum a general degree-$d$ perturbation in the $(W(K_*)+1)$st power of the ideal $U=0$. The resulting hypersurface contains $S$, is smooth along $U=0$ by the partials $x_i^{d-1}$ in $u_i$, and is smooth elsewhere for general perturbation. Indeed the perturbations include $z^{d-1}$ times all linear forms for each normal coordinate $z$, giving independent first jets wherever $z\ne0$. The ambient dimension is $s+T^2-1$ while $d=O(T)$.

Parametrize a rational step of degree at most $D$ over $L$ through $S$ by polynomials $(x(t),U(t))$ of degrees at most $D$, with the specified point at zero. Then $U(0)=0$, $x(0)\ne0$, and $E_j(x(0))=0$. For terms with $x_i(0)=0$ the order is at least $d-K_*>W(K_*)$. The perturbation also has order greater than $W(K_*)$. Ignore those terms for the moment.

In the remaining list, the sum through the first group, and every prefix thereafter, vanishes identically. Indeed if the last degree of such a prefix is $K$, every later term has order greater than $W(K)$ by construction, using the vanishing at zero of all normals and all $E_j$. The hypersurface equation shows that the prefix has order greater than $W(K)$ and Section 2 forces it to vanish. For prefixes ending in a term omitted because $x_i(0)=0$, this assertion simply refers to the sum of the retained terms.

Taking successive differences, every retained term in groups 2 and 3 vanishes individually. For any $i$ with $x_i(0)\ne0$ this forces $G_{\ell,k}(U(t))=0$ for every indicated prime and $E_j(x(t))=0$ for every equation. If $M\nmid [L : \mathbb Q]$, some $\ell^a\Vert M$ fails to divide that degree. Section 1 then gives $U(t)=0$ identically, by evaluation over the infinite field. The curve lies in $S$, as required.

## 4. Realizing the spectrum

For each $m=m_i$, choose three distinct primes congruent to $1\bmod m$. Compose their cyclic degree-$m$ cyclotomic subfields of prime conductor to obtain an extension of Galois group $(\mathbb Z/m)^3$. Each decomposition group is generated by at most two elements. Indeed the inertia subgroup is contained in one cyclic factor at a ramified prime, and the quotient by inertia is cyclic. Unramified and infinite places are immediate.

Each such subgroup is contained in the kernel of a surjection onto $\mathbb Z/m$. To see this, lift two generators to integer triples and take a primitive integral row annihilating both. Such a row exists by linear algebra over $\mathbb Q$ followed by clearing denominators and dividing out the gcd. Primitivity gives surjectivity modulo $m$.

Let $E$ be the disjoint union, for all listed $m$, of spectra of the cyclic degree-$m$ subfields so obtained, using all surjections. This is a finite reduced scheme and can be embedded into a projective line by choosing primitive elements with distinct minimal polynomials. At each completion a decomposition group fixes one of those subfields pointwise, giving a local point. A number field with a point of $E$ has degree divisible by some $m_i$. Conversely for every $n$ divisible by $m_i$ one can extend one such degree-$m_i$ field by degree $n/m_i$, using an Eisenstein polynomial if necessary.

Use Section 3 for the join of the projective graph in *An exact change in rational chain connectivity at any prescribed degree* with $E$ in disjoint coordinate blocks. If the field degree lies outside $\mathcal A$, then $M$ does not divide it and $E$ has no point. Thus every bounded step from a mark stays in the join, and all rational points of that join are in the graph. Every such step lies in the graph by density on the parameter line. The graph calculation therefore recovers exactly the original equivalence relation, unchanged by extension. For each allowed degree choose a field with a point of $E$. That point is a common apex giving two joining lines. The local assertion follows in the same way. The degree-$(D+1)$ rational normal curves already lie in the graph. This proves the theorem.
