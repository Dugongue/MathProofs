# A third moment for the determinant gradient and a one-third slice bound

**Research draft.** Fix a finite field $k=\mathbb F_q$ of characteristic two. Let $T$ be a uniform tensor of side $n$ and $U=\nabla D(T)$ the gradient of the mixed discriminant in [full flattening ranks](../TensorGradientRanks/Gradient.md). Let $R_n$ denote the rank of any specified flattening of $U$. Put $\lambda=2.01$.

**Theorem.** The following bounds hold.

1. $\mathbb E q^{-3R_n}=O_q(q^{-\lambda n})$.
2. For a uniform array of shape $(n-2)\times n\times n$, the probability that all its order-$(n-2)$ minors vanish is $O_q(q^{-\lambda n})$.
3. For any fixed nonzero label in any mode of $U$, write $M$ for the resulting square slice. For $0\le b\le n-3$,
   $$
         \Pr[\operatorname{rank}M\le b]\le O_q(n^2)q^{3b-\lambda n}.
   $$
   In particular **every** nonzero label in all three modes yields rank greater than $n/3$ except with probability $O_q(n^2 q^{-0.01n})$.

All assertions concern the input distribution. The simultaneous conclusion is invariant under arbitrary changes of bases. The only probability bound needed from the preceding paper is its fixed-cofactor estimate
$$
        f_N(1)=O_q(q^{-2N}),
        \tag{1}
$$
where $f_N(r)$ is the probability of vanishing of all maximal minors on $(N-r)\times N\times N$. We also use that paper's multilinear expansion and covariance of $D$ and $U$.

## 1. Contractions of a partially exposed product

Write the first-mode slices as matrices in $V\otimes W$, $\dim V=\dim W=n$. Multiply in the tensor product of the two exterior algebras. The product of $a$ slices has the order-$a$ minors as coefficients, since signs disappear. Pair with fixed volume forms to identify this product with a form $\Omega$ of bidegree $(u,u)$ on $V,W$, where $u=n-a$. Adjoining a slice is then contraction
$$
             K_\Omega(x\otimes y)=\iota_x\iota_y\Omega,
             \qquad x\in V,\quad y\in W ,
$$
extended linearly to all matrices. If $\Omega\ne0$, its rank $d$ is at least $u^2$, by taking one nonzero coefficient and testing the $u^2$ row-column pairs within it. For general bidegree $(v,w)$ the same bound is $vw$. The corresponding single-variable contraction ranks are at least $v$ and $w$ respectively.

Contract $u-1$ independent rows and $u-2$ independent columns, obtaining a form $\Psi$ of bidegree $(1,2)$. Directions are taken uniformly among ordered independent lists in each mode. A contraction in a row direction corresponds to restricting the original matrices to the row quotient by that direction, with the analogous rule for columns. This follows in bases beginning with the contracted directions, since the remaining coefficients are exactly the minors avoiding them. Thus after all these contractions the original array has shape $a\times(a+1)\times(a+2)$. For fixed independent directions it is uniform, without any conditioning on $\Omega$.

Let $R$ be the rank of $y\mapsto\iota_y\Psi$ on the remaining columns. We use three bounds.

* If $\Psi\ne0$, then $d\ge u^2-4+2R$. Indeed at any row contraction of a form $\Theta$ the image of $K_\Theta$ from that row alone is killed by further contraction in the same row. Contracting the whole image in this row gives the image of the new joint contraction map. Thus the rank drop is at least the column contraction rank of the new form, at least its column degree. Likewise for a column contraction. First reduce to $(2,2)$, losing at least $u^2-4$ by telescoping the products of degrees. The last row contraction loses at least $R$, leaving rank $R$ since in bidegree $(1,2)$ the joint contraction map is the transpose of the column contraction map.
* For any nonzero $\Psi$, $d\ge(u-1)R$. For each of the $u-1$ rows, apply $K_\Omega$ on that row times a variable column. Contract the outputs by all the other chosen rows and all chosen columns. This kills the outputs from every other chosen row, and has rank $R$ on the indicated one. Taking the direct sum of these projection tests proves the claim.
* For $\Omega\ne0$, the probability of $\Psi\ne0$ over the directions is at least $3/8$. Indeed at row degree $j$ the chance of annihilation is at most $q^{-j}$, because the next direction is nonzero uniform in the quotient and the contraction rank is at least $j$. The product of the survival bounds for rows is at least $1-\sum_{j\ge2}2^{-j}=1/2$, and that for columns at least $1-\sum_{j\ge3}2^{-j}=3/4$.

