# Selecting square-zero markings from a whole orbit

Work over $K=\mathbf F_4$ with $\bar z=z^2$. Compare a system of bounded-order tensors to its coefficient conjugate using linear changes of bases on the named spaces. Write $\kappa$ for coordinate conjugation. On one measured space $V$ write $g$ for the comparison matrix and $s=\kappa g$. Thus $s$ is conjugate-linear. A descent means a comparison for which these conjugate-linear maps square to one. The application is *Reading the last determinant through a nilpotent matrix of index three*.

We give a polynomial construction using an algebra of matrices and one tuple of marks. It permits the images, kernels and induced isomorphisms of square-zero marks all to vary. In Section 5 one such construction covers a family of positive balanced cubes for which choosing literal entries from the same orbit requires an exponentially large list.

## 1. Orbit data

Give a unital associative subalgebra $A\subseteq\operatorname{End}_K(V)$ by a basis and set
$$
 J=\operatorname{rad} A,\qquad A/J=\prod_i M_{d_i}(E_i)
$$
over finite extensions of $K$. Let $m_i$ count the multiplicity of the corresponding simple module in $V$ through the layers $J^jV/J^{j+1}V$. Call $i$ active if $3\nmid m_i$. Require $d_i=O(\log L)$ on active factors only, for original input length $L$. The extension degrees are unrestricted. Define a group
$$
 D=\left\{u\in A^\times:
 N_{E_i/K}(\det u_i)=1\ \text{for every active }i\right\},
$$
where $u_i$ is the corresponding residue matrix. Then $D$ has determinant one on $V$, since
$$
 \det_V u=\prod_i N_{E_i/K}(\det u_i)^{m_i}.
$$
This formula follows on each layer by restriction of scalars and multiplication across a filtration. In particular if all multiplicities are divisible by three, use the entire unit group.

Give any tuple $\mathcal N$ of endomorphisms of $V$, and write $\mathcal O$ for its orbit under simultaneous conjugation by $D$. Impose the following condition on the original comparison:
$$
 s A s^{-1}= A,\qquad s\mathcal O s^{-1}=\mathcal O.
 \tag{1}
$$
Here conjugation by $s$ is conjugate-linear on the algebra. When $s$ normalizes $A$ it transports the radical filtration, the factors and their multiplicities, so also normalizes $D$. All marks will be placed on an auxiliary copy of $V$. Only the original comparison has to respect other structure on $V$, such as a Hermitian form.

