# Smooth cubics under both binary coefficient conventions

A squarefree mixed cubic monomial contributes six times its symmetric tensor entry to the ordinary polynomial. A repeated-index mixed monomial contributes three times its tensor entry. These conventions give different hypersurfaces on the same list of supports. We give a single family for which **both** are smooth and the same hardness promise holds simultaneously.

**Theorem.** There is a constant $\gamma>1$ with the following NP-hard promise problem. Given a list of cubic monomials and an integer $r$, consider the two forms obtained by taking all listed polynomial coefficients equal to one, or by taking all symmetric array entries represented by the list equal to one, with zeros elsewhere. The promise is that either

* both real Euclidean symmetric border ranks are at most $r$, or
* both ordinary complex tensor border ranks exceed $\gamma r$.

Both hypersurfaces are smooth over $\mathbb C$, every diagonal cube occurs, the support size is linear in the number of variables, and all but one variable have bounded occurrence. The array convention also gives smooth reduction of its diagonal polynomial modulo two.

The starting result is [Ganz, Theorem 10.1 and equation (10.2)](https://hexagonmath.org/pdf/2612.05202v1). That theorem already proves the smooth binary array gap. We add simultaneous ordinary unit coefficients and smoothness under the second reading, using a fixed two-variable extension.

## The two tests for smoothness

For any simple graph $G$ write $E(x)=\sum_{ij\in E(G)}x_i x_j$, counting each edge once. Take
$$
 F_{a,b}=\sum_i x_i^3+azE(x)+z^3+u^3+v^3+b(u^2v+z^2u).
$$
Use $(a,b)=(1,1)$ for ordinary coefficients and $(6,3)$ for array entries. At $z=0$ vanishing of the gradient forces $x=0$, $3u^2+2buv=0$ and $3v^2+bu^2=0$. If $v=0$ then $u=0$. Otherwise $u/v$ would be a nonzero real rational with square $-3/b$, impossible.

Set $z=1$ and suppose all derivatives vanish. The numbers $y_i=3x_i$ are algebraic integers because
$$
 y_i^2=-a\sum_{j\sim i}y_j.
$$
Indeed the ring they generate over the integers is spanned as a module by the squarefree monomials, by reduction of total degree. The derivative in $z$ now gives
$$
 18bu=-27-aE(y).
$$
Thus $18bu$ is integral. The last two derivatives give
$$
 3u^2+2buv+b=0,\qquad 3v^2+bu^2=0 .
$$
In particular $v\ne0$. For $b=1$ let $c=u/v$, so $c^2=-3$ and $u^2=-3/(9-2c)$. The norm of $(18u)^2$ from $\mathbb Q(c)$ is $972^2/93$, which has a factor 31 in the reduced denominator. This contradicts integrality. For $b=3$ instead $c^2=-1$ and $u^2=-1/(1-2c)$. The norm of $(54u)^2$ is $54^4/5$, again not an integer. This proves smoothness in both cases.

For the array polynomial modulo two the partial derivatives in the $x_i$ are $x_i^2$, and those in $z,u,v$ are respectively $z^2,u^2+z^2,v^2+u^2$. Their common zero is the origin.

## Gap transfer

Use the bounded-degree graphs of the cited cubic construction. Its polynomial is
$$
 P_G=\sum_i x_i^3+6zE(x)+z^3 .
$$
The associated threshold $R$ grows unboundedly with the source formula size. For either reading,
$$
 F_{a,b}=P_G(x,az/6)+(1-(a/6)^3)z^3+u^3+v^3+b(u^2v+z^2u).
$$
The substitution is invertible. The correction is a sum of at most nine real cubes, since $6s^2t=(s+t)^3-(s-t)^3-2t^3$, and real scalars admit real cube roots. Border rank is subadditive, so the affirmative bound for both readings is $R+9$. Conversely subtracting the same correction gives the ordinary complex lower bound $>\gamma_0R-9$ for both, where $\gamma_0>1$ is the original constant. Choose any fixed rational $1<\gamma<\gamma_0$ and take $R$ large enough that $\gamma_0 R-9>\gamma(R+9)$. As in the original reduction this is ensured by a constant replication of the source formula before building the graph. Set $r=R+9$. The extra monomials preserve the stated sparsity. This uses no additivity claim for direct sums.

## Stability for both readings

One can also start from the [robust graph promise](../CubicBorderGap/CubicRobust.md) for $P_G-z^3$, with constants $\gamma_1>1$ and $\theta>0$ and threshold $R_1$. In the decomposition above replace the initial polynomial by this graph polynomial evaluated at $(x,az/6)$ and replace the correction coefficient on $z^3$ by one. The same nine-cube bound applies. Both arrays for $F_{a,b}$ have Frobenius norm at most $C\sqrt n$ for fixed $C$, by bounded graph degree, where $n$ counts graph vertices. The original graph array has norm at least $\sqrt n$. Subtract the correction from an arbitrary perturbed array, project out $u,v$, and undo the substitution in every slot. This multiplies the error norm by at most $6^3$. Thus relative error at most $\theta/(216C)$ puts the resulting array within the original negative promise radius. Its ordinary complex border rank exceeds $\gamma_1 R_1$, so the perturbed array has rank greater than $\gamma_1 R_1-9$. The same constant-gap argument applies with threshold $R_1+9$. Smoothness is asserted for the centers.
