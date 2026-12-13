# Exact polynomial mean time for even-order tensor isomorphism

**Research proof for review.** Fix a finite field $k=\mathbb F_q$. Let $T$ be uniform with four ordered modes of dimensions $n,m,n,m$ where $m\ge n$. For the product of the four general linear groups, there is a deterministic algorithm listing **all** isomorphisms to any target, correct on every input, with
$$
                  \mathbb E_T\max_{T'}\operatorname{time}(T,T')
                         \le (nm)^{O_q(1)}
$$
for $n$ sufficiently large. The same bound holds for each fixed positive moment, allowing the algorithm and minimum $n$ to depend on the moment. This applies to square four-tensors and, by grouping, to every fixed even order at least four.

**Uniform version (§6).** A list with one representative per scalar coset takes deterministic polynomial mean time in $nm$ and $\log q$, even maximizing over all presentations of the source and all targets before taking the mean. This gives decision, a witness and the exact number of isomorphisms. The proof is asymptotic, with a large absolute threshold on $n$.

The argument builds on the crossed inverse and shear technique in *One inverse anchor is asymptotically uniform in each mode* and on kernel markings for singular cuts. The additional step is simultaneous mixing of a fixed number of powers in **one** mode. We prove it directly. No joint independence across modes or external isomorphism algorithm is required.

## 1. Intertwiners and a fallback

Given $l$ independent uniform square matrices $U_j$ of side $b$, let $H$ be the vector space of pairs satisfying $P U_j=U_j Q$ for all $j$. For any fixed integer $s\ge1$ and $l>4s$,
$$
                   \mathbb E |H|^s=O_{q,s}(1).
$$
Indeed put $t(P)=b-\max_\lambda\dim\ker(P-\lambda I)$ over the algebraic closure. The map $U\mapsto PU-UQ$ has rank at least $b\max(t(P),t(Q))$. In Jordan coordinates each block of $Q$ of size $j$ contributes at most $j(b-t(P))$ free entries to the kernel by solving successively for its columns. Transpose to reverse the roles. At $t<b/2$ the large eigenspace is unique and hence rational. Counting factorizations of rank at most $t$ then gives at most $q^{1+2bt}$ choices for $P$. This bound also holds at $t\ge b/2$ by counting all matrices.

In the expansion of $|H|^s$ count tuples by their maximum $t$. At $t=0$ there are at most $q^{2s}$ tuples. The other terms sum to at most
$$
                   \sum_{t=1}^b q^{2s+4sbt-lbt}.
$$
The same count with $s=1$ shows that for $l=n^2$ and $b=m$ the chance of a space larger than the line $(aI,aI)$ is $q^{-\Omega(n^2m)}$ as $n$ grows, including unequal scalar pairs, which require every matrix to vanish.

For comparison with a list $U'_j$, solve $P U_j=U'_j Q$. If the solution dimension differs from $\dim H$, reject. An invertible comparison identifies the two solution spaces by multiplication, so this is safe. Otherwise enumerate the space, retaining invertible pairs. These implement left and right changes $P,Q^{-T}$ on the two tensor factors.

Choose a constant $a$ with $a^2>4s$ and $n\ge a$. Mark the first $a$ dual basis vectors in each of modes 1 and 3. Guess their dual images in the target in at most $q^{2an}$ ways. Their $a^2$ paired contractions are independent uniform matrices of side $m$ in the source. Enumerate the remaining two transformations by the preceding test, then undo them in the target and enumerate the first and third transformations using all $m^2$ slices of side $n$. Verify both the guessed images and the full equation. Every isomorphism occurs once. The maximum cost over targets is at most
$$
               \operatorname{poly}(nm)\,q^{2an}|H_1||H_2|.
$$
Both spaces have the moment bound above. For the mean theorem take $s=4$, $a=5$, giving root mean square cost $\operatorname{poly}(nm)q^{10n}$ by Cauchy–Schwarz. Hence failure of a fast test with probability $O_q(q^{-24n})$ is affordable. For a moment of order $v\ge1$, use $s\ge4v$ and a failure exponent above $4av$.

