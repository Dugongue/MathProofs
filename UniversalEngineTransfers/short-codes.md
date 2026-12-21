# Preserving every optimal short code while changing the next block length

All graphs below are finite, simple and nonempty. Write $GX$ for the strong product, $X^j$ for its powers, $X\vee Z$ for the complete join, and $X[E_N]$ for the graph obtained by replacing each vertex by $N$ independent twins. Let $\alpha$, $\Theta$ and $\kappa$ denote independence number, Shannon capacity and fractional packing number. Thus

$$
\Theta(X)=\sup_{j\ge1}\alpha(X^j)^{1/j},
\qquad
\kappa(X)=\max\Big\{\sum_x p_x:p\ge0,\ \sum_{x\in C}p_x\le1\text{ for each clique }C\Big\}.
$$

We compare two mechanisms. One changes capacity by an arbitrarily large factor at a prescribed next block length. The other preserves finitely many exact capacity comparisons while changing fractional packing by a prescribed rational factor. Both preserve the entire collection of optimal codes of bounded block length, even with arbitrary auxiliary channels up to a given size.

## The two extensions

**Theorem 1.** Fix any $X$, positive integers $s,k$ and real $R>1$. There are graphs $U=X[E_N]$ and $Y=U\vee Z$ for which every graph $A$ on at most $s$ vertices has the following properties.

* For every $1\le j\le k$, the maximum independent sets of $AY^j$ are precisely those of $AU^j$ under the natural inclusion.
* At $j=k+1$,
$$
\alpha(AY^j)^{1/j}>R\alpha(AU^j)^{1/j}.
$$
* The capacity satisfies $\Theta(AY)>R\Theta(AU)$.

**Theorem 2.** Fix $X,s,k$ as above and any rational $z>\kappa(X)$. There are graphs $U=X[E_N]$ and $Y=U\vee Z$ with the same first property, with $\kappa(Y)=Nz$ and $\kappa(U)=N\kappa(X)$. In addition we can prescribe any finite list of pairs $(A,j)$ with $j\ge1$ for which

$$
\Theta(AY^j)=\Theta(AU^j).
$$

The list may include all $A$ up to a fixed order and all $j$ up to any fixed bound.

## A weighted selection argument

For a graph $B$ with positive integer multiplicities $d_b$ let $B[d]$ replace each vertex by that many independent twins. Then

$$
\alpha(A B[d]^j)
=\max_{C\text{ independent in }A B^j}
\sum_{(a,b_1,\ldots,b_j)\in C}\prod_{i=1}^j d_{b_i}.
\tag{1}
$$

Expanding each codeword into every choice of twins proves one inequality. Conversely choose independently and uniformly one twin for each base vertex in each coordinate, retaining all $A$ symbols. A surviving code projects injectively onto an independent set of $AB^j$. Its expected weight on the right equals the size of the original code by cancellation of the selection probabilities. This proves (1). Moreover if no maximizing weighted code uses a particular base word, no maximum expanded code can contain any lift of it, since that lift would survive with positive probability and give a strict expected loss.

Use $B=X\vee H$ with multiplicities $N$ on $X$ and $M$ on $H$, so $B[d]=X[E_N]\vee H[E_M]$. Divide the weights in (1) by $N^j$, and write $t=M/N$. A codeword using $r$ positions in $H$ now has weight $t^r$.

Suppose a base code contains a word meeting $H$. The subcode with all positions in $X$ must have at most $\alpha(AX^j)-1$ words. Indeed replace every $H$ letter in that one word by an arbitrary $X$ letter. All distinctions from words of the subcode survive, since opposite sides of the join cannot have supplied a distinction. The new word therefore extends the subcode.

Put $n=|V(X)|$ and $L_k(H)=\max_{1\le r\le k}\alpha(H^r)^{1/r}$. For a fixed set of $r$ positions in $H$, partition by $A$ and the other $j-r$ letters. Each class has at most $\alpha(H^r)$ words. Thus the total normalized weight meeting $H$ is at most

$$
s\sum_{r=1}^j\binom jr n^{j-r}(t L_k(H))^r .
$$

Fix $\delta>0$ so small that for $1\le j\le k$ the last expression with $tL_k(H)$ replaced by $\delta$ is less than one. Whenever $tL_k(H)\le\delta$, every maximizing weighted code uses only $X$. Formula (1) and its strictness statement give exact preservation of every optimal code, including all distinct choices of twins.

## A jump at a prescribed position

