# Cubic equations on ideals and normality of the centred fibres

Work over an algebraically closed field of characteristic zero. Suppose $f$ is a cubic form defining a smooth hypersurface in $\mathbf P^{n-1}$, $n\ge9$. Write $A$ for any finite local algebra with maximal ideal $\mathfrak m=(s,t)$ and residue field the ground field, allowing redundant generators. Write $I^{\times n}$ for a Cartesian power and $I^3$ for a third ideal power.

1. Let $I$ be any product of ideals $(s,t^{b_j})$ with positive integer exponents. Then $f:I^{\times n}\to I^3$ is faithfully flat, with complete intersection fibres. This includes every power of $\mathfrak m$.
2. For $I=\mathfrak m$ all fibres are geometrically integral and normal. Their singular loci have codimension at least $n-7$. This bound is attained on the zero fibre whenever $A$ maps onto $k[s,t]/(s,t)^6$ compatibly with the chosen generators.
3. Integral closedness before taking the quotient does not suffice for the first assertion. See the [counterexamples](IdealFailures.md).

## The initial row of the path

Take $B=k[s,t]/(s^M,t^N)$ with both exponents sufficiently large. For $n=9$, write $x=\sum s^i x_i(t)$. The locus
$$
 f(x)=0,\qquad x_0(t)\in (t^a)^{\times 9}
$$
in $B^{\times 9}$ has codimension at least $MN+3a$ for $0\le a\le N$. Indeed in [the path estimate, §§7–8](../CubicPathJets/README.md) the first vertex retains at least $3r_0$ on the stratum of order $r_0$, also for order zero. Requiring $r_0\ge a$ is a homogeneous linear restriction preserved throughout the degeneration. Completing a partial last edge and subtracting the number of added equations preserves the gain.

Reorder the exponents so $b_1\ge\cdots\ge b_l$. Put $a=\sum b_j$. Take $M>3l$, $N>3a$. In $B$ the product ideal $J$ has row thresholds
$$
 r_i=\sum_{j>i} b_j\quad(i\ge0),
$$
since choosing $s$ from $i$ factors saves at most the sum of the first $i$ exponents. Thus its colength is $h=\sum j b_j$. Its cube repeats each exponent three times in this ordered list, so the new colength is
$$
 h_3=\sum_j ((3j-2)+(3j-1)+3j)b_j=9h-3a.
$$
In particular $x\in J^{\times 9}$ already satisfies the initial restriction. Inside that space the zero fibre has codimension at least $MN+3a-9h=MN-h_3$. This is exactly the number of scalar equations since $f(x)\in J^3$.

For larger $n$ restrict to nine general variables, preserving smoothness by Bertini. All components contain zero by homogeneity, so linear restriction can only decrease codimension. Choose the rectangle large enough to map onto $A$. Retain the coordinates corresponding to the quotient $J^3\to I^3$ in an adapted basis. They still have full codimension since adjoining omitted homogeneous equations increases codimension by at most their number. They are pulled back along the linear surjection $J^{\times n}\to I^{\times n}$. This proves the zero fibre assertion on $A$. As in [the homogeneous freeness argument](../CubicPathJets/SharpJetCounts.md), the equations form a homogeneous regular sequence and the source coordinate ring is free of positive rank over the target polynomial ring. All fibres are therefore nonempty complete intersections of the expected dimension.


## Normality for the maximal ideal

Fix a geometric target value $y\in\mathfrak m^3$ and work over its algebraically closed field. Suppose the entries of $x$ span $\mathfrak m/\mathfrak m^2$ of dimension two. Then $x\equiv sp+tq\bmod\mathfrak m^2$ with $p,q$ independent. The quadrics $\partial_i f(sp+tq)$ have no common projective zero by Euler's identity and smoothness. Their span contains two coprime quadrics by choosing the second to avoid the roots of the first. Multiplying these by the linear forms spans all binary cubics, since a linear syzygy is impossible. Thus the image ideal $\sum_i\mathfrak m\partial_i f(x)$ surjects modulo $\mathfrak m^4$ onto $\mathfrak m^3$ and equals it by Nakayama. This proves smoothness at $x$. For embedding dimension one the same reasoning uses a single nonzero gradient at the leading vector. Dimension zero is trivial.

If spanning fails, the tuple belongs to $J^{\times n}$ for some hyperplane $J$ of $\mathfrak m$ containing $\mathfrak m^2$. In embedding dimension two, after changing generators $J=(s,t^2)$. The quotient $\mathfrak m^3/J^3$ has dimension at most six by the colength calculation upstairs, with equality if $A$ surjects onto the stated sixth-order truncation since $J^3$ contains $\mathfrak m^6$. For fixed $J$ the condition has codimension at least $n-6$ in the fibre by flatness on both ideals, counting an empty intersection as infinite codimension. Allowing the hyperplane to vary costs one dimension. In embedding dimension one the unique $J=\mathfrak m^2$ has $\dim\mathfrak m^3/J^3\le3$. Hence Serre's criterion proves normality in every case.


For integrality homogenize the fibre by $f(x)=w^3y$ in one extra affine coordinate. Over $w\ne0$ this is a product of the fibre with the multiplicative group. The part at $w=0$ is the zero fibre, of dimension one less than the expected total dimension. Thus the total space is a complete intersection of expected dimension. Its singular points at infinity lie over singular points of the zero fibre by the Jacobian criterion. Together with the estimate on $w\ne0$ this gives normality. The total space is connected by homogeneity and therefore integral, proving the claim on the open product.

Finally suppose the sixth-order truncation is available. In the zero fibre any tuple of rank one modulo $\mathfrak m^2$ is singular since the Jacobian image modulo $\mathfrak m^4$ lies in multiples of one squared linear form, insufficient to span all four cubics. For each $J$ the rank-one open of the restricted fibre is nonempty by taking $x=sp$ in adapted generators for any nonzero $p$ on the cone. It has the full dimension of that restricted fibre by purity. In the incidence over the projective line these opens consequently have total dimension one greater, and the hyperplane is uniquely recovered from each such tuple. Their image has codimension exactly $n-7$, as claimed.
