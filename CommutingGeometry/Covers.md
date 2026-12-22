# Higher multiplication and smoothable covers of actual algebra powers

Let $K$ be algebraically closed of any characteristic. Algebras are nonzero, finite-dimensional, commutative and unital. Write $s(A)$ for the smallest length of a smoothable algebra surjecting onto $A$. Smoothability means being a limit of split reduced algebras. Such covers exist. Each Artinian local factor is a quotient of a polynomial ring truncated by large pure powers of its variables. Separating roots in each variable smooths the truncation, and one can take products of the resulting covers.

Write $m_q$ for the $q$-input multiplication of $A$. Let $r_q(A)$ denote its rank using summands $\ell^{\otimes q}\otimes a$, and $b_q(A)$ the corresponding border rank. These are multilinear expressions, or equivalently maps on $\operatorname{Sym}^q A$. We use evaluation on degree-$q$ polynomials rather than identifying homogeneous polynomials with symmetric multilinear forms by division by factorials. Pure evaluations span the dual since $K$ is infinite.

## 5. Exact finite detection of minimum smoothable cover length

**Theorem.** For all $q\ge1$,

$$
b_q(A)\le b_{q+1}(A)\le s(A).
$$

If $b_q(A)\le q$, then $b_q(A)=s(A)$. In particular the first arity with $b_q(A)\le q$ is precisely $s(A)$. In fixed dimension the condition $s(A)\le q$ is closed on the space of unital algebra laws.

**Proof.** Insert the unit to obtain monotonicity. Lift all inputs through a linear section of a cover and project the output. In a smoothing the generic multiplication is a sum of one evaluation per split factor, so the special tensor has border rank at most the cover length.

Put $r=b_q(A)\le q$. View $\operatorname{Spec} A$ as a finite scheme in $\mathbb P(A^*)$ via the full space of sections $A$ of its trivial line bundle. The coordinate for the unit never vanishes and in that chart the coordinate functions generate $A$. Its homogeneous ideal in degree $j\ge1$ is $\ker m_j$.

We record the finite-scheme facts used in passing to a limit. For any length-$r$ subscheme $Z$ of projective space choose a linear coordinate nonzero on its support and dehomogenize. In its coordinate algebra the spaces spanned by polynomials of degree at most $i$ grow strictly until they equal the algebra, since equality at one step gives stability under all coordinate multiplications. Thus degree at most $r-1$ suffices. Homogeneous evaluation in each degree at least $r-1$ has rank $r$. Also every degree-$r$ affine monomial reduces to degree at most $r-1$. Homogenizing these relations and repeatedly reducing monomials in higher degrees leaves only relations of degree at most $r-1$ multiplied by powers of the chart coordinate. This proves generation of the homogeneous ideal in degrees at most $r$.

For $A=K$ the assertion is immediate. Otherwise a border expression of length $r$ is in the closure of expressions with $r$ distinct projective input points, by density. On the smoothable component of the projective Hilbert scheme of length $r$ the degree-$q$ evaluation spans form a rank-$r$ subbundle by the preceding rank statement. The condition that a tensor belong to this span tensored with its output space is closed, and projection from the projective parameter space is closed. Hence some smoothable $Z$ satisfies $I(Z)_q\subseteq\ker m_q$.

Multiply a relation of degree $j\le q$ by the unit coordinate to power $q-j$. Its image under multiplication is unchanged. Thus every generator of $I(Z)$ vanishes on $\operatorname{Spec} A$, giving an inclusion of schemes into $Z$. An affine chart containing $Z$ gives a smoothable cover of length $r$. This proves equality. Finally $s(A)\le q$ is equivalent to $b_q(A)\le q$, a closed condition since the entries of $m_q$ are polynomial in the law. $\square$

## 6. A linear overhead bound at the nilpotence degree

**Theorem.** If $B=K\oplus M$ is local with $M^{D+1}=0$, $D\ge1$, then

$$
b_D(B)\le s(B)\le 1+D b_D(B).
$$