## 2. Mixing devices

Use a fixed nontrivial additive character $\chi$ of $k$. Given independent uniform variables in vector spaces, the absolute bias of $\chi(f)$ raised to $2^j$ is bounded by the expectation of $\chi$ on the mixed additive difference of $f$ in $j$ prescribed subspaces, with independent uniform increments. This follows by Cauchy–Schwarz on cosets, squaring the inner average, and iterating. More precisely, if $\Delta_u f(x)=f(x+u)-f(x)$, each step bounds the square of the previous absolute average by the average of $\chi(\Delta_u f(x))$ over $x,u$ and previous increments. This last average is nonnegative, also conditionally when other parameters are frozen. This proof allows fixed cosets of the chosen subspaces and independent auxiliary variables untouched by the increments. For a polynomial of degree at most $j$ this difference selects terms with each increment once. The assertion uses formal expansion, valid in every characteristic.

Consider a product of $k_0\ge2$ independent uniform rectangular matrices around a cycle with successive dimensions $d,D,\dots,D,d$ where $D\ge d$. The bias of the trace of this product is at most
$$
                   q^{-dD/2}+4 k_0 q^{-\Omega_{k_0}(D^2)}. \tag{1}
$$
Each internal square matrix has corank tail at $u$ at most $4q^{-u^2}$ by counting kernel subspaces. Unless one has corank at least $D/(2k_0)$, the internal product has rank at least $D/2$. Given its rank $R$, averaging the two end matrices gives $q^{-dR}$. The empty internal product is the identity. The bias is also the probability that the product **excluding the first matrix** vanishes. For independent uniform matrices restricted to linear subspaces of codimensions summing to $L$, the bound increases by at most $q^L$. Indeed the remaining product must lie in the trace annihilator of the first subspace. Under the unrestricted law its probability at any value is bounded by its probability at zero by conditioning on all but the last matrix. Restricting the other matrices costs at most their reciprocal densities.

## 3. The inverse cut

Write $F$ for the $12\mid34$ flattening and $G=F^{-1}$. Put
$$
 C_{ac,bd}=\sum_{u,t}F_{au,ct}G_{dt,bu},\qquad E_j=\operatorname{Tr}_3(C^j).
$$
Here $a,b,c,d$ run over the small modes and $u,t$ over the large ones. Under the tensor action $C$ is conjugated on modes 1 and 3, so $E_j$ is conjugated on mode 1. For **any fixed finite set** of distinct $j\ge2$ prime to the characteristic, the joint law of the $E_j$ given $F$ invertible is within $q^{-\Omega(n^2)}$ in total variation of independent uniform matrices. The same holds separately on mode 3 by exchanging sides.

In mode 2 take disjoint sets $U,W$ of size $\lfloor m/4\rfloor$. From a uniform invertible baseline $F_0$ form $F=(I+X)F_0$ for an independent uniform shear with rows in mode-2 set $W$ and columns in $U$. Thus $G=G_0(I-X)$, $G_0=F_0^{-1}$. Set $A$ equal to the full rows of $F_0$ indexed by mode 2 in $U$, and $B$ equal to the full columns of $G_0$ indexed by mode 2 in $W$. Then $AB=0$. The matrix $A$ is uniform of full row rank, and conditionally $B$ is a uniform frame in $\ker A$ (an ordered linearly independent list). This follows by the transitive action on frames of the group fixing the surjection $A$.

Fix half of mode 4 as a set $J$ and write $P$ for its complement. Discard the event that the columns $A_J$ indexed by mode 4 in $J$ fail to span. Its probability is $q^{-\Omega(nm)}$ by testing nonzero row combinations of an unrestricted random matrix and dividing by the probability of full row rank, at least $1/4$. Discard this event **once before Fourier inversion**. Conditional on a fixed spanning $A_J$, $A_P$ is unrestricted uniform.

