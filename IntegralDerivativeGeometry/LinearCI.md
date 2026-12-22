# Polynomial-space outputs in the generic Jordan type of smoothable complete intersections

A homogeneous complete intersection with degrees $2,\ldots,2,d$ has a prescribed Hilbert function. Even with all quadrics fixed and only the last equation varying, one multiplicity in the Jordan type of multiplication by a linear form can encode an entire polynomial-space output. Over every fixed positive characteristic the linear form may be generic.

## The family and exact formula

Let $P=\sum_S c_S x_S$ be a nonzero sparse homogeneous multilinear polynomial of degree $D\ge1$ in $n_0$ variables with unit nonzero coefficients. Let $d>n_0$ and put $n=D+d$. Extend the variable list by unused variables. Work over a field $K$. Set
$$
 B=K[t_1,\ldots,t_n]/(t_i^2:1\le i\le n),\qquad
 L=\sum_S c_S\,t_{[n]\setminus S},\qquad A=B[z]/(z^d-L).
$$
Here $t_I$ is the product over $I$. The complement is taken in all $n$ indices. Write $h_j$ for the dimension of order-$j$ derivatives of $P$, set $h_j=0$ outside $[0,D]$, and write $h=\sum_j h_j$.

**Theorem.** The algebra $A$ is a smoothable graded local Gorenstein complete intersection with Hilbert series $(1+X)^n(1+\cdots+X^{d-1})$. Multiplication by $z$ has precisely
$$
 h\text{ blocks of length }2d,\qquad 2^n-2h\text{ blocks of length }d .
$$
More precisely, the number of length-$2d$ strings starting in degree $j$ is $h_j$, and the number of length-$d$ strings starting there is $\binom nj-h_j-h_{j-d}$. If the characteristic is $p>0$ and $d$ is a power of $p$, these formulas hold for **every** linear form whose $z$ coefficient is nonzero. In particular this describes the geometric generic Jordan type, even over a finite base field.

**Proof.** The powers of the distinct $t_i$ form a regular sequence, and the final equation is monic in $z$, hence regular over the quotient. This proves the Hilbert series and complete intersection assertions. The ring is finite graded with degree-zero part $K$ and thus local. The pairing extracting the coefficient of $z^{d-1}t_{[n]}$ from a product is perfect. Indeed in the basis $z^a t_I$ for $0\le a<d$ it pairs complementary exponents and subsets, since no reduction of an exponent between $d$ and $2d-2$ can give $d-1$. This also proves the Gorenstein assertion.

For smoothability vary the square equations to $t_i^2-s t_i$ and the last equation to $z^d-L+u z+v$ over the three-parameter affine space. The same monic basis gives finite flatness. Over the algebraic closure with $s\ne0$ there are $2^n$ choices of the $t_i$. For generic $u$ each resulting univariate polynomial has nonzero derivative, and then generic $v$ avoids the finitely many critical values for all choices simultaneously. Thus a dense open set has split reduced fibres and the origin gives $A$.

Under the perfect pairing on $B$ extracting $t_{[n]}$, multiplication by $L$ is represented by the bilinear form with entries
$$
 [I\cap J=\varnothing]\,c_{I\cup J}.
$$
These are precisely the derivative coefficients on squarefree monomials in every characteristic. Thus the rank on $B_j$ is $h_j$, and the full rank is $h$. Equivalently $B/\operatorname{Ann}_B(L)$ is the apolar algebra of $P$. All terms of $L$ share a dummy variable, so $L^2=0$. Choose homogeneous lifts $b$ of a basis $Lb$ of the image, and complete that image basis inside the kernel by homogeneous vectors $e$. The vectors $b,Lb,e$ form a basis of $B$. Each pair $b,Lb$ gives one chain
$$
 b,zb,\ldots,z^{d-1}b,Lb,zLb,\ldots,z^{d-1}Lb
$$
and each $e$ gives the chain ending at $z^{d-1}e$. These partition a basis of $A$. Counting in each degree proves the claimed formulas.

