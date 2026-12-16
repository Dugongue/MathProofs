# The first determinant rank defect beyond the MDS range in characteristic three

## Statement

Let $h\ge3$ be odd, let $F$ be a field of characteristic three, and put

$$
\ell=2h-1,\qquad e=h-1,\qquad b=2h,\qquad a=(h-1)/2.
$$

Let $w_1,\ldots,w_N$ be an arc in an $\ell$-dimensional space $W$, meaning that any $\ell$ of the columns form a basis. Assume $N\ge3h+2$. For $I\subseteq X=\{1,\ldots,N\}$ put

$$
K_I=\ker(F^I\longrightarrow W),\qquad e_i\longmapsto w_i .
$$

Use zero extension for coordinate vectors. For each $b$-subset $I$ choose a nonzero generator $c_I$ of $K_I$. Define a matrix $M$ with rows $I$ and columns $(D,U)$ where $|D|=b+1$ and $U\subset D$ has size $e$. Its entry is zero unless $I\subset D$, in which case it is $\prod_{i\in U}c_I(i)$. Rescaling a generator only rescales its row.

**Theorem 1.** There is an exact equality

$$
\dim\ker M^{\mathsf T}
=\dim\left(\operatorname{Sym} W/(w_1^2,\ldots,w_N^2)\right)_h.
$$

Equivalently the rank defect is the dimension of the space of symmetric $h$-linear forms $G$ on $W$ satisfying

$$
G(w_i,w_i,z_3,\ldots,z_h)=0
\quad\text{for every }i\text{ and all }z_3,\ldots,z_h\in W.
$$

For computation take the first $\ell$ columns as coordinates, write $w_i=(u_{1i},\ldots,u_{\ell i})$, and use a second matrix with $\binom{\ell}{h}$ columns indexed by $h$-sets $H\subseteq[\ell]$. For each $i>\ell$ and each $(h-2)$-set $J$ include a row whose $H$ entry is zero unless $J\subset H$, when it is $u_{ri}u_{si}$ for $H\setminus J=\{r,s\}$. Its right nullity equals the left nullity of $M$. Indeed the first $\ell$ squares leave just squarefree monomials, and expanding each remaining square gives these relations up to the invertible factor two.

This gives an exact test one dimension beyond a known uniform rank range. The test can have both outcomes, even for identical parameters. Theorem 2 below gives families exhibiting this variation.

## Relation to the MDS conjecture

