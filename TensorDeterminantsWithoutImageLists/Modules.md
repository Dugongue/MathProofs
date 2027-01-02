# Cancelling determinants using projective covers

Let $F=\mathbb F_3$. Let $B$ be a finite-dimensional unital $F$-algebra acting on a finite-dimensional left module $X$. Suppose every allowed comparison induces an algebra isomorphism $\theta:B\to B'$ and a $\theta$-semilinear module isomorphism $g:X\to X'$. These can be named data with arbitrary additional constraints, or intrinsic data such as a pair adjoint algebra acting on a concise tensor axis. All signs are bits of determinants in specified $F$-frames. When the determinant of a product of several such module maps is required, one may use their direct sum if the same $\theta$ acts throughout.

## 1. An elementary rule

Write $J=\operatorname{rad}B$ and choose one indecomposable projective $P_i=B e_i$ per simple type, lifting one primitive diagonal idempotent per simple matrix factor of $B/J$. Put $K_i=e_iBe_i/e_iJe_i$, a finite field, and $d_i=\dim_F P_i/[K_i:F]$. In particular $P_i$ can have large radical layers.

A $B$-automorphism of $\bigoplus_i P_i^{m_i}$ has determinant
$$
             \prod_i \operatorname{Norm}_{K_i/F}(\det H_i)^{d_i},
$$
where $H_i$ are the multiplicity maps at the top. Indeed a map zero on the top lowers the radical filtration. The layers of $P_i$ are right $K_i$-spaces by multiplication, since $e_iJe_i$ takes each layer to the next. A matrix of lifted corner entries acts on the copies of a layer by repeating $H_i$ once per right-field dimension. These dimensions sum to $d_i$. This proves the formula, also when off-diagonal maps mix types since these vanish on the top.

Suppose the minimal projective resolution of $X$ is finite, with terms $C_j=\bigoplus_i P_i^{m_{ji}}$. Assume the following two parity conditions.

* Every occurring $d_i$ is even.
* For each $i$ the sum $\sum_j m_{ji}$ is even.

Then the sign of every $g$ is fixed by the two resolutions and the chosen frames. If the total resolution size is polynomial, the sign condition reduces to **one ordinary tensor comparison** without any quotient-image lists.

To see this, an isomorphism lifts successively between projective covers. Twist along $\theta$ and use projectivity to lift the map on the quotients. The top map is invertible by minimality, hence the lift is invertible by Nakayama and equality of dimensions. Its kernel restriction gives the next isomorphism. For each type choose one reference $\theta$-map $P_i\to P'_{\pi i}$, using the same map on every copy throughout. These maps are conceptual. Any actual cover lift differs from their direct sum and block permutation by a module automorphism of positive determinant. The block permutations are also positive because all block dimensions are even. In the product of the cover signs each reference sign therefore occurs an even number of times.

For frames, in each short exact sequence take first the image of a kernel basis, then lifts of a quotient basis. Record the determinant bit of this concatenation in the middle basis. The middle sign is the sum of the kernel and quotient signs plus the source and target frame bits. Summing over the resolution cancels intermediate kernel signs. Thus the sign on $X$ equals just the sum of those frame bits on both sides. Test it and retain the original ordinary comparison. If the source resolutions are constructed under a prescribed polynomial size cap, stop on overflow and restrict the theorem to inputs meeting that cap. The conditions do not bound the group of maps of the individual layers.

## 2. Cycles and large multiplicities

There is a finite version which can handle some infinite resolutions. Decompose $X=\bigoplus_i M_i^{m_i}$ into indecomposables and close the types under indecomposable summands of the kernel of a projective cover. Assume this closes with polynomially many types of polynomial dimensions. Count types once, even if they recur. Keep a second, tagged list of projective types $P_l$ in the covers. Record the exact sequences
$$
 0\to\bigoplus_j M_j^{a_{ij}}\to\bigoplus_l P_l^{b_{il}}\to M_i\to0 .
$$
Let $A=(a_{ij}), B_0=(b_{il})$, and reduce them and the row $m$ modulo two when testing parity.

Assume every $M_i$ and every tagged $P_l$ has even **relative dimension**
$$
 \frac{\dim_F M}{[\operatorname{End}(M)/\operatorname{rad}\operatorname{End}(M):F]},
$$
where endomorphisms are module endomorphisms. For projectives this is the preceding $d_i$. More generally every automorphism of a direct sum of such indecomposables has positive determinant. Here is a justification. For the endomorphism algebra of the sum, the projections to individual indecomposables are primitive by the local endomorphism ring property, and remain primitive modulo the radical. Their equivalence classes there correspond to isomorphism types. Inverse corner elements modulo the radical lift to maps with invertible composites, and conversely an isomorphism gives equivalent idempotents. In a radical filtration of the sum for this endomorphism algebra, count the multiplicity of the natural simple for a matrix factor by applying one primitive projection and dividing its total image dimension by the degree of the residue field. Exactness of applying an idempotent gives precisely the displayed relative dimension. The norm formula for units on the semisimple layers now proves the claim.

**Polynomial criterion.** It suffices that a row $\lambda$ in the span of $m,mA,\ldots,mA^{r-1}$, with $r$ the number of types, satisfy
$$
 \lambda(I+A)=m,\qquad \lambda B_0=0 .
$$
Compute coefficients in that order by solving the binary linear equations, choosing the lexicographically first solution. This choice is invariant under relabeling, since a simultaneous permutation of indices only permutes equations.

