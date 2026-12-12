# Full special-linear difficulty at minimum border rank

Let $k=\mathbb F_q$ be any fixed finite field with $q>2$. An input is a pair of three-tensors of the same format. Write the comparison equation in bilinear coordinates as $hT(x,y)=T'(fx,gy)$. The question is whether some comparison has all three determinants equal to one.

**Theorem.** The existence of a polynomial-time Turing reduction of special-linear TI to ordinary TI over $k$ is equivalent to its existence on the following restricted pairs. The same is true for polynomial-time many-one reductions.

* Both inputs are concise $N$-cubes of **geometric border rank exactly $N$**, with $q-1$ dividing $N$.
* They are multiplication tensors of split-residue commutative local unital associative algebras. Their maximal ideals satisfy $J^{2(q-1)+1}=0$.
* Each is supplied, if desired, with a polynomial-size degeneration from the coordinatewise product of $N$ copies of the base field. It works over $k(t)$ itself, even in even characteristic. The determinant polynomials of multiplication by one argument on either side are identical pure powers on the two inputs.

More precisely, given any monomial character $\chi$ of the original comparison determinants, the constructed pair has determinant set exactly
$$
                \{(s,s,s):s\in S_\chi\},\qquad
 S_\chi=\{\chi(\det f,\det g,\det h):(f,g,h)\text{ compares }T,T'\}.
                 \tag{1}
$$
Thus the restriction still has to handle the full determinant obstruction. This is an equivalence of reduction questions, not a separation. Compare the positive [algorithm for ordinary rank at most $N+r$](Bypass.md). Replacing ordinary rank by border rank in that algorithm, even with $r=0$, would settle the unrestricted direction of [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5) over each such field. At $q=2$ the determinant condition is automatic.

For background on smoothable algebras and minimal border rank see [*On Degeneration of Tensors and Algebras*, Section 3.3](https://drops.dagstuhl.de/storage/00lipics/lipics-vol058-mfcs2016/LIPIcs.MFCS.2016.19/LIPIcs.MFCS.2016.19.pdf#page=6) and [*Symmetric Powers: Structure, Smoothability, and Applications*](https://academic.oup.com/imrn/article/2025/18/rnaf277/8262203). The distinction between tensor restrictions and the changes of bases that survive in a limit is also relevant to the tensor operations in [OpenAI, *Arithmetic tensor geometry*, Section 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf). We construct the limit directly. Merely exhibiting a restriction inside a tensor of small border rank would leave the comparison group and its determinants uncontrolled.

## 1. An input with symmetric multiplication

Put $m=q-1$ and $L=2m$. First construct a symmetric bilinear map
$$
                         \beta:V\times V\longrightarrow W
$$
whose products span $W$ and whose radical is zero. We need dimensions $v=3d$ and $w=2d$, with $d$ a positive multiple of $m$. The determinants of all comparisons
$$
                 D\beta(x,y)=\beta'(Bx,By)
$$
will be exactly $(\det B,\det D)=(s,1)$ for $s\in S_\chi$.

Here are details. Apply [the finite symmetry cube construction](../FiniteSymmetryTensorTransport/Finite.md) with exponent matrix having trivial first and third rows and character $\chi$ in the second. Reorder as in [Invertible, Section 1](Invertible.md) to obtain a concise cube $S:U\times V_0\to W_0$ of side $d$ with determinant triples $(s,1,1)$. The input on $U$ is the column space, that on $V_0$ the row dual and the output the label dual.
The pair adjoints in all orientations are scalar pairs, since setting one component of the infinitesimal stabilizer to zero leaves only the scalar relation on the other components by Section 6 there. These statements about the finite symmetry cube hold in every characteristic.

Use $V=U\oplus V_0^{\oplus2}$ and $W=W_0^{\oplus2}$ with
$$
    \beta((u,v_1,v_2),(u',v'_1,v'_2))
       =\big(S(u,v'_i)+S(u',v_i)\big)_{i=1,2}.
$$
Concision gives the radical and spanning assertions. For clarity, the following is the symmetric version of the alternating argument and uses no division by two. If $\beta(ax,y)=\beta(x,by)$, testing different copies of $V_0$ makes the blocks from them to $U$ vanish since the outputs are in disjoint copies. Testing $U$ against each copy makes the two diagonal blocks of $a$ on $U$ and $V_0^{\oplus2}$ scalars by the pair adjoints of $S$, with no mixing of copies. Thus an idempotent first component of rank $2d$ has image $V_0^{\oplus2}$. Projection onto it occurs as such a first component paired with projection onto $U$. This characterizes the subspace intrinsically.

Let $G$ be the induced comparison on $U$. The blocks on $V_0^{\oplus2}$ and $W$ satisfy
$$
                  D_{ij} S(u,v)=S'(Gu,P_{ij}v).
$$
Compose a forward block with a reverse block of the inverse comparison. The products on $V_0,W_0$ form a scalar pair, and some product on $V_0$ is nonzero since the block matrices are inverse. This gives an invertible pair $P,Q$ among the forward blocks. Composing with its inverse shows all forward blocks are simultaneous scalar multiples of that pair. The two block matrices are therefore $R\otimes P,R\otimes Q$ for one invertible $R$ of size two.
As $m\mid d$, we have $\det B=\det G=s,\ \det D=1$. Conversely every comparison of $S$ lifts with $R=I$.

## 2. Adding chains without adding determinant freedom

Let $K$ have dimension
$$
                  b=\binom{v+1}{2}-w>w ,
$$
the dimension of the kernel of the surjection $S^2 V\to W$ from $\beta$. Define the algebra
$$
            A=k[z]/(z^L)\ \oplus\
                 \big(k[z]/(z^L)\otimes K\big)\ \oplus\ V\ \oplus\ W .
                  \tag{2}
$$
The first summand is a unital subalgebra, acting naturally on the second and by its constant term on $V,W$. Among the last three summands the only nonzero products are $V\cdot V$ given by $\beta$ into $W$. This is commutative and associative by the rules. The positive powers of $z$ together with the last three summands form a nilpotent ideal $J$ with residue $k$. In particular $A$ is local, and
$$
                 N=\dim A=L(1+b)+v+w\equiv0\pmod m.
$$

The copies of $K$ serve two purposes. They absorb the unneeded quadratic products in a degeneration. If one added just a single independent annihilator $K$, its free change of basis could alter an arbitrary determinant. Repeating its action along $L$ levels removes this freedom.

Use the displayed coordinates in the same order at both ends. We claim that the set of determinants of unital algebra isomorphisms $A\to A'$ is exactly $S_\chi$. Work with the powers of $J$. The first two graded spaces are
$$
 J/J^2=kz\oplus K\oplus V,\qquad
 J^2/J^3=kz^2\oplus zK\oplus W.
$$
For $3\le j<L$ the layer is $kz^j\oplus z^{j-1}K$, and $J^L=z^{L-1}K$ with $J^{L+1}=0$.

The hyperplane $K\oplus V$ in the first layer is intrinsic. Multiplication by a vector in it from the first layer into the second has rank at most $1+w$. A nonzero $z$ coefficient gives rank at least $1+b$ by testing $z$ and $K$. On this hyperplane the restricted product has radical $K$ and spans $W$, recovering exactly the comparison problem for $\beta$ on the quotient. Let $B,D$ denote those induced maps, $P$ the change on $K$ and $\alpha$ the multiplier on the first-layer line quotient.

In every layer containing $z^{j-1}K$ its induced action there is $\alpha^{j-1}P$. Indeed the extra terms in the image of $z$ in the first layer annihilate $K$. For $1\le j<L$ the diagonal entry on $z^j$ modulo the other displayed components is $\alpha^j$. The image of $W$ in the second layer is exactly $W'$ by the restricted product. Thus multiplying the determinants on the layers gives
$$
       \det(A\to A')=(\det B)(\det D)
              (\det P)^L\,\alpha^{(1+b)L(L-1)/2}=s .
$$
The unit quotient contributes one, and $L=2m$ kills both extra exponents. The fixed reorderings for the filtration cancel between source and target. Conversely every comparison of $\beta$ extends by the identity on $z$ and the copies of $K$. This proves the claim.

## 3. A split smoothing over the rational function field

We prove (2) is a limit of split products by specifying a moving basis of $k(t)^N$ with pointwise multiplication. A key feature is that only the **quadratic** kernel needs the additional levels. This construction applies to any surjective symmetric product $S^2 V\to W$.

Write $R_2=S^2 V$, choose a section of $R_2\to W$, and identify $K$ with its kernel. Use a basis of $R_2$ consisting of a basis of $K$ and the chosen lifts of a basis of $W$. Denote the two families of quadratics by $Q_i$ and $P_j$ respectively.

Use $L$ groups of coordinate positions numbered $0,\ldots,L-1$. In group zero take the following $1+v+\binom{v+1}2$ points of $V^*$ in coordinates, for $\rho\in k\setminus\{0,1\}$:
$$
                   0,\quad e_i,\quad \rho e_i,\quad
                   e_i+e_j\ (i<j).
$$
Constants, linear functions and quadratics evaluate isomorphically onto this coordinate space. Indeed first read the constant at zero, then the linear and square coefficients using $\rho^2-\rho\ne0$, then the mixed coefficients. Every other group has $1+b$ positions. Their total size including group zero is $N$.

Put $\lambda_0=0,\ \lambda_l=t^l$ for $1\le l<L$. Set $z$ equal to the constant $\lambda_l$ on group $l$. On each group choose a list of $b$ functions $Q_{il}$, using the evaluations of $Q_i$ for $l=0$ and the first $b$ coordinate indicators for $l>0$. On each positive group the constant and these indicators form a basis. Write $\widehat Q_i$ for the concatenation of these functions across all groups.

Take $R>L^3$. Use the following columns as the moving basis, with the same names and ordering as in (2).

* Use $1,z,\ldots,z^{L-1}$.
* For the copy $z^aK$, $0\le a<L$, use $z^a t^{3R}\widehat Q_i$.
* For $V$ use $t^{2R}$ times evaluation of the linear functions in group zero and zero elsewhere.
* For $W$ use $t^{4R}$ times evaluation of $P_j$ in group zero and zero elsewhere.

Independence follows by first using the group-zero basis to isolate the last two families. The coefficients for the first two families then separate by interpolation on the distinct $\lambda_l$. All calculations are over $k(t)$. The inverse Vandermonde matrix has pole order less than $L^3$ at zero by the determinant product, since each of the $\binom L2$ differences has order at most $L-1$ and all cofactors are regular.

The limiting structure constants in this basis are exactly (2).

1. Products involving powers of $z$ and the first two families use reduction modulo $\prod_{l=0}^{L-1}(z-\lambda_l)$, tending to reduction modulo $z^L$. Positive powers kill $V,W$ identically.
2. The product of two linear columns is $t^{4R}$ times a quadratic on group zero. Its $W$ coefficients are precisely the required structure constants of $\beta$. Its remaining coefficients in the chain columns have a factor $t^R$ before interpolation, since the $K$ basis uses $t^{3R}$. They vanish in the limit by the pole bound.
3. All remaining products among the last three families have entries of order at least $5R$. In the separate group bases, before interpolation, division by the column weights loses at most $4R$. Interpolation then loses less than $L^3<R$, so every resulting coefficient vanishes at zero.

In particular all structure constants are regular there. The basis and its inverse can be written using polynomially many coefficients over $k$, with $L,R$ constant for fixed $q$ by taking $R=L^3+1$. The change of basis exhibits a degeneration from the diagonal tensor of rank $N$, giving geometric border rank at most $N$. The unit makes every flattening have rank $N$, so the border rank is exactly $N$. This also supplies a finite free algebra over the local ring $k[t]_{(t)}$ with the asserted special and generic fibers.

## 4. From algebras to three independent maps

Suppose $h(xy)=f(x)g(y)$ with all three maps invertible. Let $a=f(1),\,b'=g(1)$. Then $h(x)=f(x)b'=a g(x)$, so both $a,b'$ are units by surjectivity of multiplication by each. Consequently $\phi=(ab')^{-1}h$ is a unital algebra isomorphism and
$$
                  (f,g,h)=(a\phi,b'\phi,ab'\phi).
$$
Conversely every such triple works. Multiplication by a unit with residue $c$ has determinant $c^N=1$, since on each radical layer it is scalar $c$.
The same layer computation for a formal element gives the pure power of its residue coordinate even when the residue is zero. Section 2 now gives exactly (1).

Use all characters of $(k^\times)^3$ with values in $k^\times$, a constant number for fixed $k$. The original determinant set is empty or a coset of a subgroup. It contains the identity if and only if each character attains one on it. Indeed the empty case fails already on the trivial character, and a nonidentity class in a quotient of this finite abelian group is detected by a cyclic projection followed by embedding that cyclic group in $k^\times$. Thus a conjunction of restricted special-linear tests gives the desired unrestricted decision. Formats with a zero dimension are trivial and may be handled directly.

For a many-one reduction to ordinary TI, apply the hypothesized restricted reduction to each test, then combine the resulting ordinary TI instances on disjoint named spaces into one tensor system. Compile this conjunction by [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4), polynomial since the number of tensors is constant. The reverse implications are restrictions. The supplied degeneration in Section 3 certifies the rank promise only. Its chosen bases are not marks that a comparison is required to preserve.

