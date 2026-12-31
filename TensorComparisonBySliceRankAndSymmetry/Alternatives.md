# Tensor stabilizers in large characteristic and short lists of possible orders

## 1. Results

Let $T$ be a dense three-tensor on vector spaces $V_1,V_2,V_3$ over $k=\mathbb F_q$ of characteristic $p$. Write $n_i=\dim V_i>0$, $n=\sum_i n_i$, $a=\sum_i n_i^2$. Take all slots covariant. Let $\mathcal H$ denote the stabilizer **scheme** under the product of the three general linear groups, or under the product of the three special linear groups. Work geometrically unless a ground field is specified. Put $G=\mathcal H_{\rm red}^\circ$, $\Gamma=\pi_0(\mathcal H)$ and $h=|\mathcal H(k)|$.

**Theorem 1.** If $p>n$, there are deterministic polynomial bit-time algorithms to compute $\operatorname{Lie}G$ as a matrix space, $\dim G$ and the local multiplicity of the stabilizer scheme along its reduction. This includes testing smoothness. No smoothness, finite-height or connectedness promise is needed. Moreover
$$
             p\nmid |\Gamma|,\qquad
             |\Gamma|\le 3^n n^3\,(\max(n,71)+2)! .
$$
These statements are independent of maximum-certificate results.

**Theorem 2.** One can list integers including $\lfloor\log_2 h\rfloor$ deterministically in polynomial bit time. The following bounds on the length hold, also for the special-linear action.
$$
\begin{array}{c|c}
 \text{range}&\text{length}\\ \hline
 \text{every }q & O(\min\{n^2\log q,n^4\})\\
 p>n & O(n\log(n+2)).
\end{array}
$$
Consequently, using the [full-order record theorem](../TensorUniqueMaxima/FullOrder.md) and its structural dependencies, these are bounds on the numbers of smart Unique-SAT queries and globally unambiguous alternating blocks for either answer to tensor comparison. In the smart reduction at most one answer is affirmative. There is no restriction on $q$ in the first row and no dependence on its bit length in the second.

For instance, in characteristic greater than the sum of the dimensions, the order scale for the positive comparison test can be found with $\log_2 n+\log_2\log_2(n+2)+O(1)$ threshold queries to a language in $M\cap\mathsf{coAM}$. Once it is known, the order and its factorization have unique polynomial-time certificates, and positive comparison has an unambiguous verifier.

**Corollary 3.** Suppose $p>n$ and $q\ge 16n$. Suppose a positive number $c_*$ is available with one polynomial-time transcript such that
$$
                      c_*\le|\Gamma^{F}|\le \tfrac32 c_*,
$$
where $F$ is Frobenius. Then the rational stabilizer order is in promise $\mathsf{FUP}$, and positive comparison is in promise $\mathsf{UP}$, with the same certificate dependencies as Theorem 2. The hypothesis is automatic when only the identity component is Frobenius-fixed, even with arbitrarily many geometric components. One may use the ordinary source hypothesis to handle arbitrary determinant prescriptions on a promised ordinarily isomorphic pair, with **both** answers then in promise $\mathsf{UP}\cap\mathsf{coUP}$.

The geometric dimension calculation refines [the torus calculation by jets](../UnambiguousTensorIsomorphismAndStabilizerCertificates/Tori.md). In the present range the entire infinitesimal discrepancy has an integral description on the final blocks. We obtain that description without constructing jets of length comparable to the local multiplicity.

## 2. Separating the transverse directions

Write $\Omega=\bar k$. In each $V_i$ keep a decomposition into geometric blocks, initially just the whole space. Let $A$ be the product of the block general linear groups. Project $T$ to the tensor products of the blocks, keeping the nonzero parts $T_j$. Inside $A$ let $\mathcal Y$ preserve each line $\Omega T_j$, and let $\mathcal X=\mathcal H\cap A$. Then $\mathcal X$ is the kernel in $\mathcal Y$ of the line multipliers and, in the special-linear case, also the three total determinants. Write $E=\operatorname{Lie}\mathcal Y$. It contains every block scalar.

Two properties of $p>n$ will be used.