Write $M_a=\mathbb E q^{-3R_a}$, where $R_a$ refers to the gradient of an $a$-cube. Define $p_i$ as the conditional probability, given $\Psi$, that $i$ independent column directions, uniform among ordered independent lists, annihilate $\Psi$, for $i=1,2$. Then
$$
     \mathbb E p_1=f_{a+1}(1),\qquad \mathbb E p_2\le M_a .
     \tag{2}
$$
The first identity follows by column restriction. For the second take the two directions as the two extra columns of the array of shape $a\times(a+1)\times(a+2)$. There is one extra row. Omitting either extra column must leave all maximal minors zero. In particular, starting from the common $a$-cube, replacing any one row by the extra row or any one column by either extra column gives zero. Given the cube, these three independent faces therefore pay $q^{-R_Y-2R_Z}$ by cofactor expansion, where $R_Y,R_Z$ are the gradient ranks in the two modes of this cube. Hölder gives the second claim. We will use that for $R\le a-cn$ with fixed $c>0$,
$$
              p_i=(1-o(1))q^{-iR},\qquad i=1,2,
              \tag{3}
$$
uniformly. This follows by sampling nonzero independent vectors in a kernel of dimension $a+2-R$ inside dimension $a+2$.

## 2. An estimate for at least three omitted slices

We will need
$$
     f_n(3)\le O_q(q^{-2.05n})
        +3\sum_{4\le u\le2\sqrt n} q^{-u^2+4} M_{n-u}.
        \tag{4}
$$
Consider the first time the exterior product of the slices becomes zero. Just before it, write $a=n-u$ as above. Necessarily $u\ge4$ if zero has been reached by slice $n-3$. For fixed $u$ the probability contribution is $\mathbb E[{\bf1}_{\Omega\ne0}q^{-d}]$ by uniformity of the next slice. Terms with $u>2\sqrt n$ cost at most $nq^{-4n}$ in total. For the other terms, $d>2.1n$ costs at most $q^{-2.1n}$ per term.

If $d\le 0.1n$ and $\Psi\ne0$, then $R\le d/2$ and $q^{-d}\le q^{-u^2+4}q^{-2R}$. For each nonzero $\Omega$ the test $\Psi\ne0$ passes with probability at least $3/8$. Using this proportion and then (2)–(3), we bound the contribution by $(8/3)(1+o(1)) q^{-u^2+4}M_{n-u}$, at most the summand in (4). Here and below the averages in (2) are unconditional. We drop conditions after bounding the desired nonnegative quantities by the test probabilities.

For $0.1n<d\le2.1n$ use $d\ge(u-1)R\ge3R$ on the same test. Hence $R\le0.7n$ and $d-R>n/15$. Bound $q^{-d}$ by $q^{-n/15}q^{-R}$ and apply the one-direction test (2)–(3). Its cost after averaging is $O_q(q^{-2(n-u+1)})$ by (1). All these terms together are $O_q(q^{-2.05n})$ since $u\le 2\sqrt n$. This proves (4).

## 3. Three independent zero rows

Let $P_n$ be the probability that three fixed independent row combinations of a flattening of $U$ vanish. Use these as the first three by covariance. Sampling three independent uniform coefficient vectors, now allowing dependence among them, gives
$$
                        M_n\le P_n+O_q(q^{-3n}).
                        \tag{5}
