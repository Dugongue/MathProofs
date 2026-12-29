# A fixed smooth cubic for varying arithmetic data

Write $F_{r-1}(X)$ for the scheme of projective $(r-1)$-planes on $X$. If $L$ denotes a vector rank $r$ plane, let $E_X(L)$ denote the entire scheme of rank $r+1$ planes in $X$ containing it. In families this is the fiber of the adjacent flag projection, including its scheme structure. The arithmetic below comes from this projection with a varying lower plane. The zeta function or primitive cohomology of the ambient cubic alone is a different invariant.

## 1. The fixed equation input

Use the [relative plane extension theorem, Section 1](../PlaneExtensionsMotivesAndArithmeticOfSmoothHypersurfaces/algebra.md). Given a projective morphism $W\to B$ with $B$ projective over $\mathbb F_2$, it gives a smooth rational cubic Fano hypersurface $X$ and a closed embedding $B\to F_{r-1}(X)$ such that the entire family $E_X(L_b)$ is $W$ over $B$, compatibly with every base change. A finite list of such inputs is allowed on one $X$ with one $r$ by taking the disjoint union of the bases and of the families. The construction gives arbitrarily large Fano index. We recall the mechanism to make the dependence on earlier results explicit.

Choose projective coordinates and high Veronese embeddings so the equations are
$$
                       \sum_j b_j q_{ij}(w)=0\qquad(1\le i\le l)
$$
with $l\ge2$ and $q_{ij}$ quadratic. Multiplying by all monomials of complementary bidegrees preserves the ideal sheaf on projective charts. Include the equations of the Veronese image. Let $D=(D_{ji})$ have $l$ columns and put $u=(D,w)$. Use disjoint control coordinates $a$, partners $c$, and partners $z$ for $u$. Write $[a,c]=\sum(a_i^2c_i+c_i^2a_i)$. One may use
$$
 [a,c]+[u,z]+\sum_h a_{s_h}a_{t_h}z_h+
       \sum_\nu a_\nu\,\mathrm{minor}_\nu(D)+
       \sum_{ji}D_{ji}q_{ij}(w)=0.
$$
Use distinct pairs of fresh controls for the first sum, and a fresh coordinate for each two-by-two minor in the second. Unused paired controls increase the dimension. The $c,z$ derivatives force $a=u=0$ at a singular point. The $u,a$ derivatives then force $z=c=0$. Give $D,w$ opposite colors, each minor control the color opposite to $D$, and the two controls at $z_h$ the color of $u_h$. Partners have opposite colors. All monomials mix colors and both bidegrees occur. The two complementary coordinate planes give rationality by the residual intersection of their joining lines. Adjunction gives the Fano assertion.

The lower plane has free $a$ and $D=b\otimes v$, all other coordinates zero. The Plücker coordinates include all degree-$l$ monomials in $b$. In a trial enlargement write the extra direction with parameter $t$. At $v=0$ the coefficients linear in $t$ of $a_i^2$ and the separate products $a_{s_h}a_{t_h}$ kill $c,z$ in that direction. At general $v$ the linearized minors force each new column of $D$ to lie in the span of $b$, by using a different column and a unit coordinate of $b$. Subtract the available directions of the lower plane. What remains is exactly
$$
                         t^2\sum_i v_i\sum_j b_j q_{ij}(w).
$$
This works over arbitrary test rings locally on the base. Thus the extension scheme has no residual slicing conditions. The analogous degree-$p+1$ construction over $\mathbb F_p$ is given in the cited theorem.

## 2. One format covers every finite flat cover of a fixed degree

**Theorem.** Fix $n\ge1$. There is a single projective parameter space of quadratic lists, and hence a single $X$ as above, realizing every finite flat degree-$n$ cover $Y\to C$ of every smooth projective geometrically connected curve over every finite field of characteristic two. The plane map from $C$ may depend on the cover. It need not be an embedding. The realization includes the fibers over ramified points without taking a normalization after pullback.

First, any vector bundle $E$ of rank $s$ on $C$ is generated after twisting by an ample line bundle power by at most $2s$ sections. Fix a very ample bundle with a nonzero section $h$. After a first twist choose $s$ sections independent at the generic point, using global generation. Failure to span has finite support. Multiplying by high powers of $h$ leaves all possible failures in one fixed finite set, enlarged by the zero divisor of $h$. For high enough twist, restriction of sections to the corresponding reduced finite subscheme is onto by Serre vanishing. Choose $s$ more sections giving a basis over every residue field there. This argument does not require an infinite constant field.

Take the finite locally free algebra $A=f_*\mathcal O_Y$. Choose $M=2n$ generators of $A\otimes L$ after twisting as above. The map
$$
         \operatorname{Sym}^2\mathcal O_C^M\longrightarrow A\otimes L^2
$$
is onto by the unit. Its kernel has rank $R=\binom{M+1}{2}-n$. Give the kernel $2R$ generators after a common twist. These give $2R$ quadrics in $M$ variables with a common coefficient line bundle. They define a map to the fixed projective space of such lists since the coefficients never vanish simultaneously.

Locally trivialize $L$ and choose $n$ linear combinations of the coordinates mapping to an algebra basis including the unit $e$. This is possible locally by the surjection and the fiberwise nonvanishing of the unit. Use the remaining coordinates for the kernel. The quadrics contain every product of a kernel coordinate with any coordinate, so all kernel coordinates vanish on projective charts. The products of the algebra-basis coordinates equal $e$ times their linear multiplication tables. At $e=0$ all coordinates square to zero and the projective locus is empty. On $e=1$ the multiplication relations present exactly $A$, since they reduce every monomial to a linear combination of the given basis and these images remain independent. This proves the assertion on schemes. Apply Section 1 to the universal list. In arbitrary characteristic the same proof uses the corresponding degree-$p+1$ host.

**Tensor products of covers.** For degree-$n$ finite étale covers, the pushforwards of the constant sheaf are permutation local systems. A fiber product of any number of these covers gives their tensor product by the geometric fiber description. If the joint action on the ordered tuple of fibers is faithful as a collection of actions, the associated monodromy group can also be recovered from its action on the disjoint union. Powers of that union contain a regular orbit by taking a tuple listing all its points. Thus all characteristic-zero representations of this finite image occur as summands of permutation systems obtained from the fixed format. This assertion uses fiber products and summands, without bounding their number.

## 3. One host for the applications

Take the finite disjoint union of these projective inputs over $\mathbb F_2$.

* The universal list for $n=5$, used in [the orthogonal example](Excursions.md). Arbitrarily many degree-five paths can be used on this one host.
* The projective family of plane cubics
  $$
                 y^2z+xyz=x^3+a x^2z+bz^3
  $$
  over the affine coefficient chart, homogenized in the coefficient variables over a projective plane. It is used over $b\ne0$ in [the exceptional example](Exceptional.md). One may also include the product of sixteen such families and a projective line, over the projective product of parameter spaces, to obtain the cohomological summands there from a single extension scheme.
* The quartic family over the blown-up rational surface in [the conductor example](Conductor.md), given by equations over $\mathbb F_2$ and used over $\mathbb F_4$.

The resulting **one fixed rational smooth cubic over the prime field** suffices for all three, with scalar extension when indicated. The dimension, equation and incidence rank are independent of the tuple length in the orthogonal example and of all conductor bounds in the other examples. The paths, number of factors, projectors and coefficient fields are extra data. The target groups of the automorphic statements act on the parameter spaces of representations. There is no assertion that these groups act as automorphisms of $X$.