1. If a nilpotent $Z$ lies in $E$, it annihilates every $T_j$ in the differential representation, since the three commuting slot operators are nilpotent. The polynomial $\exp(tZ)$ belongs to $\mathcal X$. Indeed in the tensor product its degree is at most $\sum_i(n_i-1)<p$, and through that degree the coefficients are the powers of the differential divided by the corresponding factorials. Its determinants are one.
2. If $X\in E$ is semisimple and $[X,Z]=\lambda Z$ with $\lambda\ne0$, then $Z$ is nilpotent. It sends each eigenspace of $X$ to the one translated by $\lambda$. A cycle would require $p$ distinct eigenvalues in a space of dimension less than $p$.

When there is a semisimple $X\in E$ nonscalar on any current block, refine each block by its eigenspaces. Write $\mathcal X'$ for the resulting block stabilizer. We prove that at the identity the completed local scheme of $\mathcal X$ is the product of that of $\mathcal X'$ with a formal affine space of dimension
$$
                         b=\dim\operatorname{Lie}\mathcal X
                                  -\dim\operatorname{Lie}\mathcal X'.
$$
The extra tangent directions are precisely the nonzero weight spaces for $\operatorname{ad} X$ on $\operatorname{Lie}\mathcal X$.

Here are details accounting for possibly inseparable stabilizers. Give the matrix coordinates within every old block degrees equal to row eigenvalue minus column eigenvalue, in the additive subgroup of $\Omega$ generated by all eigenvalues. The defining equations of $\mathcal X$ are homogeneous for this grading. In fact the nonzero coordinates of each $T_j$ have a common sum of eigenvalues since $X$ acts on its line. In each output coordinate of $gT_j$ all degrees are the output sum minus that common sum. The corresponding constant is nonzero only in degree zero. Determinants have degree zero. This grading preserves the identity ideal and extends to completion, since the degree group is finite.

Take a homogeneous weight basis $Z_1,\ldots,Z_b$ of the nonzero-weight tangent directions. By the two properties above the curves $\exp(tZ_i)$ belong to $\mathcal X$. Take homogeneous linear combinations of off-block coordinates dual to these basis vectors, and cut $\mathcal X$ by setting them to zero. The completed cut has cotangent space entirely in degree zero, hence each quotient of successive maximal-ideal powers has only degree zero, being spanned by products. Every remaining nonzero-degree coordinate therefore vanishes in the completion. The completed cut is exactly $\mathcal X'$ at the identity, since all off-block coordinates for the refinement have nonzero degree and the chosen cuts vanish on $\mathcal X'$.

Multiplication by $\prod_i\exp(t_i Z_i)$ gives the claimed product. Indeed, for a variable point $g$ reducing to the identity over a local Artin $\Omega$-algebra, require $(\prod_i\exp(t_i Z_i))^{-1}g$ to satisfy the cut equations. Their derivative in the parameters is minus the identity at the origin. The parameters in the maximal ideal are therefore determined uniquely, by solving one linear system modulo each next ideal power. This gives the inverse on formal neighborhoods.

## 3. The only remaining multiplicity

Stop when no further semisimple splitting is possible. The full block scalar torus is $D$ with $s$ blocks. Every element $Z\in E$ has its semisimple part in $E$, since $E$ is a restricted Lie algebra and the semisimple part is a linear combination of iterated $p$-powers. For instance a sufficiently high $p$-power kills the nilpotent part, and the subsequent powers span a Frobenius-stable space of diagonal matrices in an eigenbasis. Frobenius is bijective on that span. Thus the semisimple part is block scalar at termination. It is obtained in each block by dividing its trace by the block dimension. Hence
$$
                  E=\operatorname{Lie}D\oplus U
$$
where $U$ consists of the elements with trace zero on each block, all nilpotent. For a basis $Z_i$ of $U$, the map
$$
            (t,d)\longmapsto \left(\prod_i\exp(t_i Z_i)\right)d
                     \quad\text{from }\mathbb A^{\dim U}\times D
                     \text{ to }\mathcal Y
$$
is a formal isomorphism at the identity. Its differential is an isomorphism. To see sufficiency even before knowing smoothness, present the completed target ring as a quotient of a power series ring on a cotangent basis. The composite to the completed source ring has invertible linear term, so is invertible, forcing the presentation ideal to vanish.

The exponential factors already belong to $\mathcal X$. Thus the formal kernel is the product of the parameter space with $D\cap\mathcal X$. Write $R$ for the matrix with one row for each $T_j$ containing a one at its three incident blocks and zero elsewhere. For the special-linear action include three further rows giving block dimensions on one named space and zeros on the others. The last kernel is defined by $d^R=1$, in monomial notation. Put $\rho=\operatorname{rank}_{\mathbb Q} R$ and let $m_i$ be the nonzero Smith factors.