$$
Indeed their chance of being dependent is $O_q(q^{-n})$. Unless all are zero, the conditional cost for any fixed dependent triple is at most $f_n(1)$ by considering just one nonzero vector.

Expose the remaining $n-3$ slices with product $P$, and denote the three fresh slices by $B_1,B_2,B_3$. The event for $P_n$ is exactly
$$
                     P B_i B_j=0\quad(i\ne j).
$$
Products here and below use the exterior multiplication. Split according as all three $PB_i$ vanish or some does not.

### At least one nonzero extension

The three equations are invariant under every invertible mixing of $B_1,B_2,B_3$ because each slice squares to zero. If some extension is nonzero, after uniform mixing the first is nonzero with probability at least $1-q^{-1}$. Keep only the two equations involving $B_1$. In the notation of §1 applied to $PB_1$ with $u=2$, the cost of this case is at most
$$
              (1-q^{-1})^{-1}\mathbb E[{\bf1}_{\Omega\ne0}q^{-2d}].
              \tag{6}
$$
For $d>0.1n$, use $q^{-2d}\le q^{-0.1n}q^{-d}$ and $\mathbb E q^{-d}=f_n(1)$. For smaller positive $d$, the rank $d$ is even because $K_\Omega$ is an alternating bilinear form on the slice space. Indeed $\Omega$ has bidegree $(2,2)$, its pairing is symmetric and each elementary matrix has self-pairing zero. Thus $d=4$ or $d\ge6$.

For $d\ge6$ we have $q^{-2d}\le q^{-6}q^{-2R}$ for **every** choice of the row direction $x$ giving $\Psi=\iota_x\Omega$, even if $\Psi=0$, by $d\ge2R$. For $d=4$ we claim $\iota_x\Omega=0$ for a fraction at least $(1-o(1))q^{-2}$ of nonzero directions. This suffices since $q^{-8}\le(1+o(1))q^{-6}\mathbb E_x p_2$ then. Together with (2)–(3), summing these disjoint rank cases gives
$$
       \mathbb E[{\bf1}_{\Omega\ne0}q^{-2d}]
          \le(1+o(1))q^{-6}M_{n-2}+O_q(q^{-2.1n}).
          \tag{7}
$$

To prove the rank-four claim choose a nonzero coefficient on two rows $e_1,e_2$ and two columns $f_1,f_2$. The four elementary matrices in this rectangle already give a nondegenerate restriction of $K_\Omega$, so they test its radical. Impose on $x$ the two equations $\Omega(x,e_i;f_1,f_2)=0$ for $i=1,2$. Then $x\otimes f_j$ is in the radical for both $j=1,2$, by testing on the rectangle. For any column $y$, the pairing of $x\otimes y$ with $e_i\otimes f_j$ equals the pairing of $x\otimes f_j$ with $e_i\otimes y$, hence vanishes. Thus $x\otimes y$ is in the radical for all $y$, proving the claim.

### Three zero extensions

If $P=0$, charge $f_n(3)$. Otherwise use §1 with $u=3$, so $d\ge9$. The cost for all three independent slices is $q^{-3d}$. For $d\le0.1n$ this is at most $q^{-18}q^{-2R}$ for every choice of directions, because $2R\le d$. Apply (2)–(3). For $d>0.1n$, bound it by $q^{-0.2n}q^{-d}$. Here $\mathbb E q^{-d}=f_n(2)$ and $f_n(2)\le f_{n-1}(1)$ by restricting rows and columns. The total charge is
$$
            f_n(3)+(1+o(1))q^{-18}M_{n-3}+O_q(q^{-2.2n}).
            \tag{8}
$$

### Summation

Combine (4)–(8). Substitution of $M_j\le C_q q^{-\lambda j}$ at smaller dimensions gives a coefficient of $C_q q^{-\lambda n}$ at most
$$
         (1+o(1))\left(\frac{q^{-6+2\lambda}}{1-q^{-1}}
                  +q^{-18+3\lambda}\right)
             +3\sum_{u\ge4}q^{-u^2+4+\lambda u}.
