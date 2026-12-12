# Polynomial-space tensor comparison with one Singer torus constraint

**Research draft.** Fix $k=\mathbb F_q$ and consider matrix pencils $T,B:k^n\to M_n(k)$. We list invertible triples $(f,P,Q)$ with
$$
                      P T(x)Q^{-1}=B(fx)
                      \quad\text{for every }x.
                      \tag{1}
$$
A **Singer torus constraint** in the label mode means that an identification of the source labels with $E=\mathbb F_{q^n}$ and a fixed invertible map $f_0$ to the target labels are supplied, and the desired maps are $f=f_0 m_\alpha$ for $\alpha\in E^\times$, where $m_\alpha$ is multiplication by $\alpha$. The other two maps are unrestricted.

**Theorem.** There is a deterministic test of the source. On acceptance, search under a Singer torus constraint takes
$$
             (2^n+q^{n/2}+L)\operatorname{poly}_q(n)
             \tag{2}
$$
bit operations with polynomial working space, including the test and streaming all $L$ solutions exactly once. For a uniform source the test accepts in every presentation and for every supplied Singer torus constraint except with probability $q^{-3n+O_q(1)}$. In particular the leading search exponent is at most $n/2$ for $q\ge4$. The bound holds even when every slice at an eigenvector of the torus is singular. If some eigen-slice is invertible, the $2^n$ term drops out.

This applies when an intrinsic endomorphism on one label mode has irreducible characteristic polynomial and every transporter must intertwine it with the corresponding target endomorphism. Equal irreducible characteristic polynomials give one intertwiner by matching cyclic bases. All invertible intertwiners form a coset of the unit group of the source field algebra. The construction also works for polynomially many possible cosets, for example when a determinant multiplier must be guessed, by filtering solutions for each guess. No density bound for the existence of the constraint is asserted.

## 1. Source test

Find an invertible source slice $T_*$ by scanning the first $\lceil n/2\rceil$ coordinate subspace. Require the matrices $T(x)T_*^{-1}$ for the coordinate labels to generate the full unital algebra $M_n(k)$, tested by linear algebra. If either requirement fails the test may decline. This takes $q^{n/2}\operatorname{poly}_q(n)$ time and polynomial space.

Here are the simultaneous probability details. Outside probability $4q^{n-t^2}$ all nonzero labels have slice nullity at most $t=\lceil2\sqrt n\rceil$, by counting killed $t$-spaces. Fix an $h=\lceil n/2\rceil$ dimensional label subspace before drawing the pencil, and expose its first $l=\lceil12\log_2(n+1)\rceil$ basis matrices. Their linear combinations have pairwise differences of rank at least $n-t$ unless the preceding exception occurred. When this difference test passes, each further independent basis matrix has probability at most $q^{-n+o(n)}$ of being singular after **every** shift by the combinations, by [simultaneous shifts, §1, equation (1)](../ExactAverageTensorSearch/Blocking.md). Condition only on the first $l$ matrices. Sum over at most $4q^{h(n-h)}$ subspaces, at total additional cost $4q^{h(n-h)+(-n+o(n))(h-l)}=q^{-\Omega(n^2)}$. Thus every half-dimensional scan succeeds simultaneously.

For each fixed label conditional on its invertible value the other $n-1$ normalized slices in an extended basis are independent uniform. Split them into disjoint pairs. A pair fails to generate with probability at most $q^{-n+O_q(1)}$ by [invertible recovery, §3](../TensorSearchAndDeterminants/AverageRecovery.md), so failure for the entire list has probability $q^{-\Omega_q(n^2)}$. A union over all labels proves the claimed generating property at every invertible anchor. These properties persist through all basis changes.

## 2. Homogeneous coefficients instead of invertible eigen-slices

Absorb $f_0$ into $B$. Over $E$ choose an eigenbasis $v_i$ of the label torus so $m_\alpha v_i=\alpha^{q^i}v_i$ and Frobenius carries $v_i$ to $v_{i+1}$, with indices modulo $n$. This follows by diagonalizing multiplication by a field generator and taking conjugates of one eigenvector. A generator of the field as a $k$-algebra can also be found by avoiding all proper subfields, or supplied by a power-basis presentation. Explicitly, for each prime $r\mid n$ take the subfield of degree $r^{v_r(n)}$ and an element outside its subfield of index $r$, by solving Frobenius fixed-space equations. Sum those elements. For each such $r$, the $q^{n/r}$ power fixes every summand except the one for $r$, so the sum generates $E$ for $n>1$. Put $T_i=T(v_i)$ and $B_i=B(v_i)$ after extension of scalars. Equation (1) becomes
$$
                P T_i Q^{-1}=\alpha^{q^i} B_i .
                \tag{3}
