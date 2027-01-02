# Cancellation and the sharp price of approximate return for direct sums of tensors

Let $d\ge2$ and let $S,T,C$ be tensors of order $d$ on finite dimensional spaces $U_i,V_i,W_i$, respectively. Direct sum means the two tensors occupy disjoint blocks at **every** site. A local map is a tensor product of linear maps. Write $S\to T$ for an exact local image.

We prove cancellation over infinite fields, a sharp dimension law for approximation by complex local contractions, and an arithmetic cancellation result allowing poles in every local map. The last result gives a stable form of the two-pairing classification. All arguments below are mathematical proofs for review.

## 1. Exact cancellation

**Theorem 1.** Over any infinite field, for every auxiliary tensor $C$,

$$
 S\oplus C\to T\oplus C \quad\Longleftrightarrow\quad S\to T.
$$

Over a finite field the forward implication holds after extension to any field with more than $1+\sum_i\dim W_i$ elements. In particular no extension is needed if the ground field already satisfies this bound.

**Proof.** The reverse implication uses block diagonal maps. For the forward direction write each given map in blocks

$$
 M_i=\begin{pmatrix}A_i&B_i\\E_i&F_i\end{pmatrix}
 : U_i\oplus W_i\longrightarrow V_i\oplus W_i.
$$

For a nonzero parameter $z$ avoiding the zeros of $\det(I-zF_i)$ set

$$
 L_i(z)=zB_i(I-zF_i)^{-1},\qquad
 P_i(z)=[I,L_i(z)],\qquad H_i(z)=A_i+L_i(z)E_i.
$$

Then $P_i(z)M_i=[H_i(z),z^{-1}L_i(z)]$. Write

$$
 R=(\bigotimes_i M_i)(S\oplus C)-(T\oplus C).
$$

For $\prod_i z_i=1$ we have the exact identity

$$
  (\bigotimes_i H_i(z_i))S-T=(\bigotimes_i P_i(z_i))R. \tag{1}
$$

Indeed the two contributions of $C$ cancel. Choose the first $d-1$ parameters independently and the last as the inverse of their product. Over an infinite field the forbidden conditions form a finite union of proper closed subsets of the torus. Over a finite field of size $Q$ each parameter is individually uniform among the nonzero elements, so the union has probability at most $\sum_i\dim W_i/(Q-1)$. Now take $R=0$. $\square$

The same identity works for a simultaneous list of transformations with common maps, even if the returned tensor varies with the list entry. The construction uses the transfer function of a block operator, a classical object of realization theory. Its use here depends on coupling the parameters across all sites.

For example, put

$$
 Z_h=\sum_{x,y\in\mathbb F_2^h}(-1)^{x\cdot y}e_x\otimes e_x\otimes e_y\otimes e_y,\qquad
 X_{p,q}=\sum_{i=1}^p\sum_{j=1}^q e_i\otimes e_i\otimes e_j\otimes e_j.
$$

