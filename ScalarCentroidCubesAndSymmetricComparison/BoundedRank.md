# Deterministic comparison at bounded geometric matrix rank

**Theorem.** Fix $r$. Suppose the matrices obtained by contracting one specified mode of a three-tensor have rank at most $r$ over the algebraic closure. Ordinary equivalence to any target over an explicit finite field is decidable deterministically in polynomial time in the dense dimensions and $\log q$. The Frobenius cycle lengths of the geometric transporter components are available in the same bound. All dimensions may grow, with no assumption on endomorphism rings or a supplied decomposition.

Equivalently up to a change of the constant, the theorem treats tensors supported on a sum of two mode subspaces of bounded dimensions, meaning
$$
T\in U\otimes Y^*\otimes Z^*+X\otimes Y^*\otimes V,
\qquad U\subset X,\quad V\subset Z^* .
$$
Such a presentation gives rank at most $\dim U+\dim V$ in the $Y$ direction. The converse with an intrinsic choice follows below.

## A canonical cover

Compress supports, recording the original ranks. Write $T(y,z)\in X$ and let $\mathcal S$ consist of the maps $M_y:Z\to X$. Compute the maximum geometric rank $s$ up to the cutoff by expanding minors through size $r+1$ of the generic linear combination. This is polynomial for fixed $r$, even over small fields. Define
$$
H=\sum_{\operatorname{rank}M=s}\ker M,\qquad U=\mathcal S(H)
$$
over the closure, where images are spanned. These spaces are intrinsic and descend. Then
$$
\operatorname{codim}H\le s,\qquad \dim U\le s(s+1).
$$
Indeed for a maximal-rank $M$ and any $N\in\mathcal S$ one has $N(\ker M)\subseteq\operatorname{im} M$. In adapted bases this is the coefficient of the linear term in each bordered $(s+1)$-minor of $M+tN$. Start with one maximal kernel and add others that enlarge the span. Writing $m=\operatorname{codim}H$, at most $s-m$ additions suffice, giving even $\dim U\le s(s-m+1)$. Taking $V=H^\perp$ gives the cover.

To find $H$ without sampling, for each choice of $s$ rows and $s+1$ columns take the signed cofactor vector of the row restriction, padded by zeros outside those columns. Discard row choices with no generically nonzero $s$-minor. The vectors are polynomial kernel vectors by the minor identities. At each maximal-rank point they span the kernel by choosing pivot rows and columns and adjoining each free column. Their coefficient vectors span exactly $H$, since a linear functional vanishing on evaluations throughout the dense maximal-rank open kills every coefficient. Full column rank gives $H=0$. Zero tensors are handled separately.

## Comparing a recovered cover

The next argument works for any equivariantly recovered $H\subset Z$ of bounded codimension $m$ and $U\subset X$ of bounded dimension $u$ containing $T(Y,H)$. Use the same dimensions on both inputs or reject. In the other orientation the tensor is the space of maps $Y\to X$ indexed injectively by $Z$. Choose $i:D\to X$ identifying a fixed $u$-space with $U$. The image of $H$ is $i\mathcal L$ for a subspace $\mathcal L\subset\operatorname{Hom}(Y,D)$. Choose lifts $M_1,\ldots,M_m$ of a quotient basis. Write primes for target data.

Consider a linear category with these data as objects for fixed $D,m$. A morphism consists of $g:X\to X'$, $h:Y\to Y'$ and a scalar $a$ satisfying
$$
gi=a i',\qquad \mathcal L'h\subseteq\mathcal L,\qquad
gM_j-M'_jh\in i'\mathcal L\quad(1\le j\le m).
$$
The last error space uses the **source** $\mathcal L$. Composition is componentwise. Indeed the next $g'$ takes an error into $a'i''\mathcal L$, while the next error precomposed with $h$ lies in $i''\mathcal L'h$. Identities are immediate. For equal dimensions of the labeled spaces and of $\mathcal L$, invertible components give an isomorphism, by equality of the pulled-back spaces and reversing the equations.