**Theorem.** Condition (1) is an ordinary tensor attachment of polynomial size. Above precisely the comparisons satisfying it, one obtains a second linear map $g'$ with
$$
 \det g'=\det g,\qquad g'\mathcal N(g')^{-1}=\overline{\mathcal N}.
 \tag{2}
$$
Whenever $s$ is involutive, (1) is equivalent, subject to normalization of $A$, to the existence of a tuple in $\mathcal O$ fixed by $s$. In that case $g'$ can be taken with $\kappa g'$ involutive as well. Thus for descent the attachment selects one tuple implicitly.

The theorem does not assert that every noninvolutive comparison preserving the orbit fixes a member. For such comparisons (2) suffices to establish soundness of determinant tests.

## 2. Two copies and the relative determinant

Mark $A$ as a subspace of $\operatorname{End}_K(V)$ and use one additional copy $V'$ with independent change $g'$. Also mark $A$ as a subspace of $\operatorname{Hom}_K(V,V')$ in the same coordinates. The first attachment says $gAg^{-1}=\bar A$ and the second says $g'Ag^{-1}=\bar A$. Together these say precisely
$$
 s A s^{-1}=A,\qquad \kappa g'=u s\ \text{ for some }u\in A^\times .
$$
Indeed a member of $A$ invertible on $V$ has its inverse in $A$ by its minimal polynomial. Impose the tuple $\mathcal N$ on $V'$ alone. Once $u$ is restricted to $D$, this is precisely (1), by the orbit criterion on the one representative, and (2) follows.

Here are the details restricting $u$ to $D$. They are unnecessary if every factor is inactive. The two copies of $A$ are vector spaces with named evaluation tensors. Their maps on conjugating back are
$$
 a\mapsto \alpha(a)=s a s^{-1},\qquad a\mapsto u\alpha(a)
$$
respectively. Quotient by $J$ in both copies, using the same based presentations at the source and the conjugated ones at the target. Both maps induce the indicated maps on the quotients, since $uJ=J$. Use the same construction of finite algebra models as in *Extracting nilpotent marks by deflating three adjoint algebras*, Section 2, by the fixed-characteristic decomposition theorem of Rónyai in Ivanyos and Qiao, Theorem 18. The multiplicities can be found from ranks of first diagonal matrix units on the radical layers, divided by the field degrees. Alternatively the models and filtration can be supplied.

Group the active factors by $d_i=d$ and $[E_i:K]=e$. Use their product $C$ of matrix algebras and its center $Z=\prod_i E_i$ within each group. The factors may permute. Restriction to the group is legitimate on both copies since $\alpha$ respects the grouping and left multiplication by a unit does too. Use the natural $C$-module $S=\bigoplus_i E_i^d$, and a second copy $S'$. Mark the action $C\times S\to S$ and the action of the second copy of $C$ as a map into $\operatorname{Hom}_K(S,S')$ by the same matrices. These force maps, in conjugate-linear notation, of the form
$$
 H,\qquad H'=u_C H,
$$
where $H$ intertwines the first action with $\alpha$, and $u_C$ is the projection of $u$. For the second map this follows by evaluating on the identity of the second copy as an element in the intertwining equation. The identity there is not marked as a vector. Such $H$ exists since a semilinear isomorphism of matrix algebras is entrywise transport over the center followed by conjugation. The latter assertion follows by choosing a basis from the images of the first-column matrix units. The maps $H,H'$ have identical transport on $Z$.

Build the top exterior lines of $S,S'$ over $Z$, using the products of vectors with successive exterior powers. These are ordinary $K$-bilinear tensors, with the space dimensions bounded in total by $2^d\dim_K Z$ per copy. The induced maps on the two lines in chosen coordinates are
$$
 z\mapsto a\phi(z),\qquad z\mapsto a'\phi(z)
$$
with $\phi$ the common center transport and $a'/a=(\det u_i)_i$.

On either line make copies indexed by $j=0,\ldots,e-1$, tied by the $K$-linear maps $z\mapsto z^{4^j}$ in these coordinates. The new coefficients are $a^{4^j}$, respectively $(a')^{4^j}$, since field transport commutes with fourth powers. Multiply the copies successively by the coordinate product $Z\times Z\to Z$ with a fresh output line at each stage. This realizes the tensor product over $Z$ using only $K$-bilinear maps. The final coefficients are the componentwise norms of $a,a'$ to $K$. Identify the final two lines by their coordinate equality. This forces precisely the norm equalities defining $D$. In particular there is no choice of an ordering of the moving factors in the test.

All new comparison data use spaces and maps of polynomial size. Fixing subspaces uses inclusions, and the maps on quotients use projections. All conjugate-linear descriptions above are just linear comparisons to the conjugated tensors. An ordinary explicit three-tensor output is obtained by *One three-tensor carrying three arbitrary determinant characters* with trivial characters.

## 3. Why descent selects an actual tuple

Assume $s^2=1$ and (1). Choose $u\in D$ such that $\tau=us$ commutes with every member of $\mathcal N$. Its square $b=\tau^2$ belongs to $D$ and also commutes with the tuple. The involution on $K[b]$ given by conjugation by $\tau$ fixes $b$ and conjugates scalars.

First correct $\tau$ so that it squares to one. Factor $b=b_o b_2$ into its odd and two-primary parts in the cyclic group generated by $b$. Choose $c_o$ a power of $b_o$ with $c_o^2=b_o^{-1}$. Write $b_2=1+z$ with $z$ nilpotent by characteristic two. There is $c_2\in1+zK[z]$ such that
$$
 c_2\,\tau c_2 \tau^{-1}= b_2^{-1}.
$$
Starting at one, if $c_2(\tau c_2 \tau^{-1})b_2=1+E$ with $E\in z^j K[z]$ for $j\ge1$, then $E$ is fixed by conjugation by $\tau$. Multiply $c_2$ by $1+\omega E$ for $\omega\in K\setminus\mathbf F_2$. The error then belongs to $z^{j+1}K[z]$ because $\omega+\bar\omega=1$. This terminates, and $c_2\in D$ since its residues are unipotent. Replacing $\tau$ by $c_o c_2 \tau$ retains all commutations and makes it involutive. Write this new map again as $us$.

We next show $us=v^{-1}s v$ for some $v\in D$. Equivalently $\alpha(v)=v u$, with $\alpha$ from Section 2 and $u\alpha(u)=1$. Solve first on the semisimple quotient.

* On exchanged simple factors choose the identity on one and use the equation to determine the other. The second equation holds by the cocycle identity. On active factors both determinant norms remain one.
* On a fixed factor write $\alpha$ as conjugation by an invertible semilinear map $T$ with field part $\sigma$ an involution extending conjugation on $K$. Then $T^2$ is scalar and is fixed by $\sigma$. Rescale $T$ to have square one by surjectivity of the norm to the fixed field. Both $T$ and $u_i T$ are now involutions. They are conjugate by an invertible linear map $v_i$ since each has a basis of fixed vectors. Indeed for any vector $x$ the vectors $x+Tx$ and $\omega x+\bar\omega Tx$ are fixed and span a space containing $x$. Choose $T v_i=v_i u_i T$. On an active factor the equation forces the determinant norm of $v_i$ to be its own conjugate in $K^\times$, hence one.

Lift the resulting quotient solution arbitrarily to $a\in A$. The conjugate-linear operator $F(a)=\alpha(a)u^{-1}$ squares to one. The element
$$
 v=\omega a+\bar\omega F(a)
$$
is fixed by $F$ and has the prescribed residue. It is invertible since its residue is invertible and the radical is nilpotent. It belongs to $D$. Thus $s$ fixes every member of the tuple $v\mathcal N v^{-1}$. The reverse implication in (1) follows at once from normalization and the existence of a fixed tuple.

In particular the comparison can be extended with $\kappa g'=us$ involutive. The remaining spaces can also carry involutions. In Section 2 implement $\alpha$ on a fixed simple factor by the normalized $T$ just used, and on exchanged modules choose inverse semilinear maps. Then $H^2=(H')^2=1$ by the cocycle identity. The other induced actions square to one by construction.

## 4. Square-zero maps and a recursive criterion

Take one square-zero endomorphism $N$ of rank $b$ in dimension $n$. Put $\mathcal N=(N)$. In a Jordan basis $P$ let $L_1$ be the induced map on $\ker N/\operatorname{im} N$ and $L_2$ the induced map on $V/\ker N$, both for $g'$ and in the corresponding bases with conjugate target bases. The induced map on the image has the same matrix as $L_2$ by $N$. Therefore
$$
 \det g=(\det P)\det(L_1\oplus L_2^{-\mathsf T}).
$$
Indeed $\overline{\det P}/\det P=\det P$ and squaring in $K^\times$ is inversion. The new measured dimension is $n-b$. For several simultaneous marks the same formula is available for any chosen square-zero mark. If their sum has only Jordan chains of length three, the three successive maps all agree in chain bases, so $\det g=\det P$ for a chain basis of that sum. Such a branch needs no further determinant test.

Thus in the sufficient recursive criterion of *Reading the last determinant through a nilpotent matrix of index three*, one may replace each literal candidate by an entire orbit as above. The required coverage at each positive descendant is normalization of the candidate algebra and stabilization of that orbit by one prescribed descent. This also applies if new marks are imposed only on the previously constructed measured space. With constantly many candidates per node and $b\ge\eta n$ for fixed $\eta>0$, the tree has polynomial size. Stop at logarithmic size and use top exterior lines. Each attachment has polynomial size in the original length since the measured dimensions only decrease and the number of input marks is polynomially bounded in that length. Pack once, disjoining over paths with guarded translations as in *Reading one moving projective frame for all three tensor determinants*. The same argument works with a polynomial list at one stage leaving at most logarithmic dimension.

No policy for finding such a covering family on all cubes is assumed in the construction. Its existence in general remains open.

## 5. A whole orbit versus its individual entries

Take $m=3r$ with $r$ odd. Write the first space of dimension $3m$ as three spaces of dimension $m$ in binary bases with Hermitian matrix
$$
 \begin{pmatrix}0&0&I\\0&I&0\\I&0&0\end{pmatrix}.
$$
Such bases in the standard space exist over $\mathbf F_2$. In a triple of coordinates take $(1,1,0),(1,1,1),(0,1,1)$ in that order. Their change of basis has determinant one.

Use the algebra $K I$ plus the space of upper-right blocks, denoting its elements with diagonal one by $u_X=I+e_{02}\otimes X$ in zero-based indexing. There is one simple factor of size one with multiplicity $3m$. Thus $D=A^\times$. Take as the tuple the two square-zero maps with identity blocks in positions $(1,0)$ and $(2,1)$ respectively, zero elsewhere. The sum of their conjugates by $u_Y$ is
$$
 N_Y=\begin{pmatrix}0&Y&0\\I&0&Y\\0&I&0\end{pmatrix}.
$$
The same change of bases acts on both marks. Their images and kernels need not all stay fixed as $Y$ varies. These sums are distinct and all have phase one.

Use the binary balanced cube $B_0$ that is the direct sum of $r$ copies of the three by three matrix multiplication tensor. Put $B_X=(u_X,1,1)B_0$ for Hermitian $X$. This is a special unitary change of the binary cube. As shown in Section 4 of *Reading the last determinant through a nilpotent matrix of index three*, these cubes satisfy the single-cube promises, and the set $H_1$ of possible first components of automorphisms of $B_0$ has size at most $4^{81r}r!$. This follows because automorphisms permute the nine-dimensional blocks and act by tensor products within them.

The conjugate-linear descent $u_X\kappa u_X^{-1}$ on the first space normalizes $A$ and fixes the tuple conjugated by $u_X$. One orbit test thus covers this entire family.

In contrast, any sublist of the sums $N_Y$ covering the family by literal transport tests has size $2^{\Omega(m^2)}$. Allow all comparisons and even non-Hermitian $Y$. Fix $Y$ and $h\in H_1$. If the comparison with first matrix $\bar u_X h u_X^{-1}$ transports $N_Y$ to $\bar N_Y$, then
$$
 h N_{Y-X}=\bar N_{Y-X} h .
$$
Write $h$ in blocks $h_{ij}$. Comparing the middle column gives, for $i=0,1,2$, an affine constraint on Hermitian $X$ of the form
$$
 h_{i0}X-X^{\mathsf T} C_i=\text{constant},
 \qquad (C_0,C_1,C_2)=(h_{11},h_{21},0).
$$
Here $\bar X=X^{\mathsf T}$. Some $h_{i0}$ has rank at least $m/3$ by invertibility. Choose an $m/3$-space $S$ on which it is injective. The displayed linear operator on unrestricted matrices has rank at least $2m^2/9$. Indeed use matrices with image in $S$ and test the outputs on the space $\{z:S^{\mathsf T}C_i z=0\}$ of dimension at least $2m/3$, where the notation imposes the equation for every vector in $S$. The second term vanishes there, and the first term gives arbitrary maps into $h_{i0}S$.

Binary-independent Hermitian matrices are independent over $K$ by taking adjoints of a linear dependence and separating the coefficients in $1,\omega$. Thus at most $2^{m^2-2m^2/9}$ Hermitian parameters satisfy the constraint. There are $2^{m^2}$ in total. Summing over $h$ proves the claim since $\log_2 |H_1|=O(m\log m)$.

This separation concerns literal members of a specific orbit. It makes no claim that the displayed family is hard for other determinant tests.