**Proof.** Put $r=b_D(B)$. Take a one-parameter border expression, generically normalizing each functional to take value one at the unit and absorbing its scale in the output. This normalization is available on a dense open of the parameter space, so its image has the same closure. After a finite extension and completion one may work with Laurent series and a tensor regular at the special point. Restrict the normalized input forms to $M$, obtaining $\ell_i$. Inserting units gives, for every $1\le j\le D$, the corresponding approximation to multiplication on $\operatorname{Sym}^j M$ with input evaluations $\ell_i^{\otimes j}$.

In the generic fiber take the origin and $D$ distinct nonzero scalar multiples of each $\ell_i$ in $M^*$, using the same scalars for every direction. Treat the union as a set. It has at most $1+Dr$ points. Filter its coordinate algebra by polynomial degree and take the associated graded. This is smoothable by scaling a filtration-adapted basis by powers of a parameter equal to its filtration degrees. The resulting multiplication constants are regular and specialize to the graded products.

In degree $j\le D$ the homogeneous ideal of this graded algebra is contained in the kernel of evaluation at every $\ell_i$. Indeed its elements are top homogeneous parts of relations of degree at most $j$ on the points. Restrict a relation to a nonzero direction. It vanishes at $D+1$ different scalars, hence identically, so its leading coefficient vanishes. Zero directions are automatic in positive degree.

Take the limit of these graded quotients, degree by degree in Grassmannians of subspaces of fixed dimensions. Only finitely many degrees occur since a point algebra of length $l$ is exhausted by degree $l-1$. The ideal relations persist by closedness and the limit has the same length. It is smoothable because on local quotient frames the multiplication laws specialize and the closure of split laws is closed. For $j\le D$, a special ideal vector lifts to a regular family of ideal vectors. The approximate multiplication kills it generically by the evaluation argument, and regularity of the tensor gives zero in the special fiber. Above degree $D$ all products in $M$ already vanish. Therefore the limiting ideal lies in the kernel of $\operatorname{Sym} M\to B$, giving the desired cover. $\square$

## 7. Linear arity recovers the cover exponent of a fixed algebra

**Theorem.** Write $\sigma(A)=\lim_n s(A^{\otimes n})^{1/n}$, which exists by tensoring smoothings and submultiplicativity. For $A=K\oplus J$ local with $J^{d+1}=0$, $d\ge1$,

$$
\sigma(A)=\lim_n b_{dn}(A^{\otimes n})^{1/n}
=\lim_n r_{dn}(A^{\otimes n})^{1/n}.
$$

Here one takes powers of the algebra itself. Both the arity and the number of copies grow.

**Proof.** The augmentation ideal of $A^{\otimes n}$ has $(dn+1)$st power zero, since in every expanded term some factor receives at least $d+1$ radical elements. Theorem 6 gives the border equality and the lower bound for ordinary rank.

Fix a block length $k$. Choose a smoothing of a minimum cover of $A^{\otimes k}$, of length $s_k$. In fixed free bases, split coordinates in the generic algebra give evaluation covectors and reconstruction vectors over a Laurent series field. Use a fixed linear section for inputs and the quotient for outputs at the special point, lifted as constant matrices. Their composites with these coordinates have pole orders bounded by a constant depending only on the block, independently of arity. These series exist by restricting a smoothing to a curve, splitting its generic fiber over a finite extension and completing at a point above the special point.

Write $n=km+j$, $0\le j<k$. Use the same parameter for $m$ block smoothings and one of the finitely many remainder smoothings, using the scalar algebra when $j=0$. In arity $dn$, the generic expression has $s_k^m s_j$ terms. Each is a pure repeated input covector and an output vector, formed by tensoring the corresponding block factors. Its entries use at most $(m+1)(dn+1)$ scalar series factors. If all poles are bounded by $C_k$, truncate each scalar series after degree $C_k(m+1)(dn+1)$. No discarded term can affect the constant coefficient, even before cancellations. The resulting Laurent tensor has degree range of width polynomial in $n$ for fixed $k$, and its constant coefficient is the required multiplication tensor.