By [Alon and Lubetzky, *The Shannon capacity of a graph and the independence numbers of its powers*, Theorem 1](https://arxiv.org/abs/cs/0608021), there are graphs $H$ with $\alpha(H^{k+1})^{1/(k+1)}/L_k(H)$ arbitrarily large. Choose such an $H$ and a rational $t=M/N$ such that

$$
tL_k(H)<\delta,
\qquad t\alpha(H^{k+1})^{1/(k+1)}>Rsn .
$$

Take $Z=H[E_M]$. For $j=k+1$ we have $\alpha(AY^j)^{1/j}\ge M\alpha(H^j)^{1/j}$ by restricting to one $A$ symbol and using (1). Similarly $\Theta(AY)\ge M\alpha(H^j)^{1/j}$ by taking one fixed $A$ symbol in each coordinate. Both $\alpha(AU^j)^{1/j}$ and $\Theta(AU)$ are bounded by $sNn$. The two strict increases follow. This proves Theorem 1.

## A prescribed fractional cost with unchanged capacities

We recall the graph spectrum used in [Zuiddam's duality theorem](https://arxiv.org/abs/1807.00169). Spectral points are normalized nonnegative graph parameters, additive on disjoint unions, multiplicative on strong products and monotone under maps preserving distinct nonadjacent pairs. Their pointwise minimum is $\Theta$, and their pointwise maximum is $\kappa$. Every spectral point evaluates a complete join as the maximum of the two values by [Vrana, Proposition 4.3](https://arxiv.org/abs/1903.01857).

For every pair $(A,j)$ on the finite list, choose a spectral point $\phi$ attaining $\Theta(AX^j)=\phi(A)\phi(X)^j$ and different from $\kappa$. Such a choice is possible since if the minimum equals the maximum, all points attain it, and the Lovász number differs from fractional packing on the pentagon. Include one arbitrary point different from $\kappa$ if the list is empty.

For every chosen $\phi$ take a graph $D_\phi$ on which $\phi(D_\phi)<\kappa(D_\phi)$. For $D$ the strong product of these graphs we have $\phi(D)<\kappa(D)$ simultaneously for all chosen points. Set $H=D^q$ and $t=z/\kappa(H)$. Then $t$ is rational and

$$
t\phi(H)=z\left(\frac{\phi(D)}{\kappa(D)}\right)^q\longrightarrow0.
$$

Thus for large $q$ these quantities are all less than $\min(1,\delta)$. Also $L_k(H)\le\Theta(H)\le\phi(H)$. Write $t=M/N$ and take $Z=H[E_M]$. The selection argument applies. The fractional packing program scales by the number of independent twins, by averaging the twin weights, and evaluates joins by maxima. Therefore $\kappa(Y)=\max(N\kappa(X),M\kappa(H))=Nz$.

For every spectral point $\phi$, the graph $X[E_N]$ admits a distinction-preserving map to the disjoint sum of $N$ copies of $X$ by tagging each twin index. Hence $\phi(U)\le N\phi(X)$ and similarly $\phi(Z)\le M\phi(H)$. For the point chosen for a listed pair,

$$
\Theta(AY^j)\le\phi(A)\max(\phi(U),\phi(Z))^j
\le N^j\phi(A)\phi(X)^j=N^j\Theta(AX^j).
$$

On the other hand $\Theta(AU^j)=N^j\Theta(AX^j)$ by applying (1) to every strong power with constant multiplicities. Since $AU^j$ is induced in $AY^j$, the bound is an equality. This proves Theorem 2 without assuming that arbitrary spectral points scale exactly under independent blow-ups.

## Consequence for exact finite observations

For a finite test list $A_1,\ldots,A_s$, consider the rescaled vector of $\alpha(A_iX)$ and $\kappa(X)$ as in the companion note *The fractional packing cost of simultaneous zero-error tests*. Every rational feasible point of its unrestricted linear description with a nonzero code vector is attained exactly up to integer scaling.

Indeed choose a rational solution of that system, dropping all zero-mass types. Replace each type $t$ of the compatibility graph by $Lm_t$ independent twins with common denominator $L$. A maximum code can repeat a largest fiber of each type throughout its class, so the inequalities in (1) of the companion note give exactly the prescribed scaled code values. The clique cover variables there give a fractional cover costing at most the prescribed scaled cost, by distributing each weight uniformly over choices of one twin per participating class. More precisely a clique weight $b_C$ gives total weight $Lb_C$ on these choices, and a twin of $t$ receives $b_C/m_t$ when $t\in C$. If the cost is strictly below the target, apply Theorem 2 with that target, with $k=1$ and size bound at least the largest test order. This scales the codes and reaches the desired cost exactly. A positive cost with all code values zero can occur only in the closure.
