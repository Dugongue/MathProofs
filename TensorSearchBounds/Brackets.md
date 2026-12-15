# A family that defeats image enumeration and admits direct recovery

Fix a finite field $k$ of odd characteristic $p$ and order $q$. For $n\ge3$ with $p\nmid n$ put $L=\mathfrak{sl}_n(k)$, the traceless matrices, and $d=n^2-1$. Consider the bilinear tensor
$$
 C(x,y)=xy-yx
$$
on three copies of $L$. The input is an arbitrary array of format $(d,d,d)$, with independent changes of basis allowed in all three modes. A comparison from $A$ to $B$ satisfies $hA(x,y)=B(fx,gy)$.

**Theorem.** Membership in the ordinary orbit of $C$ is recognizable in deterministic polynomial time. For two members one can compute every determinant triple with its exact multiplicity and a comparison realizing it in deterministic polynomial time. No TI oracle, identification of the three modes, matrix units or trace pairing is given. Yet on this family each of the following search costs grows faster than every polynomial in the dense input length.

* In any mode, listing the genuine images of even one nonzero vector takes at least $q^{n-1}$ entries. The same holds for lines.
* Listing triangular group orbits of full rank factorizations takes $\Omega_q(q^n)$ orbits even above **one** feasible nonzero slice, allowing unitriangular intermediate changes of basis.
* Any refinement into cosets, of any defining degree, that ends with a known full label map must somewhere have at least $q^{n-1}$ children if the only progress allowed is subdivision of the current coset. This holds along every path to a singleton label action.

