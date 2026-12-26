# Fixed hypersurfaces and uniform multiplication by every form of a given degree

Work over any infinite field $k$ in $R=k[x_1,\dots,x_n]$, $n\ge3$. Put $P(j)=\binom{n-1+j}{n-1}$ and $N(j)=\binom{n-2+j}{n-2}$ for $j\ge0$, and zero for negative arguments. Let $C=C_{n-1}$ be the [refined sufficient count](StrongRefined.md). Write $[F]_+$ for truncation of a formal series starting at its first nonpositive coefficient.

## A fixed hypersurface of arbitrary degree

Fix any nonzero homogeneous polynomial $G$ of degree $a\ge1$. Take a list of degrees $d_i$ with minimum $d\ge1$ attained at least $C$ times. For general forms $f_i$ of these degrees,
$$
 H_{R/(G,f_1,\ldots,f_r)}(z)
 =
 \left[\frac{(1-z^a)\prod_i(1-z^{d_i})}{(1-z)^n}\right]_+.
$$
In particular one generator may have degree strictly below all the others, and its coefficients may be prescribed arbitrarily subject to nonvanishing.

Indeed the [mixed series theorem](Mixed.md) applies to $A=R/(f_i)$, since $C\ge2^{n-1}$ and at its cutoff the minimum-degree terms alone give weight sum at least one. For the no-failure cutoff $2d-1$ this follows from $P(2d-1)\le2^{n-1}P(d-1)$ by the two-lift count. By [prescribed hypersurface multiplication](Fixed.md), the desired Hilbert function at $T$ is
$$
 \max(0,\dim A_T-\dim A_{T-a}).
$$
Through the first zero of $A$ the untruncated product for $A$ agrees with its Hilbert function up to but excluding that zero, where the untruncated coefficient is nonpositive. Hence the displayed difference agrees with the untruncated hypersurface product until its first nonpositive coefficient, which occurs no later than that zero of $A$. From the first zero onwards the hypersurface quotient stays zero by generation in degree one. This gives the formula.

## A single tuple that works for every hypersurface

Now let $A$ be the quotient by $r\ge C$ general forms of common degree $d$. Fix $a\ge1$ and define
$$
 B(j)=P(j)-P(j-a),\qquad
 U_t=B(t-d),\qquad V_t=B(t),\qquad L_t=\max(C,V_t/U_t)\quad(t\ge d).
$$
These dimensions are independent of the choice of a nonzero form of degree $a$.

**Uniform surjectivity.** If $d\le T<2d-1$ and
$$
 (T-d+1)(r-L_T)\ge P(a)-1, \tag{1}
$$
then for a general tuple the map $G:A_{T-a}\to A_T$ is surjective for **every** nonzero $G\in R_a$ simultaneously. The conclusion persists in all higher target degrees.

**Uniform injectivity.** If $T\ge d$ and some integer $j\ge0$ satisfies
$$
 t=T+j<2d-1,\qquad V_t\ge r U_t,\qquad N(j)\ge P(a), \tag{2}
$$
then for a general tuple the map $G:A_{T-a}\to A_T$ is injective for **every** nonzero $G\in R_a$ simultaneously.

For $T<d$ injectivity is automatic. For $T\ge2d-1$ the target is zero by [the full-series theorem](AllDegrees.md). The criteria leave intermediate degrees undecided. Both uniform statements hold even for forms chosen over the algebraic closure after the tuple has been chosen.

## Functional strata on a variable hypersurface

In the proof work over the algebraic closure. For $d\le t<2d-1$ write $e=t-d$ and $h=2d-t$. First assume $h\ge H(e)$ with $H$ from [the refined count](StrongRefined.md). For each nonzero $G$ put $B_G=R/(G)$ and let
$$
 Z_q(G)=\{[\lambda]\in\mathbf P(R_t^*): \lambda(G R_{t-a})=0,\ 
 \operatorname{rank}((u,v)\mapsto\lambda(uv)\text{ on } R_e\times R_d)\le q\}.
$$
The rank here is also the rank on $(B_G)_e\times(B_G)_d$, since multiples of $G$ pair to zero. We have
$$
 \dim Z_q(G)\le L_t q-1. \tag{3}
$$
For $G=x_1^a$ this follows by taking the finite union of the filtered rank strata in [the layer argument](Strong.md) with the [refined interval estimate](StrongRefined.md). If $a>t$, (3) follows directly from the ambient rank bound of [the all-degree proof](AllDegrees.md), since $C\ge2^{n-1}$ and $B(t)=P(t)$. For $a\le t$ and arbitrary $G$, proceed as follows. Choose coordinates and scale so that $G(1,0,\ldots,0)=1$. The family $G_u=G(x_1,u x_2,\ldots,u x_n)$ specializes to $x_1^a$. The equations of $Z_q(G_u)$ define a closed subset of the product of the parameter line with projective space. Fiber dimension is upper semicontinuous by properness, and every nonzero parameter gives an isomorphic fiber by a linear change of variables. This proves (3).

