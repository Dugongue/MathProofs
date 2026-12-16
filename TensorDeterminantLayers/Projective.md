# Projective traceless commutators in every characteristic

Fix a finite field $k$ of order $q$ and characteristic $p$. Put $n\ge7$, $C=\mathfrak{sl}_n(k)$, $Z=C\cap kI$ and $L=C/Z$, of dimension $d=n^2-1-\dim Z$. Consider the commutator tensor on three independent copies of $L$.

**Theorem.** In deterministic polynomial time one can recognize this orbit in arbitrary coordinates and, between two members, compute all simultaneous determinant triples with their exact multiplicities and one witness per nonempty fiber. No isomorphism oracle is needed. This includes characteristic two and the case $p\mid n$, when the traceless space contains the identity and the trace pairing on it is degenerate.

The odd-characteristic case $p\nmid n$ was treated in *A family that defeats image enumeration and admits direct recovery*. We give a uniform argument. Its main step is to recover the products of traceless matrices modulo scalars, then recover the missing scalars and the products with one extra generator by linear equations. Throughout, brackets are alternating, also in characteristic two.

## 1. From three spaces to one Lie algebra

For the input $A$ solve for $U$ making $B(x,y)=A(x,Uy)$ alternating. Then solve for $F$ making
$$
 B(F B(x,y),z)+B(F B(y,z),x)+B(F B(z,x),y)=0.
$$
Require a line of solutions with invertible generator in each case, and use the Lie product $F B(x,y)$. These tests commute with independent changes of coordinates. On the model they recover the bracket up to nonzero rescaling, absorbed by a scalar isomorphism.

Here are the line calculations. Write $H$ for traceless diagonals modulo $Z$, and $\alpha_{ij}(h)=h_i-h_j$. These roots are nonzero and roots of different unordered pairs are independent in pairs. Indeed a relation on traceless diagonals has constant coefficient vector, zero here by a spare index. Each $E_{ij}$ below has $i\ne j$.

Alternation gives $[x,Uy]=[Ux,y]$ and $[x,Ux]=0$. Taking $x=h\in H$ gives $Uh\in H$, since a linear functional vanishing off a hyperplane vanishes everywhere. Taking $x=h,y=E_{ij}$ gives $UE_{ij}=a_{ij}E_{ij}+D_{ij}$ with diagonal $D_{ij}$ and $\alpha_{ij}(Uh)=a_{ij}\alpha_{ij}(h)$. The triangle identities $\alpha_{ij}+\alpha_{jl}=\alpha_{il}$ give a common coefficient $a$ and $Uh=ah$. Subtract $a$ times the identity. Testing two distinct matrix units now gives $\alpha_{kl}(D_{ij})=0$ for every $(k,l)\ne(i,j)$, hence $D_{ij}=0$ in $L$.

For $F$ use the standard bracket. Testing $h,h',E_{ij}$ restricts $FE_{ij}$ to $H+kE_{ij}+kE_{ji}$ by independence of nonproportional roots. For two commuting units of nonproportional roots the equation with one diagonal gives $[FE_{ij},E_{kl}]=0$. Use $E_{il}$ and $E_{lj}$ for each third index $l$. This kills the reverse coefficient and makes the diagonal scalar. The equation on $h,E_{ij},E_{jl}$ forces the remaining coefficients to agree by the same triangle argument. Subtract the common scalar map. Testing $E_{ij},E_{ji},E_{kl}$ shows $F(E_{ii}-E_{jj})$ commutes with every unit except possibly $E_{ij},E_{ji}$, which are themselves commutators of the others. Hence the image is zero, since the roots separate diagonals in $L$ and commuting with all units implies commuting with their diagonal brackets. These differences span $H$.

In particular every self-comparison has the form $(sP,tP,stP)$ for nonzero scalars $s,t$ and a Lie automorphism $P$. Indeed both solution lines are preserved so the three matrices are proportional, and the comparison equation fixes the rescaling of the first to a Lie automorphism uniquely.

## 2. Restoring the central line

From the recovered Lie algebra form
$$
 D=\bigwedge^2 L\big/\langle [x,y]\wedge z+[y,z]\wedge x+[z,x]\wedge y\rangle .
$$
Write $\pi:D\to L$ for the bracket and put $[u,v]_D=\pi(u)\wedge\pi(v)$ in this quotient. This is a Lie product by the defining relations. The map $D\to C$ sending $x\wedge y$ to the bracket of arbitrary lifts is a well-defined surjective Lie map by centrality, Jacobi and the matrix unit brackets.