Combining all steps, the local ring after completion is a formal power series ring in $\dim G$ variables with additional variables $z_i$ subject to $z_i^{p^{v_p(m_i)}}=0$. This follows by integral changes of torus coordinates and separability of the prime-to-$p$ powers at one. In particular
$$
\begin{split}
 \dim G &= \dim\operatorname{Lie}\mathcal H
                    -\big(\rho-\operatorname{rank}_{\mathbb F_p}R\big),\\
 \text{local multiplicity}&=p^{\sum_i v_p(m_i)} .
\end{split}
$$
For the second formula one can count the monomials in the truncated variables. Their number is the rank over the regular power series ring and is also the Hilbert–Samuel multiplicity.

The reduced tangent space is the direct sum of all preceding transverse directions, $U$, and the tangent to the reduced torus kernel, computed using the saturated row lattice of $R$. Indeed the exponential curves and the reduced torus supply these independent tangent vectors in the reduction. Their dimension equals the dimension just computed, and the reduced group is smooth over a perfect field. Translation handles every component.


### Nonsmooth examples above the dimension bound

The multiplicity can be exponential in the sum of the dimensions, even when $p>n$. For a large prime $p$, take a binary addition chain from $1$ to $p$ using doubling and addition of one, with the integer values strictly increasing. Let $S$ consist of zero and all the values before $p$. Give each of the three modes a basis indexed by $S$. Put coefficients one on the triples
$$
                (x,0,x),\quad(0,x,x)\quad(x\in S)
$$
and also on the triples $(x,y,z)$ for the additions in the chain, writing zero for the terminal sum $p$. Use zero elsewhere, keeping a duplicate triple only once. Here $n=3|S|=O(\log p)$.

For the ordinary stabilizer take the diagonal Lie element with entries $x,y,-z$ in the three modes, using the index values modulo $p$. All support weights vanish. The element has distinct entries within each mode, so one refinement in Section 2 reaches the coordinate lines. In the character lattice modulo the support rows write the coordinate characters as $A_x,B_x,C_x$. The first two families give
$$
             A_x-A_0=B_x-B_0=-(C_x-C_0)=u_x,\qquad
             A_0+B_0+C_0=0 .
$$
Each addition gives $u_x+u_y=u_z$. These equations eliminate every $u_x$ in favor of $x u_1$ and impose precisely $p u_1=0$ at the end. The quotient is $\mathbb Z^2\oplus\mathbb Z/p$. Hence the local multiplicity is $p$, and the tangent dimension overestimates the geometric dimension by one. The least common power annihilating every nilpotent of the completed local ring is $p$. This grows faster than any polynomial in the dense input length over $\mathbb F_p$.

## 4. Deterministic descent and integral rank

No factoring oracle is needed to compute these invariants.

**Block data.** Keep the commutative reduced $k$-algebra $C_i$ of all geometric block scalars on $V_i$, by its descended matrix basis. Initially $C_i=kI$. Block-preserving endomorphisms commute with $C_i$. For $C=C_1\otimes C_2\otimes C_3$ the subspace $CT$ is the sum of the projected lines after geometric extension. Hence among block-preserving endomorphisms the condition for $E$ is that the differential applied to $T$ belong to $CT$. This uses only linear equations. The blockwise trace-zero test is orthogonality to $C_i$ under the matrix trace pairing.

For clarity, the semisimple search of [Tori, Section 2](../UnambiguousTensorIsomorphismAndStabilizerCertificates/Tori.md) works here as follows. On $k[X]$ for any matrix $X$ over $k$, the map of taking $q^e$-powers with $q^e\ge n$ has reduced image and is bijective on that image. Inverting there on $X^{q^e}$ gives $X_s$, the semisimple part, by the Jordan decomposition. This uses linear algebra and repeated powering.

