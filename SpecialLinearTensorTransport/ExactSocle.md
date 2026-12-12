# A geometric obstruction for the repeated socle construction

In [SmallExcess, Sections 2–3](SmallExcess.md) Version A attains the desired socle threshold over three elements with a geometric border rank allowance. Its geometric border rank $R$ satisfies
$$
           N+l-3n-\lfloor a/2\rfloor \ \le R \le N+l+a .
$$
Thus for the parameters of Section 5 there, $R=N+(1+o(1))l$. This rules out smoothing that entire construction, including the joined hard algebra. It leaves open whether a different smoothable construction can remove the additive $\log_3\log_3 N$ from Version B.

The proof uses the commuting extension method of Strassen, discussed in [Koiran](https://arxiv.org/abs/2401.01302). We use both invertible contractions to constrain the space lost in compressing a diagonal extension. See also [Jelisiejew, Landsberg and Pal](https://arxiv.org/abs/2205.05713) on minimal border rank and [OpenAI, *Arithmetic tensor geometry*, Section 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf) for tensor context.

## A compression bound

Work over an algebraically closed field. Let $T:X\times Y\to V$ have three equal dimensions $N$ and fix $x_0,y_0$ with $L=T(x_0,-)$ and $P=T(-,y_0)$ invertible. Use the normalized product
$$
         u*v=T(P^{-1}u,L^{-1}v)
$$
on $V$. Fix $H\subset V$ of dimension $m$ and $a\ge2$ independent functionals $\lambda_0,\dots,\lambda_{a-1}$ vanishing on $H$. Write $B_i$ for the matrix of $\lambda_i(u*v)$ on $H\times H$. Suppose $B_0$ is invertible and put $A_i=B_0^{-1}B_i$.

For $j\ge0$ let $U_j$ be the span of images of $[A_i,A_h]$ acted on by words of length at most $j$ in the $A_i$. If $R$ is geometric border rank, put $e=R-m-a\ge0$ by conciseness. Then
$$
    \dim U_j\le
       \binom{a+j+1}{j+2}-a+
        e\left(\binom{a+j}{j+1}-1\right).                    \tag{1}
$$
In particular the simultaneous commutator image has dimension at most $\binom a2+e(a-1)$.

To prove this, first use a general sum of $R$ rank-one terms near the specified product in the Zariski sense. Each first and second input factor can be scaled to take value one on $x_0$ and $y_0$ respectively, absorbing the changes in output vectors $c_z$. We may require each $\lambda_0(c_z)$ nonzero. Indeed these conditions are dense open on the parameter space, and so are the three required invertibilities since the specified tensor is in the closure. In normalized coordinates the product is
$$
       u*v=C(\alpha(u)\star\beta(v)),\qquad C\alpha=C\beta=I,
$$
where $C$ has columns $c_z$, $\star$ is coordinate multiplication and the two maps collect the corresponding normalized input factors. The identities follow by evaluating on the fixed arguments.

Put $D=\operatorname{diag}(\lambda_0(c_z))$ and $D_i=\operatorname{diag}(\lambda_i(c_z)/\lambda_0(c_z))$. Identify $H$ with $\beta(H)$. Then $A_i$ acts by $\pi D_i$ on this space, where $\pi$ is the projection onto $\beta(H)$ along $K=\ker((\alpha|_H)^tD)$. Indeed the restriction of $(\alpha|_H)^t D$ to $\beta(H)$ is $B_0$ in the indicated bases, and its composition with $D_i\beta|_H$ is $B_i$.

The space $K$ contains the $a$ independent vectors $D_i\mathbf1$ since $\lambda_i C\alpha|_H=0$ and $C$ is onto. Complete them by $e$ vectors $w_s$ to a basis of $K$. Let $F_b$ for $b\ge1$ be spanned by degree $b$ monomials in the $D_i$ applied to $\mathbf1$ and degree $b-1$ monomials applied to the $w_s$. These are nested since $D_0=I$, and $F_1=K$. Commutators have image in $\pi F_2$, by replacing the inner $\pi$ in $\pi D_i\pi D_h$ by $I+(\pi-I)$ and using commutativity of the diagonal matrices. Likewise $\pi D_i\pi F_b\subseteq\pi F_{b+1}$. Thus $U_j\subseteq\pi F_{j+2}$, and counting monomials and subtracting $\dim K$ gives (1). The result passes to the specified tensor by vanishing of minors of the concatenated word matrices on the open set of invertibilities.

## Application

Use the unit in both input slots of the whole algebra in Version A. Take $H$ to be the sum of the $l$ hyperplanes of coordinate sum zero and $\lambda_i$ the coordinates on $W$, extended by zero. Here $m=l(M-1)$ and $N=m+a+3n$. On one hyperplane let $Q=I-\mathbf1\mathbf1^t/M$ and $E_i=\operatorname{diag}(z_i)_{z\in S}$ for $1\le i\le d=a-1$. The first form is the dot product and $A_i$ acts as $QE_i$ on this hyperplane. The vectors $p_i=QE_i\mathbf1$ are independent since $S$ affinely spans. Direct multiplication gives
$$
           [A_i,A_h]=(p_h p_i^t-p_i p_h^t)/M .
$$
For $i\ne h$ the image is the span of these two vectors by nonsingularity of the dot product on the hyperplane. Thus for $d\ge2$ the simultaneous commutator image has dimension $d$ per copy, hence $ld$ in total by block diagonality. Equation (1) gives $ld\le ad/2+(R-m-a)d$, proving the stated lower bound. The upper bound is the explicit restriction in [SmallExcess, Section 3](SmallExcess.md). Smoothability would give $R=N$ by degeneration from split multiplication and the invertible contraction. The excess shown here precludes this for $l>3n+\lfloor a/2\rfloor$.