$$
This is below $0.8$ for all large $n$. Indeed the worst field is $q=2$, the first two terms without $o(1)$ total less than $0.52$, and the series starts at $3\cdot2^{-3.96}$ with successive ratios at most $2^{-6}$. The additive $O_q(q^{-2.05n})$ loss fits the remaining margin by increasing $C_q$, also covering bounded dimensions. This proves assertion 1.

For assertion 2 expose a cube of side $n-2$ inside the rectangle. Vanishing requires the gradient tests on two extra row and two extra column faces. By Cauchy–Schwarz their average cost is at most $\mathbb E q^{-4R_{n-2}}\le M_{n-2}$.

## 4. Three rows within one slice

By covariance take the prescribed slice of $U$ to be the first, and test whether three prescribed independent row combinations vanish by using its first three rows. The slice consists of maximal minors of a random $(n-1)\times n\times n$ array. Treat its middle mode as the list of slices of size $(n-1)\times n$. Expose $n-3$ of these with product $P$. The remaining three, denoted by $B_i$, are independent uniform slices. Write $\Theta(B,C)$ for the list of $n$ maximal minors given by $PBC$, omitting one column at a time. The event that the three rows vanish is
$$
                    \Theta(B_i,B_j)=0\quad(i\ne j).
$$

Use character orthogonality over $k$. The probability is $q^{-3n}$ times the sum, over triples of coefficient vectors $z_i\in k^n$, of the expectations of a fixed nontrivial additive character applied to
$$
    Q(B_1,B_2,B_3)=
        z_1\cdot\Theta(B_2,B_3)+
        z_2\cdot\Theta(B_3,B_1)+
        z_3\cdot\Theta(B_1,B_2).
        \tag{9}
$$
Conditional on $P$, the absolute expectation is at most $q^{-d_Q/2}$, where $d_Q$ is the rank of the polar bilinear form of $Q$. Indeed square the absolute mean and average the translated difference over a uniform translation. Orthogonality in the original variable kills every translation outside the radical.

For any nonzero $z_i$, its term alone gives a lower bound $2d_i$ for $d_Q$ by restricting to those two matrix variables, where $d_i$ is the bilinear rank of $z_i\cdot\Theta$. By a column basis change this scalar form omits one column, up to a nonzero factor. Its average $q^{-d_i}$ is $f_{n-1}(1)$, since contracting by one fresh matrix after the omission leaves all order-$(n-2)$ minors on an $(n-2)\times(n-1)\times(n-1)$ array. The nonzero dependent triples number $O_q(q^{2n})$, so they contribute $O_q(q^{-3n})$ after normalization. The zero triple contributes $q^{-3n}$.

### Independent Fourier labels

Take the three omitted columns to be $1,2,3$ by a change of column basis. Indeed $PBC$ is identified with a covector times a volume form on the column space, so independent tests can be changed to the three coordinate tests up to a common nonzero factor. Set $a=n-3$. On deleting all three columns from the exposed array, the remaining shape is $a\times(a+2)\times a$. Let $C$ be the alternating matrix of size $a+2$ whose off-diagonal entries are its maximal minors, indexed by the two omitted rows. Put $r=\operatorname{rank}C$.

Restrict each variable $B_i$ to its first three columns and denote those column vectors by $b_{ij}$. The first term of (9) on this restriction is
$$
            b_{22}^{\mathsf T} C b_{33}
                  + b_{23}^{\mathsf T} C b_{32}
$$
up to the common scalar, with cyclic formulas for the two other terms. Indeed both variable columns are used and all exposed entries in that minor must come from the remaining $a$ columns. The six off-diagonal vectors form three separate pairs with polar rank $2r$ each. The three diagonal vectors give a block with polar matrix the tensor product of $C$ with the three-by-three zero-diagonal, all-ones-off-diagonal matrix of rank two. Thus $d_Q\ge8r$.

