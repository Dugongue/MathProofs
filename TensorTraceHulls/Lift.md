# Lifting an inverse trace contraction through a nonzero radical

**Research draft.** Fix $k=\mathbb F_q$. Use the normalized pencil model of [the product trace-hull estimate](Product.md). Thus $S\subseteq V=M_n(k)$ is spanned by $I$ and $n-1$ independent uniform draws, $H=S\cap S^\perp$ for $\operatorname{tr}(XY)$, and $h=\dim H$. For any section of the quotient $S/H$, lift a basis to matrices $U_i\in S$. Form
$$
         C=\sum_{i,j}(G^{-1})_{ij}U_i U_j,\qquad
                       G_{ij}=\operatorname{tr}(U_i U_j).
$$
The Gram matrix is nonsingular on the quotient. Introduce the intrinsic subspace
$$
 E=\langle AB+BA,\ A^2:A\in H,\ B\in S\rangle,\qquad
                   J=E\cap E^\perp .
$$
The affine space $C+E$ is intrinsic. Changing the quotient basis leaves the contraction unchanged if the section is fixed. Replacing $U_i$ by $U_i+A_i$ with $A_i\in H$ adds a sum of the displayed generators by symmetry of $G^{-1}$. This includes the square terms in characteristic two. All spaces and the coset transform by conjugation.

Use this rule to obtain matrices at a marked point.

* If $J=0$, take the unique element of $(C+E)\cap E^\perp$ by solving with the nondegenerate trace pairing on $E$.
* Otherwise take the nonzero elements of $J$.

**Theorem.** Fix a positive integer $D$. There are constants $\epsilon,c>0$ depending at most on $q,D$. For $8\le h\le 2\sqrt n$ and $1\le t\le\min(h/8,\epsilon n/h)$, the probability of the joint event
$$
       \dim H=h,\quad I\notin H,\quad
       \big(\dim J\ge t\ \text{or some matrix supplied by the rule
                   has minimal polynomial degree at most }D\big)
$$
is at most
$$
           64q^{-h(h-1)/2}
                \left(q^{-t(t-1)/2}+q^{-c h n}\right)+q^{-c n^2}.
              \tag{1}
$$
In particular $D=1$ excludes scalar matrices. Outside the displayed failure on the indicated hull stratum this produces a nonempty equivariant list of fewer than $q^t$ nonscalar matrices in polynomial space and time $q^t\operatorname{poly}_q(n)$, with polynomial cost to test the cutoff. The estimate is unconditional on that stratum's occurrence, for a single fixed invertible mark. It does not bound the probability of all marks working together or assert that these matrices generate the full algebra.

## 1. Uniform word properties

Adapt coordinates to a prescribed candidate $h$-space disjoint from $kI$ as in [the product estimate, §4](Product.md). Write $A_1,\ldots,A_h$ for its basis and $Y_1,\ldots,Y_l$ for the remaining draws, $l=n-1-h$. Before imposing conditions these are independent uniform matrices. Use the two properties in §1 of that paper for the $A_a$.

We also use the following strengthening of the short word argument there. For a specified noncommutative polynomial of bounded degree $j\ge1$ with a nonzero coefficient in degree $j$, its value on independent uniform matrices has rank at least $\kappa_j n$ except with probability $q^{-\Omega_j(n^2)}$, for a constant $\kappa_j>0$. Use the same $j$ increments on a chain of $j+1$ disjoint coordinate blocks of size $u=\lfloor n/(j+1)\rfloor$. If all $2^j$ corner matrices have rank below $\kappa_j n$, the mixed difference has rank at most $2^j\kappa_j n$. Its indicated block is the product of $j$ independent uniform increments times a nonzero scalar. For $2^j\kappa_j n<u/2$, at least one increment would have corank at least $u/(2j)$, which has probability $q^{-\Omega_j(n^2)}$. The corner inequality proves the assertion, also allowing a constant term.

Consequently every nonzero word combination $X=\sum_{a,b}\lambda_{ab} A_a A_b$ has largest geometric eigenspace of dimension at most $(1-\kappa)n$ for an absolute $\kappa>0$, with failure $q^{-\Omega(n^2)}$. Apply the bound to $X-\alpha I$ for all $q$ ground scalars and all nonzero arrays. An eigenspace larger than half the space would have rational eigenvalue by Frobenius.

Under these properties, every nonzero array $\Lambda=(\lambda_{ab})$ yields a map of rank $\Omega(n^2)$ on $V$ by the formula
$$
    Y\longmapsto
       \sum_{a,b}\lambda_{ab}
        \left(A_a A_b Y + Y A_b A_a + A_a Y A_b + A_b Y A_a\right).
           \tag{2}