Test a nonzero Fourier coefficient with phase
$$
            f=\sum_j\operatorname{tr}((H_j\otimes I)C^j).
$$
Let $k_0$ be the largest supported $j$ and $H=H_{k_0}$. Choose coordinates on mode 1 so $H$ has a nonzero off-diagonal entry if nonscalar. Such coordinates exist by extending a vector and its independent image. The baseline law and the good event are unchanged by this choice.

The quadratic term in $X$ vanishes since the mode-2 indices are disjoint. The linear part of $C$ has entries
$$
 D_{ac,bd}=\sum_{w,u,e,t}
 \big(X_{aw,eu} A_{eu,ct} B_{dt,bw}
             -A_{au,ct} B_{dt,ew} X_{ew,bu}\big).
 \tag{2}
$$
First difference $k_0$ times in $X$ in the subspaces below. This removes the baseline $C(0)$, leaving a sum over permutations of products of $k_0$ copies of (2), each with its own increment. The conditional character average over increments is nonnegative for every baseline. It depends only on $A,B$. Thus its mean is bounded by four times the mean with $B$ uniform over **all** columns in $\ker A$, since the full frame event has probability at least $1/4$. In the enlarged law take $B_P$ unrestricted uniform, independent of $A_P$, and put
$$
                    B_J=Y-R A_P B_P
$$
where $R$ is a fixed right inverse of $A_J$ and $Y$ has independent uniform columns in $\ker A_J$.

### Isolating a cycle

Write $r=k_0$. Choose pairwise disjoint sets $S_i$ of mode 3 of size $d=\lfloor n/(2r)\rfloor$ for $1\le i\le r$, and put $S_{r+1}=S_1$. Take disjoint sets $L_i$ of mode 1 for $1\le i\le r+1$, with $L_1,L_{r+1}$ singletons selecting the nonzero entry $H_{L_{r+1},L_1}$ in the nonscalar case. In the scalar case identify $L_{r+1}=L_1$ but leave all other sets disjoint. Internal sets have size $h$, a large constant chosen later. Inside each of $U,W,P$ choose $r$ disjoint subsets $U_i,W_i,P_i$ respectively of size $\lfloor n/(8r)\rfloor$.

For edge $i$, use independent uniform increments with the following supports, allowing the index $e$ to range over the entire small mode.
$$
 \begin{array}{c|c}
 X_i(aw,eu)&a\in L_i,\ w\in W_i,\ u\in U_i\\
 A_i(eu,ct)&u\in U_i,\ c\in S_i,\ t\in P_i\\
 B_i(dt,bw)&d\in S_{i+1},\ t\in P_i,\ b\in L_{i+1},\ w\in W_i .
 \end{array}
$$
The $X_i$ are precisely the first differences above. Now take $2r$ more differences, in the $A_i,B_i$ positions of $A_P,B_P$. To justify this, freeze the other coordinates and the cosets of the indicated subspaces. On these cosets $B_J$ is affine linear jointly in the varying entries since $A_i B_j=0$ by disjoint $P$-sets for $i\ne j$ and disjoint $S_i,S_{i+1}$ otherwise. Thus the $J$ part of (2) has degree at most one in the varying entries. The $P$ part has degree at most two. The $2r$ differences force a quadratic contribution from every factor. The enlarged-law mean raised to $2^{2r}$ is bounded by the resulting character average, by §2 with the first increments as auxiliary variables. Matching $u,w$ requires $A_i,B_i$ with $X_i$. The negative term vanishes since $L_i,L_{i+1}$ are disjoint. What remains on edge $i$ is exactly
$$
       M_i(ac,bd)=\sum_{w,u,e,t} X_i(aw,eu) A_i(eu,ct) B_i(dt,bw)