When $r>0.6n$ this bound alone suffices. Otherwise choose two uniform independent row directions in the kernel of $C$, meaning uniform among ordered independent pairs there. Delete them by quotienting the row space. Retain all exposed columns except column 1, so the resulting array has shape $a\times a\times(a+2)$. Let $E$ be its alternating matrix of maximal minors indexed by pairs of omitted columns, and $s=\operatorname{rank}E$. We have $d_Q\ge4s$. To see this, set $B_1=0$ and allow $B_2,B_3$ to be supported just on the two selected rows, in bases beginning with those directions. In the first term of (9) the two rows of $B_2$ pair with the opposite rows of $B_3$ through $E$, giving polar rank $4s$.

For fixed values of $r,s$ in the ranges $r\le0.6n$, $s\le0.9n$ we claim
$$
                   \Pr[r,s]\le O_q(1)q^{2r+s}M_a.
                   \tag{10}
$$
The probability includes the random kernel pair. First sample two uniform independent row directions in the full space, without conditioning on the kernel. At rank $r$ the probability of both lying in the kernel is at least a constant times $q^{-2r}$ by the product formula. Conditional on this success they are the required uniform kernel pair. Similarly a fresh uniform nonzero column direction in the space for $E$ hits its kernel with probability at least a constant times $q^{-s}$.

We bound the cost of these three kernel tests without conditioning on the ranks. Use bases beginning with the two tested row directions and expose the cube of side $a$ on the remaining rows and the columns outside $1,2,3$. The two row directions in the kernel of $C$ require the independent extra rows to satisfy two gradient tests on this cube. Their conditional cost is at most $q^{-2R_0}$ for the corresponding gradient rank $R_0$.

The column test on $E$ uses none of those two extra rows. Quotient by the tested column direction $y$, leaving $a+1$ columns on the retained rows. To organize the exposure, work in the dual of the $(a+2)$-dimensional column space. Let $H$ be the span of the $a$ coordinate functionals reading the original cube and let $J$ be the annihilator of $y$. Choose an $(a+1)$-space $H'$ containing $H$ and different from $J$. Expose the columns given by a basis of $H'$. This determines the original cube and also a second uniform cube using a basis of the $a$-space $J\cap H'$. Call its column gradient rank $R_1$. A last functional in $J\setminus H'$ gives an independent uniform column. The test $\iota_y E=0$ says that all maximal minors on the quotient vanish. In particular this last column must satisfy the gradient test on the second cube. Both $R_0$ and $R_1$ are measurable before the last test, so the joint cost is at most
$$
                \mathbb E q^{-2R_0-R_1}\le M_a
$$
by Hölder. This proves (10).

For $s>0.9n$ the row kernel tests alone give $\Pr[r,s]\le O_q(1)q^{2r-2a}$. Indeed two independent row tests have probability at most $\mathbb E q^{-2R_0}=O_q(q^{-2a})$. To see the latter inequality directly, sample two independent uniform coefficient vectors. Unless both vanish, a fixed nonzero test costs $f_a(1)$ by (1), and the chance of both vanishing is $q^{-2a}$.

The conditional character bound is at most $q^{-\max(4r,2s)}$ for every auxiliary choice. Since $\max(4r,2s)\ge2r+s$, (10) bounds the contribution at fixed $r,s$ by $O_q(M_a)$. For $s>0.9n$ and $r\le0.6n$ the cost at fixed $r,s$ is $O_q(q^{2r-2a-2s})=O_q(q^{-2.6n})$. The range $r>0.6n$ costs at most $q^{-2.4n}$ without any tests. Summing, every independent Fourier triple has absolute average at most $O_q(n^2 q^{-\lambda n})$. The normalization in (9) cancels the number of triples.

Finally, rank at most $b\le n-3$ gives at least a constant times $q^{3(n-b)}$ ordered independent triples in the left kernel of $M$. The expected number is at most $q^{3n}O_q(n^2q^{-\lambda n})$ by the preceding calculation. Markov gives assertion 3, and the simultaneous result follows by a union bound over the three modes and all nonzero labels. $\square$