$$
For $a\in\mathbb N^n$ write $\nu(a)=\sum_i a_i q^i$. Define the scalar coefficients $d_a(T)$ of degree $n$ and matrix coefficients $C_a(T)$ of degree $n-1$ by
$$
 \det\Big(\sum_i z_i T_i\Big)=\sum_{|a|=n}d_a(T)z^a,
 \qquad
 \operatorname{adj}\Big(\sum_i z_i T_i\Big)
                      =\sum_{|a|=n-1} C_a(T)z^a .
$$
Here $|a|$ is the sum of its entries. Find one $b$ with $d_b(T)\ne0$ and a list $\mathcal A$ of at most $n^2$ indices whose $C_a(T)$ span a space containing $T_*^{-1}$. The next section gives the algorithm. If $d_b(B)=0$ reject the target. Otherwise set
$$
 U_a(T)=C_a(T)/d_b(T),\qquad
 L_{ia}(T)=T_i U_a(T),\qquad
 e_{ia}=q^i+\nu(a)-\nu(b).
$$
Use exactly the same selected indices for $B$. Determinant and adjugate transformations in (3) give
$$
             P L_{ia}(T)P^{-1}=\alpha^{e_{ia}} L_{ia}(B).
             \tag{4}
$$
The determinant ratio of $P,Q$ cancels. The source family generates the full algebra over $E$ because its span contains every $T_iT_*^{-1}$.

Conversely, if (4) holds over $E$ for some $\alpha\in E^\times$ and invertible $P$, put $B'_i=\alpha^{q^i} B_i$ and $U'_a=\alpha^{\nu(a)-\nu(b)}U_a(B)$. Then $P T_i U_a(T)P^{-1}=B'_i U'_a$. Take source linear combinations $T_*=\sum_i c_i T_i$ and $T_*^{-1}=\sum_a h_a U_a(T)$. Write $B'_*=\sum_i c_i B'_i$ and $U'=\sum_a h_a U'_a$. The same equations give $B'_* U'=I$, so $Q=U'P T_*$ is invertible and $P T_i=B'_i Q$ for all $i$.

The entire linear solution space for these latter equations has dimension one over $E$ when an invertible solution exists. Indeed after dividing by that solution a pair of endomorphisms satisfying $R T_i=T_i S$ has $R$ in the simultaneous centralizer of $T_i T_*^{-1}$, hence $R,S$ are equal scalars. Returning to rational coordinates, the equations are $P T(x)=B(m_\alpha x) Q$ on a $k$-basis, with coefficients over $k$. Their solution line therefore descends by elimination, and every nonzero rational solution is invertible. This proves sufficiency of (4) for the original field.

## 3. Extracting a short coefficient list in polynomial space

Let $F(z)$ be either displayed homogeneous polynomial of degree $D\le n$, viewing the adjugate as a vector of length $n^2$. Write $T_*=\sum_i c_i T_i$. Start with the nonzero vector $F(c)$. At step $j$ the retained vectors are coefficients of monomials in the first $j$ variables with the remaining variables set to their corresponding constants $c_i$. Keep only an independent sublist. For each retained prefix index, expand one more variable by computing all child coefficients at the new prefix, again leaving the remaining variables fixed. The old vector is a linear combination of its children, by substitution of the corresponding constant. Taking an independent sublist of the entire collection of children therefore preserves the initial vector in the span. After the final step the retained vectors are genuine monomial coefficients. This gives the required determinant witness and adjugate list since $\operatorname{adj}(T_*)=\det(T_*)T_*^{-1}$.

To compute a prefix coefficient with exponents $a_1,\ldots,a_j$ use one extra variable $y$ and substitute $z_i=c_i y$ at each remaining location. Homogeneity forces the exponent of $y$ to be $D-\sum a_i$. For any such list of exponents $u_i$ of total degree $D$, this single coefficient is obtainable on a product grid with $u_i+1$ distinct field elements for the $i$th coordinate. For each coordinate take the linear functional on values that extracts the top coefficient of the polynomial of degree at most $u_i$ interpolating those values. Their tensor product extracts the required coefficient, even though some individual degrees in $F$ may exceed $u_i$. Indeed every other monomial of total degree $D$ has some exponent **below** its prescribed $u_i$, and that coordinate annihilates it.

There are at most $\prod_i(u_i+1)\le 2^D$ evaluations. They can be streamed one by one with product interpolation weights. The field $E$ is large enough since $q^n\ge n+1$. The number of prefix indices requiring evaluation is polynomial, and determinant or adjugate evaluation uses polynomial-time linear algebra including at singular arguments. This proves the $2^n$ term in (2), in all characteristics and with polynomial workspace. If an eigen-slice is invertible, one can directly use its pure-power coefficients in both polynomials. Its normalization also generates the full algebra. Indeed the algebra of $T_i T_j^{-1}$ for an invertible $T_j$ contains the invertible $T_*T_j^{-1}$ and its inverse by Cayley–Hamilton, hence contains all $T_iT_*^{-1}$.

## 4. The one-variable power equations

