# Exact extension tests for semisimple multiplication tensors over finite fields

**Theorem.** Fix a finite field $k=\mathbb F_q$. Given two dense three-tensors over $k$ promised to be isotopes of finite-dimensional unital semisimple associative $k$-algebras, and a prescribed determinant triple $(a_0,b_0,c_0)\in(k^\times)^3$, their determinant-constrained isomorphism over $\mathbb F_{q^t}$ is decidable deterministically in time polynomial in the input and the binary length of $t$. The algorithm uses arithmetic over the original field and computes powers modulo explicit integers. It gives explicit arithmetic conditions for the entire set of extension degrees, including restrictions from matrix degrees, finite-field factors and based orientations. Setting all three requested determinants to $1$ gives the special-linear extension spectrum.

The input may have independent hidden bases in all three modes. The construction applies to products of arbitrary matrix algebras over finite field extensions. [Finite étale determinant-one descent](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/MultiplicationTensorDeterminants/A.md) · [Composition-factor determinant formulas](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/MultiplicationTensorDeterminants/B.md) · [Splitting volumes for matrix factors](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/SLTensorFrontier/RationalAlgebras.md)

## Block profiles and the two power tests

Reject differing formats. Use the invertible-intertwiner normalization for associative multiplication isotopes and the deterministic finite-field algebra splitting algorithms at fixed $q$. Decompose each normalized algebra as a product of blocks $M_n(\mathbb F_{q^d})$, with explicit bases. The zero-dimensional pair, if allowed, is accepted exactly for the all-one determinant triple. Transport the required determinant triple to the normalized bases and call it $(a,b,c)$. As for every unital associative multiplication tensor, an isotopy is $(L_u\phi,R_v\phi,L_uR_v\phi)$ for an algebra isomorphism $\phi$ and independent target units $u,v$. It exists with the required determinants exactly when $\det\phi=\delta=ab/c$ and the two unit determinants $a/\delta,b/\delta$ can be realized. [Normalization and isotopy formula](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/SLTensorFrontier/RationalAlgebras.md) · [Finite-field constructive module and algebra algorithms](https://github.com/Dugongue/MathProofs/blob/f3a4a45de00d931eaa44dacf868eeb8b39df19af/ConstructiveTensorIsomorphism/Search.md) · [Rónyai on splitting finite algebras via polynomial factorization](https://doi.org/10.1016/S0747-7171(08)80017-X)

After extension to $\mathbb F_{q^t}$, a pair $(n,d)$ becomes $\gcd(d,t)$ copies of $(n,d/\gcd(d,t))$. Thus ordinary equivalence asks for exact equality of the two powered block profiles. If they agree, set $g=\gcd(n)$ over the target block matrix sizes. On a degree-$n$ block the determinant of either unit multiplication is $N_{\text{center}/\mathbb F_{q^t}}(\det_n u)^n$. Surjectivity of finite-field norms and of the matrix determinant, followed by Bézout across the blocks, gives $(\mathbb F_{q^t}^{\times})^g$ for each unit determinant group. This value of $g$ already comes from the original profile, since extension only repeats blocks.

For $x\in k^\times$, testing membership in this power subgroup asks whether
$$
x^{(q^t-1)/\gcd(g,q^t-1)}=1.
$$
Compute $q^t-1$ modulo $g(q-1)$ by binary powering. Taking its gcd with $g$ gives the denominator in the exponent, and dividing the remainder by that denominator gives the exponent modulo $q-1$. Thus both tests use arithmetic in $k$ and integers of bit length $O(\log g+\log q)$.

## An orientation test in the original field

On a block $M_n(E)$ use the symmetric pairing
$$
(x,y)\longmapsto \operatorname{Tr}_{E/k}(\operatorname{tr}(xy)).
$$
The sum of these pairings is nonsingular and intrinsic to the semisimple algebra. It commutes with base change, since field trace becomes the sum over the factors after extension. Let $\Delta_A,\Delta_B\in k^\times$ be its based Gram determinants. Every algebra isomorphism preserves the pairing. Its determinant is therefore a root of $z^2\Delta_B=\Delta_A$. In characteristic two that root is unique if it exists. Under equality of the powered profiles, the orientation test is then simply $\delta^2\Delta_B=\Delta_A$.

In odd characteristic both signs of the determinant of an algebra isomorphism are available if and only if some block with odd $n$ has even residue-field degree in the powered profile or some pair $(n,d')$ with odd $n$ is repeated in that profile. To prove this, each automorphism of a single factor is an inner matrix conjugation composed with a field automorphism. Inner conjugation has determinant one, and the generator of the center automorphism group has determinant $(-1)^{n^2(d'-1)}$, by a normal basis of the center. Exchanging two equal blocks has determinant $(-1)^{n^2d'}$. These maps generate the automorphism group of the product. The displayed conditions therefore give an odd automorphism and exhaust the possibilities. When both signs occur, the same squared equation $\delta^2\Delta_B=\Delta_A$ is sufficient.

It remains to handle the sign-rigid case in odd characteristic. Separate the factors of odd and even $n$, recording basis-change factors. No odd-$n$ factor can have split under the extension, since that would give a repeated pair in the powered profile. Thus the original odd-$n$ subprofiles already agree. Construct any base-field algebra isomorphism on those factors and compute its based determinant $d_{\mathrm{odd}}$. Its extension gives the only possible determinant on that sector, since no odd automorphism occurs there.

The even-$n$ sector has a canonical volume over $k$. Over an algebraic closure, choose matrix-unit bases in its split blocks. Their product volume is independent of choice because inner conjugation has determinant one. Their ordering is immaterial because every block has even dimension. The resulting volume descends to $k$, since Galois acts by block permutations and inner changes in these choices. Every isomorphism over any extension preserves the volume. Its value on a block $M_n(E)$ in a basis ordered by a basis of $E$ and then by matrix units is $\Delta_E^{n^2/2}$, where $\Delta_E$ is the field trace Gram determinant in the chosen basis. Indeed the geometric change of coordinates is the field embedding evaluation matrix tensored with the $n^2$-dimensional identity, and the square of the field evaluation determinant is $\Delta_E$. Take the product of these values in each algebra. Their ratio gives the unique possible determinant $d_{\mathrm{even}}$ of the even-sector comparison, even when the two even sectors only become isomorphic after extension. This orientation is thus also computed in $k$. Compose $d_{\mathrm{odd}}d_{\mathrm{even}}$ with the recorded basis-change factors and test equality to $\delta$.

## Exact counts on feasible instances

Let $L=\mathbb F_{q^t}$, $Q=|L|$, and let $D$ denote the determinant image of the algebra automorphism group. Its order is $2$ exactly in the both-signs case in odd characteristic, and $1$ otherwise. Write $h=(Q-1)/\gcd(g,Q-1)$ for the size of the unit determinant image. If all the comparison conditions hold, the number of transporters with the prescribed determinant triple is
$$
\frac{|\operatorname{Aut}_L(B_L)|}{|D|}
\left(\frac{|B_L^\times|}{h}\right)^2.
$$
Every nonempty determinant fiber of algebra isomorphisms has the first size, and the two independent unit choices each have the second size. For each powered block type $(n,d')$ of multiplicity $m_{n,d'}$, the corresponding factor in $|\operatorname{Aut}_L(B_L)|$ is
$$
\bigl(d'\,|\operatorname{PGL}_n(\mathbb F_{Q^{d'}})|\bigr)^{m_{n,d'}}\,m_{n,d'}!,
$$
from inner conjugations, center automorphisms and equal-block permutations. The unit group size is the product of the corresponding general-linear group sizes. Inside one ordinary multiplication orbit the number of determinant-one orbits is
$$
\frac{Q-1}{|D|}\,\gcd(g,Q-1)^2,
$$
since the isotopy determinant image becomes $D\times (L^\times)^g\times (L^\times)^g$ under the coordinates $(a,b,c)\mapsto (ab/c,c/b,c/a)$. These factored expressions avoid writing exponentially large integers when $t$ is binary encoded.

These conditions give a deterministic decision on a binary extension degree using only powered profiles, integer gcd calculations, finite-field linear algebra, and the base-field normalization and splitting. They describe the full extension spectrum without enumerating candidate extension fields. The theorem has a written proof. No new Lean formalization is claimed.
