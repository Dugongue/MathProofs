# Determinants near minimum rank of local multiplication

Fix a finite field $k=\mathbb F_q$. We study multiplication tensors of commutative associative unital local $k$-algebras with residue field $k$. The radical is denoted by $J$ and the dimension by $N$. We allow independent bases in the three tensor modes. Write $R$ for ordinary tensor rank over $k$.

**Positive theorem.** Suppose the source satisfies
$$
                           R\le 2N-1+r.
$$
There is a randomized reduction to ordinary TI decisions over $k$ of cost
$$
                q^{O_q(r)}\operatorname{poly}(N,\log(1/\epsilon))
$$
giving all simultaneous determinant triples, witnesses and exact counts, with error probability at most $\epsilon$ for each pair. The reduction needs neither a rank decomposition nor a presentation of the algebra. The target is arbitrary. In particular this is polynomial time at logarithmic excess. At bounded excess the reduction can be made deterministic in polynomial time. At logarithmic excess one can also fix polynomial advice for the randomness simultaneously at each size, by taking $\epsilon$ below the reciprocal of the number of input pairs and using a union bound. No uniform construction of that advice is claimed. There is no bound on the nilpotency index.

**Hardness transfer.** For every fixed $\eta>0$ and $q>2$ the unrestricted special-linear TI to ordinary TI reduction question remains equivalent to its restriction to pairs as in [Smooth](Smooth.md) with the additional bound
$$
                           R\le 2N-1+N^\eta
$$
on **both** inputs. Geometric border rank is exactly $N$, and a polynomial-size split smoothing can still be supplied. This holds for the deterministic polynomial-time Turing and many-one questions there. The transfer uses polynomial padding depending on $\eta$. It does not reach logarithmic excess.