Over any infinite field of characteristic different from two, the same full set of output pairs is attainable from $Z_h$ with or without a returned direct summand of arbitrary size and structure. Thus by [Ganz, Theorem 1.1 and Corollary 1.2](https://hexagonmath.org/2612.11016v1), the boundary $p+q=2^h+1$ still consists exactly of splits with $\min(p,q)\le2$, and the three-copy maximum product remains $16$. See also [Gehring, Theorem 1](https://hexagonmath.org/2701.01415v1) for the rational three-copy case. These assertions concern direct sums. A catalyst combined by tensor product gives a different question.

## 2. The sharp norm law

Use complex Hilbert spaces with the Hilbert norm on their tensor product. Define

$$
 D(S,T)=\min_{\|A_i\|_{\rm op}\le1}\|(\bigotimes_i A_i)S-T\|.
$$

All minima exist by compactness. The analogous quantity with local isometries, when the source dimensions permit them, is denoted by $D_{\rm iso}$.

**Theorem 2.** Put $r=\min_i\dim W_i$. For either distance $D_*$ just defined,

$$
 \frac{D_*(S,T)}{\sqrt{r+1}}
 \le D_*(S\oplus C,T\oplus C)
 \le D_*(S,T). \tag{2}
$$

The left constant is optimal for every $d\ge2$ and $r\ge0$, even with equal local dimensions on input and output, unitary maps and nonzero scalar $S,T$. One can replace $\dim W_i$ by the rank of the $i$th flattening of $C$ in the contraction version.

**Proof.** Block diagonal maps give the upper bound. For the other direction fix admissible $M_i$ and use (1) on the complex unit circle. At a regular point set $w=z(I-zF_i)^{-1}E_i u$. Then

$$
 M_i(u,w)=(H_i(z)u,z^{-1}w).
$$

Contractivity of $M_i$ gives contractivity of $H_i(z)$, and an isometry gives an isometry.

For normalized angular measure $dm$ we have

$$
 \int L_i(z)\,dm(z)=0,\qquad
 \int L_i(z)^*L_i(z)\,dm(z)\preceq I. \tag{3}
$$

Indeed $B_i^*B_i\preceq I-F_i^*F_i$, so

$$
 \sum_{j=0}^N (F_i^*)^j B_i^*B_i F_i^j
 \preceq I-(F_i^*)^{N+1}F_i^{N+1}\preceq I.
$$

Thus the power series with coefficients $B_i F_i^j$ at degrees $j+1$ converges in circle $L^2$ by orthogonality. Its radial sums converge to this same limit in $L^2$ and pointwise to $L_i$ off the finitely many exceptional points, proving (3). Consequently

$$
 \int P_i^*P_i\,dm\preceq I,\qquad
 \int \|P_i\|_{\rm op}^2\,dm\le 1+\dim W_i,
$$

where the second inequality uses $P_iP_i^*=I+L_iL_i^*$ and the trace of (3).

Number the sites with the smallest auxiliary space last. Take $z_1,\ldots,z_{d-1}$ independent Haar phases and $z_d=(z_1\cdots z_{d-1})^{-1}$. All are individually uniform. Define $Y=(P_1\otimes\cdots\otimes P_{d-1}\otimes I)R$. By independence $\mathbb E\|Y\|^2\le\|R\|^2$. The last phase need not be independent of $Y$. Equation (1) and Cauchy-Schwarz give

$$
 D_*(S,T)\le\mathbb E[\|P_d\|_{\rm op}\|Y\|]\le\sqrt{r+1}\|R\|.
$$

Minimizing proves (2). For contractions we may first compress each auxiliary space to its flattening support at both ends. This cannot increase the error, since all target vectors lie in the compressed product space. The resulting maps remain contractions.

For sharpness take scalars $0<a<b$ and let $S=a,T=b$. Set

$$
 C=\sum_{j=1}^r \left(a+\frac{j(b-a)}{r+1}\right)e_j^{\otimes d}.
$$

At every site apply the cyclic permutation sending coordinate $j$ to $j+1$ modulo $r+1$, with the scalar in coordinate zero. All $r+1$ errors have magnitude $(b-a)/(r+1)$ on mutually orthogonal vectors. Since $D_*(a,b)=b-a$, this attains equality. $\square$

Thus even with arbitrary auxiliary tensors and unitaries the worst possible improvement in norm error has an exact square-root law. The proof needs the small dimension at only **one** site, regardless of the dimensions at all other sites. The unnormalized norm is part of the statement. It compares the same two primary blocks before and after adjoining $C$.

## 3. Arithmetic cancellation by separating determinants

The transfer maps in (1) may have poles. In a saturated contraction problem one can eliminate the auxiliary tensor without paying for any of these poles.

Let $\mathcal O$ be a discrete valuation ring, $K$ its fraction field, $\pi$ a uniformizer, and $k$ the residue field. Work with order four in the order $A,B,C,D$. For a tensor $U$, write $U(x,y)$ for the matrix on the last two slots after contraction on the first two by vectors of indeterminates. Its generic rank is the rank over the rational function field.

**Theorem 3.** Let $S$ have generic rank at most $q$. Let $T$ be integral with both last dimensions $q$ and $\det \overline T(x,y)\ne0$, where a bar denotes reduction to $k$. Let $Z$ be an integral auxiliary tensor with last dimensions $s,s$ and first dimensions $a,b$. Assume the following.

1. $D(u,v)=\det\overline Z(u,v)\ne0$. Factor $\det Z(u,v)$ over $K$. No irreducible factor of $\det\overline T(x,y)$ over $k$ has bidegree componentwise at most the bidegree of any one of these auxiliary factors.
2. The polynomial $D$ uses every first variable essentially. More precisely $D(u+t h,v)=D(u,v)$ as polynomials in $u,v,t$ implies $h=0$ for $h\in k^a$.

If a local image of $S\oplus Z$ by arbitrary $K$-linear maps is congruent to $T\oplus Z$ modulo $\pi^e$ for $e\ge1$, then a local image of $S$ over $K$ is congruent to $T$ modulo the same power. Congruence means the difference belongs to $\pi^e\mathcal O$ entrywise. No integrality of the maps is required.

**Proof.** Write the contracted image as $U+V$, with contributions from $S$ and $Z$ respectively. Use the variables $(x,u)$ on the first slot and $(y,v)$ on the second. Then $U$ has rank at most $q$, and

$$
 V=L\,Z(P(x,u),Q(y,v))\,R^{\mathsf T}
$$

for constant matrices $L,R$ of size $(q+s)\times s$ and linear substitutions $P,Q$ with $a,b$ rows. In the determinant of $U+V$ precisely $s$ columns must come from $V$ for a nonzero term of the column expansion. Each such contribution factors through the determinant of the middle matrix, by multilinearity and alternation. Thus

$$
 \det(U+V)=G\det Z(P,Q)
$$

for a polynomial $G$ over $K$. The left side is integral with reduction $\det\overline T(x,y) D(u,v)\ne0$.

Normalize every factor on the right by a power of $\pi$ to have integral coefficients with some unit coefficient, splitting the auxiliary determinant into the substituted individual factors in hypothesis 1. The product of normalized factors is primitive since the residue polynomial ring is a domain. Thus the discarded scalar is a unit. Each auxiliary factor retains its bidegree on reduction by homogeneity, so by hypothesis 1 its reduction is coprime to $\det\overline T$. Their product divides $D$ and has its full bidegree, hence equals $D$ up to a unit in $k$.

Take the saturated lattice in the row space of $P$, namely the intersection of that $K$-space with $\mathcal O^{\dim A_T+a}$. It has an integral basis extendible to an ambient basis by elementary divisors. The normalized auxiliary determinant belongs to the polynomial ring in those basis forms and the second-slot variables. Indeed one can use the extended basis as an invertible integral change of coordinates, after which no other first-slot variable occurs even over $K$. Reducing gives the same dependence for $D$. Hypothesis 2 forces the reduced row space to contain all $a$ auxiliary coordinate forms, since any annihilating direction must have zero auxiliary part. It has dimension at most $a$, so it equals their span. In particular a basis matrix has the form $[P_0,P_1]$ with $P_1$ invertible over $\mathcal O$.

Set $u=-P_1^{-1}P_0 x$. This integral substitution annihilates $P$ over $K$. Project both last slots to their original output blocks and set $v=0$. The target becomes $T$, the auxiliary contribution vanishes, and the error remains divisible by $\pi^e$. All operations are local maps. $\square$

One can interchange the first two slots to use essentiality on the second side instead. The statement also holds for $s=0$ with no elimination needed.

**Corollary 4.** Suppose $\det\overline T$ has no nonconstant factor depending on just one side. Then one may take as $Z$ any tensor

$$
 Z=\sum_{i=1}^s c_i f_i\otimes g_i\otimes e_i\otimes e_i,
$$

where $c_i$ are units and $f_i,g_i$ are integral vectors spanning their respective spaces modulo $\pi$. In particular $Z$ can be any number of returned scalar summands with unit weights. Indeed its determinant factors into linear forms on individual sides. Its reduction uses every variable essentially since translation in a direction detected by any linear factor produces positive degree in the translation parameter. This argument is valid also in positive characteristic.

## 4. Stable lift classification for the two crossed pairings

Over the rationals set

$$
 (W_m)_{ijkl}=[i=k][j=l]+[i=l][j=k].
$$

Let $\Delta_s=\sum_{i=1}^s e_i^{\otimes4}$. Fix $m,p,q\ge2$, $s\ge0$, and an integer $d>1$.

**Theorem 5.** An arbitrary rational local image of $W_m\oplus\Delta_s$ can be integral and congruent to $X_{p,q}\oplus\Delta_s$ modulo $d$ if and only if

$$
 p=q=2\quad\text{and}\quad(m\ge4\;\text{or}\;d=2).
$$

In particular exact rational restriction and complex border restriction are both possible precisely for $p=q=2$ and $m\ge4$.

**Proof.** The generic contraction rank of $W_m$ is at most two on the first pair, and likewise on the last pair. A nonzero minor of size $q+s$ on the target side after reduction at any prime dividing $d$ therefore requires $q\le2$. Interchanging the pairs gives $p\le2$. This rank argument also applies to border restriction by polynomial closedness.

In the binary case the first-pair determinant of $X_{2,2}$ is $(x_1 y_1+x_2 y_2)^2$, the square of an irreducible bilinear form over every residue field. At each prime $\ell\mid d$ apply Corollary 4 over $\mathbb Z_{(\ell)}$ with $e=v_\ell(d)$. Thus the original binary lift must exist locally to precision $\ell^e$.

Here are details of the local obstruction, following [Gehring, Lemmas 2 and 3](https://hexagonmath.org/2701.01414v1). If $m\le3$, the local image before reduction has entries $M_{ik}N_{jl}+O_{il}P_{jk}$ with

$$
 \det\begin{pmatrix}M&O\\P&N\end{pmatrix}=0,
$$

since this matrix factors through $m$ columns. Write $K$ for the flattening with row $ik$ and column $jl$, so $K\equiv I_4$. Put $J=\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)^{\otimes2}$ and $h=\tfrac12\operatorname{tr}(JK^{\mathsf T}JK)$. This is an integral polynomial in $K$, namely $k_{00}^{\mathsf T}Jk_{11}-k_{01}^{\mathsf T}Jk_{10}$ for the columns $k_{ij}$. Let $a=\det M\det N$ and $b=\det O\det P$. Gehring's Lemma 2 gives $h=3(a+b)$ and a factorization on product vectors

$$
 \det(\operatorname{mat}(K(u\otimes v)))=(y^{\mathsf T}(u\otimes v))(z^{\mathsf T}(u\otimes v)),
 \qquad \det(\operatorname{mat}y)\det(\operatorname{mat}z)=2a(a+b)
$$

for two vectors $y,z$, using row-order reshaping. The left polynomial has coefficients divisible by $\ell^e$ since the determinant of a product vector is zero. By multiplicativity of polynomial content valuation the sum of the two coefficient valuations on the right is at least $e$. Thus $2a(a+b)$ has valuation at least $2e$. Swapping the two last slots gives the same assertion for $2b(a+b)$. Consequently $2h^2$ has valuation at least $2e$, forcing $v_\ell(h)\ge e$ even at $\ell=2$. Since $h\equiv2$, one obtains $\ell^e\mid2$ for every prime power exactly dividing $d$. Therefore $d=2$.

For complex border restriction the same determinant separation applies with the power series valuation. Indeed a point of the Zariski closure of a polynomial image admits an arc with this special value and generic point in the image over a finite extension of the Laurent series field. One may take an irreducible curve through the point meeting the dense open subset of the closure contained in the image, normalize at a branch, then take a closed point of the nonempty generic fiber over its function field and extend the valuation. Passing to the completed extension gives a discrete valuation with residue field $\mathbb C$. Equivalently this is the curve criterion for degeneration. Corollary 4 at precision one and the same content argument would force the unit $2$ into the maximal ideal if $m\le3$, a contradiction.

Conversely Gehring's integral witnesses work unchanged with identity on the auxiliary coordinates. On two input letters exchange the two letters at slots two and four for a lift modulo two. On four letters use stacked first and second maps equal to $I_4$ and concatenated transposed third and fourth maps equal to $\left(\begin{smallmatrix}E&I_2\\I_2&E\end{smallmatrix}\right)$ for $E=\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)$. The identity $E_{ik}E_{jl}+[i=l][j=k]=[i=j][k=l]$ gives the exact restriction. Extra letters are discarded. $\square$

## Scope

Theorem 2 bounds the error for **contractions**, without requiring the auxiliary space to stay fixed across instances. Theorem 3 instead permits unbounded maps under a rank and factorization hypothesis. The distinction matters in view of [Alter's scalar border-rank construction](https://hexagonmath.org/2701.01445v1), which concerns unbounded approximating maps. None of the results asserts unrestricted cancellation of a direct summand for border restriction. In particular the sharp constant in (2) is a statement about a different distance from the distance to a border-rank variety.