$$
on rows $L_i\times S_i$ and columns $L_{i+1}\times S_{i+1}$. Matching the mode-3 sets forces cyclic order. In the nonscalar case only the path beginning with edge one survives, because the two endpoint mode-1 sets are distinct. In the scalar case there are $r$ equal terms and $r$ is prime to the characteristic. The resulting phase is a nonzero multiple of the trace of $M_1\cdots M_r$ with the singleton endpoints identified.

### Rank of an edge

For every constant $K>0$, except with probability $q^{-K n^2}$ for large $n$, the conditional distribution of $M_i$ given $X_i,B_i$ is uniform on a linear subspace of codimension $O_{K,h,r}(n)$. Indeed for fixed $c$ the linear map from the entries of $A_i$ indexed by $e,u,t$ to the output indexed by $a,b,d$ has transpose
$$
       Z_{abd}\longmapsto
       \sum_{a,w}X_i(aw,eu)\sum_{b,d} B_i(dt,bw)Z_{abd}.
$$
Write $p=|W_i|=|P_i|$. The matrix of $X_i$ with rows $(e,u)$ and columns $(a,w)$ has $np$ rows and at most $hp$ columns. Except with probability at most $q^{-(K+1)n^2}$ its kernel has dimension at most a constant $b_0=b_0(K,h,r)$ by the following bound. A uniform $M$ by $N$ matrix has probability at most $q^{-(M-N)t}$ of nullity at least $t$, since at most $q^{Nt}$ ordered independent lists of length $t$ could be killed, each with probability $q^{-Mt}$. Here $M-N=\Omega_r(n^2)$. Condition on this matrix first. The projection of its kernel to the $w$ coordinates for each individual $a$ has dimension at most $b_0$. For an array in the image of the inner sum over $(b,d)$ killed by the outer sum, each of its $a$ slices must therefore lie in a fixed subspace of $(w,t)$ arrays of dimension at most $b_0p$. Project the uniform $B_i$ matrix with rows $(w,t)$ and columns $(b,d)$ modulo that subspace for each $a$. The projected matrix still has $\Theta_r(n^2)$ uniform rows in quotient coordinates, so its kernel dimension is at most a constant $l$ except with probability $q^{-(K+1)n^2}$ per $a$. This bounds the full transpose kernel by $hl$. Repeating for the $|S_i|$ possible values of $c$ costs $O_{K,h,r}(n)$ in codimension, as these use disjoint entries of $A_i$. 

Now apply (1) with $D=hd$. The probability error from all edges is at most $r q^{-K n^2}$. The other term is at most
$$
              q^{O_{K,h,r}(n)}
                 (q^{-hd^2/2}+4r q^{-\Omega_r(h^2d^2)}).
$$
For any desired constant $B_*>0$ choose $K$ and $h$ large enough that even after the $2^{3r}$-th root from the two differencing steps and the bounded frame factor the original bias is at most $q^{-B_*n^2}$. There are at most $q^{j_*n^2}$ tests for $j_*$ selected powers. Choosing $B_*>j_*+1$, Fourier inversion and restoration of the discarded event prove the asserted total variation bound.

## 4. Singular cut

Take any nonzero left and right kernel forms $L,R$ of ranks $r_1,r_3\ge n/2$ as $n$ by $m$ matrices. They are covectors in the paired spaces. Form
$$
                 C_{ac,bd}=\sum_{u,t}T_{auct}L_{bu}R_{dt}.
$$
This is conjugation-equivariant on modes 1 and 3 when the forms travel contragrediently. Analyze first the uniform tensor subject **only** to these two kernel equations for fixed $L,R$. Choose bases with both forms leading identity rectangles and put $\pi:k^n\to k^{r_1}$ equal to coordinate projection. For the same powers as above $E_j=\operatorname{Tr}_3 C^j=D_j\pi$. The $D_j$ are within $q^{-\Omega(n^3)}$ in total variation of independent uniform $n$ by $r_1$ matrices.

