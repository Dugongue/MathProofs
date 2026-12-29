# A prescribed first detecting ring for flat sparse completion schemes

The finite test in [How large must a finite ring be to detect a difference?](FiniteProbes.md) admits examples with torsion in the source. Here we make the source free over $\mathbb Z$ and isolate one residue characteristic. A fixed rank suffices even for arbitrarily long delays.

**Theorem.** Fix a prime $p$, integers $k,m\ge2$ and an even integer $n\ge2$. Set
$$
 H=p^{k(m+2)+n}.
$$
There are two finite free augmented $\mathbb Z$-algebras of rank $m+n+3$ with cube-zero augmentation ideals, and two synchronized sparse rank-two completion schemes encoding them, with the following properties.

1. The completion schemes are flat over $\mathbb Z$. They become isomorphic over $\mathbb Z_r$ for every prime $r\ne p$, and over every finite field.
2. The functors agree naturally on the category of all chain rings, including infinite ones. They also agree naturally on the category of finite rings of size less than $H$. These are separate identifications.
3. If a finite ring distinguishes the counts, one of its local factors has residue characteristic $p$, size at least $H$, and characteristic at least $p^k$.
4. At size exactly $H$ in characteristic $p^k$, precisely two isomorphism classes of rings distinguish the counts. Both are local and give opposite inequalities.

Here a chain ring has linearly ordered ideals. All rings are commutative with identity. The two schemes come from binary partial matrices with a fixed two-by-two identity, at most four prescriptions per row and column, the same dimensions, and separately isomorphic graphs of the prescribed zeros and ones. By [the sparse construction](SparseJets.md), Theorem 1, it suffices to prove the statements for spectra of the two algebras, since the remaining factor is a common torus times affine space. In particular the free rank above concerns the finite algebras before adding this smooth factor.

## 1. A pair of forms

We construct integral symmetric bilinear forms $L_0,L_1$ on a free module of rank $n+1$. They are isometric over $\mathbb Z_r$ away from $p$. Modulo $p$ they each have a radical of dimension one, and the induced nonsingular forms $q_0,q_1$ of dimension $n$ are inequivalent even up to scalar.

For $p=2$ use, on $n$ coordinates, the orthogonal sum of $n/2$ copies of
$$
 \begin{pmatrix}1&0\\0&-1\end{pmatrix}
 \quad\text{or}\quad
 \begin{pmatrix}0&1\\1&0\end{pmatrix}
$$
respectively. Adjoin the last coordinate of norm two in both cases. Away from two the vectors $(1,1),(1/2,-1/2)$ give the required change of basis on each plane. The two reductions differ by alternation.

For odd $p$ take a prime $\ell\equiv7\bmod8$ with $-\ell$ a nonsquare modulo $p$, by the Chinese remainder theorem and Dirichlet's theorem. Quadratic reciprocity gives
$$
 \left(\frac{-p}{\ell}\right)=-\left(\frac{-1}p\right)\left(\frac{\ell}p\right)=1.
$$
Choose $t$ with $t^2+p\equiv0\bmod\ell$. Use an identity block of size $n-1$ followed respectively by
$$
 P=\begin{pmatrix}1&0\\0&p\end{pmatrix},\qquad
 Q=-\begin{pmatrix}\ell&t\\t&(t^2+p)/\ell\end{pmatrix}.
$$
Both determinants are $p$. Modulo $p$ the nonsingular parts of the planes are $1$ and $-\ell$ up to squares. The determinant classes of $q_0,q_1$ are distinct, and scaling cannot remove that distinction in even dimension.

For each odd $r\ne p$ both binary forms are unimodular over $\mathbb Z_r$. A nonsingular binary form over $\mathbb F_r$ represents one. In diagonal coordinates $a,b$ the sets $a x^2$ and $1-b y^2$ each have more than half the elements. Such a representation lifts by Hensel's lemma since a partial derivative is a unit. Split off the unit vector and normalize the other vector by the determinant of the change of basis. The orthogonal coefficient then equals the original determinant, proving equivalence. At two, diagonalizing $Q$ at the odd pivot gives coefficients $-\ell,-p/\ell$. Both $-\ell$ and its reciprocal are squares in $\mathbb Z_2^\times$ since $-\ell\equiv1\bmod8$. This proves all assertions about the forms.