The lower bound $2N-1$ is the local case of Alder–Strassen. See [Bläser's characterization of minimal rank](https://epubs.siam.org/doi/10.1137/S0097539703438277) and [On the Multilinear Complexity of Associative Algebras](https://drops.dagstuhl.de/storage/00lipics/lipics-vol254-stacs2023/LIPIcs.STACS.2023.12/LIPIcs.STACS.2023.12.pdf). We include the local rank argument since the behavior with excess is important here. These results concern [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). They distinguish ordinary rank from smoothability, in the direction of the comparison of tensor operations discussed in [OpenAI, Arithmetic tensor geometry, Section 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf). We use no approximation theorem. The positive argument passes through the **second radical layer**, with a Fourier detection step and a lifting argument valid in both parities.

## 1. Normalization

Given bilinear coordinates $T$, find a basis argument on each side whose multiplication slice is invertible. Such choices exist for a local algebra since nonunits form a hyperplane. For choices $x_0,y_0$ write $L=T(x_0,-)$ and $P=T(-,y_0)$. On the output space set
$$
                         z\cdot w=T(P^{-1}z,L^{-1}w).
$$
Its unit is $T(x_0,y_0)$, and if $T$ was given in independent bases this is an isomorphic copy of the original algebra. Indeed in algebra coordinates the product is the original product divided by the unit $x_0y_0$.

Check the identities, and obtain $J$ as the kernel of $z\mapsto z^{q^a}$ with $q^a\ge N$. Check that this kernel is a nilpotent ideal of codimension one. Compute all powers by linear algebra. A target failing required tests can be rejected. Remember the input maps $P,L$ to convert comparisons and determinants back.

For normalized tensors the comparisons are exactly
$$
                    (a\phi,\ b\phi,\ ab\phi)
$$
with $\phi$ a unital algebra isomorphism and $a,b$ units in the target, by evaluating at the two units as in [Smooth, Section 4](Smooth.md). Unit multiplication has determinant $c^N$ for residue $c\ne0$ by the radical filtration, and there are $q^{N-1}$ lifts per residue. Thus it suffices to solve unital comparison including determinants, witnesses and counts. All subsequent marks are imposed on unital comparisons. Such feasibility tests are ordinary TI decisions by the tensor-system compilation in [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4). In particular one can impose an ideal, a quotient map, images of a list of vectors, or the image of a class modulo a previously matched subspace. Use a pinned auxiliary basis via a first vector and a shift for lists. Nested flags used below only require a bounded number of spaces per query.

## 2. A basis consequence of excess rank

Put $m=N-1=\dim J$. In a rank decomposition
$$
                 xy=\sum_i \alpha_i(x)\beta_i(y) w_i
$$
choose $m$ indices $I$ giving a basis of $J^*$ via the restrictions of $\alpha_i$. This is possible by the unit. Some $a\in1+J$ annihilates these forms simultaneously. Since multiplication by $a$ is invertible, the remaining $\beta_j$ span the entire dual, proving $R\ge 2m+1$. Among them choose $m$ indices $P$ giving a basis on $J$, and similarly take $b\in1+J$ annihilating those $\beta_j$.
Replace the input forms by precomposition with multiplication by $a,b$ respectively and the output vectors by $(ab)^{-1} w_i$. The restrictions are still bases and the indicated forms now vanish at 1.

Let $u_i$ and $v_j$ be the respective dual bases of $J$ for $i\in I,j\in P$. Write $E$ for the span of the at most $r+1$ remaining output vectors. It contains 1 by evaluating at $(1,1)$. We have
$$
  u_i\in\beta_i(1)w_i+E,\quad v_j\in\alpha_j(1)w_j+E,\quad
          u_i v_j=\beta_i(v_j) w_i+\alpha_j(u_i)w_j+e_{ij}.
 \tag{1}
$$
Here $(e_{ij})$ comes from at most $r+1$ rank-one terms. At most $r$ indices in each basis have vanishing displayed unit coefficient since their basis vectors lie in $E\cap J$. Adjoin their corresponding outputs $w_i,w_j$ to $E$, obtaining a space $D$ of dimension at most $3r+1$ containing 1. Then
$$
                     u_i v_j\in D+\langle u_i,v_j\rangle .
 \tag{2}
$$

For fixed $i$ and a scalar $\lambda\ne0$, the vectors $v_j$ with $u_i v_j\in\lambda v_j+D+k u_i$ span a space of dimension at most $\dim D+1$. Indeed multiplication by $u_i-\lambda$ is invertible. All other images with coefficient zero lie in $D+k u_i$. It follows from (2) that every $u_i$ has multiplication rank on $J$ at most $q(3r+2)$, and similarly for every $v_j$.

Consequently at bounded excess [Uncover, Theorem 1](Uncover.md) applied to the radical product $J\times J\to J^2$ gives a deterministic polynomial-size transported list spanning $J^2$. One may project this list to $J^2/J^3$. The argument below replaces the bounded-rank listing step for growing $r$.

## 3. A Hamming weight within additive error

Write $Q=J/J^2$, $W=J^2/J^3$ and let $\mu:Q\times Q\to W$ be multiplication. Choose subsets of each of the two bases above giving bases of $Q$. Use them independently for the two arguments. Define
$$
               Q_0=J/(J^2+(D\cap J)).
$$
In each chosen list of $\dim Q$ vectors, call one active if its image in $Q_0$ is nonzero. Group active vectors by their lines in $Q_0$. In each list
$$
          \#\text{inactive}+
               \sum_{\text{lines present}}(\text{multiplicity}-1)
                     \le 3r
$$
because the represented lines span $Q_0$. In particular at most $6r$ positions per side are inactive or in repeated groups.

For an active $u_i$ the output $w_i$ is a nonzero multiple of $u_i$ modulo $D$ by (1), and for an inactive one it belongs to $D+J^2$. The same holds on the other side. Project (1) to $A/(D+J^2)$ where $A$ is the algebra. Since the product on the left is zero there, a term from an active position has coefficient zero unless the other position is active on the same line.

Project the outputs linearly to $W$, using any extension of the quotient map on $J^2$. Every term from a singleton line present once on both sides is confined to the corresponding matched position. Add the two such terms there, obtaining a vector $b_l\in W$ per matched line $l$. The remaining terms have total rank at most
$$
                     s=19r+1 .
$$
Indeed in each list at most $6r$ exceptional positions above contribute a term each, and at most $3r$ further singletons can face repeated groups. Singletons facing no active partner contribute nothing. Include the residual $r+1$ terms. This proves a partially diagonal expression with an error of ordinary tensor rank at most $s$. No property of the lifted bases beyond (1) was used.

For $x\in W^*$ let $F(x)$ be the rank of the scalar form $x\mu$. The partial diagonal has independent row and column positions. Hence
$$
          \left|F(x)-\#\{l:x(b_l)\ne0\}\right|\le s
                     \qquad (x\in W^*).
 \tag{3}
$$
Also the $b_l$ span to codimension at most $s$ because the image span of $\mu$ is $W$. Both assertions hold for a single list, even though we need not know any of its elements.

## 4. Fourier direction recovery with bounded error in the rank formula

Consider any function with the two properties of (3). For a nontrivial additive character $\psi$ use
$$
                \widehat F(b)=\mathbb E_x F(x)\overline{\psi(x(b))}.
$$
Put $t=\lceil(2s+1)/(1-1/q)\rceil$. We claim that the span $H$ of all frequencies of magnitude at least $q^{-t}/2$ has codimension at most $s+t$.

Otherwise choose $t$ of the $b_l$ independent modulo $H$ and let $B$ be their span. Restricting $x$ to the annihilator of $B$ lowers the mean Hamming weight in (3) by at least $(1-1/q)t$. Each selected coordinate disappears and no other coordinate increases in mean. Thus the mean of $F$ drops by at least one. But the change is the sum of the nonconstant Fourier coefficients on $B$ up to sign. Since $B\cap H=0$ its magnitude is less than $1/2$, a contradiction.

Apply [Membership, Section 1](Membership.md) to $F/N$, which is bounded by one and evaluated by matrix rank. With probability at least $1-\epsilon$ across the constant number of searches we get a list containing every frequency above the threshold and no frequency of magnitude less than half the threshold. Use half the search threshold for the target and also for a second list on the source. Hence **every** comparison sends the first source list into the appropriate larger list. We do not need equality of the computed lists. The cost is $q^{O_q(r)}\operatorname{poly}(N,\log(1/\epsilon))$. Caps on list sizes and the tested source codimension can be imposed.

We can now prescribe the full map on $W$ along a stabilizer chain, using the ordinary TI oracle. First prescribe images of a basis of the listed span by trying larger-list candidates. Each remaining basis vector can first be mapped modulo the already pinned span with $q^{O_q(r+1)}$ choices, then modulo a descending flag in that span with $q$ refinements per step. All previously pinned maps on the span determine the target flag. As in [Bypass, Section 5](Bypass.md), each feasible choice can be completed greedily. In the self case count orbit sizes and complete a representative for every feasible next image with previous marks fixed. A single cross completion suffices on the comparison side. In the bounded-excess variant use Section 2 in place of the Fourier searches.

## 5. Moving from the second layer to all higher layers

We show that once a feasible map $D_2:W\to W'$ is fixed, the rest of the reduction is deterministic polynomial time. This assertion holds for every commutative split local algebra here, regardless of rank.

Let $W_j=J^j/J^{j+1}$, so $Q=W_1,W=W_2$. Let $\theta:Q^3\to W_3$ denote the symmetric triple product and put
$$
          K=\{x\in Q: \theta(x,Q,Q)=0\},\qquad U=Q/K .
$$
The product $Q\times W\to W_3$ is faithful on the $U$ input because the products in $W$ span it. If $U=0$, $W_3=0$ and there are no higher layers, so skip to Section 6.

### A commutative algebra acting on $U$

Consider the linear space of pairs of endomorphisms $a,b$ of $Q$ satisfying
$$
                        \mu(ax,y)=\mu(x,by).
 \tag{4}
$$
Both preserve $K$ by taking a third product and by symmetry. On multiplying by the third argument we may move $a$ from one position to either other position, turning it into $b$, and conversely. Moving twice and comparing with a single move shows $a=b$ on $U$. In particular these induced maps act as centroid elements of $\theta$ on $U$, meaning they can be moved between its three inputs unchanged. They commute. For example for two such elements $c,d$, start with $\theta(c d x,y,z)$ and move them to different slots to obtain $\theta(x,c y,d z)$. Starting with $\theta(d c x,y,z)$ gives the same expression. Use the zero radical on $U$. Thus the images of first components form a computable commutative unital algebra $C$ on $U$, closed under products since pairs compose with the second component reversed.

For the cross task there is some unknown isomorphism inducing $g:Q\to Q'$ and $\bar g:U\to U'$. Compute all pairs $F:Q\to Q'$ and $L:Q'\to Q$ satisfying
$$
                 \mu'(Fx,y')=D_2\mu(x,Ly').
 \tag{5}
$$
After writing $F=g a$ and $L=b g^{-1}$, this is exactly (4). The induced pairs on $U,U'$ therefore have the form
$$
                         (\bar g c,\ c\bar g^{-1}),\qquad c\in C .
 \tag{6}
$$
Both quotient maps can be computed without knowing $g$. In particular the space of first components is a free right $C$-module of rank one. Find a generator $F_0$ and its paired second map $L_0$ by linear algebra. For clarity, reduce the module modulo multiplication by the radical of $C$. On each field component of the quotient choose a nonzero vector of the reduced module, add them and lift. Its coefficient $c_0$ in (6) is a unit because all its residues are nonzero. All finite algebra steps here are polynomial for fixed $k$, also by [Residue](Residue.md). For commutative $C$ one may directly use the kernel of a sufficiently high Frobenius power for the radical and split the reduced algebra by the elements satisfying $x^q=x$, taking level sets by linear multiplication operators.

Every comparison inducing $D_2$ gives in (5) its first map on $Q$ and its inverse. On $U$ write the first map as $F_0 c$ with $c\in C^\times$. Its paired map is $c L_0$ by (6). Consequently
$$
                           c^2=(L_0 F_0)^{-1}\in C .
 \tag{7}
$$
This gives at most two possible residues in each field component, also in characteristic two. Find the roots by finite-field polynomial factorization, for example by fixed-characteristic linear algebra on the degree-two quotient algebra after removing repetitions.

### Refining the chain

Filter $U$ by powers of $\operatorname{rad} C$ acting on it. On successive quotients split into components for the field factors of the reduced algebra. Use $F_0$ to transport the filtration and components. Equation (7) gives at most two possible maps on each such component. Try them one component at a time with ordinary TI, retaining the same feasibility and stabilizer-chain procedure as before. Component marks can be imposed as images of an ordered list of vectors modulo the next filtration space. In the self tasks with $D_2$ identity take $F_0=L_0=1$. The source filtration and components are fixed throughout all self and cross completions.

After specifying the graded maps, specify the whole map on $U$. Work upwards starting with the deepest nonzero space. The image of each basis vector of a layer is known modulo the deeper space which already has a prescribed map. Refine along a full flag in the deeper space using $q$ trials per step. These again give stabilizer chains by taking the previous data fixed in the source self case.

Now for every $j\ge2$, multiplication $Q\times W_j\to W_{j+1}$ factors through $U$ in the first variable, since any representative of $K$ times $J^2$ belongs to $J^4$, and multiplication by $J^{j-2}$ gives the claim. The products span their layer. Starting at $D_2$, the known action on $U$ therefore determines every higher graded map by linear algebra. Once more refine through a flag of each deeper space, this time to determine the complete action on $J^2$. There are polynomially many marks.

Conversely the full map on $J^2$ determines all these previous data, including the map on $U$ by the faithful action of $U$ on the pair of layers $W,W_3$. Thus at the end only the prescribed map on $J^2$ has to be kept. The self chain counts the image on $J^2$ exactly, with completed representatives generating it. When completing a trial with a different $D_2$, one recomputes (5) for that task.

## 6. Finishing the algebra comparison

With $D:J^2\to J'^2$ prescribed, identify the product spaces using $D$. The unknown map on $J$ must preserve the tuple of scalar symmetric forms obtained by taking the coordinates of $xy\in J^2$, and send an ordered list of basis vectors of $J^2$ to their prescribed images. These conditions are sufficient since we extend by the unit.

Here are details on the interface to [Constructive](Constructive.md) and [Even](Even.md), avoiding any assumption that a choice of isometry of a tuple extends the marked maps. On the two objects take morphisms $(a,b,e)$ with primal and dual maps on the radical and its dual, and scalar $e$. For each form with matrix $H$ impose $H'a=bH$. Impose also $a v_i=e v'_i$ and $b^t v'_i=e v_i$ on the marks. Composition is componentwise, and the reverse adjoint is $(b^t,a^t,e)$. These linear spaces are closed under composition and adjoint. The unitary isomorphisms of augmentation $e=1$ are exactly the desired maps with $b=a^{-t}$. Hence the augmented linear category algorithms of those references apply directly, including the simultaneous refinement and lifting in even characteristic. There are no top equations or additional shears. They give exact fiber sizes and determinant witnesses on the primal space $J$. The determinant on the unit quotient is one, with fixed basis changes restored.

Apply this calculation for each completed representative, for the identity on $J^2$, and for one completed cross map when present. The lifted representatives together with the identity fiber generate the source group by projection. Only determinant images with witnesses are necessary from the identity fiber. Multiply these and the representative determinants in $k^\times$ with actual maps in parallel, then translate by the cross witness. The total count is the order on $J^2$ times the size of the identity fiber, with equal multiplicity on all attained determinants. Section 1 finishes the three-map comparison.

All feasibility tests require only ordinary TI, and their number is polynomial in the list sizes, the dimensions and $q^{O_q(r)}$. In particular the argument of Sections 5–6 shows, unconditionally, that finding and counting the induced action on the second layer by the marked comparisons above is sufficient. Equation (3) is where the ordinary rank bound is used in the logarithmic-excess algorithm.

## 7. A nearly minimal padding algebra with no determinant freedom

Now let $q>2$, and put $c=q-1$. Take a large multiple $M$ of $c$. Make a $c$-by-$M$ matrix $H$ with all columns drawn from
$$
                         e_1,\ldots,e_c,\mathbf 1
$$
with pairwise distinct multiplicities, each at least $2c+2$. For example take successive integers starting at $2c+2$ for the basis vectors and assign all remaining columns to $\mathbf1$. Put $V=\ker H$, $E=k^M$. Use the split local algebra
$$
                   B_M=k\oplus V\oplus E,\qquad
                   v v'=(v_i v'_i)_i\in E