If $d$ is a power of the characteristic, every $a\in B_1$ satisfies $a^d=0$ by Frobenius. The graded substitution $z\mapsto z+a$ therefore preserves the equation and has inverse given by $-a$. Multiplying the operator by a nonzero scalar leaves the chain lengths and starting degrees unchanged. This proves the assertion on the entire open chart.

## Computational consequences

Use the [output packing theorem](../DerivativeDimensionWords/Packing.md) with a polynomially bounded output of $q$ bits. Choose the smallest power of the fixed characteristic greater than $n_0$ in positive characteristic and take $d=n_0+1$ in characteristic zero. The construction is a logspace relabelling with polynomial output size. Bits $1,\ldots,q$ (numbered from zero) of the number of longest blocks give the complete output. The rank of the $d$-th power of the multiplication operator is $dh$, giving another one-query recovery. The whole Jordan partition is represented by binary multiplicities, since writing one part per block may take exponential space.

In this family the longest-block multiplicity is complete for polynomial-space functions with polynomial output length under logspace metric reductions. Its second least significant bit is PSPACE-complete under logspace many-one reductions. For membership the sparse list recovers $P$ by complementation, and the [derivative rank algorithm](../GeometricIPSAndDerivativeBits/RankBits.md) applies. These statements concern the specified coordinate in characteristic zero and also the generic linear form in positive characteristic with the indicated $p$-power degree. The [middle-order construction](../DerivativeDimensionWords/Middle.md) gives polynomial-time metric completeness even for counting longest strings starting in the single degree $D/2$ for even $D$. For $j=D/2<d$ this number is exactly the rank of the map $A_j\to A_{j+2d-1}$ given by multiplication by the $(2d-1)$-st power of the chosen linear form, as only strings starting at $j$ survive.

## Sparse inverse system and a tensor of known border rank

Use divided-power coordinates dual to monomials, so contraction lowers exponents without factorials. With dual variables $X_i,Z$ the inverse system for $A$ is
$$
 Z^{[d-1]} X_{[n]} + Z^{[2d-1]}P(X).
$$
Indeed the functional $\lambda$ extracting $z^{d-1}t_{[n]}$ on $A$ takes those coefficients on monomials before reduction, by $z^d=L$ and $L^2=0$. Perfection of the pairing gives exactly the defining ideal as annihilator.

Let $N=d2^n$. The trilinear form $T(a,b,c)=\lambda(abc)$ on $A$ has border rank $N$ over the algebraic closure. Contraction at the unit gives the nonsingular pairing. In the monic basis the displayed smoothing varies this tensor regularly by holding the coefficient functional fixed. On a split law every functional is a linear combination of the $N$ coordinate characters, giving a sum of $N$ simple cubes. Hence the lower bound is attained. Yet the matrix $T(\ell^d,-,-)$ has rank $dh$ for the linear forms above, by perfection. Thus even in a family of tensors of known minimal border rank a distinguished contraction reads the entire output. Here the tensor is specified by the sparse algebra presentation, not by its exponentially large array of entries. Smoothability is proved for $A$, with no such claim for $B/\operatorname{Ann}_B(L)$.

## Related work

For Jordan types of free extensions see [Iarrobino, Macias Marques and McDaniel, Free extensions and Jordan type](https://www.sciencedirect.com/science/article/pii/S0021869320300053). For characteristic-sensitive Lefschetz behaviour in a different family see [Ying Xie, Symmetric-determinant apolarity in odd characteristic](https://github.com/yxie2/complexity-frontiers/blob/edb801f6a27fd496f0b91bb0c0ce0245269f0fac/papers/symmetric-determinant-apolarity/README.md). For computational examples relating apolar pairings to multiplication operators see [Border Waring Rank Computations](https://github.com/barni120400/border-waring-rank/tree/9311dbd51827bc5dec40f104d44577c2809a4865). The computational input is the derivative problem of [García-Marco et al.](https://arxiv.org/abs/1607.05494), with the rule encoding of [Huang, §3](https://github.com/kolinhuang0427/open-math-results/blob/d1fa85ff4ff0facb5db49b76e52af41016f9d18d/targets/garcia-marco-1607.05494-partial-deriv-dim/PROOF.md) and the packing argument linked above.