Vary the source by $A\in\mathrm{GL}(D)$ and $P\in\mathrm{GL}_m$, replacing $i,\mathcal L$ by $iA^{-1},A\mathcal L$ and changing the ordered lifts by $P$. These operations applied simultaneously to both objects preserve every Hom condition and act on isomorphism classes. Isomorphism for some parameters is exactly tensor equivalence. In one direction the equations give equality of the matrix spaces after the changes $g,h$ and hence the unique missing $Z$ change. In the other direction an equivalence respects $U,H$ and prescribes the two parameter changes, with $a=1$. The unrestricted errors account for all shears from the quotient into $H$. This also covers $D=0$, where the scalar in the category is a redundant invertible parameter.

## Deterministic parameter descent

For clarity we explain the extension of *Deterministic ordinary equivalence for a fixed number of slices* to this category. The endomorphism algebra $E$ of the source is literally independent of $A,P$. All forward and reverse Hom equations have polynomial entries in boundedly many variables after adjoining matrix inverses. To express membership in $A\mathcal L$ pull back by $A^{-1}$ and use fixed annihilating functionals. For $i'\mathcal L$ use a fixed left inverse of $i'$ together with the image constraint, and similarly on the reverse side.

Take the formal additive and idempotent completion, which does not change any original Hom space. It is Hom-finite and Krull–Schmidt: split primitive idempotents of the finite endomorphism algebra, whose primitive corners are local. Over the closure the residue division rings are scalars. Thus the composition rank on forward Hom against reverse Hom modulo $\operatorname{rad}E$ is $\sum s_i t_i$ for the two indecomposable multiplicity vectors. The diagonal quotient dimensions are $\sum s_i^2,\sum t_i^2$. Equality of all three integers detects isomorphism. Require also both Hom dimensions to equal the common endomorphism dimension, necessary on success. The cited radical calculation, compressed kernel generators and rank tests therefore apply without change. They give equations and nonvanishing lists in boundedly many variables. As in that proof one can encode the lists by one auxiliary line with finitely many points removed on each admissible geometric fiber.

The successful parameters form an empty set or a coset of an algebraic subgroup, by the simultaneous action and constructibility. Strict isomorphisms at any rational parameter are a torsor under $E^\times$, a connected open in a vector space. The component algebra theorem and Lang's theorem thus decide existence over every extension as in the fixed-slice proof.

For component comparisons take reduced geometric varieties throughout. To compare component counts with the original transporter, one must account for the scalar $a$. In the enlarged transporter of parameters and strict maps, a tensor equivalence $g,h$ determines the quotient change uniquely and determines $A$ uniquely once $a\ne0$ is chosen, by $gi=a i'A$. Conversely these choices recover precisely all enlarged points. These identifications are regular using fixed subspace bases. Hence the enlargement is a product with a multiplicative group. Projection to the parameters has connected strict kernel. Both operations preserve geometric components with Frobenius action, as does the initial support compression.

## Scalar-centroid cubes in the class

For $n\ge4$ take $X=ku\oplus k^{n-1}$ and $Y=Z=k^n$. The $Z$-indexed matrix space is
$$
u\otimes W+\langle M_1,M_2\rangle,
$$
where $W$ is any $(n-2)$-space in $Y^*$ and the bottom rows of the two matrices are $[I\ 0]$ and $[0\ I]$ respectively. Their top rows are arbitrary. This cube is concise. Every $Y$-contraction has rank at most three. A centroid action preserves $ku$ in the output by the equations on $u\otimes W$. On the quotient the two shift matrices force scalar strict endomorphisms: the first $n-1$ rows of the $Y$ action are $[D\ 0]$ and the last $n-1$ are $[0\ D]$ for the same quotient matrix $D$. Overlap forces equal diagonals and vanishing off-diagonals by propagation from the boundary. Thus the $Y$ action is scalar and conciseness forces scalarity throughout.
