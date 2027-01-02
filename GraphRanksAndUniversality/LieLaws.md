# Universal singularities of ungraded nilpotent laws and complete solvable Lie algebras

We work over $\mathbb Q$. All schemes of laws are framed. In particular we impose the equations themselves, keeping their nilpotents, and take no quotient by basis changes.

Let $\mathcal L_m$ be the scheme of alternating brackets on a fixed $m$-space satisfying Jacobi. Let $\mathcal N_{c,m}$ be its closed subscheme defined by vanishing of all iterated brackets of length $c+1$ (left-nested brackets suffice by Jacobi). A Lie algebra is **complete** if it has zero center and every derivation is inner. Write $D_2=[L,L]$ and $D_3=[L,D_2]$.

**Theorem.** Let $X$ be any affine scheme of finite type over $\mathbb Q$ with $p\in X(\mathbb Q)$. Fix $r\ge 3$. There is a $d$ such that, writing $m=2d+r$, each of the following schemes has a rational point with a Zariski open neighborhood isomorphic over $\mathbb Q$ to an open neighborhood of $(p,0)$ in $X\times \mathbb A^s$, with $s$ allowed to differ.

1. The full scheme $\mathcal N_{3,m}$ of ungraded laws of class at most three. Throughout this open, $D_3$ is the center of dimension $r$, and $D_2$ is its own centralizer, of dimension $d+r$.
2. The full Lie law scheme $\mathcal L_{m+1}$. Every geometric point in the open is a complete solvable Lie algebra of derived length three. Its derived algebra is its nilradical, of codimension one and class three, with center of dimension $r$.

In the first assertion neither the schemes $\mathcal N_{2,m}$ nor the opens of $\mathcal N_{3,m}$ with center of dimension at most two have this universality, even allowing smooth equivalence over $\mathbb C$.

