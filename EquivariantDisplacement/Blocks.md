# Operators that mix independent blocks

The direct summand argument extends to rectangular pieces obtained by restricting the input variables.

## A rectangular Pieri summand

Let $H=\mathbb C^n$ and let $D,E$ be irreducible $\mathrm{SL}(H)$-modules. Let $L:H\otimes D\to E$ be a nonzero intertwiner. Put $d=\dim D$ and let $w$ be the highest-weight width of $D$. Suppose there is a linear substitution $x\mapsto T(x)$ on which an admissible pencil has a block decomposition
$$
 F(T(x))=L(x,-)\oplus F_1(x)
$$
with fixed domain and codomain decompositions. The blocks may be rectangular. Then every invertible Sylvester or Stein displacement of the original pencil has maximum rank at least
$$
 \frac{d}{4\pi^2 n^8(2w+1)^4}.
$$

Use the resolvent compression in [Section 5](Irreducible.md) on these decompositions. It suffices to show that if endomorphisms $A',B'$ of $E,D$ have maximum Sylvester rank $s$ below the displayed bound on $L(x,-)$, they have a common eigenvalue. Otherwise for any eigenspace $J$ of $B'$ of eigenvalue $\lambda$, the displacement on $J$ is $(A'-\lambda I)L(x,-)|_J$. The joint kernel of the $n$ coordinate slices of $L$ is zero by irreducibility and nonvanishing. Hence $\dim J\le ns<d/2$, and the graph of $B'$ admits the balancing in [Section 1](Irreducible.md).

Normalize $L$ to be coisometric and put $P=L^*L$, $t=\dim E/d$. Now $\operatorname{Tr}_H P=tI_D$, and $t\ge1/n$ by joint injectivity of the slices. In the trace computation of Section 2 the two diagonal terms are $t\operatorname{Tr} X=td$ and $\operatorname{Tr}Y=\dim E$. Thus
$$
 \|[P,I\otimes X]\|_{\rm HS}^2\le 4ns.
$$
There are no other defining factors to trace out. Section 3 multiplies the estimate by at most $n^4(2w+1)^4/t^2$, and integration over a single unitary group costs $\pi^2 n$. The result is $d\le4\pi^2 n^8(2w+1)^4s$, a contradiction. The common-divisor argument on the two compressed resolvents works unchanged for monic characteristic polynomials of different degrees.

For example, restrict $T=x\otimes v$ with $v$ fixed in the product of the other two defining spaces. If a source type and target type for the first special linear group are joined by a nonzero block, and neither has another incident type for this restriction, their block is $L(x,-)\otimes C$ by multiplicity one. Fixed row and column operations on $C$ split off the required summand. The other two group actions impose no further restriction on this argument.

## A uniform lower bound without any splitting assumption

For every admissible pencil with $n\ge 2$ and every invertible displacement, the maximum displaced rank is at least two.

By the change of operators it suffices to consider $D(T)=AF(T)-F(T)B$ with disjoint spectra. If every value has rank at most one, the nonzero linear space of values has either a common image line or a common row line. Indeed, two rank-one matrices with independent columns and independent rows have sum of rank two. If there are two independent columns their rows must agree up to scale, and comparison with both forces the same row line for every nonzero value.

After transposing the pencil and exchanging the two operators with their transposes if necessary, write $D(T)=u\ell(T)$ with $u$ fixed and $\ell$ linear. For an eigenvector $v$ of $B$ of eigenvalue $\mu$,
$$
 F(T)v=(A-\mu I)^{-1}u\,\ell(T)v .
$$
The linear form $\ell(T)v$ is nonzero by admissibility, so it divides $\det F(T)$. But a nonzero invariant polynomial has no linear factor here. The connected group permutes the finite set of projective classes of irreducible factors and hence fixes each class. A linear factor would give an invariant line in the irreducible representation $V^*$ of dimension $n^3>1$. This contradiction proves the claim.