It is injective. The adjoint action of $h\in H$ lifted to $D$ on a wedge is the sum of its actions in the two slots, by the defining relation. Its action on $\ker\pi$ is zero. Thus all nonzero weight spaces together inject into the off-diagonal part of $L$. Weight zero is spanned by pairs of diagonals and the $E_{ij}\wedge E_{ji}$, using alternation even when opposite roots coincide. The relation on $h,E_{ij},E_{ji}$ kills $h\wedge(E_{ii}-E_{jj})$. The relation on $E_{ij},E_{jl},E_{li}$ expresses a triangle sum of opposite-unit wedges as zero. Thus at most $n-1$ generators remain, using pairs with one fixed endpoint. This proves the dimension bound and the assertion. Henceforth identify the recovered $D$ abstractly with $C$. The construction lifts every automorphism of $L$ to $C$.

## 3. Two trilinear forms

Find all invariant bilinear and trilinear forms on $C$ by linear equations, requiring the sum over slots of the action $x\mapsto[z,x]$ to vanish for every $z\in C$. The respective spaces are spanned by
$$
 b_0(x,y)=\operatorname{tr}(xy),\qquad
 T_+(x,y,z)=\operatorname{tr}(xyz),\quad T_-(x,y,z)=\operatorname{tr}(yxz).
$$

To prove this, first consider tuples of off-diagonal units, viewed as directed edges. Any vertex $i$ appearing only as a tail forces value zero. Indeed replace an edge $ij$ by $lj$ with a fresh index $l$, and apply invariance for $E_{il}$. The other slots commute with it. The head-only case follows by reversing the argument. Thus every used vertex has both an incoming and an outgoing edge. With two edges this means an opposite pair. With three it means a directed triangle or a repeated edge with its reverse. The latter has nonzero total diagonal weight in every characteristic. The value on a cycle is independent of vertex labels. In the same replacement calculation there is now exactly one other contribution, from the incoming edge $ai$ replaced by $-E_{al}$. Hence one may rename a vertex to any spare label, which suffices for all relabelings. The two cyclic orders of a triple give the two independent values.

These values determine the forms. Induct on the number of diagonal slots. Express a selected diagonal as a sum of brackets $[E_{il},E_{li}]$ with $l$ fixed outside all off-diagonal endpoints, using the spanning differences with that endpoint. Move $E_{il}$ to the other slots by invariance. No bracket there can produce a nonzero diagonal since $E_{li}$ did not occur there. This lowers the diagonal count. The displayed trace forms are invariant by cyclicity and realize the independent cycle values, proving the claim.

## 4. Completing the multiplication by linear equations

Try every nonzero invariant bilinear form $b$ and every invariant trilinear form $T$ satisfying
$$
 T(x,y,z)-T(y,x,z)=b([x,y],z).
$$
There are constantly many choices for fixed $q$. Form $V=C\oplus kt$ and a surjection $P:V\to C^*$ with $P(x)=b(x,-)$ on $C$. If $Z=0$, use $P(t)=0$ and identity element $e=t$. Otherwise take $P(t)$ to be any complement vector to the image and try each nonzero central $e\in C$. In both cases $\ker P=ke$.

Prescribe products of pairs in $C$ by
$$
 P(x*y)=T(x,y,-).
$$
Choose arbitrary linear lifts on a basis of $C\otimes C$. The missing terms are $\gamma(x,y)e$ for an unknown bilinear form $\gamma$. Allow unknown linear maps $t*x,x*t$ for $x\in C$. Impose the unit laws where defined, the specified commutator on $C$, and associativity on triples in $C$. All equations are linear. For example a missing term on the left contributes $\gamma(x,y)z$ by the unit law. The chosen lift contributes only known linear combinations of products. No $t*t$ occurs.