The first result addresses [Johnny Paglino, *A sharp universality threshold for graded three-step Lie algebras*, §5, Question (2)](https://hexagonmath.org/pdf/2701.00098v1#page=15). The second allows arbitrary deformations as Lie laws, even outside the class of solvable algebras in the definition of the ambient scheme. Both use the same graded input. The main points are the reconstruction of an intrinsic flag over nonreduced bases and a choice of free bracket entries that makes the grading operator unique up to scale among degree-preserving derivations.

## 1. The graded input and a choice of mark

We use [Paglino, Theorem 2.2, Proposition 3.1 and §§2.4–2.8](https://hexagonmath.org/pdf/2701.00098v1#page=4). Here is the precise input and how we use its free coordinates. Put
$$
 V=\bigoplus_{i=1}^n V_i,\qquad W=\bigoplus_{i=1}^n W_i,\qquad
 W_i=E_i=V_i^*,\qquad \dim E_i=9,\qquad \dim Z=r,\qquad d=9n .
$$
The graded scheme has surjective brackets
$$
 B : \Lambda^2 V\longrightarrow W,\qquad C : V\otimes W\longrightarrow Z
$$
and the equations $\sum_{\rm cyc} C(u,B(v,w))=0$. The order of the layers is $1,2,3$. Paglino gives an open chart of this scheme as above, in which the marked $C$ pairs $V_i$ with $W_i$ by evaluation times a nonzero vector $p_i\in Z$, and vanishes on unlike blocks. The lines $\mathbb Q p_i$ are distinct and span $Z$. In particular $n\ge 3$. At the mark $B$ has a nonzero internal projection $\Lambda^2 V_i\to W_i$ for each $i$.

We explain explicitly the freedom to vary that mark. In the coordinates before the moving frame changes, the part of $B$ in
$W_i\otimes(E_i\wedge E_j)$ for $i\ne j$ has free coordinates in $\operatorname{Sym}^2 E_i\otimes E_j$. Indeed its Jacobi equation in the multiset $i,i,j$ is just alternation of the two $E_i$ factors, with coefficient $p_i$. The other possible term in this multiset has coefficient $p_j$, independent of $p_i$. This is the two-label elimination in §2.7 of the cited paper. None of the three-label equations uses these variables. In the open immersion for the asymmetric configuration, the two-label variables are affine parameters subject only to opens. Holding the point of $X$, the columns, the frames and all other parameters fixed leaves a Zariski open containing the marked values in this affine space. A rational change inside this open simply changes the origin of some free parameters.

The following elementary stabilizer calculation is useful. In $\operatorname{Sym}^2 E$ for $\dim E=9$, written as symmetric matrices, let $U$ be the direct sum of the trace-zero diagonal matrices and the line through the all-ones matrix. Its Lie stabilizer under $M\mapsto AM+MA^{\mathsf T}$ consists of scalars. In fact for each diagonal $M$ with entries $m_a$ summing to zero, all the entries
$$
 A_{ab}m_b+A_{ba}m_a,\qquad a\ne b,
$$
must be equal. Set $m_b=1$, $m_c=-1$ with $c$ different from $a,b$, and use a pair outside $\{b,c\}$ to see that the common entry is zero. Thus $A_{ab}=0$. A diagonal $A$ preserves the trace-zero diagonal subspace only when all its entries are equal. This proves the claim. The same minimal Lie stabilizer condition holds on a nonempty open of the Grassmannian of nine-planes, by the rank of the linear map to $\operatorname{Hom}(U,\operatorname{Sym}^2 E/U)$.

Choose the directed cycle through all labels. For each edge $i\to j$ choose the indicated free tensor so that its contraction
$$
 V_j\longrightarrow \operatorname{Sym}^2 E_i
$$
has rank nine and its image has only scalars in the Lie stabilizer. These are independent nonempty open conditions by the preceding example. Their intersection with the chart open has rational points by density in affine space. Use any such point as our new mark.

**Lemma.** At this mark the degree-preserving derivations are precisely the multiples of the Euler operator $D=(1_V,2\,1_W,3\,1_Z)$.

**Proof.** Write a derivation as $(S,T,R)$ on the layers. On $V_i\times W_j$ with $i\ne j$, the identity for $C$ gives a sum along $p_j$ and $p_i$ equal to zero. Independence and perfect evaluation force both corresponding off-block matrices of $S$ and $T$ to vanish. The equal-block identity then gives
$$
 R p_i=c_i p_i,\qquad T_i=c_i I-S_i^* .
$$
For the chosen edge $i\to j$ denote its contraction by $M(v)$ for $v\in V_j$. The identity for $B$ says
$$
 c_i M(v)-S_i^* M(v)-M(v) S_i=M(S_jv).
$$
Consequently $S_i^*$ lies in the Lie stabilizer just computed, so $S_i=s_i I$ at every vertex. Write $T_i=t_i I$. The internal bracket in block $i$ forces $t_i=2s_i$. Each cycle edge forces $t_i=s_i+s_j$. Thus the $s_i$ have one common value $s$, and $R=3s I$ since the columns span. This proves the lemma.

The lemma persists scheme-theoretically on a graded open. Split the ambient endomorphism space into the Euler line and a fixed complement. The derivation equations annihilate the line identically and are injective on the complement by a unit maximal minor near the mark. The pairing $C$ also admits a fixed functional $\theta\in Z^*$ making $\theta C$ perfect on this open, since we may avoid the finitely many hyperplanes $\theta(p_i)=0$ at the mark.

## 2. The full class-three scheme

Take the graded Lie algebra on $L=V\oplus W\oplus Z$. Here $D_2=W\oplus Z$ and $D_3=Z$ by surjectivity. Perfectness of $\theta C$ implies $C_L(D_2)=D_2$, since the $V$ component of a centralizing element must vanish. The same perfectness then implies that the center is $Z$.

We will use the following fact over arbitrary rings. If $A\xrightarrow{P}B\xrightarrow{Q}C'$ are maps of finite free modules, $QP=0$, $\operatorname{rank}B=b$, and minors of sizes $a$ and $b-a$ of $P$ and $Q$ respectively are units, then $\operatorname{im}P=\ker Q$ is a direct summand of rank $a$. Indeed, the selected $a$ columns span a summand killed by $Q$. On the quotient the induced map is split injective, as seen by the maximal minors locally at every prime. All these conclusions commute with base change.

Apply this twice on the full class-three scheme. For $D_3$ use the triple bracket followed by the adjoint map $x\mapsto [x,-]$. For $D_2$ use the bracket followed by $x\mapsto ((u,v)\mapsto [x,[u,v]])$. Both composites vanish identically, the second by Jacobi and vanishing of length four. The required minors are units after shrinking around the mark, by the dimensions above. Thus the intrinsic flag $D_3\subset D_2\subset L$ is a flag of subbundles of the stated dimensions, compatible even with nonreduced base change.

On the usual affine chart of this flag variety, a fixed triangular change of frame depending regularly on the flag takes the standard flag to it. Explicitly, $D_2$ is a graph over $W\oplus Z$ into $V$, and under this projection $D_3$ is a graph over $Z$ into $W$. In these frames every law has precisely the data
$$
 [u,v]=B(u,v)+F(u,v),\qquad [u,w]=C(u,w),\qquad
 F\in\operatorname{Hom}(\Lambda^2 V,Z)
$$
for $u,v\in V,\ w\in W$. All further brackets vanish by centrality of $D_3$ and commutativity of $D_2$. Jacobi is exactly the graded equation, independent of $F$. Surjectivity of $B$ and $C$ holds after restriction to their minor opens. Conversely these data give such a law and recover the given flag, since the brackets generate both steps. The two constructions are inverse morphisms. This proves assertion 1, adding $d(d+r)+rd+r\binom d2$ affine coordinates to the graded chart.

## 3. One more generator and no nilpotency equations

Use $L^+=\mathbb Q H\oplus V\oplus W\oplus Z$. Extend the graded law at the new mark by $[H,x]=Dx$ for $x\in L$. We work at this point of the full scheme $\mathcal L_{m+1}$ and keep the vector $H$ fixed in the framed space. On the universal bracket set
$$
 A=\operatorname{ad}H,\qquad
 a=\frac{\operatorname{tr}A}{d+2d+3r}.
$$
At the mark $a=1$. We claim that on a Zariski open neighborhood
$$
 A(A-aI)(A-2aI)(A-3aI)=0. \tag{1}
$$

To see why this exact identity holds even in infinitesimal families, work over the local ring modulo any power of its maximal ideal. Over this Artinian ring decompose the space into four free summands $L_i$ lifting the eigenspaces at the mark, $0\le i\le3$, on which $A-iI$ is nilpotent. Indeed the product $\prod_{i=0}^3(A-iI)$ reduces to zero, so a power vanishes, and the powered factors are pairwise comaximal. The Chinese remainder projectors give this decomposition and $L_0$ is generated by $H$ since $A H=0$.

As $A$ is a derivation, the binomial expansion of $(A-(i+j)I)^k[x,y]$ for $x\in L_i,\ y\in L_j$ is the sum of brackets of $(A-iI)^u x$ and $(A-jI)^{k-u}y$ with binomial coefficients. It vanishes for large $k$. On every other summand $A-(i+j)I$ is invertible. Hence $[L_i,L_j]\subset L_{i+j}$ with missing summands interpreted as zero. In particular the positive summands carry a graded bracket lifting the marked one. Choose bases reducing to the original ones. By the unit-minor conclusion of §1, the degree-preserving derivation $A$ on the positive summands is an exact scalar multiple of $D$. Trace identifies that multiple with $a$. This proves (1) modulo every power of the maximal ideal. The Krull intersection theorem gives (1) in the local ring, and the finitely many entries vanish on one Zariski open neighborhood.

After also inverting $a$, the four summands are now recovered regularly on the open by the polynomial projectors
$$
 P_i=\prod_{0\le j\le 3,\ j\ne i}\frac{A-jaI}{(i-j)a}.
$$
Shrink to the prescribed ranks. The zero summand is the fixed line $\mathbb Q H$ after base change, and every other summand lies in its usual Grassmannian chart as a graph over the corresponding marked summand. Complementarity is open, and projection supplies specified frames. Jacobi again gives exactly a graded bracket in those frames, and $A$ acts by $ia$ on summand $i$. Conversely choose the three graph matrices with complementarity, any unit $a$, and any graded bracket in the open from §1. Declaring the action of $H$ to be $aD$ gives a Lie law. Its trace and projectors recover the input. Restricting on either side to the common opens at the marks gives inverse Zariski charts. The new affine parameters are $a-1$ and the three graph matrices. This proves the open-product assertion for the full Lie scheme.

For completeness, over a field the derived algebra is the positive ideal since $aD$ is invertible there. It is the nilradical. Indeed an element outside this ideal acts on it by a triangular matrix with nonzero diagonal eigenvalues and thus cannot belong to a nilpotent ideal, as its bracket with the entire positive ideal fills that ideal. The next derived algebra is $W\oplus Z$, nonzero and abelian. The center is zero since the centralizer of $H$ is the line through $H$ and this line acts faithfully.

Decompose any derivation into homogeneous shifts of degree $j$, each of which is a derivation by the grading. For $j\ne0$ the identity
$$
 ja\,\delta_j=[\operatorname{ad} H,\delta_j]=-\operatorname{ad}(\delta_j H)
$$
makes it inner. A degree-zero derivation sends $H$ into the center by the same identity. Its positive restriction is a multiple of $D$ by §1, so it too is inner. This proves assertion 2.

## 4. Sharpness and components

For class at most two, choose the derived subspace and a complement over a field. Every bracket is obtained from a surjection of the exterior square of the complement onto the derived subspace by a change of basis. In each dimension the finitely many choices of dimensions give images of rational parameter spaces. Thus every reduced complex irreducible component is unirational.

For the open of class at most three with center dimension at most two, take all possibilities for the dimensions of $D_2,D_3$ at complex points. For $D_3=0$ the previous parametrization suffices. Otherwise $\dim D_3=1$ or $2$, since $D_3$ is central. Choose adapted frames for the flag. Exactly as in §2 the data are a graded bracket, a free central part $F$ and a frame change. This parametrization of field points requires no openness of the rank stratum. Each graded scheme with those layer dimensions has unirational reduced components by [Paglino, Proposition 4.1](https://hexagonmath.org/pdf/2701.00098v1#page=12). Multiplying by the free spaces and the general linear group and restricting to the preimage of our open preserves unirationality for every surviving component. Their finitely many image closures cover the target by density of closed points. Every irreducible component is therefore one of these unirational closures.

By [Paglino, Proposition 4.3](https://hexagonmath.org/pdf/2701.00098v1#page=14), a particular rationally pointed thickening of the elliptic curve $v^2=u^3-2$ forces a nonunirational component for any smoothly equivalent complex germ. This yields both exclusions. The center bound here concerns an open condition. We make no exclusion for ambient germs at points where $\dim D_3\le 2$ but the center is larger and higher-rank deformations can occur.

On the positive side, if $X$ is geometrically integral with a rational point, both ambient schemes in the theorem have a reduced component birational over $\mathbb Q$ to $X\times\mathbb A^s$ for the corresponding $s$. Indeed the open chart is irreducible, hence dense in one component. Taking $X$ to be the spectrum of a finite local rational algebra with residue field $\mathbb Q$ instead realizes that algebra after purely transcendental scalar extension as the generic local ring of a component in each scheme.

## 5. Smooth triple products on these same opens

The universal singularities occur even with constant extremal dimensions for smooth triple products. Write $2P$ for the largest rank of $\lambda([-, -])$ and $2K$ for the largest rank after restriction in both entries to $\ker\lambda$, over real covectors. On the respective real opens the pairs $(P,K)$ are
$$
 (d,d)\quad\text{and}\quad (d+1,d).
$$
For the nilpotent law, the center $Z$ gives the upper bound $2d$. Any covector restricting to $\theta$ gives a nondegenerate form on $V\oplus W$ by the perfect pairing and $[W,W]=0$. Restriction to the kernel does not lose rank since $\theta$ is nonzero on the center.

For the solvable law, take a covector whose restriction to $Z$ pairs $V$ perfectly with $W$. Such covectors form a nonempty Zariski open. A radical vector must have zero $H$ component by testing against $Z$. Testing against $V\oplus W$ then leaves only a vector in $Z$, and testing against $H$ gives precisely $Z\cap\ker\lambda$. The rank is $2d+2$ and drops by two on restriction, since the hyperplane contains the radical and becomes a hyperplane in a symplectic quotient. Both values are maximal since any higher rank would hold on a nonempty open, meeting the displayed one.

Thus by [D. Ganz, *Smooth triple products and the Cartan class of a Lie algebra*, Theorem 1.1](https://hexagonmath.org/pdf/2701.00058v1), the largest sum of dimensions of three smooth submanifolds with the triple product property equals $3d+r-1$ and $3d+r$ respectively for real Lie groups with these Lie algebras. Only this last dimension conclusion uses the triple-product theorem.