Construct an ordered word basis of the source algebra from the matrices in (4) starting at $I$, retaining independent words and appending generators on the right. Include every retained word's exponent, the sum of $e_{ia}$ along the word. The length of each retained word is at most $n^2$, and exponent bit lengths are polynomial. Write $W_j,V_j$ for the same words in the unscaled source and target families and $u_j$ for their exponents. If the $V_j$ do not form a basis, reject. For each generator pair $L,L'$ of weight $e$ compute
$$
                 W_j L=\sum_h a_{jh} W_h,\qquad
                 V_j L'=\sum_h b_{jh} V_h .
$$
Require equality of the two zero patterns. On nonzero positions the equations are
$$
                      \alpha^{u_j+e-u_h}=a_{jh}/b_{jh}.
                      \tag{5}
$$
They are necessary and sufficient. Indeed when they hold the linear bijection $W_j\mapsto\alpha^{u_j}V_j$ preserves the identity and intertwines right multiplication by all generators with the required scaled multiplications. Applying this successively to words proves multiplicativity. Every full matrix algebra automorphism is inner, directly by applying the images of the matrix units $E_{i1}$ to a nonzero vector in the image of the idempotent corresponding to $E_{11}$. This gives (4).

Include the equation $\alpha^{q^n-1}=1$ and compute the positive gcd $d$ of all exponents. Bézout combinations produce the required value $a$ for $\alpha^d$. Check that each original right side with exponent $u$ equals $a^{u/d}$. If any check fails reject. Otherwise all solutions are the roots of $\alpha^d=a$ in $E^\times$, and there are exactly $d$ since $a^{(q^n-1)/d}=1$ and $E^\times$ is cyclic. The gcd and right-hand values can be updated successively, using powers modulo $q^n-1$ for finite field elements. The identity of zero exponents is checked in the same way.

## 5. Deterministic power roots with small space

Put $N=q^n-1$. The only problematic primes for direct extraction are those exceeding $\sqrt N$. Each such prime divides $N$ to the first power.

Factor $N$ by trial division in $q^{n/2}\operatorname{poly}_q(n)$ time. For each prime $\ell\mid d$, let $\ell^v$ be the full $\ell$-part of $N$. Find a generator of the subgroup of order $\ell^v$ by scanning a fixed additive $k$-subspace of $E$ of dimension $\lfloor n/2\rfloor+1$ until reaching an $x\ne0$ with $x^{N/\ell}\ne1$, and taking $g=x^{N/\ell^v}$.

For completeness, such a subspace $H$ must contain a nonpower. Let $\chi$ be a complex multiplicative character of order $\ell$, extended by zero at zero, used only in the proof. A nontrivial additive character $\psi$ gives
$$
  \left|\sum_{x\in E}\chi(x)\psi(x)\right|^2
   =\sum_{u\ne0}\chi(u)\sum_{y\ne0}\psi((u-1)y)=|E|.
$$
Expand the indicator of $H$ as the average of characters trivial on $H$. The trivial character contributes zero, giving
$$
   \left|\sum_{x\in H}\chi(x)\right|
     \le (1-|H|/|E|)\sqrt{|E|}<|H|-1,
$$
the last inequality since $|H|>\sqrt{|E|}$. If every nonzero member were an $\ell$th power the sum would be $|H|-1$. This proves the scan bound without constructing any characters.

To find a root of $\alpha^d=a$, first project $a$ onto the components for the full prime powers $\ell^v\mid N$ by Chinese remainder powers. On any component where $\ell\nmid d$ invert $d$ modulo $\ell^v$. For $\ell\mid d$ and $\ell>\sqrt N$, the component of $a$ must be one and the desired root can be chosen to be one on that component. On the remaining components with $\ell\mid d$, compute the exponent of the component of $a$ relative to $g$ in base $\ell$. Given the first $j$ digits, remove their contribution and raise to $\ell^{v-1-j}$, then compare against the $\ell$ powers of $g^{\ell^{v-1}}$ to recover the next digit. Solve the resulting linear congruence for the exponent of the root. The digit loop uses at most $\sqrt N\operatorname{poly}_q(n)$ operations overall. The product of the selected roots is one solution. To enumerate the other solutions, a generator of the kernel of the $d$th power is the product of the chosen $g^{\ell^{v-v_\ell(d)}}$ over $\ell\mid d$. Iterate through its $d$ powers. All loops use polynomial workspace.

For each $\alpha$ returned this way, solve the rational system at the end of §2. Print all $q-1$ nonzero scalar multiples of one nonzero solution pair with the resulting $f$. Distinct $\alpha$ give distinct label maps, so the resulting list has no duplicates and covers every solution. This proves (2). $\square$

### Scope

The procedure applies to a supplied Singer torus coset even if the coset depends on the source. For ordinary unmarked tensors it still takes a separate argument to produce such a constraint. A nonscalar operator with a single irreducible factor repeated in multiple equal semisimple blocks can have a much larger centralizer. Irreducibility of the characteristic polynomial is essential in the application stated above.