Let $D=rP(d)$ denote the dimension of the tuple space. Consider the incidence of a tuple and a projective functional annihilating the image of
$$
 M_t(G):(B_G)_e^r\longrightarrow(B_G)_t,\qquad (u_i)\mapsto\sum_i f_i u_i .
$$
On the exact rank-$q$ part, (3) bounds the incidence dimension for fixed $G$ by
$$
 D-1+(L_t-r)q, \tag{4}
$$
since each generator satisfies $q$ independent conditions. Here $1\le q\le U_t$ by monomial factorization and passage to the quotient.

## Proof of uniform surjectivity

We use a rank lower bound for tuples with no common projective zero. This is a nonempty open condition since $r\ge C\ge n$ and pure powers of the variables have no such zero. Suppose $\lambda$ occurs in (4) for such a tuple. Then
$$
 q\ge e+1. \tag{5}
$$
To see this, let $K$ be the homogeneous ideal whose degree-$i$ component for $0\le i\le t$ is the kernel of the pairing $R_i\times R_{t-i}\to k$ given by $\lambda$, and which contains all higher components. This is an ideal by multiplication of test forms. Complementary ranks give $\dim(R/K)_e=\dim(R/K)_d=q$, and all $f_i$ belong to $K_d$.

If $1\le q\le e$, let $J$ be the ideal generated by the components of $K$ through degree $e$. Macaulay's growth theorem bounds $\dim(R/J)_i$ by $q$ for every $i\ge e$, and these dimensions cannot increase, since the Macaulay successor of an integer at most its degree is that same integer. At degree $d$ the dimension is at least $q$ because $J\subseteq K$. Hence $J_d=K_d$, and $R/J$ has dimension $q$ in degrees $e$ and $e+1$ because $d>e$. Gotzmann persistence now gives dimension $q$ in all degrees from $e$ onwards. For this constant case see [Ståhl, Gotzmann’s persistence theorem for finite modules](https://arxiv.org/abs/1411.7940), Theorem A over a field. Thus $J$ has a projective zero by the homogeneous Nullstellensatz, contradicting $f_i\in J_d$ for all $i$. This proves (5).

Apply this with $t=T$. If $h<H(e)$, the ambient quotient already vanishes by the reduction in [StrongRefined](StrongRefined.md). Otherwise (1), (4) and (5) bound the incidence dimension for any fixed $G$ on the open set of tuples without common projective zeros by $D-1-(r-L_T)(e+1)$. Allowing $[G]$ to vary adds at most $P(a)-1$ parameters, so the total dimension is at most $D-1$. A general tuple therefore has no annihilator for any $G$, proving $(A/GA)_T=0$ simultaneously. This vanishing persists in every higher degree.

## Proof of uniform injectivity

Take $t=T+j$ as in (2). In this case $h\ge H(e)$ automatically. Indeed
$$
 V_t/U_t\le P(t)/P(e)
$$
because $P(i-a)/P(i)$ increases weakly with $i\ge0$ by the product formula. If $h<H(e)$ the ambient ratio is strictly below $2^{n-1}$ by the refined proof, contradicting (2).

Since $L_t=V_t/U_t\ge r$, (4) and $q\le U_t$ bound the total incidence dimension at fixed $G$ by $D-1+V_t-rU_t$. On the locus where $M_t(G)$ has kernel of dimension at least $b\ge1$, the projective annihilator has dimension at least $V_t-rU_t+b-1$. The fiber dimension bound therefore puts that locus in dimension at most $D-b$.

Now suppose $M_T(G)$ has a nonzero kernel vector. Choose coordinates making $G$ monic in $x_1$ up to a scalar. Then $B_G$ is free over $k[x_2,\ldots,x_n]$ by monic division. Multiplication of the kernel vector by all monomials of degree $j$ in those $n-1$ variables gives $N(j)$ independent kernel vectors of $M_t(G)$, since a nonzero vector in a free module over a domain has zero annihilator. Thus failure at $T$ occurs in dimension at most $D-N(j)$ for fixed $G$. Allowing $[G]$ to vary raises the bound by at most $P(a)-1$, giving total dimension less than $D$ by (2). The varying kernel conditions are algebraic, as is seen using the free bases on each monic coordinate chart or by adjoining columns of multiples of $G$ in the polynomial ring.

Consequently $M_T(G)$ is injective for every $G$ on one nonempty open of tuples. If $Gg=\sum_i f_i u_i$ in degree $T$, this injectivity forces each $u_i$ divisible by $G$. Cancellation in $R$ shows $g\in(f_i)$ and proves the assertion. The incidence bounds exclude proper closed subsets after taking closures, and all the conditions descend to the infinite ground field. $\square$