Clear negative powers and interpolate that coefficient at nonzero scalars. At each evaluation the repeated covectors remain repeated, so the ordinary partially symmetric rank is at most $\mathrm{poly}_k(n)s_k^m s_j$. Taking roots gives an upper limit at most $s_k^{1/k}$. Infimize over $k$. $\square$

## 8. Optimal factor-two passage to Gorenstein algebras

**Theorem.** For the trivial extension $G(A)=A\oplus A^*$ with law $(a,\phi)(b,\psi)=(ab,a\psi+b\phi)$,

$$
s(A)\le s(G(A))\le2s(A).
$$

The algebra $G(A)$ is Gorenstein. The upper factor is attained for every smoothable $A$, and then $G(A)$ is smoothable as well.

**Proof.** Projection gives the lower bound. The functional $(a,\phi)\mapsto\phi(1)$ induces the perfect product pairing $\phi(b)+\psi(a)$. The associated scalar multiplication form of order $q+1$ is

$$
\sum_i\phi_i\left(\prod_{j\ne i}a_j\right).
$$

This depends linearly on $m_q^A$. Under this linear transformation a term $\ell^{\otimes q}\otimes c$ becomes the coefficient of $t$ in $(\ell+t c)^{\otimes(q+1)}$, where $c$ evaluates the dual summand. This is a limit of a difference of two pure powers divided by $t$, valid in all characteristics. Hence the transformed form has symmetric border rank at most $2s(A)$. Use the perfect pairing to recover the output slot, obtaining $b_q(G(A))\le2s(A)$. Theorem 5 gives the conclusion for sufficiently large $q$. If $A$ is smoothable the upper bound is the dimension of $G(A)$, so its cover map is an isomorphism. $\square$

## 9. Exact catalytic description of the regularized exponent

Write $B\preceq C$ when $B$ is a quotient of a degeneration of $C$, and $A^{\times b}$ for a direct product.

**Theorem.**
$$
\sigma(A)=\inf\left\{a/b\ \middle|\ a,b\ge1,\ \exists C\ne0,\quad
 A^{\times b}\otimes C\preceq K^a\otimes C\right\}.
$$

Every rational strictly above $\sigma(A)$ admits a finite catalyst.

**Proof.** First $s(U\times V)=s(U)+s(V)$. The upper bound comes from products. For the reverse, lift the idempotent selecting the first factor through a cover by decomposing its Artinian source into local factors. Each factor of the smoothable source remains smoothable, since the idempotent lifts through a smoothing over a complete valuation ring by Hensel's lemma for $x^2-x$. The two direct summands are free with split generic fibers. Their dimensions give the lower bound.

Set $X=A^{\times b}$ and $Y=K^a$. By additivity and distributivity $\sigma(X)=b\sigma(A)$. If this is below $a$, some $n$ has $s(X^{\otimes n})\le a^n$. Pad a cover by scalar factors to get $X^{\otimes n}\preceq Y^{\otimes n}$. Choose

$$
C=\prod_{i=0}^{n-1} X^{\otimes i}\otimes Y^{\otimes(n-1-i)}.
$$

Expanding $X\otimes C$ and $Y\otimes C$ leaves the same intermediate factors and just the two endpoints above. Keep the intermediate factors constant through the degeneration and quotient.

Conversely $s$ cannot increase under a quotient or a degeneration, the latter by Theorem 5. The same comparison applies after tensoring by any fixed algebra, by tensoring the family and the quotient. Replace one copy of $X$ by $Y$ at a time in the inequality for $s$, retaining $C$ each time. Thus

$$
b^n s(A^{\otimes n})=s(X^{\otimes n})
\le s(X^{\otimes n}\otimes C)
\le s(Y^{\otimes n}\otimes C)=a^n s(C).
$$

The first inequality uses a character of $C$, which exists over $K$. Taking roots proves the reverse bound without any transitivity assumption on the single-step relation. $\square$
