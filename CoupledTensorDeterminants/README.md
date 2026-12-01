# Coupled determinant classes for tensor isomorphism

All three modes are ordered. A bilinear tensor is written as a map from two input spaces to one output space. A transporter (A,B,C) from T to S satisfies C T(x,y)=S(Ax,By). The output is dualized when moving to three covariant tensor coordinates. The special-linear condition is unchanged by this convention.

## A collision over the four-element field

Let M be the map from a 2-by-2 matrix X and a 2-by-7 matrix Y to XY. For a transporter from M write (a,b,c) for its three determinants and let (U,V,H)=(c/b,c/a,ab/c), the coordinates used for truncated multiplication. Each of U,V,H ranges over the entire multiplicative group F₄* on symmetries of M. The three original determinants also range independently in the sense of coordinate projections. The joint image in the (U,V,H) coordinates is exactly U=H, with V arbitrary. Thus U/H distinguishes precisely three SL orbits within the GL orbit of M.

For a concrete collision, scale one coordinate in the first input by a generator ω of F₄*, leaving the second input and output bases unchanged. The resulting tensor is ordinarily isomorphic to M. Its three marginal classes all agree with those of M. Its coupled label U/H is ω⁻¹, whereas M has label 1.

## Classification for all rectangular sizes

Write M_(i,j,k) for multiplication of i-by-j and j-by-k matrices. Its ordered stabilizers are the classical sandwich maps

    X ↦ P X Q⁻¹,    Y ↦ Q Y R⁻¹,    Z ↦ P Z R⁻¹.