Starting at zero, grow a Lie subalgebra $P\le E$ acting simultaneously strictly triangularly by adjoints on $E$. If $P\ne E$, take $X\in E\setminus P$ normalizing $P$, by solving for a common fixed vector in $E/P$. Return $X_s$ if it is outside the block scalars. Otherwise $\operatorname{ad}X$ is nilpotent. Adjoin $X$ to $P$. The common kernel of the old adjoints is stable under $\operatorname{ad}X$ and therefore contains a nonzero vector killed by all the new adjoints. Repeating on quotients maintains strict triangularity. If the process reaches $E$, every geometric semisimple element of $E$ is central since its adjoint is nilpotent and semisimple. Test the semisimple parts of a basis of the center. These suffice because semisimple parts on commuting matrices are additive and homogeneous over $\Omega$, as seen by simultaneous generalized eigenspaces.

On finding a split, adjoin the three restrictions of the returned element to the respective $C_i$. Over $\Omega$ this takes precisely the required refinement by interpolation on the distinct eigenvalues. There are at most $n$ steps. At each step the sum of the transverse directions is obtained as the image of $\operatorname{ad}X$ on $\operatorname{Lie}\mathcal X$. This is defined over $k$ even though the individual curves used to justify it were geometric.

**Incidence over finite algebras.** We next compute the integral rank, $p$-primary multiplicity and reduced scalar kernel of Section 3 while keeping geometric idempotents implicit. Use a precision $L$ with $p^L>3^n n^3$, for example $L=6n$. Every nonzero minor of $R$ has absolute value at most $3^n n^3$ by the row norms. In particular every nonzero Smith factor has valuation less than $L$, since the product of all nonzero factors divides every maximal nonzero minor.

If necessary first extend $k$ to have more than $n^2$ elements. The smallest such extension when needed has polynomial size, so an irreducible polynomial can be found by enumeration and irreducibility testing. Linear spaces computed over this extension descend by solving for their original-field vectors. Each $C_i$ now has a deterministically found generator. Combine basis elements two at a time, keeping the generated algebra by dimension tests. For two elements at most $\binom n2$ coefficients in a linear combination can collide two distinct geometric joint values.

Lift the field by taking a monic lift of its defining polynomial over $\mathbb Z/p^L$, giving a local coefficient ring $\mathcal O$ with maximal ideal $(p)$ and residue field the field in use. A tower presentation works one polynomial at a time. Lift each $C_i$ via a monic lift of its generator polynomial. Write $\widetilde C_i$ for this lift and $\widetilde C$ for their tensor product over $\mathcal O$. All these lifted algebras are free of their original ranks. Over a common unramified splitting extension they are products of the coefficient ring, by simple-root lifting. Such a splitting extension is needed only to justify the calculation.

In $C$ solve for the identity $e$ of the ideal annihilating $T$, by linear equations inside that ideal. It exists by geometric splitting. Its complement selects the nonzero tensor projections. In $C_i$ likewise find the element $b_i$ defined by
$$
      \operatorname{Tr}_{C_i/k}(b_i x)=\operatorname{tr}_{V_i}(x)
                         \qquad(x\in C_i),
$$
using the current field in this formula. The left pairing is nondegenerate. In geometric coordinates $b_i$ records each block dimension modulo $p$. These are actual integers from $1$ to $n$, distinct modulo $p$ when different. Interpolate the idempotents selecting each such dimension. Lift these idempotents and $e$ uniquely through the nilpotent ideal $(p)$, for example by iterating $z\mapsto3z^2-2z^3$. Form $\widetilde b_i$ from the lifted idempotents using the integer dimensions.

Compute the following matrix over $\mathcal O$ on $\bigoplus_i\widetilde C_i$.
$$
 (x_i)_i\longmapsto
        (1-\widetilde e)\sum_i \iota_i(x_i)
                \quad\text{in }\widetilde C ,
$$
where $\iota_i$ inserts in the indicated tensor factor with units elsewhere. For the special-linear case include the three coordinates $\operatorname{Tr}_{\widetilde C_i/\mathcal O}(\widetilde b_i x_i)$. In split coordinates this is literally $R$ with extra zero rows. Thus diagonalization over $\mathcal O$ gives the sought valuations, using pivots of least valuation and unit inversions. One may verify invariance of this calculation under splitting by reducing the diagonal form at each precision $1,\ldots,L$ and measuring the lengths of its images. These lengths determine the multiset of valuations below $L$.

Finally take the image modulo $p$ of the kernel computed **at precision $L$**. In Smith coordinates it retains exactly the free kernel coordinates since every nonzero diagonal entry has valuation less than $L$. This gives the tangent space of the reduced scalar kernel, with no factorization of the geometric blocks. Returning these directions together with the transverse spaces and the final trace-zero space computes $\operatorname{Lie}G$. All computations have polynomial size in $n+\log q$.