$$
If $\Lambda+\Lambda^{\mathsf t}\ne0$, restrict to the disjoint input and output blocks used in [the product estimate, §1](Product.md). The first two terms disappear. The uniform rank proof there on the restricted blocks gives the claim simultaneously for every such array, outside probability $q^{-\Omega(n^2)}$. Otherwise the map is $Y\mapsto XY-YX$. Triangularizing the right multiplication factor over an algebraic closure and solving in successive columns gives kernel dimension at most $(1-\kappa)n^2$. This covers symmetric arrays with nonzero diagonal in characteristic two as well.

## 2. The mixed linear observations

Fix the $A_a$ satisfying the properties above and spanning $H$ orthogonal to $H$ and to $I$. Now draw the $Y_i$ independently uniformly in $H^\perp$. Use the following spanning list for $E$. The fixed part $\mathcal B$ contains
$$
     A_a^2,\qquad A_a A_b+A_b A_a\quad(a<b),
$$
and also the single letters $A_a$ in odd characteristic only. The varying part $\mathcal W$ consists of $A_a Y_i+Y_i A_a$. Write $B$ for the span of the fixed part of size $b\le h(h+3)/2$, which is independent by §1. The coefficient space of the varying part is $W=H^{\oplus l}$ of dimension $m=hl$. Write the Gram matrix as
$$
                   \begin{pmatrix}G_0&L\\ L^{\mathsf t}&G_1\end{pmatrix}.
$$
Here $L$ represents the mixed pairings $B\times W$. In characteristic two $G_1$ is alternating, since the matrices in $\mathcal W$ have zero trace.

The mixed pairings in a single seed $Y_i$ have exactly the linear relations given by the kernel $K$ of
$$
            B\otimes H\longrightarrow V/H,\qquad
                    Z\otimes A\longmapsto ZA+AZ\bmod H.
$$
Indeed this is their trace normal modulo the annihilator of $H^\perp$. By the independence of short words the kernel is computed in the free word space. For the single letters it is the space of skew-symmetric coefficient arrays in odd characteristic. For the quadratic words represent an input by a tensor $z_{abc}$ symmetric in the first two indices. The condition is $z_{abc}+z_{bca}=0$. In odd characteristic three cyclic rotations force zero. In characteristic two the condition is full symmetry. Thus for any $a$-space $U\subseteq B$ one has
$$
                    \dim\big(K\cap(U\otimes H)\big)\le 2a^2 .
                    \tag{3}
$$
Indeed choose $a$ coefficient positions determining an element of $U$. At most $2a$ letter indices occur among those positions. A kernel element is determined by its slices in the last factor at those indices. If those slices vanish, skew-symmetry or full symmetry makes every chosen coefficient position vanish in every slice, as required.

Let $P\subseteq W$ have dimension $t$. The dimension of the relations among the $bt$ observations $L|_{B\times P}$ is denoted $\nu(P)$. Write $\pi_i$ for projection to the $i$th copy of $H$. Independence of the seeds gives
$$
   \nu(P)=\dim\{z\in B\otimes P:
                    (1\otimes\pi_i)z\in K\text{ for all }i\}.
$$
For $P$ uniform among $t$-spaces with $t\le h/8$,
$$
                         \mathbb E_P q^{\nu(P)}\le 2
                         \tag{4}
$$
for all sufficiently large $n$. To prove this, sample a basis by drawing $t$ independent uniform vectors of $W$ and conditioning on their linear independence, a conditioning of cost at most four. In these basis coordinates count the nonzero coefficients $z$ by their rank $a$ as $b$ by $t$ arrays, at most $q^{a(b+t)}$ by factorization. Before conditioning, each projected array is independent uniform in $U\otimes H$ for the fixed $a$-dimensional image $U$ of the coefficient array. By (3) the membership cost is at most $q^{-l(ah-2a^2)}$ jointly. Thus the expectation in excess of one is at most
$$
                  4\sum_{a=1}^t q^{a(b+t)-la(h-2a)}
                        =q^{-\Omega(h n)} .
$$

## 3. Tail for the lifted space

The small-observation argument of [the product estimate, §2](Product.md) applies to $(L,G_1)$ with $L$ uniform in its actual linear range and $G_1$ independently uniform symmetric, alternating in characteristic two. More precisely any prescribed values of $s\le\epsilon_1 n^2$ independent linear observations in this model have probability at most $2q^{-s}$ for the real matrices, for some constant $\epsilon_1>0$. To check this, a nonzero pure linear frequency has zero mean by independence in the model. A frequency using a quadratic coefficient gives a nonzero seed block (2) in the polar matrix, with symmetric polarization in a diagonal seed block as in the cited proof. The restriction to $H^\perp$ costs at most $2h$ in rank, leaving $\Omega(n^2)$. The quadratic character sum bound and summation over frequencies give the claim.