One way to recover the shared middle map is through the algebra of balanced input endomorphisms. Its pairs (L,N) satisfy L(X)Y=XN(Y) for all X,Y. Apply this identity to X=E_ab and Y=E_cd. The left-hand side is supported in column d and the right-hand side in row a. For all c,d this forces L(E_ab) to be supported in row a, and for all a,b it forces N(E_cd) to be supported in column d. Comparing the (a,d) coefficient then identifies both answers as right and left multiplication by the same j-by-j matrix D, respectively. The pair algebra uses reverse composition in the first component. A tensor symmetry conjugates this algebra, so it acts on D by an inner automorphism. To see innerness, apply the images of the matrix units to a nonzero vector in the image of the first diagonal unit. Their first-column images produce a basis in which the image matrix units are standard. After canceling the resulting middle sandwich map, the two input maps respectively commute with the standard right and left actions. The matrix units then force these maps to be multiplication by fixed invertible matrices on the other sides. Since products span the output, its transporter is forced. Every such sandwich preserves M. This derivation recovers the classical stabilizer in the same-map form used below. [Burichenko, The isotropy group of the matrix multiplication tensor](https://arxiv.org/abs/2210.16565)

If p,q,r are the determinants of P,Q,R, the determinant triple is

    (p^j q^(-i), q^k r^(-j), p^k r^(-i)).

Each of p,q,r can be prescribed independently by diagonal matrices. Thus the exact joint image is given by the integer matrix

    [ j  -i   0 ]
    [ 0   k  -j ]
    [ k   0  -i ].

For g=gcd(i,j,k) the Smith invariants are g,g,0. The entries have gcd g, and the two-by-two minors include i²,j²,k² and are all divisible by g². The character (k/g,i/g,−j/g) is a primitive generator of the left integer kernel. Consequently every GL orbit of this type over F_q contains exactly (q−1) gcd(g,q−1)² SL orbits. Here the q in the field size denotes a field order. To classify two supplied GL presentations, compare their determinant triples in Smith coordinates, using power cosets for the first two coordinates and equality in the third. When g=1 the single value a^k b^i/c^j suffices. Indeed the character's integral kernel is then exactly the saturated image lattice. In the F₄ example this value is a b²/c²=H/U, since nonzero elements have order dividing 3. Writing c²=ab², one can prescribe a,b freely and solve uniquely for c, or prescribe any two including c and solve for the third. In the (U,V,H) coordinates each of U,H has arbitrary values with U=H, and V is arbitrary independently.

The calculation compares determinants of any transporters from a fixed standard tensor. Changing the transporter multiplies its determinants by an element of the exact stabilizer image. Conversely two points with equal joint classes are SL-equivalent, by composing their transporters with an actual stabilizer realizing the needed correction.

## An explicit class where every ordinary isomorphism can be corrected

For a tensor presented as a direct sum containing both M_(2,2,3) and M_(2,3,2), extend the sandwich symmetries of these summands by the identity elsewhere. No restriction is needed on the other summands, including repetitions. Write determinants additively in the abelian group K*. To realize any desired (x,y,z), take sandwich input parameters

    (p,q,r,P,Q,R)=(z,0,x+y+z,x,x+z,−y).

The two matrices above, applied to these parameters, add to (x,y,z). For example the first coordinate is 2z+3x−2(x+z)=x. The other coordinates follow from the same substitution. Each parameter is realized by a diagonal matrix of the required size. This gives a special-linear transporter from any supplied ordinary one by composing with a correction on the source. In particular ordinary TI decision alone solves special-linear TI on this promised class, with no conditions on the residual tensor. The argument does not turn padding into a reduction for unrestricted TI_SL because the additional symmetries erase the determinant obstruction that an unrestricted reduction must preserve. The earlier project results on direct sums and determinant saturation over F₃ supply the precedent for this use of summands.

## A raw-input many-one reduction on a different family

There is a deterministic polynomial-time reduction from special-linear TI to ordinary TI over every finite field on multiplication tensors of split local unital associative algebras with the following property. For the maximal ideal J there is a z in J outside J² satisfying zJ=Jz=0. The algebra can be noncommutative. Inputs may be in arbitrary independent bases. An example is K[t,s]/(t³,s²,st), with z=s.

For dimension N write D=(K*)^N. Left and right multiplication by any unit act on each layer of the radical filtration by the scalar residue, so their determinants are precisely D. Choose a complement to Kz in J containing J². A map that scales z and fixes this complement and 1 is an algebra automorphism, because all products of J lie in J² and z kills J on both sides. Its determinant is the scaling parameter. Thus all automorphism determinants are attainable. For an isotopy C(xy)=A(x)B(y), let u=A(1),v=B(1). Left multiplication by u and right multiplication by v are surjective by the isotopy equation, and therefore u,v are units. Evaluation at 1 and substitution give A=L_u φ, B=R_v φ, C=L_u R_v φ with φ an algebra isomorphism. Conversely these formulas give an isotopy. The determinant triples of symmetries therefore have independent coordinates D,D,K* in (c/b,c/a,ab/c), and there are gcd(N,|K|−1)² SL orbits per GL orbit. Although an individual original determinant can take any value, only two ratios tell whether a given change of volume can be corrected.

To compute the ratios for raw tensors T_i, search each input basis for invertible slices R_i=T_i(−,f_i), L_i=T_i(e_i,−). On family members this succeeds because the singular slices are exactly a hyperplane in either mode. Put w⋆_i w′=T_i(R_i⁻¹w,L_i⁻¹w′) on the output space, with unit T_i(e_i,f_i). In original algebra coordinates where e_i and f_i correspond to units e,f, the product is w(ef)⁻¹w′. Left multiplication by (ef)⁻¹ identifies this product with the original algebra. The conjugated input maps for a transporter have determinants a′=a det R₂/det R₁ and b′=b det L₂/det L₁, while c is unchanged. When ordinary TI answers yes, every possible pair (c/b′,c/a′) lies in D×D, and changing the normalized transporter by a stabilizer varies the pair arbitrarily within D×D and the third coordinate arbitrarily within K*. Therefore an SL transporter exists exactly when both slice determinant ratios belong to D. Send the original pair to TI if these two tests pass, and a fixed TI no-instance otherwise. Test N-th powers by a single exponentiation with exponent (|K|−1)/gcd(N,|K|−1). There is no need to find a transporter, take roots, or compute discrete logarithms.

The class is recognizable as well. Check the normalized multiplication table for associativity and the unit equations. For a field of order Q take Q^s≥N. In a split local algebra each basis vector has the form a·1+n for nilpotent n, so its Q^s-th power is a·1 even in the noncommutative case, because the scalar commutes with n. If any power is nonscalar reject. Extend the recovered residues linearly, verify that they form a unital multiplicative map, and verify that its kernel is nilpotent by computing ideal powers. Those checks certify a split local algebra. Solve the two-sided annihilator equations inside J and test whether their intersection lies outside J². This whole preprocessing is polynomial in the explicitly represented finite field and dense input size.

## Verification and scope

The proof above is written. The Lean file independently certifies the abelian-group right inverse for the pair of rectangular summands. The companion Python check exhaustively evaluates the joint determinant images in small fields and checks the integer right inverse. The project previously studied joint images and saturation over F₃. The contribution here is the exact rectangular Smith calculation, the F₄ collision with every marginal full, the explicit field-independent pair of correcting blocks, and the separate raw-input reduction for split local algebras. Publication priority is unassessed. The unrestricted equality of TI and TI_SL remains open.