For $q=3^f\ge27$ put $h=q/3$. [Fan, Theorem 1.1](https://arxiv.org/pdf/2610.03740) gives the length bound for rank at most $\lfloor(q+8)/3\rfloor=h+2$ and the dual range. Consider the next rank $k=h+3$. If $q+2=3h+2$ columns formed an arc in rank $k$ over $\mathbb F_q$, their Gale dual would be an arc of rank $\ell=2h-1$. The matrix above is the determinant matrix in the introduction of [Chen, Huang and Zhang](https://arxiv.org/pdf/2612.20692v1), up to row scalings and complementary indexing. Indeed $c_I$ can be obtained by evaluating the determinant covector on the $k-1$ original columns outside $I$ against every original column. A column $(D,U)$ corresponds to $(U,X\setminus D)$.

Theorem 1.2 of that paper with no auxiliary labels supplies a left-kernel vector with every entry nonzero. Its parameters are exactly $b=\ell+1$ and $e=q-2k+5=h-1$. Consequently **any such counterexample must have a nonzero degree-$h$ quotient in Theorem 1**. The same obstruction applies after interchanging the code and its dual.

The characteristic restriction matters. [Chen and Huang](https://arxiv.org/abs/2610.28208) report the even characteristic bound, and Chen, Huang and Zhang report the bound in characteristic at least five. Here we use their odd-characteristic cycle construction and the incidence and Koszul framework of Fan and Chen, Huang and Zhang. The calculation below identifies a surviving cohomology group by a second resolution using exterior powers. It does not rely on the characteristic-at-least-five vanishing assertion.

This result leaves the general conjecture open. In particular the algebra condition alone has not been excluded for an arc of the stated finite-field size. The sharpness examples below are over larger fields.

## Boolean calculation

For a family of vector spaces indexed by subsets with inclusion maps, write $d$ for the unsigned sum of the maps adding one label. Then $d^3=0$ since a given extension by three labels is counted six times. At subset degree $u$ write

$$
H^t_u=\ker(d^t\text{ at }u)/\operatorname{im}(d^{3-t}\text{ into }u),
\qquad t=1,2 .
$$

Let $B_m=F[x_1,\ldots,x_m]/(x_1^2,\ldots,x_m^2)$ with subset grading and $d$ multiplication by $\sum_i x_i$. Its cohomology has dimension one when $2u+t-m$ is $1$ or $2$, and vanishes otherwise.

Here is a direct verification. A three-term string with successive nonzero maps has zero cohomology. Tensoring it with $B_1$ gives two three-term strings. To see this, in a string $b_0\mapsto b_1\mapsto b_2$, take starting vectors $b_0\otimes1$ and $b_0\otimes x$. Their successive images form a basis, using the differential $d\otimes1+1\otimes d$. A singleton tensored with $B_1$ gives a two-term string. Two copies of $B_1$ tensored together give a three-term string from $1$ and a singleton $x_1-x_2$ in the middle. Inductively only a singleton at $m/2$ for even $m$, or a two-term string starting at $(m-1)/2$ for odd $m$, contributes.

For $m=2a+1$ and $m=2a$, representatives at subset degree $a$ for $H^2_a$ are

$$
(x_1-x_2)(x_3-x_4)\cdots(x_{2a-1}-x_{2a}).
$$

Each cohomology line transforms by the sign character, since interchanging the first pair negates this representative and all transpositions are conjugate. Restriction by setting the last variable of $B_{2a+1}$ to zero maps the displayed representative to the one in $B_{2a}$. Deleting the variable at position $u$ and keeping inherited order therefore gives the scalar $(-1)^{2a+1-u}$.

## From circuits to exterior quotients

We use two bounded double complexes. Cohomology in the vertical direction followed by the horizontal direction gives a second page with higher differentials of bidegree $(r,1-r)$ in horizontal and vertical coordinates. Taking the directions in the other order interchanges these coordinates. Both computations converge to the associated graded of the total cohomology for their respective filtrations. All terms outside their indicated degrees are zero.

Write $\Gamma^j V=(\operatorname{Sym}^j V^*)^*$ for divided powers, and let $v^{[j]}$ be evaluation at $v$. Put $W_I=\langle w_i:i\in I\rangle$ and

$$
Q(I)=\bigwedge^e(W/W_I).
$$

We first prove

$$
\ker M^{\mathsf T}\simeq H^2_a(Q).
$$

For each $I$ take the vertical complex $\Gamma^{e-v}F^I\otimes\bigwedge^v W$, with differential $\kappa$ that lowers each positive divided exponent by one and wedges the corresponding $w_i$ on the left, summing over $i$. Its cohomology in degree $v$ is

$$
\Gamma^{e-v}K_I\otimes\bigwedge^v(W/W_I).
$$

Indeed, split the domain into the kernel and a complement, and split the target into the image and a complement. Every matched basis pair gives a two-term isomorphism in each positive total degree and leaves only the constant. The remaining factors give the displayed space. In degree zero the identification is the natural inclusion from the kernel, and at degree $e$ it is the natural exterior quotient. Since the columns are independent for $|I|\le\ell$ and span for $|I|\ge\ell$, only rows $0,e$ can survive.

At horizontal position $j$ take the direct sum over $|I|=b_j$, where

$$
b_{2u}=b+3u,\qquad b_{2u+1}=b+1+3u,\qquad t_j=b_{j+1}-b_j.
$$

Use horizontal differential $d^{t_j}$ and vertical differential $(-1)^j\kappa$. In particular $2b_j+t_j=2b+1+3j$.

**Vanishing of total degrees zero and minus one.** Take horizontal cohomology first. A monomial with support $T$ of size $z$ contributes a Boolean cohomology factor at subset degree $b_j-z$ on $N-z$ letters. For $j+v\in\{0,-1\}$ this factor vanishes unless

$$
z<2b_j+t_j-N\le e-3v .
$$

For fixed $j$, filter the induced vertical complex by increasing support size. Contractions preserving a support act by identity on its Boolean factor, while contractions shrinking support disappear on the associated graded. Subtracting one from every positive exponent gives, for fixed $T$, the same Koszul complex on $F^T$ of total degree $e-z$, tensored with that Boolean factor. At either indicated total degree, a nonzero factor requires $z<e$ and $e-z-v>0$. The columns on $T$ are independent, so the graded vertical cohomology vanishes there. The finite filtration proves the desired vanishing after taking vertical cohomology, hence also in the total complex.

**The remaining differential.** Now take vertical cohomology first. In row zero the second page at horizontal position zero consists of cycles on $b$-sets with entries in $\Gamma^e K_I$. There are no incoming boundaries from $b-2$ because $K_I=0$ there. The entries on $b$-sets have the form $\lambda_I c_I^{[e]}$. The cycle equations at each $(b+1)$-set $D$ hold if and only if all their squarefree coordinates vanish. In fact $K_D$ has dimension two, and any two distinct coordinate restrictions on $K_D$ are independent since deleting them leaves $\ell$ independent columns. Choose $e+1$ of the restrictions. Their $e$-fold products omitting one in turn form a basis of binary forms of degree $e$, as evaluation on the $e+1$ kernel lines shows. This identifies the term at $(0,0)$ with $\ker M^{\mathsf T}$.

The only possible higher differential into $(0,0)$ is from $(-e-1,e)$, where $b_{-e-1}=a$ and $t_{-e-1}=2$. These two terms survive unchanged up to this differential, since there are no intermediate rows. No other higher differential can hit the source or leave the target. Their total degrees are $-1$ and $0$, so the vanishing just proved makes this differential an isomorphism. This proves the first identification.

## A second resolution

Let $R=K_X$, of dimension $N-\ell$, and $E_I=F^{X\setminus I}$. Projection $\pi_I:R\to E_I$ is injective when $|I|\le\ell$. In that range its cokernel is $W/W_I$. For the vertical complex at $I$ use

$$
C^x(I)=\operatorname{Sym}^x R^*\otimes
\bigwedge^{N-h+x} E_I,\qquad x\ge0 .
$$

If $r_j$ is a basis of $R$ with dual $z_j$, use the differential

$$
\delta(f\otimes y)=\sum_j z_j f\otimes(\pi_I(r_j)\wedge y).
$$

It squares to zero by exterior anticommutation, and commutes with deletion of complement coordinates. When $\pi_I$ is injective, use its images as part of a basis of $E_I$. For each such basis vector, the differential multiplies by its dual variable and inserts its exterior factor. The only surviving class is the exterior factor with polynomial exponent zero, since multiplication by a variable identifies its domain with the positive powers. The unmatched exterior factors remain free. Thus all positive vertical cohomology vanishes and degree zero equals

$$
\det(R)\otimes Q(I),
$$

since $N-h-\dim R=e$. The identification is natural by wedging lifts with the ordered image of a basis of $R$. Fix a nonzero element of $\det(R)$ for the rest of the proof.

This time take horizontal positions with subset degrees

$$
a_{2u}=a+3u,\qquad a_{2u+1}=a+2+3u,\qquad s_j=a_{j+1}-a_j.
$$

Use $d^{s_j}$ and the signed vertical differential $(-1)^j\delta$. On total degrees at most one, $j\le1$, so $a_j\le a+2\le\ell$ whenever the column occurs. Hence the vertical-first computation in total degree zero is precisely $H^2_a(Q)$, with no possible positive-row interference.

For the horizontal-first computation, a fixed exterior monomial omits a set $H$ of size $h-x$. It occurs exactly on subsets of $H$. The Boolean criterion uses

$$
2a_j+s_j-(h-x)=1+3j+x.
$$

On total degree zero, $j=-x$, only $x=0$ contributes. On total degree one, $j=1-x$, only $x=1$ contributes. There is no contribution at total degree minus one. Consequently the total cohomology in degree zero is exactly the kernel of the first vertical map on horizontal cohomology from $(j,x)=(0,0)$ to $(0,1)$. There is no higher differential to check.

The source is a scalar for each $h$-set $H$ and the target a copy of $R^*$ for each $(h-1)$-set $J$. If $H=J\cup\{i\}$ with $i$ at position $u$ in $H$, the horizontal restriction contributes $(-1)^{h-u}$ and placing $e_i$ in the ordered exterior complement contributes $(-1)^{i-u}$. Reweight each source and target coordinate by $(-1)^{\sum_{j\in H}j}$ and $(-1)^{\sum_{j\in J}j}$ respectively. The only remaining sign is the common $(-1)^h$. Thus the kernel consists of scalars $g_H$ satisfying

$$
\sum_{i\notin J} r_i g_{J\cup\{i\}}=0
\quad (r=(r_i)\in R,\ |J|=h-1).
$$

Define a symmetric $h$-linear form on $F^X$ by these values on distinct basis vectors and zero on every repeated tuple. The equations say exactly that the form vanishes when one argument lies in $R$. It therefore descends to $W$ and annihilates every repeated column. Conversely any such form gives these data. Pairing multilinear forms with symmetric powers completes the proof of Theorem 1.

## A sharp family

**Theorem 2.** If the arc lies on a normal rational curve, the defect in Theorem 1 is at least one. If at least $4h-3$ columns lie on one normal rational curve, the defect is at most one. Under the latter hypothesis and $h\ge5$, the defect is one exactly when all the columns lie on that curve.

Extend scalars to an algebraic closure, which preserves matrix ranks. Choose coordinates so the curve has parametrization $v(t)=(1,t,\ldots,t^{2h-2})$, taking all specified curve points finite by a projective change of parameter. For a symmetric form $G$ consider

$$
P(t_1,\ldots,t_h)=G(v(t_1),\ldots,v(t_h)).
$$

These are exactly the symmetric polynomials of degree at most $2h-2$ in each variable, with the individual coefficients recording the values on basis tuples. In particular $\prod_{i<j}(t_i-t_j)^2$ supplies a nonzero solution for any curve arc.

With $4h-3$ curve points the specialization $P(t,t,t_3,\ldots,t_h)$ vanishes identically, since its degree in $t$ is at most $4h-4$. Symmetry and odd characteristic give divisibility by $(t_i-t_j)^2$ for every pair. The individual degree bounds now force a scalar multiple of the displayed product.

Suppose this scalar is nonzero and let $y$ be any column. Regard $y$ as a functional $L$ on polynomials of degree at most $2h-2$ by pairing its entries with the coefficients in increasing order. Applying $L$ to the first two variables of the product and canceling the remaining Vandermonde factor gives

$$
L(g^2)L(t^2g^2)=L(tg^2)^2
$$

for $g=\prod_{i=3}^h(t-t_i)$. By homogeneity and density this holds for all $g$ of degree at most $h-2$. Denote these three quadratic forms on the coefficients of $g$ by $A,C,B$ respectively. Their symmetric matrices are the Hankel matrices $(y_{i+j})$, $(y_{i+j+2})$, $(y_{i+j+1})$ with $0\le i,j\le h-2$ and entries of $y$ indexed from zero.

If $A=0$ then $B=0$ and $y$ is the point at infinity. If $C=0$ then $B=0$ and $y$ is the point at zero. Otherwise unique factorization in the coefficient polynomial ring and $AC=B^2$ give two possibilities. Either $B=\lambda A$ and $C=\lambda^2 A$, immediately giving a geometric sequence, or both $A$ and $C$ are squares of linear forms up to scalars. Indeed any irreducible factor of odd multiplicity in $A$ must occur to odd multiplicity in $C$, forcing proportionality unless $A$ is a square.

In the latter case the two nonzero Hankel matrices have rank one. A nonzero rank-one symmetric Hankel matrix of size $m\ge2$ has a geometric sequence of entries indexed by the antidiagonals, or only its final entry is nonzero. To see this write the matrix as $uu^{\mathsf T}$. If $u_0\ne0$, the identities $u_0u_{i+1}=u_1u_i$ give the claim. Otherwise the first nonzero $u_i$ must be the last, since $u_i^2=u_{i-1}u_{i+1}$ at an interior index.

Here $m=h-1\ge4$. The two antidiagonal sequences overlap in $y_2,\ldots,y_{2h-4}$. If the overlap vanishes then $A$ has only its first entry and $C$ only its last, forcing $B=0$, a contradiction. Otherwise $A$ cannot have only its final entry, since the corresponding nonzero overlapping entry would be strictly interior in the sequence for $C$ while its earlier entries vanished. Hence $A$ is geometric with nonzero ratio. The first two overlapping entries determine that same ratio for $C$. Therefore the whole sequence is geometric, so $y$ is on the curve as claimed.

Over an infinite field one can take as many distinct curve points as desired and then add a point outside the curve and every hyperplane spanned by $\ell-1$ of them. This gives full row rank at the same parameters where the entirely curved example has defect one.

## Independent matrix checks

The companion Python program works over $\mathbb F_3[t]/(t^4+t+2)$, using base-three digits for field elements. It checks every maximal minor of the supplied columns, builds the circuit matrix with all its squarefree tests, and separately reduces the smaller quadratic relation matrix. With $h=3$ the first eleven curve parameters encoded by $0$ through $10$ give defect one. Replacing the final column by $(34,7,26,56,59)$ gives defect zero. Extending the original curve example to twelve points again gives defect one. These examples test the formula over an extension field and make no assertion about length $q+2$.

[Continue to the general formula](Defects.md)

[Back to overview](README.md)