$$
with all further radical products zero. Let $\ell_i\in V^*$ denote its coordinate functionals. The radical dimension is $d=2M-c$.

We record several properties of this algebra.

**Forms and the comparison group.** The $M$ forms $\ell_i\otimes\ell_i$ are independent, and their span has no other rank-one lines. Indeed the restriction to $V$ of a diagonal form of weight $w$ has rank at least $w-2c$, by restricting the input and output one at a time to codimension $c$. For $w\le 2c+1$ the corresponding coordinate functionals are independent on $V$, since deleting those positions still leaves a spanning set of columns of $H$. Thus in that case the rank is $w$.

The products span $E$, and the radical of the displayed bilinear product on $V$ is zero. An induced map on $V$ permutes the lines of the $\ell_i$ dually, so is the restriction of a monomial map $P$ on $k^M$ preserving $V$. We have $H P=G H$ for an invertible $G$. Each of the $c+1$ projective column types of $H$ is fixed because the multiplicities are distinct. Thus $G$ is a scalar $\alpha I$ by the last type. In particular $P$ is $\alpha$ times a permutation $\pi$ preserving types. The action induced on $E$ is $\alpha^2$ times that same permutation. Since the quotient by $V$ has determinant $\alpha^c$, the combined determinant on the two spaces is
$$
                   \operatorname{sgn}(\pi)^2\alpha^{3M-c}=1.
 \tag{8}