Indeed $C$ has only columns $b\le r_1,d\le r_3$. In the partial trace calculation we need only row indices $c\le r_3$ as well. The blocks $Z_{cd}$ with entries $T_{abcd}$ in this rectangle ($a\le n,b\le r_1,c,d\le r_3$) satisfy
$$
                 \operatorname{tr}(\pi Z_{cd})=0,\qquad
                 \sum_c Z_{cc}=0.
$$
These are all constraints there. Each original constraint outside this rectangle involves only entries outside. Thus off-diagonal blocks are independent uniform matrices with the first trace constraint. For a Fourier test against $H_j$ of size $r_1$ by $n$, the top term of degree $r$ is
$$
      \sum_{c_1,\ldots,c_r}\operatorname{tr}
       (H_r Z_{c_1c_2}\pi Z_{c_2c_3}\cdots \pi Z_{c_rc_1}).
$$
If $H_r$ has a nonzero entry in columns beyond $r_1$, select that entry. Otherwise choose coordinates on the first $r_1$ indices to expose an off-diagonal entry of its square part, unless $H_r$ is a nonzero multiple of $\pi$. The basis change acts by conjugation on the top square blocks and preserves their law.

Use the cycle construction of §3 directly on the $Z$ variables. Choose $r$ disjoint $S_i$ inside the first $r_3$ indices of equal size $d=\lfloor n/(4r)\rfloor$. Use singleton endpoints $L_1,L_{r+1}$ for the selected column and row of $H_r$ respectively, equal only for a multiple of $\pi$. All internal $L_i$ are disjoint from these and each other, inside the first $r_1$ indices, of size $h=\lfloor n/(4r)\rfloor$. Difference on the $r$ rectangles of rows $L_i\times S_i$ and columns $L_{i+1}\times S_{i+1}$. These increments automatically obey both trace constraints by disjointness at each edge. Again the sole possible products are cyclic rotations. Distinct endpoints kill every rotation except the indicated path, while coincident endpoints give the factor $r$. The matrices on the edges are now unrestricted independent uniforms. Equation (1) with $D=hd$ gives $q^{-\Omega(n^3)}$ even after a fixed root and Fourier inversion. Exchange the sides for mode 3.

## 5. Completing every input

Use $z$ distinct powers at least two prime to the characteristic, with $z$ a sufficiently large constant. For either branch the common centralizer of the $E_j$ on mode 1 is the scalar line except with probability $O_q(q^{-Bn})$, for any desired constant $B$ by choosing $z$ accordingly. For the singular branch this probability is under the fixed kernel equations in §4. To see it, write $E_j=D_j\pi$ with $r_1=n$ and $\pi=I$ in the inverse case. Work in the independent model. Except with probability at most $q^{r_1-zn}$, the $D_j$ have zero common kernel. Hence a commuting matrix $P$ must preserve $\ker\pi$, inducing a fixed $Q$ on the quotient with $PD_j=D_jQ$. The rectangular version of §1 gives rank at least $r_1t(P)$ per equation. Thus the chance of any nonscalar such $P$ is at most
$$
                  \sum_{t=1}^n q^{1+2nt-zr_1t}.
$$
Use $r_1\ge n/2$ and add the mixing error. Mode 3 has the same bound.

For a uniform unrestricted source the probability of a **bad** nonzero kernel pair is bounded by summing over at most $q^{2nm}$ possible ordered pairs. Each pair imposes $2nm-1$ independent linear conditions by using bases with these vectors first in the flattened spaces. The fraction of pairs with either rank below $n/2$ is $q^{-\Omega(nm)}$ by counting subspaces in their left kernels. For all remaining pairs apply the conditional estimate just proved, losing only the factor $q$ after summing. Thus except with probability $O_q(q^{-Bn})$ every nonzero kernel pair passes both scalar tests. The inverse branch has the same guarantee. Under the original unrestricted law require also that the $n^2$ source slices on modes 2 and 4 have intertwiner space exactly the scalar line. Its failure probability is bounded in §1.