Take any solution. If $e=t$, set $t*t=t$. Otherwise the coefficient $\beta(x,y)$ of $t$ in $x*y$ is known. Discard trials with $\beta=0$. Since evaluation at $I$ annihilates the image of $C$, writing $T=cT_++dT_-$ gives $\beta(x,y)=(c+d)\operatorname{tr}(xy)/P(t)(I)$. For a pair with $\beta(x,y)\ne0$, define $t*t$ by $t*(x*y)=(t*x)*y$. Check the entire associative unital algebra and split it as $M_n(k)$, requiring $C$ to map to the traceless subspace and the recovered quotient to match the original bracket. Use the faithful left regular representation and deterministic matrix algebra splitting over a fixed field as in [Ivanyos and Qiao, Theorem 18](https://arxiv.org/abs/1708.03495). An explicit checked isomorphism to the model certifies acceptance on arbitrary inputs. Reject unexpected dimensions in every preceding calculation.

To see completeness, ordinary multiplication occurs in these trials with $b=b_0,T=T_+$. If $Z\ne0$, lift $P(t)$ to a matrix by trace duality and take $e=I$. Otherwise take $t=I$. We show that an arbitrary linear solution in this trial works. When $e=t$, differences of solutions satisfy $\delta\gamma(x,y)z=\delta\gamma(y,z)x$ for all triples, hence vanish. When $e\in C$ the difference equations are
$$
 \delta\gamma(x,y)z+\beta(x,y)\delta(t*z)
 =\delta\gamma(y,z)x+\beta(y,z)\delta(x*t).
$$
For fixed $x,y$ with $\beta(x,y)=0$, choose $z$ independent of $x$ with $\beta(y,z)=0$ when $x\ne0$. Thus $\delta\gamma$ vanishes on the zero pairs of $\beta$. It is a scalar multiple of $\beta$, by row proportionality and addition of independent rows (the rank is at least two). Changing the representative $t$ by a multiple of $e$ in the true solution realizes any such difference. After this adjustment the displayed equations force both remaining differences to vanish, using for each $z$ a nonradical $y$ perpendicular to it and an $x$ with $\beta(x,y)\ne0$, and likewise on the other side. This proves completeness.

## 5. Automorphisms, counts and witnesses

In standard coordinates any Lie automorphism of $L$ lifts to $C$. Write $U$ for this lift. By Section 3, $\operatorname{tr}(Ux\,Uy)=\lambda\operatorname{tr}(xy)$ for $x,y\in C$ and some $\lambda\ne0$. Extend $U$ so the same identity holds on all matrices in the first slot and $C$ in the second. When $Z=0$ fix $I$. When $Z\ne0$ take $t$ outside $C$ and choose $Ut$ by trace duality to satisfy $\operatorname{tr}(Ut\,Uz)=\lambda\operatorname{tr}(tz)$ for every $z\in C$. This gives an invertible extension since $UI$ is a nonzero scalar matrix and the equation at $z=I$ implies $\operatorname{tr}(Ut)\ne0$. Transport ordinary multiplication by this extension. Pulling back the triple trace gives a combination of $T_+,T_-$. Thus, modulo scalar matrices, the transported product on $C$ is
$$
 x*y\equiv axy+b'yx,\qquad a-b'=1.
$$
Here the scalar direction in the transported algebra is its unit line, equal to $Z$ when $Z\ne0$, and chosen as $kI$ otherwise by extending the lift to fix $I$. This formula follows by dividing the pulled-back triple trace by the scale of the pairing and using the trace annihilator of $C$.

Associativity forces $ab'=0$. Indeed take $x=E_{12},y=E_{34},z=E_{23}$. The first inner product is scalar, the second is $b'E_{24}$ modulo scalars. Comparing the $E_{14}$ coefficients gives the claim. Thus the product modulo scalars is ordinary or negative opposite. The Lie automorphism $\tau:x\mapsto-x^{\mathsf T}$ interchanges the possibilities by precomposition, so assume the ordinary case, taking a fresh trace-compatible extension of the composite if needed.

If $Z=0$, the completeness argument for $e=t$ gives ordinary multiplication exactly. If $Z\ne0$, the unit must be $I$ by testing its product with a nonscalar element of $C$ modulo scalars. The uniqueness argument with $\beta$ then identifies the transported algebra with ordinary multiplication by a change fixing $C$ pointwise. Thus the lift extends to an associative automorphism, necessarily conjugation. Indeed for the images $F_{ij}$ of the matrix units, use the basis $F_{i1}v$ with $0\ne v\in\operatorname{im}F_{11}$. Conjugations have scalar kernel even on $L$, by the functorial lift to $C$ and commutation with all units. The two cases are distinct by the product of $E_{12},E_{23}$ modulo scalars.

Conjugation has determinant one on matrices and acts trivially on the trace quotient and scalar line. The determinant of $\tau$ on all matrices is $(-1)^{n(n+1)/2}$ by counting swapped pairs and negations. Hence on $L$ it equals
$$
 \epsilon=(-1)^{n(n+1)/2-1-\dim Z}.
$$
For each $s,t\in k^\times$ and each of the two choices $u=1,\epsilon$, counting both when equal, add $|\mathrm{GL}_n(k)|/(q-1)$ to the entry
$$
 (s^d u,\ t^d u,\ (st)^d u).
$$
Use identity or $\tau$ for the witness. If $R$ identifies the recovered bracket with the standard model, the original three frame maps to the model are $R,RU^{-1},RF$. Compose witnesses with the source frame and the inverse target frame, multiplying the answers by the corresponding determinant ratios. The procedures involve polynomial-size linear systems and constant-size field trials, as required.