$$
The multiplication on these spaces need only be preserved on the associated graded algebra for this conclusion.

**Ordinary rank cost.** Write two inputs as $(a,v,e)$ and $(b,w,f)$. Given the shared scalar product $ab$, spend $2M$ scalar multiplications on
$$
                          v_i w_i,\qquad (a+v_i)(b+w_i)
$$
to obtain both $v_i w_i$ and $a w_i+b v_i$. In fact the second multiplication is needed only on $M-c$ positions forming coordinates on $V$, since the cross vector belongs to $V$. Spend $2M$ more on $a f+b e$. Hence besides the shared product the cost is at most $4M-c=2d+c$ over the base field.

**Split smoothing.** In $V^*$ take the zero point, the $M$ points $\ell_i$, and also $\rho\ell_i$ on $M-c$ positions forming a basis of $V^*$, where $\rho\ne0,1$. On these $1+d$ positions take constant one, $t$ times linear evaluations for $V$, and $t^2$ times the following columns for $E$. The $i$th column is supported at $\ell_i$ with value one and at its optional double with value $\rho^2$. These columns are independent over $k(t)$. Indeed the zero point reads the constant, and the double positions separate all the linear coefficients by $\rho^2-\rho\ne0$. The remaining entries read the $E$ coefficients. Products of linear columns give exactly the specified coordinate products. Other radical products vanish in the limit by their powers of $t$. All nonunit columns vanish at the distinguished zero point.