On a singular cut select one nonzero pair deterministically in the source. If any required source test fails, use the fallback. Otherwise require equal cut ranks, and in the singular case try **every** nonzero kernel pair in the target. On an invertible cut use the inverse construction without markings. Solve the simultaneous intertwining equations on each small mode. An invertible solution forces the solution space to be one-dimensional because the source commutant is scalar. Reject other dimensions and enumerate all invertible solutions on the two lines. Undo these maps on the target and use the scalar-line comparison of §1 for the large modes. Verify the tensor and any transported markings. There is no duplication, since each actual transport determines its target markings uniquely.

If the cut has corank $c$, this fast procedure takes $\operatorname{poly}(nm)q^{2c+O(1)}$ time. The elementary bound $\Pr(c\ge t)\le4q^{-t^2}$ makes every fixed moment polynomial. The fallback contribution is polynomial by §1 and Cauchy–Schwarz, with $B=24$ for the mean or $B>4av$ for moment $v$. All estimates are uniform over targets, and no random choices are used by the algorithm.

Finally, for order $2b\ge4$ and common side $n$, leave two modes single and group the rest into two blocks of $b-1$ modes each. This is the proved format with $m=n^{b-1}$ and the same uniform law. Filter each returned large map for a Kronecker decomposition by reshaping its paired row and column indices as an order-$(b-1)$ array of side $n^2$ and extracting rank-one factors by successive flattenings. Invertibility forces all factors invertible. All decompositions differ by scalar rescalings with product one, yielding $(q-1)^{b-2}$ possibilities per large map. This is constant at fixed order and polynomial in dense length even when $b$ varies for fixed $q$ and $n\ge2$. The mean bound requires $n$ above the fixed threshold in §1. Ordinary decision, a witness and exact counting follow immediately. Determinant constraints on the original factors can also be imposed by filtering the list.

## 6. Uniformity in the field and the presentation

The preceding mean theorem can be strengthened in two ways. Use standard finite-field coordinates with deterministic arithmetic and enumeration in polynomial bit cost per element in $\log q$. Write $\mathcal S$ for the subgroup of scalar tuples with product one. A compressed list consists of one actual isomorphism for every coset under $\mathcal S$.

**Strengthened theorem.** There is an absolute $n_0$ such that, uniformly in $q$ and $m\ge n\ge n_0$, the deterministic mean bit cost of the complete compressed list is
$$
  \mathbb E_T \max_{g,T'}\operatorname{time}(gT,T')
         \le \operatorname{poly}(nm,\log q).
$$
Here $g$ ranges over the full product of the source change-of-basis groups. The same holds for decision, search and exact counting. Expanding the list costs at most another factor $(q-1)^3$ up to polynomial overhead. The expanded bound is polynomial in $q$, with the cost of printing the scalar family already of that order. For every fixed even order $2b$ the compressed bound remains polynomial in dense length and $\log q$, with expansion factor $(q-1)^{2b-1}$.

**Uniform constants.** In the elementary rank estimates the displayed constants are valid for every $q\ge2$. In §§3–4 every coefficient estimate, choice of $K,h$, and threshold in $n$ can be taken independent of $q$. For $z$ powers take the first $z$ eligible integers, all at most $2z+1$, so only finitely many cycle lengths occur. All fixed factors in the errors can be absorbed using $q\ge2$. Use the source failure estimate with $B=36$. The same probability bound covers failure on **any** presentation of the source, because we used the invariant event that all nonzero kernel pairs have sufficient ranks and pass both scalar tests, or the inverse cut passes, and that the remaining slice pair space is a scalar line. Conjugation preserves all these tests, and mixing the family of slices by an invertible transformation leaves its simultaneous equations equivalent.