These statements distinguish a lower bound on particular searches from a lower bound on the decision problem. The algorithm obtains the full answer by changing the representation of the input. The result is informal. For related work on Cartan forms and curvature in characteristic zero see [Lê](https://arxiv.org/abs/1103.1201) and [Derdzinski and Gal](https://arxiv.org/abs/1304.2801). The argument below uses elementary identities over $k$, including when $p=3$.

## 1. Recovering a Lie product

Determine a map $U$ from the first input to the second by the linear condition that $A(x,Uy)$ is alternating in $x,y$. Determine a map $F$ from the output to the first input by putting $B(x,y)=A(x,Uy)$ and imposing
$$
 B(F B(x,y),z)+B(F B(y,z),x)+B(F B(z,x),y)=0 .
$$
At each step require a line of solutions and take a nonzero invertible one. Verify that $[x,y]=F B(x,y)$ is a Lie bracket. The construction is invariant under independently rebasing the spaces. We prove the line assertions in standard coordinates.

Write $H$ for the traceless diagonal space and $E_{ij}$ for a matrix unit, $i\ne j$. The functionals $\alpha_{ij}(h)=h_i-h_j$ on $H$ are nonzero and are proportional only for the same unordered pair. Indeed one may extend these zero-sum coefficient vectors uniquely from $H$ since $n$ is invertible. An ordered difference is distinct from its negative.

For the first condition we have $[x,Uy]=[Ux,y]$. Substituting diagonals $h,h'$ shows that $Uh$ is diagonal. In fact taking $h=h'$ gives zero off-diagonal coefficient of $Uh$ at $ij$ whenever $\alpha_{ij}(h)\ne0$, and linearity gives zero also on the kernel. Now $[h,UE_{ij}]=[Uh,E_{ij}]$ forces $UE_{ij}=a_{ij}E_{ij}+D_{ij}$ with diagonal $D_{ij}$ and $\alpha_{ij}(Uh)=a_{ij}\alpha_{ij}(h)$. The identity $\alpha_{ij}+\alpha_{jl}=\alpha_{il}$ for distinct indices forces a common $a$ and $Uh=ah$. Subtract $aI$. Using two distinct matrix units in the equation then forces $\alpha_{kl}(D_{ij})=0$ for every other unit $E_{kl}$. Thus $D_{ij}=0$ by tracelessness. This proves the first assertion.

For the second condition use the standard bracket, ignoring a common scalar. With $h,h',E_{ij}$ the cyclic equation forces $F E_{ij}$ into $H+kE_{ij}+kE_{ji}$ by independence of nonproportional roots. For two commuting matrix units of nonproportional roots, the equation with one arbitrary diagonal gives $[F E_{ij},E_{kl}]=0$. In particular use $E_{il}$ and $E_{lj}$ for every $l$ distinct from $i,j$. The first kills the reverse coefficient and equates diagonal entries $i,l$, and the second equates $l,j$. Hence $F E_{ij}=a_{ij}E_{ij}$. The cyclic equation on $h,E_{ij},E_{jl}$ gives
$$
 a_{ij}\alpha_{ij}+a_{jl}\alpha_{jl}=a_{il}\alpha_{il}.
$$
Again all coefficients are equal. Subtract the common scalar map. For the remaining $F$ the equation on $E_{ij},E_{ji},E_{kl}$ implies $F(E_{ii}-E_{jj})$ commutes with every matrix unit except possibly $E_{ij},E_{ji}$. These two are commutators of the others, so it commutes with both as well. It is scalar and traceless, hence zero. The diagonal differences span $H$.

This recovers the standard bracket up to isomorphism, since a nonzero rescaling of a bracket is absorbed by a scalar coordinate change. In particular every self-comparison has the form
$$
 (sP,tP,stP),\qquad s,t\in k^\times,\quad P\in\operatorname{Aut}_{\rm Lie}(L).
$$
Indeed the two solution lines imply that the second and third maps are proportional to the first. The comparison equation then fixes its rescaling to a Lie automorphism uniquely.

## 2. Reconstructing multiplication

Solve for symmetric bilinear maps $J:L\times L\to L$ satisfying
$$
 [z,J(x,y)]=J([z,x],y)+J(x,[z,y]).
$$
The solution space is the line spanned by $J_0(x,y)=xy+yx-2\operatorname{tr}(xy)I/n$. Here is a direct proof.

For $h\in H$, $J(h,h)$ commutes with $H$ and has diagonal entries $d_i(h)$, quadratic forms on $H$. Applying equivariance with $z=E_{ij}$ shows $J(E_{ij},h)=\ell_{ij}(h)E_{ij}/2$ and
$$
 d_i-d_j=(h_i-h_j)\ell_{ij}.
$$
This is a formal polynomial identity by bilinearity, so cancellations hold over small fields as well. The linear forms $\ell_{ij}$ are symmetric in the indices. For distinct $i,j,l$ put $u=h_i-h_j$, $v=h_j-h_l$. Then
$$
 u(\ell_{ij}-\ell_{il})+v(\ell_{jl}-\ell_{il})=0 .
$$
The independent linear forms $u,v$ are relatively prime. It follows that on each triangle $\ell_{ij}=b(h)+a(h_i+h_j)$ for a common linear form $b$ and constant $a$ on that triangle. To see consistency for $n>3$, fix $i$ and telescope the differences $\ell_{ij}-\ell_{il}$ through a fourth index. Independence of the two consecutive coordinate differences forces the same $a$ on those triangles. Connectivity gives a global $a$, hence a global $b$.

Subtract $(a/2)J_0$. Tracelessness now gives $J(h,h)=b(h)h$ and $J(E_{ij},h)=b(h)E_{ij}/2$. Apply equivariance for $E_{ij}$ to $(E_{ji},h)$ with $h_i=h_j$ and $h\ne0$. Polarizing the diagonal formula gives $b(E_{ii}-E_{jj})h=0$. Thus $b=0$. Applying equivariance for $E_{ij}$ to $(E_{kl},h)$ with $h_i\ne h_j$ then gives $J(E_{kl},E_{ij})=0$. This proves the line assertion.

The trace pairing is intrinsic since
$$
 \operatorname{tr}(\operatorname{ad}_x\operatorname{ad}_y)=2n\operatorname{tr}(xy).
$$
Expand left minus right multiplication on the full matrix space and remove the scalar summand on which the action is zero. Adjoin an identity and try every nonzero $J$ in the computed line with the product
$$
 x*y=\frac{\operatorname{tr}(\operatorname{ad}_x\operatorname{ad}_y)}{2n^2}1+
        \frac{[x,y]+J(x,y)}2 .
$$
Keep an associative product. For $J=tJ_0$ the only possibilities are $t=\pm1$. In fact compare the two associations of $E_{ij},E_{ji},E_{il}$ for three distinct indices. Putting $u=(1+t)/2$, $v=(t-1)/2$, the first coefficient of $E_{il}$ is $u^2+(1-t^2)/n$ and the second is $u^2$. The two products are ordinary multiplication and its opposite transported by negation on $L$. Both are matrix algebras.

Use deterministic matrix algebra decomposition over fixed characteristic as in [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495), or the splitting procedure below. Demand an explicit isomorphism onto $M_n(k)$ sending $L$ to the traceless matrices. Check the multiplication table and the recovered bracket. These tests certify membership even on arbitrary inputs. The isomorphism restricted to the first input gives $T$, and the three maps to the standard tensor are $T,TU^{-1},TF$.


### Implementation details for splitting

The symmetric-map calculation can start from only $J(x,-)$ for one nonzero $x$. Indeed $J([z,x],-)$ is the commutator of $\operatorname{ad}_z$ with $J(x,-)$. Repeated brackets with $L$ span $L$ from $x$. For completeness, every ideal is invariant under the adjoint actions of the diagonal space, so it decomposes into the zero space of weights and the individual root spaces by simultaneous diagonalization. A nonzero diagonal element produces a matrix unit by bracketing, and the units and diagonal differences then follow by commutators. This proves simplicity under the stated assumptions. Propagate on a basis found by this procedure, then check **all** symmetry and equivariance equations on the parameter space. Failure to get such a basis rules out membership.

Here are details of a deterministic splitting used for prime fields in the implementation. On the left regular module the full commutant consists of right multiplications by evaluation at the identity. The module is a sum of $m=n$ copies of the natural column, with commutant $M_m(k)$. Repeatedly find a nonzero singular element of this commutant and restrict to its kernel. The new module is a sum of fewer copies. The full new commutant consists of restrictions of old commuting operators preserving the kernel since a module complement exists, so this update is linear algebra. At one copy the action gives the desired explicit matrices.

To find a singular operator when $m>1$, start with the scalar subfield $E$ in the commutant. Adjoin an element commuting with $E$ outside $E$, if one exists, taking the span of successive products. In this commutative algebra a nonzero kernel of $q$-power Frobenius gives a nilpotent. A nonscalar fixed point gives a singular nonzero difference with a scalar by splitting $X^q-X$. If neither occurs the algebra is a field. Indeed injective Frobenius excludes nilpotents, and a finite reduced commutative algebra is a product of fields, one fixed dimension per factor. Keep adjoining until the degree is $m$, since the centralizer of a degree-$e$ field in $M_m(k)$ is the full algebra on $m/e$ coordinates over that field.

At degree $m$ solve $ta=a^qt$ for all $a\in E$ by linear algebra. Any nonzero solution acts on the multiplicity space $E$ as Frobenius times a nonzero scalar, so $t^m=cI$ with $c\in k^\times$. Choose $a$ of norm $c^{-1}$. Then $at$ has nonzero fixed vectors since the image of the $(q-1)$st power map in $E^\times$ is the norm-one subgroup. It is not identity, so use $at-I$.

For clarity, let $s$ be the part of $q^m-1$ supported on primes dividing $q-1$. It is $O_q(m)$ by the elementary lifting of exponents formula. For odd primes dividing $q-1$ the valuation increases by the valuation of $m$ under raising $q$ to power $m$, by the binomial expansion. For the prime two use the same argument starting at $q^2$ for even $m$, and the valuation is unchanged for odd $m$. A primitive $s$th root has norm generating $k^\times$. To obtain one without enumerating $E$, let $Z$ cyclically permute $s$ copies of the current module. Intersect the images of $Z^{s/l}-1$ for primes $l\mid s$ by applying the factors successively. Since $Z$ diagonalizes over $E$, this leaves precisely the primitive eigenspaces. Split them by the operators
$$
 \sum_{j=0}^{m-1} b^{q^j} Z^{q^j},\qquad b\text{ in a basis of }E/k,
$$
keeping any nonempty eigenspace over $k$ at each step. These are trace pairings with the root, so they separate the roots. Projection to the first copy on the remaining eigenspace is bijective by the cyclic recurrence. In these coordinates $Z$ is the required multiplication. Try the constant number of powers needed for the prescribed norm.

## 3. The determinant calculation

A Lie automorphism preserves the trace pairing and permutes the two associative extensions of Section 2. The map $\tau:x\mapsto-x^{\mathsf T}$ exchanges them. Those preserving ordinary multiplication are conjugations by invertible matrices. Indeed the images of the standard matrix units are matrix units, and applying the images of $E_{i1}$ to a fixed nonzero vector in the image of $E_{11}$ constructs the conjugating basis. The kernel of conjugation is the scalars. Conjugation has determinant one on the full matrix space by the left and right factors, and fixes the identity. On $L$ the determinant of $\tau$ is
$$
 \epsilon=(-1)^{n(n+1)/2-1},
$$
by the symmetric traceless and skew-symmetric decomposition.

In standard coordinates add $|\mathrm{GL}_n(k)|/(q-1)$ to the entry
$$
 (s^d e,\ t^d e,\ (st)^d e)
$$
for every $s,t\in k^\times$ and for **both** choices $e=1,\epsilon$, counting twice when equal. For supplied tensors multiply the triples by the determinants of the source frame and the reciprocal determinants of the target frame. The frames of Section 2 with either identity or $\tau$ and the two scalars give witnesses. This derives the count $2(q-1)|\mathrm{GL}_n(k)|$ and every fiber. For instance $n=3,q=5$ gives $11\,904\,000$ ordinary comparisons. The self profiles are the all-one and all-minus-one triples. Reflecting just the first mode gives an ordinary positive and a special-linear negative.

## 4. Why three search bounds fail

The group $\mathrm{SL}_n(k)$ acts on $L$ by conjugation. Its dual action is identified by the nondegenerate trace pairing. Every nonzero matrix of $L$ is nonscalar and is moved by some elementary addition, since commuting with all such additions forces a scalar. No line is fixed either. In fact, elementary additions have order $p$ so act trivially on a stable line. Every proper subgroup of $\mathrm{SL}_n(k)$ has index at least $q^{n-1}$ by the elementary character argument in [Partitions, Section 5](Partitions.md). This proves the first claim. In a coset partition, restrict to the coset of this conjugation group through the desired answer. Every nonempty intersection is a coset of a subgroup of it. At the first split on this restricted set each nonempty piece has relative size at most $q^{1-n}$. A singleton label map requires such a split. This proves the third claim without a restriction on the polynomials used for the pins.

Every slice in any mode is equivalent to an adjoint operator by trace duality and cyclicity. For a nonzero $x$ choose $v$ such that $v,xv$ are independent, possible since otherwise $x$ is scalar. On all matrices $Y$ satisfying $Yv=0$ the vector $[x,Y]v=-Yxv$ is arbitrary. Subtracting the scalar part of $Y$ leaves the commutator unchanged. Thus the slice rank $t$ is at least $n$.

A rank-$t$ matrix has $|\mathrm{GL}_t(k)|$ full factorizations through $k^t$, by changing intermediate basis. Consider orbits on these pairs under a group of characteristic-$p$ power order on the outside spaces and an optional independent unitriangular intermediate group. Two pairs over the same product can only be related by an outside element stabilizing that product. The induced action on its image has order at most $q^{t(t-1)/2}$ since this is the $p$-part of $|\mathrm{GL}_t(k)|$. The intermediate group has the same upper bound. Their actions determine the new first factor, which is injective and therefore determines the second for fixed product. Consequently at least
$$
 |\mathrm{GL}_t(k)|/q^{t(t-1)}=q^t\prod_{j=1}^t(1-q^{-j})
$$
orbits meet this fiber. The product is bounded below by a positive constant for fixed $q$. This proves the second claim for methods retaining all full factorizations of each feasible slice. It leaves open algorithms selecting a smaller set of factorizations by other means.

Finally this family has no nontrivial direct splitting. On the first two modes a centroid element satisfies $[ax,y]=[x,by]$. The centroid acts faithfully on the third mode by surjectivity of the bracket, so exchanging the first two components leaves the element unchanged. Hence $a=b$, and Section 1 makes them scalar. This ensures that the new recognition step still applies after the direct splitting in [Assembly](Assembly.md).

