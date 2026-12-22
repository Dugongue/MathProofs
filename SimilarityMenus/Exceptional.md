# Exceptional slopes for arbitrary sequences and finite unions of copies

Let $`A\subset\mathbb R`$ be infinite. Given $`\eta>0`$ there is a compact $`E\subset[0,1]`$ of measure greater than $`1-\eta`$ with the following properties. For $`K\ge1`$ write

```math
D_K=\left\{(s_1,\ldots,s_K)\in(\mathbb R\setminus\{0\})^K:
\exists x_1,\ldots,x_K\quad
\forall a\in A\ \exists l\le K\quad x_l+s_l a\in E\right\}.
```

Thus the choice of copy may depend on each individual point of $`A`$, and each copy has its own translation.

**Theorem.** The same $`E`$ works for every finite $`K`$.

1. If $`f_l(t)=b_l+c_lt`$ with every $`c_l\ne0`$, then $`f^{-1}(D_K)`$ is null for every locally finite full-support doubling measure on the line. The same holds for locally $`C^{1,\alpha}`$ maps with $`\alpha>0`$ on the locus where every coordinate derivative is nonzero.
2. For arbitrary locally Lipschitz $`f_l`$, the inverse image has Lebesgue measure zero on the locus where every coordinate derivative exists and is nonzero.
3. In particular, the ordinary exceptional slopes $`D_1`$ remain Lebesgue null under **every** quasisymmetric homeomorphism of the line.

One compact set works for any prescribed countable family of infinite sets. The conclusion for curves makes no assertion at tangents with a constant coordinate. A single admissible slope in one coordinate would allow every choice of the other coordinates.