## 8. Attaching the padding to the hard instance

Use the local algebras $A$ constructed in [Smooth, Sections 1–2](Smooth.md), of dimension $N_0$ divisible by $c$. Form the fiber product
$$
                        \widetilde A=A\times_k B_M
$$
over their residue maps. Equivalently identify the units, take the direct sum of radicals, and make cross products of the two radicals zero. Its dimension is $N=N_0+d$, divisible by $c$. Its radical nilpotency bound is unchanged.

**Separation on the graded layers.** Write $Q_A=J_A/J_A^2$ and $W_A=J_A^2/J_A^3$. We must check that the padded summands cannot be interchanged with hard data. The first two layers for $\widetilde A$ are $Q_A\oplus V$ and $W_A\oplus E$. For $A$ recall
$$
           Q_A=kz\oplus K\oplus V_A,\qquad
           W_A=k z^2\oplus zK\oplus W'_A ,
$$
where $V_A\times V_A\to W'_A$ is the symmetric product from [Smooth, Section 1](Smooth.md). On this first layer the product into the second has zero radical. Its only rank-one scalar form line is the square of the coefficient of $z$. Indeed a nonzero cross pairing with $K$ yields rank at least two by the zero $K$-diagonal. A nonzero form on $V_A$ also has rank at least two since its two diagonal blocks are zero. The remaining possibility is the stated square. This uses $2c\ge4$ in that construction.

