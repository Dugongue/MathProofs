# A small free tensor for an arbitrary third module

Let $R=\mathbb Z/p^e\mathbb Z$ with $p,e$ supplied, and let $M$ be a finite $R$-module given by a presentation. Put $d=\dim_{\mathbb F_p}M/pM$. Consider arbitrary tensor elements in

$$
R^a\otimes_R R^b\otimes_R M
$$

under independent isomorphisms of the three modules. The entries need not generate $M$.

**Theorem.** For $a,b,d>0$ put $m=1+\min(a,\lfloor b/d\rfloor)$. One ordinary free tensor comparison over $R$ of dimensions

$$
(a+m)\times(b+md)\times d
$$

suffices for decision, witness recovery and exact counting, with deterministic polynomial bit overhead. In particular the first two dimensions are at most $2a+1$ and $2b+d$. One may transpose first. The third dimension remains minimal for a free cover of the dual of $M$.

The point of the construction is to keep a possibly nonsplit relation module visible to **every** free witness and to calculate the exact multiplicity introduced by the extra rows and columns. For the case of generating entries, the [lifting theorem](Lifting.md) already gives a comparison without enlargement. For context on the distinction between free and general tensors see [Grochow, Qiao, Stange and Sun](https://arxiv.org/abs/2611.00735).

Compare corresponding module types first, using Smith form. Identify the third modules when they agree. If any dimension is zero the tensor is zero and all module isomorphisms work. The count in this case follows from the lifting theorem for the zero quotient.

## 1. One relation module

Write $M=\bigoplus_{i=1}^d R/p^{s_i}R$ with $1\le s_i\le e$. Take the minimal cover $\pi:C=R^d\to M^*$ sending basis vector $i$ to the functional with value $p^{e-s_i}$ on cyclic generator $i$ and zero on the others. Put $K=\ker\pi=\bigoplus_i p^{s_i}R$. Evaluate the tensor entries at $\pi(x)$ to get a linear matrix family $S(x)$ of size $a$ by $b$, for $x\in C$.

The original comparison is equivalent to

$$
A S(x) B^{\mathsf T}=S'(g x)\quad\text{for all }x,\qquad gK=K
$$

with $A,B,g$ invertible. Indeed $g$ induces an automorphism of $M^*$, hence the inverse dual of a unique automorphism of $M$ by finite-module biduality. Functionals separate the entries. Conversely every such dual automorphism has exactly $|K|^d$ lifts to $g$ by choosing preimages on the basis. Each lift is invertible since the cover is an isomorphism modulo $p$. Thus the count of triples in the display is $|K|^d$ times the original count.

## 2. Encoding the constraint by repeated summands

A linear matrix family is a diagram with two spaces and one labelled arrow per basis vector of $C$, going from the column space to the row space. With $g$ fixed, the displayed matrix equality is strict diagram isomorphism from $S$ to $S'\circ g$, using vertex maps $B^{-\mathsf T}$ and $A$.

Use the one-row family

$$
D(x)=(p^{e-s_1}x_1,\ldots,p^{e-s_d}x_d).
$$

Its component linear forms minimally generate the annihilator of $K$ in $C^*$, as is seen in the given coordinates. Hence $D$ and $D\circ g$ are strictly isomorphic exactly when $gK=K$. Necessity follows from their zero sets. For sufficiency their entries are then two minimal generating lists of the same module. Expressing the second list in the first gives an invertible matrix since the coefficient matrix modulo $p$ changes one basis to another in the module modulo its own $p$-multiple. This explicitly constructs a strict isomorphism.

The diagram $D$ is indecomposable. In fact an endomorphism has a scalar $u$ on its rank-one target and a matrix $V$ on its source with $D(x)V=uD(x)$. Minimality gives $V\equiv uI\pmod p$. Thus this endomorphism is invertible exactly when $u$ is a unit. Its endomorphism ring is local with residue field $\mathbb F_p$, via $u\bmod p$.

Form the single free array whose matrix family is

$$
Y=S\oplus D^{\oplus m}
$$

and do the same on the other side. A free witness with parameter map $g$ gives a strict diagram isomorphism $Y\simeq Y'\circ g$. Krull–Schmidt applies because these are finite-length representations of the two-vertex quiver over $R$. If $D\circ g$ were not isomorphic to $D$, all $m$ copies of that indecomposable on the right would have to occur inside $S$ on the left. This is impossible by the row or column dimension, since the summands would use $m$ rows and $md$ columns. Here direct summands of finite free modules over $R$ are free. Consequently $gK=K$. Cancelling the common summands gives the desired comparison. The converse is direct sum with the constructed isomorphisms of the row families.

## 3. Removing the extra summands from a witness

After identifying the common row summands, consider an isomorphism $F:X\oplus D\to X'\oplus D$ and its inverse $H$. If $F_{22}$ is a unit, block elimination gives the isomorphism

$$
F_{11}-F_{12}F_{22}^{-1}F_{21}:X\longrightarrow X'.
$$

Otherwise postcompose by the lower triangular shear with identities on the diagonal and $H_{21}:X'\to D$ below it. The new lower right block is

$$
F_{22}+H_{21}F_{12}=1+(1-H_{22})F_{22},
$$

a unit by locality. Eliminate as above. Repeat $m$ times and descend the fixed $g$ through $\pi$. This recovers a witness using only polynomially many matrix operations and congruence solves.

## 4. Exact conversion of counts

All Hom and automorphism groups in this section are for strict diagrams. Set $X_j=S\oplus D^{\oplus j}$ for $0\le j\le m$. Let $r_j$ be the rank of the pairing

$$
\operatorname{Hom}(X_j,D)\times\operatorname{Hom}(D,X_j)
\longrightarrow\mathbb F_p,\qquad (v,u)\longmapsto vu\bmod\operatorname{rad}\operatorname{End}(D)
$$

on reduction of both Hom modules modulo their own $p$-multiples. For $j\ge1$ the last summand gives $r_j\ge1$. The fraction of maps $u:D\to X_j$ admitting a retraction is $1-p^{-r_j}$. Indeed the nonzero functionals of $v$ are precisely those for which some $vu$ is a unit, and multiplying by its inverse supplies a retraction. The kernel of the map to functionals has the indicated codimension.

Automorphisms of $X_j$ act transitively on split embeddings of $D$, since their complements are all isomorphic to $X_{j-1}$ by cancellation. The stabilizer fixing the standard embedding pointwise has size $|\operatorname{Aut}(X_{j-1})|\,|\operatorname{Hom}(X_{j-1},D)|$ by block triangular form. Thus

$$
\frac{|\operatorname{Aut}(X_j)|}{|\operatorname{Aut}(X_{j-1})|}
=
|\operatorname{Hom}(D,X_j)|(1-p^{-r_j})
\,|\operatorname{Hom}(X_{j-1},D)|.
$$

Let $P$ be the product of these ratios. The same parameter maps $g$ succeed before and after adjoining summands, with the original constraint imposed before adjoining. For each successful $g$ the number of strict witnesses is the order of the corresponding source automorphism group, by the torsor property. Therefore if the ordinary free comparison has count $C_{\rm free}$, the original count is

$$
\frac{C_{\rm free}}{P\,|K|^d}.
$$

Hom modules are kernels of explicit linear systems over $R$. Their orders and generators come from Smith reduction, and one may compute each pairing rank directly on generating lists by reducing the target scalar of each composition modulo $p$. All integers have polynomial bit length by the ambient matrix sizes. This proves the count conversion without requiring a separate automorphism oracle. The reduction concerns two free factors and one arbitrary module.
