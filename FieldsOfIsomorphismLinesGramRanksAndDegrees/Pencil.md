# Integral lines in a pencil of smooth complements

An integral line here is a relative linear $\mathbf P^1_{\mathbb Z}$ in the specified projective embedding, with the required avoidance in **every** fiber. This distinction from a line over the generic field is essential.

**Theorem.** For every computably enumerable set $\mathcal A\subseteq\mathbb Z$ there exist a fixed embedded smooth projective scheme $X/\mathbb Z$ and a pencil of divisors $D_{[u:v]}$ on $X$ such that

* the entire divisor family over $\mathbf P^1_{\mathbb Z}$ is smooth and projective, and the base locus of the pencil is smooth over $\mathbb Z$,
* the geometric fibers of $X$, the divisors and the base locus are rational,
* for $a\in\mathbb Z$, the open $X\setminus D_{[1:a]}$ contains an integral line precisely when $a\in\mathcal A$,
* for **every** $a$ it contains a line after base change to every field, every $\mathbb Z_p$, every $\mathbb Z/m$ with $m\ge2$, and even each of $\mathbb Z[1/2]$ and $\mathbb Z[1/3]$.

In particular the decision problem for just the integer indexing a member of a single fixed pencil can be computably enumerable complete. The ambient scheme and its embedding never change. This is an unconditional result about integral avoidance. There is no hypothesis on Hilbert's tenth problem over the rationals.

## Proof

Use the [integral Diophantine representation theorem](https://doi.org/10.1070/IM1971v005n01ABEH001004) to choose equations $f_i(s,x)=0$ with an integral solution in $x$ exactly for $s\in\mathcal A$. One may use the same arithmetic wires as in [the degree construction](Degrees.md). Add a coordinate $w$ and replace the equations by
$$
 (2w-1)(3w-1)f_i(s,x)=0\qquad\text{for every }i .
$$
This does not change the projection of the integral solutions. Over any ring in which 2 or 3 is a unit, one can instead choose its inverse as $w$, with $s$ arbitrary and $x=0$.

Homogenize with coordinate $Z_0$ in projective space, writing $Z_s$ for the coordinate of $s$. Denote the resulting projective scheme by $W$. Its affine chart $Z_0\ne0$ is the system just given. Use the quadratic Veronese embedding of this projective space and append two unused coordinates $R,T$, both zero on $W$. Take the ambient space $\mathbf P^m_{\mathbb Z}$ large enough that $m\ge3$. If $Z_{00},Z_{0s}$ denote the two indicated quadratic coordinates, take the pencil of hyperplanes
$$
 u(Z_{00}+3Z_{0s}+R)+v(-3Z_{00}+T)=0 .
$$
The coefficient pair splits off a free rank-two summand because of $R,T$. Thus the universal hyperplane over the parameter line is a projective bundle, and the common intersection is a projective space of codimension two over the integers.

Apply [Families, Theorem 1](Families.md) to this embedding of $W$ with $k=1$. It gives $X$ as a projective bundle over $\mathbf P^1\times\mathbf P^m$, with the scheme of lines equal to $W$. A line over a test scheme projects constantly to its parameter in $W\subset\mathbf P^m$. Pull the pencil back by the projection to $\mathbf P^m$. This gives the smoothness and rationality statements by the bundle description, and the avoidance condition on a line is exactly avoidance of the corresponding hyperplane by its parameter.

Any integral point of $W$ before the Veronese embedding has primitive integral homogeneous coordinates, unique up to sign since $\operatorname{Pic}(\mathbb Z)=0$. Avoidance at $[1:a]$ says that
$$
 Z_0\bigl(Z_0+3(Z_s-aZ_0)\bigr)
$$
is a unit. In particular $Z_0=\pm1$, so normalize it to one. Now $1+3(s-a)$ is a unit congruent to one modulo three. It must be one, forcing $s=a$. Conversely every integral solution with $s=a$ avoids this hyperplane. There are no extraneous solutions at infinity or on the extra branch. The stated local rings and fields admit the inverse construction with $s=a$ and $Z_0=1$. For a finite residue ring use its product decomposition and choose the inverse separately on each local factor. Over the two indicated localizations the solutions need not agree on the intersection. This is why local existence does not give a glued line.

Finally choose a computably enumerable complete set as $\mathcal A$. This proves completeness with only the integer parameter variable. Allowing a fixed universal Diophantine predicate with an additional program parameter encoded in $a$ gives a single pencil for all such membership problems under computable substitutions.

## Comparison with the other realizations

For any c.e. set containing zero the same set can now be realized both as $D(M,N)$ for the fixed six-dimensional target of [Degrees](Degrees.md) and as the parameter set of this smooth pencil. The two proofs use different features of integer arithmetic. In the first, iterated commutators implement multiplication. In the second, the two units of the integers turn a single nonvanishing condition on projective coordinates into an exact equality.

The divisors belong to a linear system pulled back from the base, so are not ample on $X$. An ample divisor would meet every geometric line. Also, asking only for an integral line on a projective $X$ with no avoidance condition amounts to asking for a rational point on its proper scheme of lines, by the valuative criterion and gluing over $\operatorname{Spec}\mathbb Z$. Removing the divisor changes exactly this step.