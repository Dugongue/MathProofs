# Undecidable integral attainment on smooth rational families with local sections

There is a single affine hypersurface over the parameter line $\mathbb A^1_{\mathbb Z}$, smooth over that line with geometrically integral rational fibres, admitting sections over both $D(2)$ and $D(3)$, for which the set of nonnegative integer parameters giving an integral point is computably enumerable complete. The same input can be translated into each of the following questions.

* Does a tensor admit a full subrank restriction over $\mathbb Z$?
* Does a **fixed** integral matrix pencil attain its universal rank lower bound on integer matrices of the specified size?
* Does a **fixed** smooth rational cubic admit integer matrix arguments of the specified size attaining the Hessian rank threshold of [Polar](Polar.md)?
* Does the indicated multiple of **one fixed logarithmic module** admit an integral quotient of the specified type in [Adams](Adams.md)?

All four questions encode exactly the same set. For every input, including the negative ones, there are solutions over $\mathbb Z[1/2]$ and over $\mathbb Z[1/3]$, hence rationally, over every $\mathbb Z_p$ and modulo every positive integer. The normalized certificate scheme in the tensor problem and the two integral parameter schemes in the pencil and module problems are smooth, with geometrically integral rational fibres. In the Hessian statement we use rational rank on integral arguments, with the integral model of the rank test furnished by the pencil, avoiding any good-reduction assumption on the fixed cubic at small primes.

The input variety here is affine. For a different smoothness condition, including smoothness of a projective closure over the rationals, see [Poonen, Automorphisms mapping a point into a subvariety](https://math.mit.edu/~poonen/papers/automorphism-combined.pdf). We will need smoothness relative to the full integer base and two uniform local sections. We impose no smoothness on the closure at infinity.

## 1. A uniform arithmetic construction

Choose a polynomial $P(e,x)$ over $\mathbb Z$ whose integral solvability in the tuple $x$ represents a complete computably enumerable set of nonnegative integers $e$. This is the [Davis–Putnam–Robinson–Matiyasevich theorem](https://doi.org/10.1070/IM1971v005n01ABEH001004), replacing nonnegative unknowns by sums of four squares. Set
$$
 W=(2y-1)(3z-1)P(e,x),\qquad
 S: \quad t(t+1)+u^2+W^2=0 .
$$
For integer arguments each summand is nonnegative. The first two factors of $W$ cannot vanish. Thus an integral point forces $P(e,x)=0$, which conversely suffices by taking $t=u=0$. Over $\mathbb Z[1/2]$ take $y=1/2$, and over $\mathbb Z[1/3]$ take $z=1/3$, setting all other unknowns to zero. These are sections over the parameter line on the indicated opens. For a general modulus use the Chinese remainder theorem on its prime powers.

Smoothness is relative even to the base with coordinates $(e,x)$. In characteristic two the $t$ derivative is one. Elsewhere vanishing of the $t,u$ derivatives gives $t=-1/2,u=0$ and hence $W^2=1/4$. But then the $y$ derivative $4W(3z-1)P$ is nonzero. This proves the relative Jacobian criterion in all characteristics.

Fix any field and any value of $e$. In characteristic two the substitution $v=t+u$ leaves $v^2+t+W^2=0$, so the fibre is affine space. In odd characteristic first suppose $P(e,x)$ is not identically zero. Over the dense open where $(3z-1)P(e,x)$ is invertible, use $W$ as coordinate in place of $y$. This gives the product with the smooth affine quadric
$$
 t(t+1)+u^2+W^2=0.
$$
It is geometrically integral by the rank of its homogenization and rational by projection from the origin. The open is dense even scheme-theoretically, since the full equation is monic in $t$ and hence localization at $(3z-1)P$ is injective over every field extension. If $P$ vanishes identically the remaining quadric is a smooth affine conic with a rational point, times an affine space. These arguments also work when $3=0$. This proves all fibre assertions.

## 2. One entry in a fixed tensor format

Apply [Tensor, Theorem 1](Tensor.md) over $\mathbb Z[e]$. Use a new variable $v$ satisfying $v-e=0$ and use only $v$ in the rest of the presentation. All multiplication gates for the displayed polynomial have integral coefficients independent of $e$. The pivot in Tensor (2) for this one extra equation is
$$
 M_{z_*z_*}=-M_{0x_v}+eM_{00},
$$
where $x_v$ denotes the index for $v$. No other pivot uses this pivot. Consequently the **tensor itself** is $T_0+eE$ with $E$ a single standard coordinate tensor. This is a fixed format, with all three flattenings split injective on every fibre. The normalized certificate scheme of full subrank is exactly $S$. The full scheme before normalization is its product with the smooth rescaling and permutation group, which adds disconnected components from permutations. The geometric integrality assertion is for the normalized scheme.

For some fixed $a$, integral subrank at parameter $e$ is $a$ on the complete set and $a-1$ otherwise. Over both indicated localizations it is always $a$. By [Tensor, (1)](Tensor.md) no positive grouped tensor power ever repairs a negative instance at full width. Its normalized scheme at exponent $h$ is
$$
 S_e^{\,h a^{h-1}},
$$
so the local sections survive simultaneously at all powers too. This full-width assertion does not compute asymptotic subrank.

## 3. One varying integer size

Apply [Integral](Integral.md) to the fibre $S_e$ written over $\mathbb Z$. The computably chosen size $n(e)$ is the only input to the fixed pencil. Its lower-bound locus is exactly
$$
 \operatorname{PGL}_{n(e)}\times S_e .
$$
The projective linear group is smooth with geometrically integral rational fibres, as seen from the open of invertible matrices in projective matrix space. The identity supplies a section of the projection to $S_e$. [Adams, §§1–3](Adams.md) identifies precisely the same scheme of quotients. [Polar, §§1–4](Polar.md) gives the same test on integer matrix arguments for the Hessian at size $3n(e)$, using the prescribed substitutions. Each of these constructions preserves both local sections. Membership in the positive set is enumerable by the integral equations. The lower reduction in §1 proves completeness even when restricted to the displayed family.

Thus the obstruction is present even with smooth parameter geometry and rational points integral locally on an explicit two-open cover. The local sections are not required to agree over $\mathbb Z[1/6]$. Agreeing sections would glue.