## 5. Bounding the component group

Suppose $p>n$. Every geometric point of $\mathcal H$ lives over a finite extension. If $u$ is a $p$-element, each slot is unipotent. Interpolate its powers by
$$
                u_i(t)=\sum_{j=0}^{n_i-1}\binom tj (u_i-I)^j.
$$
They preserve the tensor jointly for $t=0,\ldots,p-1$, hence identically by the degree bound $n-3<p$. Their determinants are one. Thus $u$ is in the identity component. Every $p$-element of $\Gamma$ lifts to a $p$-element by taking the primary part of any lift. Consequently $\Gamma$ has order prime to $p$.

Choose a finite subgroup mapping onto $\Gamma$ by taking all points over a sufficiently large common extension. Among its subgroups mapping onto $\Gamma$ take a minimal one $B$ and let $K$ be the kernel. For a Sylow $p$-subgroup $P$ of $K$ we have $B=K N_B(P)$ by Sylow conjugacy. Hence $P$ is normal by minimality. It is a Sylow subgroup of $B$, so by Schur–Zassenhaus a complement maps onto $\Gamma$, forcing $P=1$ by minimality again.

Apply [Collins, Theorem A](https://arxiv.org/pdf/0709.3245#page=2) to $B$ on the sum of the spaces, padded to dimension $\max(n,71)$ by trivial summands. Since $B$ is a $p'$-group the normal $p$-subgroup and defining-characteristic components in that theorem are trivial. There is an abelian subgroup of index at most $(\max(n,71)+2)!$. Simultaneously diagonalize it in each original space. Its image in $\Gamma$ factors through the components of the diagonal stabilizer. In a coordinate-line decomposition that stabilizer is given by the matrix $R$ of Section 3, with no terminality assumption needed. The number of components is at most the product of the nonzero Smith factors, hence at most $3^n n^3$ by the same minor bound. This proves Theorem 1.

For comparison, in arbitrary characteristic we always have
$$
                      |\Gamma|\le 3^a n^3 .
$$
Take the tensor equations in the $a$ matrix entries before restricting to the invertible open set. They have degree at most three. Intersecting any number of such equations in affine dimension $a$ yields total geometric component degree at most $3^a$ by affine Bézout. Indeed discard components already contained in the common zero set from further cutting and cut all others by a generic linear combination decreasing dimension. Equivalently each component of dimension $j$ and degree $d$ has budget $3^j d$, which pays for the corresponding budgets after a proper cut. The three determinant equations, if present, multiply the bound by at most $n^3$. Restricting to an open set creates no new irreducible components.

## 6. Counting on a logarithmic scale

Write $c=|\Gamma^F|$ and $d=\dim G$. By [Lang's theorem](https://wstein.org/papers/bib/Lang-Algebraic_Groups_Over_Finite_Fields.pdf) every fixed component has a rational point, so
$$
               h=c\,|G(k)|.
$$
We use the elementary bounds
$$
          (1-1/q)^n \ \le\ |G(k)|/q^d
                \le (1+1/q)^n n! .                                  \tag{1}
$$
When $q>n$ one can replace $n!$ on the right by $1/(1-n/q)$.

For completeness, pass to the reductive quotient of $G$. The unipotent radical contributes exactly $q$ to the power of its dimension by splitness over a perfect field, and the map on points is onto by Lang. Choose a rational Borel and maximal torus by conjugacy and Lang. These structure results and the root subgroup description of the Bruhat cells are given in [Milne, Algebraic Groups](https://www.jmilne.org/math/Books/iAG2017.pdf#page=460). A rational torus of rank $r$ has order between $(q-1)^r$ and $(q+1)^r$. Indeed on the character lattice the Lang map uses $q\sigma-I$ for a finite order $\sigma$, and the determinant is prime to $p$. Here $r\le n$ by lifting to a maximal torus of $G$.

In the flag variety the cells with rational points are those whose Weyl index $w$ is fixed by Frobenius. Such an index has a rational normalizer lift by Lang on the torus. Its cell is the orbit of a rational unipotent group acting simply transitively, obtained by intersecting the positive unipotent subgroup with the conjugate of the negative one. It has $q^{\ell(w)}$ rational points. Thus after dividing by the dimension power of $q$ the flag factor is
$$
                        \sum_{w\in W^F} q^{-\ell(w)} ,
$$
using the longest element to reverse lengths. This is between one and $|W|$. The Weyl group acts faithfully on the weights of the natural faithful representation on $\bigoplus V_i$. Indeed the normalizer modulo the centralizer gives the same Weyl group for the connected group and its reductive quotient, and these weights generate the character lattice. Hence $|W|\le n!$. Alternatively there are at most $n^j$ words of length $j$ in the simple reflections, giving the sharper geometric series bound. The Borel contributes only the torus correction to the normalized count. This proves (1).

For arbitrary $p$, try every dimension from zero to $a$, and for $p>n$ use just the true dimension from Theorem 1. For each trial use (1) and $1\le c\le|\Gamma|$ with the corresponding numerical upper bound from Section 5. The resulting interval has endpoint ratio with binary logarithm $O(n^2)$ in general, $O(n\log(n+2))$ in the large-characteristic case. List all intersected dyadic bins. Endpoints can be computed by rational arithmetic and one can always intersect with the list from the ambient order $\le q^a$. This gives the asserted unconditional lists.

For the complexity application we specify the input from the [unique-maximum argument](../TensorUniqueMaxima/Consequences.md). Each verified source record has a positive integer label $m$ dividing $h$. There is exactly one at $h$. For a yes comparison there is exactly one attached comparison word at that record, and on a no input no record has a valid comparison word. These properties use the tensor frame selections and structural results cited there, beyond a signed-sum statement.

Discard records whose $\lfloor\log_2 m\rfloor$ is absent from the list. Rank surviving records by the position of that integer in the increasing list. Every proper divisor is at most $h/2$, so the top record remains unique. Asking at successive decreasing levels for a record with an attached word gives only empty queries until the unique yes, if any. Ordinary verifier circuits with gate equivalences preserve the exact multiplicity. For the alternating version add an optional comparison bit with the word required for bit one. Doubling the score and adding the bit gives a unique total optimum. Require the desired bit on the first move, then alternate challenges by strictly higher scores. A suboptimal move permits an immediate reply with the optimum. Whenever a winning move exists, only the optimum wins, also after false moves and at prefixes. This is the globally unambiguous game of the cited argument with at most twice the new list length plus a constant in blocks.

Binary search for the true level uses thresholds $h\ge 2^j$ on the listed integers. Their $M\cap\mathsf{coAM}$ verification is [Consequences, Section 2](../TensorUniqueMaxima/Consequences.md). This proves Theorem 2.

For Corollary 3 use the sharper series bound. Put $u=n/q\le1/16$. Since $(1+1/q)^n\le(1-u)^{-1}$ and $(1-1/q)^n\ge1-u$, the permitted interval for $h$ has endpoint ratio at most
$$
                         \frac{3/2}{(1-u)^3}<2 .
$$
Requiring the label in this interval forces the true order.

**Obtaining both determinant answers.** Starting with known ordinary order and a promised nonempty ordinary coset, impose one determinant character $\chi$ at a time. The [successive determinant theorem](../DisconnectedStabilizersAndTensorComparison/counting.md) computes the next homogeneous kernel order $h_1$ from the current order $h_0$ with one transcript. Put $s=h_0/h_1$. The character image on the current homogeneous group has order $s$. Hence $\chi^s$ has one common value $z$ on the current comparison coset. Guess $z$ and certify a comparison with the extra condition $\chi^s=z$, requiring order $h_0$ on that system. Its homogeneous group has not changed, so exactly one value and one full certificate work. The requested $\chi=\delta$ is feasible precisely if $\delta^s=z$ by cyclicity. Stop at the first failure, or continue with the requested constraint and order $h_1$. This verifies either answer with one transcript and finishes Corollary 3.

## 7. A sufficient approximation involving just the fixed components

For an ordinary three-tensor $Z$ put
$$
            C(Z)=|\pi_0(\operatorname{Stab}_{\rm GL}(Z))^F|.
$$
Count Frobenius-fixed geometric components. This can be far smaller than the number of rational automorphisms. Let $N(Z)$ be the sum of its three side lengths. Here direct sums use separate sums in all three slots. Call an object concise if its three supports are the full spaces.

**Theorem 4.** Fix $0<\epsilon<1$. Consider the approximation guarantee
$$
  2^{-N(Z)^{1-\epsilon}}
       \le \widehat C(Z)/C(Z)\le 2^{N(Z)^{1-\epsilon}} .              \tag{2}
$$

* An $\mathsf{FUP}$ computation of positive rationals satisfying (2), just on concise sums with at most two distinct rational indecomposable types, implies ordinary $\mathsf{TI}\in\mathsf{UP}\cap\mathsf{coUP}$ over all finite fields. This implication needs no full-order theorem. It even tolerates a multiplicative bias common to the format and arbitrary multiplicative factors on individual indecomposable types, raised to their respective multiplicities.
* Under (2) without those biases, and using the same full-order and determinant results as above, one also gets both decisions for special-linear comparison and arbitrary simultaneous determinant prescriptions whenever the ordinary source geometric stabilizer dimension can be computed with one polynomial transcript. In particular this holds for $p>n$ by Theorem 1, or under the polynomial local nilpotence bound of [Tori, Theorem 1](../UnambiguousTensorIsomorphismAndStabilizerCertificates/Tori.md). The dimension condition is on the original source, with no such condition imposed on the direct sums used in amplification.

The first hypothesis asks for an algorithm on the tensors themselves without supplied decompositions or isomorphism types. Its output is unique on the specified domain. We do not establish (2) in general.

**Proof.** We recall the center argument, related to [Huang, Lu, Ye and Zhang, Centers of multilinear forms and applications](https://arxiv.org/abs/2110.07915). Pass to the smallest supporting spaces first. In the ordinary action all support comparisons extend. The restriction from a stabilizer to the stabilizer on the supports has connected kernel and a section, by extending bases and using block triangular matrices. Thus $C$ is unchanged. Zero has $C=1$.

For a concise trilinear form on the duals, the centroid consists of triples giving equal insertions on the three arguments. These triples form a commutative algebra. Indeed an ordered double insertion in one slot can be moved to a second slot in reverse order. Moving through the third slot instead also gives the same order there. Conciseness forces commutation and the insertion rule gives closure. A direct sum gives orthogonal idempotents, and conversely any such complete set splits the three spaces with zero mixed terms by moving insertions. A nonzero idempotent acts nontrivially on all slots by conciseness. Thus the primitive idempotents give intrinsic summands. Compute the algebra by linear equations. A $q$-power iterate with exponent at least its dimension kills its radical and maps onto a product of fields, since Frobenius on the semisimple quotient is bijective. This image contains all idempotents. Split it by factoring minimal polynomials of a basis successively over the fields obtained so far. The complete sorted factor lists have unique certificates by checking products, multiplicities, sorting and finite-field irreducibility. Work with fixed choices of bases throughout.

If $Z=\bigoplus_i X_i^{\oplus m_i}$ with the $X_i$ pairwise inequivalent rational indecomposables, then
$$
                       C(Z)=\prod_i m_i!\,C(X_i)^{m_i}.              \tag{3}
$$
Indeed the rational automorphism count has this formula with $h$ in place of $C$ by intrinsic summands. The geometric identity component preserves each displayed summand because its conjugation action on the finite set of all centroid idempotents is constant. Thus the identity component is the product of the individual identity components, defined over the base field. Dividing the rational counts by the corresponding identity-component counts proves (3) by Lang. No absolute indecomposability is required.

For rational indecomposables $X,Y$ of matching format compare the ratio
$$
              \frac{C(X^{\oplus r}\oplus Y^{\oplus r})^2}
                   {C(X^{\oplus 2r})C(Y^{\oplus 2r})}.
$$
By (3) it equals one on equivalent inputs and $\binom{2r}r^{-2}\le 2^{-2r}$ otherwise. Both types of bias cancel. With $m=N(X)$ take a polynomially bounded $r$ large enough that $4(2rm)^{1-\epsilon}<r$. The approximate ratio is above $2^{-r}$ exactly on equivalent pairs. Compare all rational blocks and check multiplicities. This gives the first claim on arbitrary inputs after the support test. All invoked approximations are within their domain.

In the unbiased case one can now approximate $C(Z)$ on arbitrary inputs within a factor $17/16$ in either direction. For each indecomposable $X$ use
$$
                   \left(\widehat C(X^{\oplus r})/r!\right)^{1/r}.
$$
Choose $r$ polynomial in $N(Z)$ so the absolute logarithmic error in base two, at most $N(X)^{1-\epsilon}/r^\epsilon$, is below $1/(100N(Z))$. Round the root by rational bisection to the same additional tolerance. Indeed the true root is at least one before approximation and has polynomial bit length in its integer part by Section 5. Thus an absolute tolerance $1/(1000N(Z))$ suffices for the bisection. Combine by (3). There are at most $N(Z)$ summands counted with multiplicity, giving the claimed factor.

Over any extension $K$ with $|K|\ge16n$ use this approximation for the source over $K$ and the original geometric dimension, unchanged by extension. The ratio of upper to lower estimates for the rational order there is at most $(17/16)^2(16/15)^3<2$ by (1). A full-order record is forced as before. To recover the base order take polynomially many distinct prime degrees $\ell$ with $q^\ell\ge16n$ whose product exceeds $q^a$, as in the [prime-extension argument](../UnambiguousTensorComparison/counting.md). These degrees can be polynomially bounded by the prime number theorem. Extension models can use the [finite field conventions](../TensorStabilizersByFlagsAndWeights/Selection.md) with unique arithmetic transcripts. Frobenius acts on the extension group with orbits of size one or $\ell$, so its order equals $h$ modulo $\ell$. Chinese remaindering recovers $h$. The ordinary comparison bit is known by the first part. If positive, finish by the character argument of Section 6. This proves Theorem 4. $\square$

## 8. Restricting all approximation calls to very large fields

There is also a sufficient test with no geometric dimension hypothesis on the inputs. Its statistic includes the dimension contribution but the test is needed only far above the original field size.

**Theorem 5.** Fix any integer $B\ge1$ and $0<\epsilon<1$. Suppose there is an $\mathsf{FUP}$ factor-$2^{N(Z)^{1-\epsilon}}$ approximation in either direction to
$$
                   Q^{\dim G_Z} C(Z),\qquad G_Z=
                  (\operatorname{Stab}_{\rm GL}(Z)_{\rm red})^\circ ,
$$
on concise sums with at most two rational indecomposable types, **only over fields of cardinality $Q$ satisfying $\log_2 Q\ge N(Z)^B$**. With the stated full-order and character dependencies this implies $\mathsf{TI},\mathsf{TI}_{\rm SL}\in\mathsf{UP}\cap\mathsf{coUP}$ on unrestricted three-tensors over all finite fields. In fact the same inference holds for the ordinary rational order itself as the statistic, and for simultaneous determinant prescriptions as the conclusion.

**Proof.** On concise sums either statistic obeys (3) by the identity component product and rational permutation count. Therefore the ratio test and the approximation within $17/16$ of Section 7 work verbatim with the new statistic on any given extension, provided every approximation call there satisfies the size condition.

We specify the order requests needed on the original field. Take supports and compare multiplicities by first decomposing both tensors there. For each pair $X,Y$ of rational indecomposables of matching format, request the three exact ordinary orders on $X,Y,X\oplus Y$. The third divided by the first two is two on equivalence and one otherwise. Also request the order on the entire concise source. The missing complement contributions to that order are explicit. In dimension $a$ with support dimension $b$ they multiply it by $q^{b(a-b)}|\mathrm{GL}_{a-b}(q)|$, by block triangularity. This handles zero as well.

For each requested concise object $Z$, work over prime-degree extensions as in Section 7, decomposing $Z$ anew there. No persistence of rational types under extension is required. All tensors queried in the amplification there have sum of dimensions bounded by a fixed polynomial $P(N(Z))$ independent of the extension degree, by the explicit choices of $r$. Take every prime degree above $P(N(Z))^B+16N(Z)$. There are enough polynomially bounded primes beyond this cutoff for the Chinese remainder argument. The extension bit lengths, including those after direct sums, are polynomial. Every approximation call now meets the large-field condition.

If the statistic includes the dimension contribution, (1) bounds the order within the same interval ratio $(17/16)^2(16/15)^3<2$ used before. We never need to compute the dimension separately. For the rational-order statistic the ratio $(17/16)^2$ already suffices. The full-order records thus give the exact extension orders, and the congruences give the original requested orders. Finish by the rational matching test and Section 6. This proves the sufficient implication. $\square$

The short order lists do not by themselves select the correct level. Theorems 4 and 5 are sufficient criteria and leave unrestricted two-sided unambiguity open.