For comparison, [Kulkarni and Mora Cuéllar](https://arxiv.org/abs/2611.15734) study exceptional scales through Fourier decay and Hausdorff gauges. The argument here uses holes in parameter intervals and an orthogonal estimate across scales. No decay of a Fourier transform is required.

## A finite stage

Choose a sequence of distinct points of $`A`$ converging to an accumulation point and subtract that point, reflecting if needed, to get positive terms tending to zero. This only changes the translations and possibly the signs of the slopes. An unbounded set with no finite accumulation point cannot be covered as in the definition. The sets $`D_K`$ are Borel since bounds on all parameters and lower bounds on the absolute slopes give compact parameter boxes, the conditions are closed there, and projection preserves compactness.

Work on a unit interval of the parameter line with integer endpoints. Fix $`K`$ and an integer $`R\ge2`$. We aim at slopes of the parameter functions with absolute derivatives between $`1/R`$ and $`R`$. Fix a stage number $`j\ge2`$ and a deletion cost $`p<1/8`$. Use the simultaneous circle test proved in [the array theorem](Arrays.md) with $`K`$, speed bound $`8R^2`$ and cost $`p`$. Call the resulting open set $`B`$ and margin parameter $`\delta<1/10`$. Fix a $`\delta`$-net of $`\mathbb T^K`$ in the maximum metric with $`Q`$ points.

Take a large integer $`M`$ and choose $`M`$ normalized terms $`a_i`$ in increasing order, with each successive ratio very large. The precise lower bound on ratios is given below and is independent of the set. Choose an integer $`L`$ arbitrarily large and put $`\omega_i=La_i`$. Remove from the unit interval of the **target** all $`y`$ with $`Ly\bmod1\in B`$. This costs $`|B|<p`$. If all $`M`$ points can be covered using slopes $`f_l(t)`$, then for one net vector $`\theta`$ there is no $`i`$ with

```math
\theta_l+\omega_i f_l(t)\pmod1\ \text{in } B \text{ with margin greater than }\delta\quad\text{for all }l.
```

Indeed approximate the phases $`Lx_l`$ by the net, absorbing the earlier translation and reflection into the parameters.

For each frequency choose the dyadic length $`s_i`$ satisfying $`2R\le s_i\omega_i<4R`$. Take $`L`$ so large that $`s_1<1`$. In each dyadic interval $`I`$ of length $`s_i`$, suppose all $`f_l`$ are approximated by affine functions of slopes between $`1/(2R)`$ and $`2R`$ in absolute value with uniform errors at most $`\epsilon s_i`$, where $`\epsilon=\delta/(16R)`$. In normalized coordinates on $`I`$ the phase speeds of those approximants lie between $`1`$ and $`8R^2`$. Some point gives margin greater than $`4\delta`$ for the approximants. An interval of relative length $`\delta/(16R^2)`$ still gives margin greater than $`\delta`$ for all the true functions, by the approximation and speed bounds. Thus for each net vector a whole depth-$`h`$ dyadic child is forbidden, with $`h`$ depending only on $`\delta,R,j`$. Take $`2^{-h}<\delta/(128R^2\sqrt j)`$ and take $`a_{i+1}/a_i>2^{h+2}`$, ensuring that each next partition refines these children.

## Doubling measures

For affine functions in the stated derivative range all intervals qualify. For functions with derivative Hölder exponent at least $`1/j`$ and constant at most $`j`$ on the unit interval, take $`L`$ so large that $`j s_1^{1/j}\le\epsilon`$. Then a tangent line at any point of the stated derivative locus in $`I`$ gives the required approximation. Intervals missing that locus can simply be discarded. On smaller domains use dyadic subintervals and extend functions linearly from their endpoints.

For a full-support doubling measure of constant at most $`j`$, a depth-$`h`$ child carries at least $`j^{-(h+2)}`$ times the mass of the parent, by dilating about the child's midpoint. Such a measure is atomless since a neighboring interval of comparable radius has comparable mass by doubling, contradicting local finiteness at an atom as the radius tends to zero. Thus endpoints do not matter. After processing the $`M`$ scales the exceptional mass in the unit interval is at most

```math
Q(1-j^{-(h+2)})^M
```

times its original mass. We will take $`M`$ large enough to make this below $`2^{-j}`$.

## Lipschitz curves with no prescribed modulus

For Lebesgue measure we can allow some scales of failed approximation. We give the estimate explicitly. Suppose the functions are $`R`$-Lipschitz on the parameter interval, and let $`g_l=f_l'`$ almost everywhere. Write $`g_{l,n}`$ for dyadic averages on intervals of length $`2^{-n}`$. Choose $`b`$ with $`2R2^{-b}<\epsilon/2`$, and if necessary enlarge the frequency ratios so that the depths $`n_i=-\log_2 s_i`$ are spaced more than $`b`$ apart.

On $`I`$ at level $`n_i`$, approximate $`f_l`$ by the line joining its endpoints, whose slope is the average of $`g_l`$ on $`I`$. Integration of the finer averages gives the exact values at the finer grid endpoints. Between these endpoints the approximation by linear interpolation costs at most $`2R2^{-b}|I|`$. The remaining uniform error is at most

```math
|I|^{1/2}\left(\int_I |g_{l,n_i+b}-g_{l,n_i}|^2\right)^{1/2}.
```

Consequently the sum over $`i`$ of lengths of intervals failing the error test for any coordinate is at most $`4KR^2/\epsilon^2`$. Indeed dyadic conditional expectation differences on the disjoint depth ranges are orthogonal, so their summed squared norms are bounded by the total squared norms of the derivatives. The set of points in more than half the levels of such bad intervals has length at most $`8KR^2/(M\epsilon^2)`$.

At almost every point where all derivatives have magnitudes in $`[1/R,R]`$, all the dyadic slopes eventually have magnitudes in $`[1/(2R),2R]`$ by differentiation. In particular a null exceptional set of parameters can be dropped here, independently of the stage. Restrict first to points where this holds from some fixed depth $`n_*`$ onwards. Require $`n_1\ge j`$ in the construction, so late stages with $`j\ge n_*`$ have admissible slopes on every parent meeting this restricted locus.

For a fixed net vector, discard parents missing the locus and remove a forbidden child on each good parent. The integral over survivors of $`(1-2^{-h})^{-G(t)}`$ stays at most one, where $`G(t)`$ counts the good levels encountered. Indeed a good step retains at most a fraction $`1-2^{-h}`$ of that parent's length, while a bad step does not increase the weight. Thus the exceptional length on the restricted locus is at most

```math
8KR^2/(M\epsilon^2)+Q(1-2^{-h})^{M/2}.
```

This counts bad points only once since the approximation test is independent of the net vector. Take $`M`$ so large that this too is below $`2^{-j}`$ and that $`Q(1-j^{-(h+j+4)})^M<2^{-j}`$ for the higher-dimensional assertion below. All choices were uniform in the functions. Neither a union bound over functions nor a common modulus of differentiability is needed.

## Conclusion

For each $`K,R`$ run all stages with positive costs summing over all indices to less than $`\eta`$. First fix $`p`$ and the circle test, then $`h,b,M`$, then the terms of the sequence, and finally $`L`$. The compact complement in the unit interval of the open deletions works. Let $`j`$ tend to infinity for each individual measure and curve, then exhaust the bounds, depths and domains. For a quasisymmetric homeomorphism $`g`$ the measure $`U\mapsto |g(U)|`$ is full-support doubling since adjacent equal intervals have images of comparable lengths. Apply part 1 to the identity parameterization.

A countable family is handled by splitting the budget and intersecting the compact sets. This controls the size of the exceptional sets. It does not prove that $`D_1`$ is empty.

## Higher-dimensional parameters

The same compact set works in **every** finite parameter dimension. If $`f`$ maps an open region of $`\mathbb R^d`$ into $`\mathbb R^K`$, then on the locus where each scalar component has nonzero differential the following hold.

* For locally Lipschitz maps the preimage of $`D_K`$ is Lebesgue null.
* For locally $`C^{1,\alpha}`$ maps it is null for every locally finite full-support doubling measure of the parameter region.

For the first claim use a countable dense set of unit directions. At each eligible point some such direction avoids all the finitely many kernels. Apply the one-variable result on parallel lines and use Fubini, then take the countable union.

For the second claim work on compact cubes in the region and localize to a fixed unit direction $`v`$ and an integer $`R`$ such that every directional derivative in direction $`v`$ has absolute value between $`2/R`$ and $`R/2`$, with gradient norms at most $`R`$. Such data cover the locus by countably many choices. Use the tests already built for $`K,R`$, but use dyadic parameter cubes of side $`s_i`$ in place of intervals. Every cube meeting the locus has affine approximants at a point of that locus with errors at most $`\epsilon s_i`$ throughout the cube for all sufficiently late stages, by the Hölder remainder and $`s_1\to0`$. Constants depending on dimension and the map are harmless here.

In the normalized unit cube start at its center and move in direction $`v`$ by the times in the circle test. The speeds are between $`4`$ and $`2R^2`$ in magnitude. The times are at most $`1/(32R^2)`$, so the point found stays well inside the cube. The normalized affine gradients have norms at most $`4R^2`$. A ball of radius $`\delta/(16R^2)`$ there gives simultaneous hits with the required margin after allowing for approximation. The depth-$`h`$ child containing the point fits in this ball by the choice of $`h`$ whenever $`d\le j`$.

A depth-$`h`$ child in dimension $`d\le j`$ has at least the fraction $`j^{-(h+j+4)}`$ of its parent's mass for doubling constant at most $`j`$. Compare its inscribed ball to the parent with at most $`h+\lceil\log_2\sqrt d\rceil+3`$ concentric doublings. On compact subcubes all balls in this comparison stay in the region at late stages. Use half-open cubes, so boundary mass does not enter the argument. Repeating the earlier pruning and applying the strengthened choice of $`M`$ proves the claim.
