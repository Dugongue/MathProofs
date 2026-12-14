# Prescribing the even entries of a symmetric tensor

Let $m=2d\ge4$ be fixed. Use explicit rational fully symmetric input tensors and real decompositions. Write $\mathcal P_m$ for the cone of tensors whose homogeneous polynomial is nonnegative everywhere, and $\mathcal V_m$ for the cone of sums of $m$th powers of vectors with unrestricted length. Evaluation means contraction against $x^{\otimes m}$, including multinomial factors. Call the input normalized if every entry whose index multiplicities are all even equals one.

[Ke and Honorio, program (3) and Appendix C](https://www.jmlr.org/papers/volume23/22-0232/22-0232.pdf#page=22) ask about the difficulty of membership with this normalization.

* Normalized $\mathcal P_m$ membership is $\operatorname{co}\exists\mathbb R$-complete, even with all other entries involving repeated indices zero. Detecting a violation is NP-hard. Membership itself is coNP-hard under many-one reductions, hence NP-hard under Turing reductions.
* Normalized $\mathcal V_m$ membership is NP-complete, again with the other repeated entries zero. [The fourth-order reduction challenge](https://codingthrust.github.io/problem-reductions/open-questions/normalized-fourth-power-decomposition.html) already lists a submitted solution. We do not claim priority for that case.
* If pure diagonal entries are exactly one but the other even entries need only lie within $2^{-s}$ of one, $\mathcal V_m$ membership is $\exists\mathbb R$-complete, even with **all entries** within this tolerance. Here $s$ can be any fixed nonnegative integer polynomial in output dimension. This concerns exact membership on constrained inputs. No separation of complexity classes is assumed.

All reductions are deterministic polynomial many-one unless specified otherwise.

## 1. Preserving the prescribed even part

Multiply the quartic of [Source A](Sources.md) by $\|x\|_2^{m-4}$, then rescale by a positive rational, obtaining a form $f$ on $n$ variables with absolute coefficient sum at most one. We preserve strict negativity somewhere as the YES test for nonmembership.

Use blocks of $N$ coordinates per variable with $N$ a polynomial-sized square. Write $y=u+v$ with $u_{ia}=x_i/\sqrt N$ the orthogonal projection onto the block-constant vectors and $v$ centered in each block. Begin with $B(y)=\mathbb E_\epsilon(\epsilon\cdot y)^m$ for independent signs, giving exactly the prescribed even entries and zeros elsewhere. Compute by multiplicities.

For a constant $c_m>0$ and $N\ge4$,
$$
 B(y)-B(u)\ge c_m(\|u\|^{m-2}\|v\|^2+\|v\|^m).                 \tag{1}
$$
Use Euclidean lengths. The scalar difference $(A+C)^m-A^m-mA^{m-1}C$ dominates a positive multiple of $A^{m-2}C^2+C^m$ by scaling, strict convexity and the limits of the quotient at zero and infinity. Put $A=\epsilon\cdot u,C=\epsilon\cdot v$. The linear term averages to zero by block symmetry and
$$
 \mathbb E A^2 C^2=\|u\|^2\|v\|^2+2(u\cdot v)^2-2\sum u_{ia}^2v_{ia}^2
 \ge(1-2/N)\|u\|^2\|v\|^2 .
$$
Apply Jensen with density $C^2/\|v\|^2$ to raise $A^2$ to power $d-1$, and use $\mathbb E C^m\ge\|v\|^m$. This proves (1), trivially also at $v=0$.

For a degree-$m$ form $g(x)$ define its lift $Dg$ as follows. On a monomial with block multiplicities $r_i$ use in each block the average of products of $r_i$ distinct entries of $\sqrt N y_i$, then multiply these averages across blocks. Thus $Dg$ contains only square-free monomials and agrees with $g$ on the block-constant space. For $N\ge2m$ one has
$$
 |Dg(y)-g(x)|\le \frac{C_m}{N}\|g\|_{\rm coeff,1}
                 \big(\|u\|^{m-2}\|v\|^2+\|v\|^m\big).              \tag{2}
$$
Indeed terms with a single deviation in a block vanish. For $j\ge2$ the average product of $j$ distinct deviations $\sqrt N v_{ia}$ equals $j!$ times the elementary symmetric function divided by the falling factorial $(N)_j$. The first power sum is zero. The $k$th has absolute value at most $N^{k/2}\|v_i\|^k$ for $k\ge2$. Newton's identities give a bound $C_m N^{-j/2}\|v_i\|^j$ for the average. Expand each product and bound every term with $h\ge2$ deviations by a constant times $N^{-1}\|u\|^{m-h}\|v\|^h$. Splitting at $\|u\|=\|v\|$ proves (2).

Put $g(x)=f(x)-B(u(x))$. Its coefficient sum is at most $1+(m-1)!!\, n^d$ uniformly in $N$. Indeed the second form has nonnegative coefficients, so evaluate at all ones. Bound the sign moment by pairing the even multiplicities. Now take $N$ a square with $N\ge2m$ so large that the coefficient on the right of (2) is at most $c_m/2$. This costs only polynomial dimension for fixed $m$. All constants can be fixed in advance. The output polynomial is
$$
                         B(y)+Dg(y).
$$
It agrees with $f(x)$ when $v=0$ and is bounded below by $f(x)$ everywhere by (1)–(2). Hence it is nonnegative precisely when $f$ is. Only square-free coefficients have changed. All coefficients are rational and computable with polynomial bit size by expanding degree-$m$ polynomials. Failure of nonnegativity has an existential real witness.

## 2. Exact normalization of power sums

Write a decomposition as $\sum_\alpha w_\alpha y_\alpha^{\otimes m}$ with positive weights. For any coordinates $i,j$ the weighted sum of
$$
                (y_i^2-y_j^2)(y_i^{m-2}-y_j^{m-2})
$$
is zero by the four normalized entries. Each term is nonnegative and vanishes only when the two absolute values agree. Thus every nonzero atom is proportional to a sign vector. Absorb its common magnitude in the weight. The weights now sum to one by any diagonal entry. A rational tensor in this finite convex hull has a polynomial-size rational certificate by an affinely independent representation and Cramer's rule.

For hardness start from membership in the convex hull of sign correlations $ss^t$ for $s\in\{\pm1\}^n$. This is the cut polytope in affine coordinates, see [Pitowsky](https://doi.org/10.1007/BF01594946) and [the correlation polyhedra reductions](https://arxiv.org/abs/2605.02896). Concretely a binary pair-moment input uses an extra sign $s_0$ and bits $(1-s_i s_0)/2$, giving the affine equivalence also for the diagonal bit means.

For a given rational correlation candidate $R$ with diagonal one make $n$ blocks of $d$ signs. For each tensor index list retain just the coordinates of odd multiplicity. Set the entry to one for the empty set, to $R_{ij}$ for the union of two entire distinct blocks $i,j$, and to zero otherwise. Given a realizing sign distribution, split each sign uniformly into $d$ signs whose product is that sign, independently conditional on the original vector. A nonempty proper subset of a block has zero conditional product mean by flipping one included and one excluded sign. A single full block, possible when $d$ is even, can be made to have zero mean by first multiplying all original signs by one common uniform sign. This proves the forward implication. Conversely multiply the $d$ signs of each block in any normalized decomposition. Testing two full blocks gives precisely the prescribed correlations. Recovery works on every rational mixture and takes polynomial time in its written length. A NO output transfers as well. No forward mixture need be enumerated by the reduction.

## 3. Replacing exact normalization by an arbitrarily small tolerance

First obtain hardness without normalization. Use the real rational trace-one array $R$ of [Source B](Sources.md), indexed as $R_{ij,kl}$ with $i,k$ in one space and $j,l$ in a second, separately symmetric in the two pairs. Its question is whether it equals a mixture of $x_ix_k y_jy_l$ for real unit $x,y$.

Use $d$ blocks, the two given spaces and $d-2$ scalar blocks. On entries with each block occurring exactly twice put the corresponding $R_{ij,kl}$ in every ordering. Call this part the specified part. Any decomposition into powers gives a nonnegative sum of product projectors there, the extra scalar factors occurring squared. Taking the trace normalizes it to a mixture. We must fill **all** other entries without knowing the decomposition.

Given a unit product term, concatenate $x,y$ and the scalar ones, and average its $m$th power under independent whole-block sign flips. The specified part is unchanged. Outside it, only even block multiplicities survive. Thus every remaining nonzero entry misses at least one entire block. The unknown remainder has entries bounded by one. The same holds for the mixture.

Here is a rational fixed padding that absorbs every such remainder. Use one symmetric coordinate basis tensor for each index multiset missing a block. These basis tensors have value one at all its permutations and zero elsewhere. Each is an explicit signed sum of powers supported on those same coordinates, by the polarization identity
$$
 \operatorname{Sym}(v_1\otimes\cdots\otimes v_m)
   =\frac{1}{2^m m!}\sum_{\epsilon\in\{\pm1\}^m}
     \left(\prod_i\epsilon_i\right)\left(\sum_i \epsilon_i v_i\right)^{\otimes m}
$$
with coordinate vectors and the additional multiplier equal to the number of distinct permutations. Add together all these lists replacing every coefficient by its absolute value, yielding a fixed tensor $H$. Subtracting any allowable remainder from $H$ preserves a nonnegative representation on the same list. No atom of that list affects the specified part. Consequently the tensor equal to the specified part plus $H$ is decomposable exactly on YES instances. This argument requires $m$ fixed for the polynomial size bound.

Increase each pure diagonal entry to the same positive integer $C$ by adding nonnegative coordinate powers. Choose $C$ larger than every entry in absolute value. This does not affect the specified part. Divide by $C$, calling the result $T$. Diagonal entries are now one and all entries are bounded by one. The specified part recovers $R/C$.

Adjoin a new coordinate with pure power coefficient one and all mixed coefficients with the old space zero. This direct sum preserves membership in both directions by inclusion and projection. Apply to each vector the invertible rational transformation
$$
             (t,x)\longmapsto(t+\epsilon x_1,\ldots,t+\epsilon x_N,t-\epsilon x_1)
$$
where $N$ is the old dimension. Divide the transformed tensor by $1+\epsilon^m$. Each pure entry is one, and every entry is of the form $(1+\epsilon^m c)/(1+\epsilon^m)$ with $|c|\le1$. Take $\epsilon=2^{-s-2}$. Membership is unchanged by invertibility and positive scaling. Polynomial bit size follows for polynomial $s$. Finally membership is in $\exists\mathbb R$ by conic Carathéodory in the symmetric tensor space and existentially quantifying the atom vectors. This completes the classification.