Indeed a true comparison induces type permutations $\pi,\rho$. The sign $\tau_i$ of a $\theta$-map from $M_i$ to $M'_{\pi i}$ and the corresponding projective sign $\eta_l$ are well-defined by the positivity just proved. Exact-sequence frame bits $c_i$ give
$$
 (I+A)\tau+B_0\eta=c+\pi^*c',\qquad
 \operatorname{sign}(g)=c_X+c'_X+m\tau .
$$
Here $c_X$ records the chosen decomposition frame. Multiplication by $\lambda$ determines $m\tau$ by $\lambda c+\lambda'c'$. This uses no knowledge of $\pi$ because $\lambda$ is carried to $\lambda'$. Testing the resulting sign and ordinary comparison proves the assertion. The same argument uses any intrinsically transported solution row. In finite resolutions the row obtained by summing the successive multiplicity rows is in the prescribed span by Cayley–Hamilton.

### Removing the invariant choice for sparse equations

If each row of $[I+A\mid B_0]$ and the row $(m,0)$ has at most $O(\log N)$ nonzero entries, it suffices simply that $(m,0)$ belong to the full row span of $[I+A\mid B_0]$.

Name the type sets, tagged projectives and representative modules over the common algebra using split coordinate algebras and direct sums of module actions. Enforce the multiplicity data by relations on the indices. Every true comparison extends by uniqueness of the modules and their covers. A lifted comparison matches exactly the induced types. Put a two-element fiber above each type, so a match chooses a translation bit on it. For each row attach the set of binary assignments on its support of parity $c_i$ at the source and $c'_{\pi i}$ at its matched target. For the final row use $c_X$ and $c'_X$ plus the prescribed sign. Use one distinguished row label for this final row. Empty supports give a singleton or the empty set according to the required parity. A row's assignment set carries incidence with its row label and with the chosen points in the relevant two-element fibers. These finite sets and relations are ordinary tensors via their coordinate algebras and indicator forms.

The translations extend exactly when the displayed binary system on the unknown signs, including the prescribed last equation, is feasible. Actual signs give completeness. Any feasible bits and the actual signs for the same comparison agree on $(m,0)$ by the span condition, proving soundness. The assignment sets have polynomial size by the support bound. No actual change-of-basis matrices on the modules were enumerated.

### Effectivity

Use [finite-algebra decomposition in fixed characteristic](https://arxiv.org/pdf/1708.03495#page=18). Primitive idempotents lift through a nilpotent radical by iterating $3x^2-2x^3$, which squares the idempotence error up to a polynomial factor. Lift successively in complementary corners. Decomposing the endomorphism algebra thus splits modules. To test two indecomposables for isomorphism test composites of pairs of basis elements of the two Hom spaces for a unit in the first local endomorphism ring. If all composites are radical, bilinearity rules out inverse maps. A unit composite gives a split summand and hence an isomorphism. Covers are built by matching the simple multiplicities of the top, lifting their generators in the corresponding primitive images, and taking the kernel. These steps use polynomially many operations under the stated size bounds. Duplicate projective tags and syzygy tags cause no problem because the binary equations can treat their signs as separate unknowns.

## 3. Examples

**A raw tensor.** Take $D=F[t]/(t^2)$, and let $\ell$ read the coefficient of $t$. For even $u\ge4$ take $X=Y=D^u$ and let $Z$ be the $F$-span in $M_u(D)$ of all diagonal matrix units, a cyclic shift $C$, and $tI$. Use
$$
                  T(x,y,M)=\ell(x^t M y).
$$
The pairing defined by $\ell$ is perfect and $I\in Z$, giving conciseness. The adjoint action on $X$ for the $X,Y$ pair identifies, up to transpose adjoint, with the centralizer of $Z$ on $D^u$ since $I$ belongs to $Z$. Commuting with $tI$ forces $D$-linearity, the diagonal units force diagonal matrices and the shift forces equal entries. Thus the transported algebra is $D$. Its indecomposable projective has relative dimension two, and $X$ is free of even rank $u$. The elementary rule applies and likewise for $Y$. The two radical layers each have dimension $u$ over the residue field. The rule uses neither small layers nor an explicit flag in the input.

**An infinite resolution.** Let $R$ be the radical-square-zero quiver algebra with vertices $0,\ldots,r$, three arrows $i\to i+1$ at each $i<r$ and three loops at $r$. Use the convention that the radical of the left projective $Q_i$ is three copies of the next simple $S_{i+1}$, staying at $r$ at the end. Set $B=D\otimes_F R$, $P_i=D\otimes Q_i$ and $M_i=D\otimes S_i$. Then $M_i$ has endomorphism ring $D$ and dimension two, and $P_i$ has dimension eight and residue field $F$. Its projection to $M_i$ has kernel three copies of $M_{i+1}$, staying at $r$ there. For $r\ge1$ take
$$
        X=M_0\oplus M_r\oplus\bigoplus_{i<r}P_i .
$$
Use a transported row. Sum the rows for $M_i$ and the module types $P_i$ for $i<r$. Intermediate $M$ terms cancel, each tagged cover $P_i$ occurs twice, and the remaining module entries are exactly the row for $X$. The final row here can have unbounded support. The chosen row is transported since projective types are intrinsic, the terminal vertex is the unique vertex with loops, and distances from it distinguish all others. The row involving all projectives can also be implemented by ordered partial sums in this intrinsic order. This calculation avoids expanding the indefinitely growing multiplicities.