A Gram kernel vector confined to $B$ costs at most $q^{b-l(h-2)}$ in probability by (3) for $a=1$ and a union over nonzero vectors. Otherwise every kernel $t$-space projects injectively onto a $t$-space $P$ in $W$. For a fixed $P$ there are $q^{bt}$ graphs into $B$. Requiring one such graph to be in the kernel prescribes $L|_{B\times P}$, imposing $bt-\nu(P)$ independent conditions if consistent. The remaining equations prescribe $G_1$ on $P$ once $L$ is fixed, giving at least $mt-t(t+1)/2$ additional independent conditions by the free first columns in a basis beginning with $P$. Choose $\epsilon$ such that $(b+m)t\le\epsilon_1 n^2$. Summing the observation estimate over graphs and over the at most $4 q^{t(m-t)}$ choices for $P$, using (4), gives
$$
                   \Pr[\dim J\ge t]\le
                   q^{b-l(h-2)}+16q^{-t(t-1)/2}
$$
in this conditional model. As in the product proof, list dependence is harmless since the actual radical dimension is bounded by the Gram nullity.

Finally the probability of the prescribed first hull contributes at most $4q^{-h(h-1)/2}$ after summing over its coefficient spaces, by [the conditioning argument, §4](Product.md). The uniformly exceptional events of §1 survive the sum over $q^{O(hn)}$ possibilities. Since $h\ge8$ and $h=O(\sqrt n)$, $b-l(h-2)\le-\Omega(hn)$. This proves the nullity part of (1).

## 4. Avoiding matrices of small degree

First consider nonzero elements of $E$. For fixed original coefficient choices the list in §2 consists of word combinations of degree at most two in the unrestricted uniform matrices $A_a,Y_i$. Its nonzero formal linear combinations $Z$ have positive degree. For every monic polynomial $p$ of positive degree at most $D$, $p(Z)$ is a nonzero formal polynomial of positive degree at most $2D$. Indeed the leading word of its top power in degree-lexicographic order has nonzero coefficient. The corner argument of §1 excludes its vanishing with failure probability $q^{-\Omega_D(n^2)}$. Sum over the $q^{O(hn+D)}$ coefficient-space choices, linear combinations and polynomials. This proves the required bound for $E$, without conditioning on the hull equations.

For $C+E$ choose the quotient basis lifted to $I,Y_1,\dots,Y_l$, which is possible on the prescribed hull event. Fix the $A_a$ and a numerical invertible Gram matrix $G$ of these lifts. Every element of $C+E$ with specified correction coefficients is
$$
                Z=\sum_{i,j=1}^l M_{ij}Y_iY_j+
                        \text{affine linear terms in the }Y_i ,
$$
where $M$ is the lower principal block of $G^{-1}$ and has rank at least $l-1$. For any specified value of $Z$, the [joint Gram and contraction estimate, §2](../TensorSearchAndDeterminants/AverageRecovery.md), applied to the unrestricted uniform $Y_i$, bounds the joint probability of the given $G$ and $Z$ by
$$
                    2q^{-l-g(l)-n^2+1},\qquad
      g(l)=\binom l2+\mathbf 1_{\operatorname{char} k\ne2}\,l .
$$
The stated proof there uses $l=n-O(1)$, and works here with $l=n-O(\sqrt n)$ as follows. There are $l$ linear trace data against $I$. The polar rank bounds for a matrix frequency of eigenspace defect $a$ and shifted scalar-frequency rank $u$ become $(l-1)na$ and, for $a<n/2$, $(n-a)^2u$, using a nonsingular minor of $M$. For $a\ge n/2$ the first bound still has cubic order. For smaller defect the error before the linear frequencies is bounded by
$$
   \sum_{a+u>0,\ a<n/2}
       q^{1+2na+2lu-((l-1)na+(n-a)^2u)/4}=q^{-\Omega(n^2)} .
$$
Thus the $q^l$ linear frequency loss is harmless and the same at most $q$ exceptional scalar frequencies suffice.

There are at most $q^{l+g(l)}$ possible $G$, since in characteristic two the traces determine the diagonal. The fraction of matrices $Z$ with minimal polynomial degree at most $D$ is $q^{-\Omega_D(n^2)}$. Indeed successively start a fresh vector outside the exposed invariant span, applying the uniform matrix until a dependence modulo that span or until $D$ applications. On the low-degree event a dependence occurs in each of $\lfloor n/(2D)\rfloor$ trials. At a fresh application the image is uniform, so in each trial the conditional cost of dependence is at most $Dq^{-n/2}$, since the total explored span has dimension at most $n/2$. Multiplication proves the fraction bound.

Summing the joint estimate over these values and Gram matrices, then over $q^{O(hn)}$ correction and coefficient-space choices, still costs only $q^{-\Omega_D(n^2)}$. Dropping the unused hull equations has only enlarged the probability. This proves (1). $\square$
