# Common rational junctions on one curve without a distinguished star

The secant calculation in *Every computably enumerable graph by exact distances on one smooth cubic* realizes higher intersections as well. This removes the distinguished point from *Universal finite intersection patterns of line stars on a smooth cubic*.

**Theorem.** Assume [the Diophantine definition of the integers by Bhargava and Burungale](https://arxiv.org/abs/2611.16130). For each $d\ge2$ there is a smooth Fano cubic over $\mathbb Q$ and one computable sequence of rational marks on a rational normal curve of degree $2d$ in its span with the following properties.

* Every computably enumerable simplicial complex on $\mathbb N$ with faces of size at most $d$ occurs on a computably selected subsequence. A nonempty finite set is a face exactly when its marks admit a common rational junction, a point other than the given marks joined to each by a rational line.
* Any set of at most $d$ distinct marks in the whole sequence has a common junction over every completion. No set of more than $d$ marks has a common rational junction.
* On the selected subsequence the distance between two distinct marks is two if the pair is a face and three otherwise, with one fixed line serving as the middle line of all three-step paths supplied by the construction.

Here the complexes include all singletons. For $d\ge3$ one can fix all pair distances at two on the chosen subsequence and prescribe an arbitrary computably enumerable $d$-uniform hypergraph of common junctions, keeping every smaller set soluble. In particular there are arbitrarily large minimal failures of the local-to-global principle for such intersections as the dimension varies.

## The curve

Use the notation and cubic formula of *Every computably enumerable graph by exact distances on one smooth cubic*. Replace the constants there by

$$
 \tau=\frac1{100d^2},\qquad
 \rho=\frac{1-(d-1)\tau^2}{1+(d-1)\tau^2},\qquad
 \sigma=\frac{2\tau}{1+(d-1)\tau^2}.
$$

On the same arc $u>0$, $3/5\le v\le2/3$, $u^2+v^2=1$, write $v+iu=e^{i\theta}$. Use the sphere vector

$$
 a=\big(-\rho u^2,\rho uv,\rho v,
   (\sigma\sin j\theta,\sigma\cos j\theta)_{1\le j\le d,\ j\ne2},0\big).
$$

All coordinates are rational polynomials in $u,v$. Its norm is one by $\rho^2+(d-1)\sigma^2=1$. Together with the leading coordinate one, the entries span the constant and all sine and cosine harmonics of orders one through $d$. The missing second harmonic is recovered from $1-2u^2$ and $2uv$. This is the complete degree-$d$ linear system induced from the plane on the projective conic. Indeed, after extending scalars to include $i$, the $2d+1$ functions become a basis of Laurent monomials of exponents from $-d$ to $d$ in $v+iu$. Hence the closure is a rational normal curve of degree $2d$.

The secant bound remains valid. The derivative of $a_1$ with respect to $v$ is at least $6\rho/5$. For the other coordinates the squared speed divided by $\rho^2$ is at most

$$
 \frac54+\frac{\sigma^2}{\rho^2}\frac{1}{1-v^2}\sum_{j=1}^d j^2
 \le \frac54 +18\tau^2 d^3 < \frac{36}{25}.
$$

Here $|d(uv)/dv|\le1/2$, $\sigma/\rho\le3\tau$, and $1/(1-v^2)<2$. Integration gives $\|\delta_\perp\|\le\delta_1$ on all oriented secants.

## The labels

Use a projective family over $\mathbb P^d$ of coefficient vectors $A$ of binary forms of degree $d$, with $A_d\ne0$ on its rational image. The same Segre and Veronese conventions give coordinates $z_{iI}=A_i b_I$. For each $0\le j\le d$ pick a rational linear form $\lambda_j(s)$ on the leading and sphere coordinates with

$$
 \lambda_j(1,a)=v^j .
$$

Such forms exist by the span just proved, or directly by the cosine addition identities. Give them zero coefficient on the last, identically zero, coordinate $s_{\mathrm{last}}$. Replace the label term by

$$
 H(s,y)=\sum_{j=0}^d \lambda_j(s)\sum_I Y_{jI,dI}-2s_{\mathrm{last}}h.
$$

At $y=(zz^{\mathsf T},0,0)$ this evaluates on the mark to $A_d(\sum_I b_I^2)\sum_j A_j v^j$, so each rational mark tests precisely one root.

Keep the trace forms, the normal terms and the whole cubic formula unchanged apart from these dimensions and coefficients. Smoothness follows by the same reduction at five. The fixed middle line uses $e_{\mathrm{last}}$ in place of $e_6$ and again meets a line from each mark at parameter $u$. For any common junction of two or more marks, the subtraction of the two polar conditions of any pair forces $r=U=0$ by the secant bound. The remaining equations are $q=c=0$ and the label conditions at all the marks. Hence rational junctions correspond exactly to rational witnesses of forms vanishing at every listed parameter. This proves the bound of $d$ and leaves singleton junctions available from the fixed middle line construction.

## The universal family

Take the same computable list of distinct rational parameters $v_n$ on the arc and a computable pairing strictly increasing in the second index. For every program $e$ enumerating finite nonempty sets $J$ of size at most $d$, include for each output the monic form

$$
 \big(T-v_{\langle e,\min J\rangle}\big)^{d-|J|}
 \prod_{j\in J}\big(T-v_{\langle e,j\rangle}\big).
$$

Repeated roots pad the degree without adding labels. This computably enumerable list of rational coefficient vectors is the exact rational image of a projective family by the argument in Section 6 of the graph construction, using Davis–Putnam–Robinson–Matiyasevich, the cited Diophantine definition and [Poonen's Theorem 1.3](https://arxiv.org/pdf/0712.1782). As there, adjoin the product of the base with the finite root scheme of $(T^2-13)(T^2-17)(T^2-221)$ to allow every label locally, leaving the rational image unchanged. Every set of at most $d$ listed parameters lies in the roots of a monic degree-$d$ form. The homogeneous forward witness formula therefore gives the required local junctions.

For an enumerator of a complex, choose indices $\langle e,j\rangle$. A finite nonempty set of them is contained in the roots of a rationally witnessed form if and only if the corresponding vertices are contained in some enumerated face, equivalently if they form a face. This proves the theorem.