**Presentation-independent fallback bound.** Before guessing images, minimize the dimension of $H_1$ over all pairs of independent ordered $a$-frames in the two small dual modes, taking the first minimizer in a fixed ordering. This costs $\operatorname{poly}(nm,\log q)q^{2an}$ and can be done by enumeration. The minimum is invariant and at most the dimension on the original first coordinate frames of $T$. The space $H_2$ has invariant dimension, since all its slices are used. Thus the bound in §1 applies to the maximum over presentations, with the right side evaluated on the original uniform $T$. Retaining only tuples whose first three matrices have first nonzero entry one selects one representative per scalar coset in the fallback. From the displayed moment sum in §1 we have $\mathbb E|H_i|^4=O(q^8)$ with absolute constant, so the fallback root mean square is at most $\operatorname{poly}(nm,\log q)q^{10n+4}$. Multiplying by $O(q^{-18n})$ covers the exceptional sources even as $q$ grows.

**Avoiding scalar enumeration in the fast branch.** For each small-mode line choose a single invertible generator, normalized by its first nonzero entry. In the last simultaneous comparison normalize $P$ the same way and use $Q^{-T}$ on mode 4. This is correct up to $\mathcal S$ since those three normalizations are free and the remaining scalar is then fixed. On a singular cut replace the marking pair by its product $L\otimes R$. The covariant uses only this product. It is unchanged by rescaling $L,R$ reciprocally and travels identically under every representative of the same transporter coset. In the target enumerate one representative per kernel line on each side and one nonzero scalar multiplying their product. Verify **the transported product**, so a valid output occurs in just one branch. For corank $c\ge1$ there are at most
$$
                 (q-1)\left(\frac{q^c-1}{q-1}\right)^2
                   \le 2q^{2c-1}
$$
branches. Their mean cost multiplier is bounded by $1+8\sum_{c\ge1}q^{-(c-1)^2}=O(1)$ including the invertible case. This last saving concerns the first moment. For fixed $q$ all the fixed-moment results above continue to hold.

In grouped mode comparisons each large invertible decomposable map has a unique tuple of factors up to scalars with product one, by uniqueness of a nonzero simple tensor decomposition. Consequently one grouped scalar coset gives exactly one original scalar coset when both maps decompose, and none otherwise. The scalar action on transporters by multiplication is free even for the zero tensor. Counting therefore multiplies the compressed list size by the indicated expansion factor. This proves the strengthened theorem.

## 7. Uniform subspaces of three-tensors and unequal formats

**Corollary.** For $m\ge n\ge n_0$, take a uniform $m$-dimensional subspace of $k^n\otimes k^m\otimes k^n$, or a uniform $n$-dimensional subspace of $k^m\otimes k^n\otimes k^m$. Under independent basis changes in the three ambient factors, decision, a witness, counting and a list modulo scalar triples all have deterministic polynomial mean bit cost in the dense input length, including arbitrary bases of the subspace. For listing, *all* triples of scalar matrices act trivially on these spaces.

To prove it, distinguish the omitted fourth factor of dimension $u=m$ or $u=n$. Flatten a uniform four-tensor as a map from the dual of this factor into the product of the other three. The chance of injectivity is at least $1/4$ by the Gaussian product. Conditional on injectivity the image is uniform on the required Grassmannian. Conversely any ordered basis gives an injective presentation, and varying that basis is a change on the omitted factor. Every ambient equivalence lifts to exactly one four-mode equivalence for the two ordered bases, by solving for the induced basis map. The fourth matrix is forced, including its scalar. Consequently forgetting it gives a bijection on scalar cosets as well as on individual solutions. The maximum over source presentations in §6 absorbs all choices of bases, and conditioning multiplies the mean bound by at most four. The actual number of ambient equivalences is the compressed size times $(q-1)^3$.

The same proof works when the original ordered factors can be partitioned into four nonempty blocks of products $n,m,n,m$. First use §6 on the grouped tensor, then enforce the Kronecker decomposition in each block. As in §5 this takes polynomial time per compressed result and preserves the bijection of scalar cosets on the decomposable results. A singleton block can be omitted to obtain the corresponding subspace statement. For instance a uniform five-tensor of dimensions $a,a,a^2,a^2,a^2$ is covered by grouping the two $a$ factors. This gives no such partition for five equal nontrivial dimensions.