## 2. The algebras and the obstruction

Use $B_i=\mathbb Z\oplus I_i$ with
$$
 I_i=\mathbb Z^m\oplus\mathbb Z^{n+1}\oplus\mathbb Z z,\qquad
 (v,w,a z)(v',w',a'z)=
 \left(v\cdot v'+p^{k-1}L_i(w,w')\right)z.
$$
This is associative since all triple products in $I_i$ vanish. The displayed rules are a finite presentation using the basis elements as generators. The local isometries give the asserted isomorphisms away from $p$, and at $p$ the reductions are identical because $k\ge2$.

Consider a map $\phi:B_i\to R$. Use $Z=\phi(z)$. The maps with $p^{k-1}Z=0$ correspond naturally for the two sources, by factoring through a common quotient. In a chain ring one even has $Z=0$. Indeed the first two basis vectors of $\mathbb Z^m$ map to elements $x,y$ satisfying $xy=0$, $x^2=y^2=Z$. Whichever is a multiple of the other must have square zero.

Next suppose $R$ is finite local of residue characteristic $p$, and $p^{k-1}Z\ne0$. Then $Z$ has additive order at least $p^k$. Put $J=\phi(I_i)$. The additive quotient
$$
 J/\mathbb Z Z
$$
surjects onto $(\mathbb Z/p^k)^m\oplus\mathbb F_p^n$ by sending an image to its first coordinates modulo $p^k$ and its second coordinates modulo $p$ and the radical of $L_i\bmod p$. This is well defined. If an image is a multiple of $Z$, multiply by the images of the first basis vectors and then by the images of the second summand. All products vanish. The order of $Z$ forces exactly the necessary congruences. Similarly if an integer multiple of the unit lies in $J$, multiplication by $Z$ forces that integer to be divisible by $p^k$. Thus
$$
 |\phi(B_i)|\ \ge\ p^k\, p^k\, p^{km+n}=H.
$$
Together with the local isomorphisms away from $p$ this gives the obstruction for any finite ring by its decomposition into local factors. The agreements on small finite rings are natural. Use the common quotient on the $p$-primary part and a fixed local isomorphism for each other prime on its primary part. Homomorphisms preserve the primary decompositions, with missing factors interpreted as zero rings.

## 3. Exact detection at the first size

Write $D=\mathbb Z/p^k$. Suppose $|R|=H$, $\operatorname{char} R=p^k$, and there is a map from $B_i$ with $p^{k-1}Z\ne0$. A detecting local factor already needs size $H$, so this ring is local. More explicitly, some local projection of $p^{k-1}Z$ is nonzero and Section 2 applies there. All the bounds are equalities. We have $R=D\oplus J$ additively, $DZ$ free of rank one, and the displayed surjection from $J/DZ$ is an isomorphism.

Use the original images for the $m$ generators of the first block. For each basis vector of the $\mathbb F_p^n$ block choose a lift $u\in J$. Then $pu=cZ$ for some $c\in D$. Multiplying by $p^{k-1}$ shows $p\mid c$. Subtract a suitable multiple of $Z$ from $u$ to make $pu=0$. This leaves all products in $J$ unchanged. The lifts now split the additive quotient, and their products are determined by their classes since $JZ=0$. Thus $R$ is isomorphic to
$$
 T_i=D\oplus D^m\oplus\mathbb F_p^n\oplus Dz
$$
with product on the last three summands given by $(v\cdot v'+p^{k-1}q_i(w,w'))z$. Conversely the displayed projections on coordinates define a map $B_i\to T_i$ with $p^{k-1}z$ surviving.

The two rings $T_i$ are nonisomorphic. As in [the finite test](FiniteProbes.md), multiplication induces a pairing on $T_i[p]/p^{k-1}T_i$, with values spanning the line generated by $p^{k-1}z$. This recovers $q_i$ up to basis and scalar. Consequently at $T_i$ both sources give the common quotient count and only $B_i$ contributes additional maps. This proves the exact assertion and finishes the proof. $\square$

This informal argument isolates the first detecting size without classifying rings of that size in characteristics larger than $p^k$. Its construction uses the finite subring comparison and sparse realization cited above. The contrast between the two kinds of targets persists for flat schemes even though the detecting rings themselves have additive torsion of two different orders.