On $Q_A\oplus V$ scalar forms are block diagonal, so the rank-one lines give precisely the line of the $z$ coefficient and those of all $\ell_i$, recovered in the dual first layer by taking images. Among these lines the first is the only one outside the span of all the others. Indeed every $H$ column is nonzero, giving a relation involving the corresponding $\ell_i$ by taking a row combination. Therefore the span of the latter lines is intrinsic, and its annihilator identifies $Q_A$. The orthogonal space to $Q_A$ for the vector-valued product is $V$ by the zero radical on $Q_A$. Their separate image spans recover the second-layer splitting.

Consequently every induced comparison on the hard layers has exactly the restrictions used in the determinant calculation of [Smooth, Section 2](Smooth.md). All higher layers are hard layers alone and their maps are forced by the first layer. The padding contribution is one by (8). Conversely every hard comparison extends by the identity on the padding radical. With the same adapted order of bases on both sides the sets of unital comparison determinants therefore agree exactly. As $c\mid N$, multiplication by units contributes determinant one as well. This preserves the entire diagonal determinant set in [Smooth, Equation (1)](Smooth.md).

**Smoothing and rank.** The split smoothing from [Smooth, Section 3](Smooth.md) has a distinguished coordinate on which every nonunit basis column vanishes. Use the zero point of group zero, where also the coordinate $z$ is zero. Glue this coordinate to the distinguished zero point of Section 7. Extend each nonunit column by zero on the other set, and take one constant column. The resulting $N$ columns are a basis by restriction to the two groups of coordinates. Each product within either radical has no constant coefficient by evaluation at the shared point, so the limiting multiplication is precisely the fiber product, with all cross radical products zero even before specialization. The description is polynomial size and the inverse basis matrix can also be obtained by the two separate interpolations. Thus geometric border rank equals $N$ by concision.

Use schoolbook multiplication for $A$ in a basis starting with the unit. Its $N_0^2$ scalar products include the shared one. Then
$$
                   R(\widetilde A)\le N_0^2+2d+c
                      =2N-1+(N_0-1)^2+c .
$$
Choose a sufficiently large multiple $M$ of $c$ polynomial in $N_0$ with $N^\eta\ge (N_0-1)^2+c$. This proves the promised rank bound. Applying the character conjunction exactly as in [Smooth, Section 4](Smooth.md) gives both reduction equivalences. The polynomial growth depends on the fixed exponent $\eta$, which is why this padding leaves a gap to the positive result.
