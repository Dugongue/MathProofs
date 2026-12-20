# The full contraction law of the rectangular alternating tensor

For $m\ge d\ge3$, let $A_{d,m}$ be the sum of all $d$-column determinants of a $d\times m$ matrix, with columns in increasing order. In characteristic two this is exactly the rectangular permanent, or the distinctness tensor with coefficient one on injective tuples. Put $t=\lfloor(m-d)/2\rfloor$.

**Theorem.** In every characteristic,

$$
\operatorname{GR}(A_{d,m})=\min(3,2t+2).
$$

Here geometric rank is the codimension over the algebraic closure of the locus where contracting all but the last row gives zero. Over $\mathbb F_Q$, the bias, meaning the probability of that zero contraction for independent uniform rows, is

$$
1-
\prod_{j=1}^{\lfloor(d-1)/2\rfloor}(1-Q^{-(2j+1)})
\prod_{j=t+1}^{t+\lfloor d/2\rfloor}(1-Q^{-2j}).
$$

The analytic rank is the negative base-$Q$ logarithm of this expression. We also determine the bias and geometric rank after arbitrary partial contractions and give the exact distribution of the resulting types. In particular every contraction leaving two modes has matrix rank in $\{0,2,2t+2\}$.

For background on the two notions of rank see [Kopparty, Moshkovitz and Zuiddam](https://discreteanalysisjournal.com/article/73322-geometric-rank-of-tensors-and-subrank-of-matrix-multiplication) and [Ganz](https://hexagonmath.org/2612.04195).

## Symplectic model

On a space of dimension $M$ take the alternating form having every strictly upper triangular entry one. Its Pfaffian on every even principal submatrix is one by expansion along the first row and induction, using the alternating sum of an odd number of ones. Thus its rank is $2\lfloor M/2\rfloor$. Quotient by its radical to get a symplectic space $V$ of that dimension.

For even $d$, take $M=m$. For vectors $v_i$ in $V$ put

$$
\Omega_d(v_1,\ldots,v_d)=\operatorname{Pf}((\langle v_i,v_j\rangle)_{i,j}).
$$

The pullback to the original space equals $A_{d,m}$ by alternation, multilinearity and evaluation on basis vectors. For odd $d$, take $M=m+1$ and use $\Omega_{d+1}$ with the first basis vector fixed in the first slot. On the remaining coordinates the same basis test gives $A_{d,m}$. Allowing the other vectors to range over the entire space gives the same form with redundant coordinates by alternation. Redundant coordinates preserve geometric rank and bias by surjectivity and equal fibre sizes.

Thus in both cases start with an even order $D=2h$, ambient symplectic dimension $N=D+2t$, and $k$ fixed vectors, including the extra fixed nonzero vector in odd order. Let $l=D-k\ge2$ be the remaining order.

## Arbitrary contractions

Dependent fixed vectors give zero. Otherwise let their span have restricted symplectic rank $2r$ and radical dimension $s=k-2r$. Split off the $r$ nondegenerate planes in that span. In their orthogonal complement extend a basis of the radical to $s$ hyperbolic pairs, leaving a symplectic space of dimension $N'=N-2r-2s$. This follows by successively choosing a dual vector to a nonzero isotropic vector and taking the orthogonal complement of the resulting plane.

Put $b=l-s$. If $b<0$ the contraction is zero since the $s$ radical vectors must pair with distinct remaining vectors. Otherwise $b$ is even and $N'=b+2t$. Up to a nonzero scalar and redundant coordinates, the contraction is the alternating product of an $s$-dimensional volume and $\Omega_b$ on the remaining symplectic space. Concretely each input has a projection to the $s$ coordinates dual to the radical and another to the $N'$ coordinates. If the first projections have rank below $s$ the value is zero. If they span, use invertible row operations to put them in the form of an identity matrix followed by $b$ zero rows. The value in these coordinates is, up to sign, $\Omega_b$ on the last $b$ symplectic projections. Indeed components in the already fixed span can be subtracted, and every radical vector must pair with its own pivot. Use $\Omega_0=1$.

Over $\mathbb F_Q$ the probability of a nonzero value is therefore

$$
P_{l,s}=
\prod_{j=b+1}^{l}(1-Q^{-j})
\prod_{j=1}^{b/2}(1-Q^{-(2j-1)})
\prod_{j=t+1}^{t+b/2}(1-Q^{-2j}).
$$

The first factor is the full-rank probability for the $l\times s$ projection matrix. Conditional on it, the row operations depend only on that matrix, leaving independent uniform symplectic projections. The other factors are the probability that $b$ such vectors span a nondegenerate $b$-space and form a basis. Explicitly the count before division by $Q^{bN'}$ is

$$
\frac{|\mathrm{Sp}_{N'}|}{|\mathrm{Sp}_b|\,|\mathrm{Sp}_{N'-b}|}
|\mathrm{GL}_b|.
$$

Indeed any symplectic basis of a nondegenerate subspace extends by an independent symplectic basis of its complement. The order $|\mathrm{Sp}_{2u}|=\prod_{j=1}^u(Q^{2j}-1)Q^{2j-1}$ follows by choosing the first vector nonzero, its pair with pairing one, then recursing in the complement. Substitution with $|\mathrm{GL}_b|=\prod_{i=0}^{b-1}(Q^b-Q^i)$ gives the formula.

For every nonzero contraction the bias is $1-P_{l,s}/(1-Q^{-1})$, by evaluating the last row of a nonzero linear functional. Taking $k=0$ for even order or $k=s=1$ for odd order gives the stated bias.

## Geometric ranks of the contractions

In the nonzero case the answer is

$$
\begin{cases}
2 & b=0,\\
2t+2 & l=b=2,\\
\min(3,2t+2) & b\ge2,\ l\ge3.
\end{cases}
$$

First consider $\Omega_b$ alone for even $b\ge2$. For $b=2$ its matrix rank is $2t+2$. For $b\ge4$, dependence of the $b-1$ input vectors has codimension $2t+2$ by the dimension formula for matrices of fixed rank. For independent inputs the last contraction vanishes exactly when the restricted form on their span has radical of dimension at least three. Indeed an odd-dimensional space has odd radical dimension, and only one radical direction can be paired with the last vector.

On independent tuples the map to alternating Gram matrices has surjective differential. Independent vectors give independent pairing functionals, so one can prescribe all strictly upper entries of a variation by choosing the variations of individual vectors with the opposite triangular entries of the pairing variations zero. Thus the map is smooth. Alternating matrices of odd size $b-1$ with radical dimension at least three have codimension three, since prescribing radical dimension $a$ costs $\binom a2$ by choosing its subspace and a nondegenerate form on the quotient. Radical dimension three is realizable when $2t\ge2$, by using $(b-4)/2$ symplectic planes and three more independent isotropic directions. This gives $\min(3,2t+2)$.

Now allow $s>0$. For $b=0$ we have the determinant on $l$ inputs, whose last contraction vanishes when the first $l-1$ projections are dependent, in codimension two. Suppose $b\ge2$. On the open set where the first $l-1$ volume projections span the $s$-space, row elimination as above gives precisely the zero-contraction condition for $\Omega_b$ on $b-1$ symplectic projections. Such operations can be made regularly on pivot charts. When those volume projections have rank $s-1$, the rank condition already costs $b$ dimensions. The last vector can complete the pivots. Vanishing of the contraction then requires exactly the additional equation that $\Omega_b$ vanish on the $b$ remaining symplectic projections among the first $l-1$ inputs. This nonzero homogeneous equation costs one dimension. Lower projection ranks, if possible, cost at least $2(b+1)$ dimensions by the matrix rank formula. Taking the minimum gives the three cases above. In particular this proves the stated geometric rank without a finite-field limiting argument.

## Distribution of partial contractions

For $k$ independent uniform draws in $V$ (independent as random variables), the probability of linear independence with given radical dimension $s$ and $2r=k-s$ is

$$
Q^{-Nk}|\mathrm{GL}_k|
\left(\prod_{i=0}^{s-1}\frac{Q^{N-i}-Q^i}{Q^s-Q^i}\right)
\frac{|\mathrm{Sp}_{N-2s}|}
{|\mathrm{Sp}_{2r}|\,|\mathrm{Sp}_{N-2s-2r}|}.
$$

Use only $0\le s\le N/2$, $r\ge0$ integral and $2r\le N-2s$, with all other cases zero. The product counts totally isotropic $s$-spaces by taking each next vector orthogonal to its predecessors and outside their span, then dividing by the number of bases. In the symplectic quotient of the orthogonal complement by this radical, choose a nondegenerate $2r$-space as before. Its inverse image is exactly the required $k$-space. Ordering a basis yields the count.

For odd original order one of the $k$ vectors is already fixed and nonzero. Divide the displayed probabilities by $1-Q^{-N}$, since the symplectic group is transitive on nonzero vectors and independence requires the first vector to be nonzero. As above the additional unused coordinate has no effect. Dependent draws and all types with $s>l$ give zero. This completes the law. $\square$
