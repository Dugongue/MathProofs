# High derivatives across the left half of the critical strip

This chapter uses the coefficient estimates proved in the preceding chapters *A limiting curve and a two-term count for the nonreal left zeros of high zeta derivatives* and *A uniform left half-plane theorem for high derivatives of Euler's eta function*. We refer to their numbered formulas as (Z) and (E), respectively.

[Levinson and Montgomery](https://archive.ymsc.tsinghua.edu.cn/pacm_download/117/6174-11511_2006_Article_BF02392141.pdf) proved, on the Riemann hypothesis, finiteness of the nonreal zeros of each fixed positive-order zeta derivative to the left of the critical line. The following asymptotic describes the zeros in the open region between the imaginary axis and the critical line as the order grows. It also gives an unconditional family in that region.

## 1. Theorems

Write
$$
 \ell=\log k,\quad L=\log k-\log\log k,\quad r=k/\ell,\quad b=e^{-1}.
$$
For large $k$ put $T_k=r b_k$ where $b_k$ is the imaginary-axis intersection parameter from §5 of the limiting-curve chapter, so $T_k\sim k/(e\log k)$.

**Strip theorem.** For any fixed real $A<B\le1/2$, the number of zeros of $\zeta^{(k)}$ with
$$
               A<\Re s<B,\qquad 0<\Im s\le\exp(\sqrt k/2)
$$
is
$$
                    \frac{e+e^{-1}}{2\pi}(B-A)L+O_{A,B}(1).
                                                        \tag{1}
$$
They are simple for large $k$. They lie at
$$
          \Im s=T_k-b(1-\Re s)+O_{A,B}(1/\log k),
                                                        \tag{2}
$$
and the difference between successive zeros in order of increasing real part is
$$
                 \frac{2\pi b(1+ib)}{(1+b^2)\log k}
                              +o(1/\log k).             \tag{3}
$$
All these statements through the given height are unconditional. They hold with **no upper height cutoff** if only finitely many zeros of $\zeta$ have real part greater than $1-B$. In particular under RH the number of upper zeros with $0<\Re s<1/2$ is
$$
                         \frac{e+e^{-1}}{4\pi}L+O(1).
$$

**Simplicity theorem.** Unconditionally, for all sufficiently large $k$ every nonreal zero of $\zeta^{(k)}$ in $\Re s\le0$ is simple. Thus the possible logarithmic exceptional count in the limiting-curve chapter is removable for simplicity.

**Eta comparison.** If only finitely many zeros of $\zeta$ have real part greater than $1/2$, then for all sufficiently large positive integers $k$ the derivative $\eta^{(k)}$ has no nonreal zero with $\Re s<1/2$. In the same strip $0<\Re s<1/2$, the zeta derivative has the growing count above. The comparison isolates the effect of the pole term in (Z2).

## 2. Zooming in at the imaginary endpoint

Take $s=\sigma+it$, $t>0$, and use $u=(1-\bar s)/r$ so that $\Im u>0$. The conjugate in this coordinate agrees with the representative convention in the limiting-curve chapter. For $\sigma\in[A,B]$ we have $\Re w\ge1/2$ for $w=ru$. In the central region $|u|\le2$, (Z7), (Z11) and (Z12) force every zero in question into a neighborhood of $ib$. Indeed $|u|\le1/10$ is excluded by dominance of the pole, and at positive height in the remaining range the larger saddle must balance the constant. At $|u|\ge2$ up to the stated cutoff, $D=\log(k+|w|)\le\sqrt k$ for large $k$, and the outer estimate (Z5) excludes such zeros because $|\Im w|\to\infty$. This last exclusion uses only the bound $|\Im V|\ge(\pi/4)|\Im w|$ of §3 there, valid for $\Re w\ge1/2$.

On a fixed small disk about $ib$, (Z11) and (Z12) give
$$
                       \Pi_k(u)=1+e^{kG_k(u)}(1+o(1))
$$
on the right side of the imaginary axis. The same holds just to its left. Indeed the derivative estimate (Z6) holds throughout this disk and along the vertical path to the real axis by the central saddle construction. The difference of logarithms used in (Z12) has the common logarithmic singularity removed. Consequently the displayed estimate holds across the endpoint, where $G_k$ is injective and its derivative stays bounded away from zero.

Let $y_1=\Im G_k(ib_k)$ and $\Delta_j=(2j+1)\pi-k y_1$. In the $kG_k$ coordinate there is exactly one simple zero within $o(1)$ of each $(2j+1)\pi i$ near the endpoint, away from the edge of the coordinate patch. This follows by Rouché on circles of arbitrarily small fixed radius, and the displayed estimate excludes any other zeros there. By local inversion, uniformly for $|\Delta_j|\le C\ell$ with $C$ fixed, the resulting zeros satisfy
$$
          1-\bar s_j=iT_k+\frac{i\Delta_j}{\ell G_k'(ib_k)}
                              +o(1/\ell).               \tag{4}
$$
Indeed the quadratic Taylor remainder in $u$ is $O((\ell/k)^2)$, which after multiplication by $r$ is $o(1/\ell)$. All strip zeros have $|\Delta_j|=O_{A,B}(\ell)$ since the real component of the inverse tangent is bounded away from zero there, as shown in the proof of (Z14).

The next term is needed to obtain a bounded error in the count. Formula (Z13) and the expansion of $b_k$ at the end of the limiting-curve chapter yield
$$
 b_k=b+b\frac{\log\ell}{\ell}+O(1/\ell),\qquad
 G_k'(ib_k)=(1-i/b)\left(1-\frac{\log\ell}{\ell}\right)
                                  +O(1/\ell).
$$
In particular $\ell G_k'(ib_k)=(1-i/b)L+O(1)$. The real and imaginary parts of $i/(1-i/b)$ are $-b/(1+b^2)$ and $b^2/(1+b^2)$. Substituting in (4) proves (2) and (3). The allowable interval of $\Delta_j$ has length $(B-A)(1+b^2)L/b+O(1)$ with at most a bounded ambiguity at the ends. Counting the grid of mesh $2\pi$ proves (1).

## 3. Differentiation eliminates the possible multiple zeros

In the limiting-curve proof the only region where simplicity of nonreal left zeros was not established is
$$
                    |u-a_k|\le C_3/r
$$
near the real endpoint. Work in the variable $w=ru$. On every fixed-radius disk about the real point $ra_k$, equations (Z11) and (Z12) give
$$
 \Pi_k(w/r)=1+2e^{P(w)}\big(\cos V(w)+E(w)\big),
 \qquad E(w)=o(1),
$$
where
$$
 P(w)=\tfrac{k}{2}(G_k+G_k^*)(w/r),\qquad
 V(w)=\tfrac{k}{2i}(G_k-G_k^*)(w/r).
$$
The error after this normalization is uniformly small because the ratio of the two moduli is bounded for bounded imaginary part. It is analytic and has derivative $o(1)$ on any smaller fixed disk by Cauchy's estimate. Moreover (Z6) and (Z13) give
$$
    V'(w)=-\pi/2+o(1),\qquad P'(w)=(1+1/a+o(1))\ell ,
$$
and both functions are real on the real axis. Thus
$$
 \frac{(d/dw)\Pi_k(w/r)}{2e^{P(w)}P'(w)}
                              =\cos V(w)+o(1).
$$
Every zero of this derivative on $|w-ra_k|\le C_3$ is within $o(1)$ of a real point where $V$ is a half-odd-integral multiple of $\pi$. Indeed the imaginary part of $V$ is bounded below in modulus by a fixed multiple of $|\Im w|$ by vertical integration. Rouché on radius $1/8$ about that point gives one simple derivative zero, real by conjugation. We take the initial fixed radius greater than $C_3+3$ to allow all these disks. Since a multiple nonreal zero would be a nonreal derivative zero as well, the simplicity theorem follows.

## 4. A derivative bound from half-plane stability

This step removes the height cutoff with no assumption about zero spacing. Define $\xi(s)=s(s-1)\pi^{-s/2}\Gamma(s/2)\zeta(s)/2$. We prove the following quantitative statement.

**Lemma.** Let $1/2\le\theta\le1$ and suppose only finitely many zeros of $\xi$ have real part greater than $\theta$. For $s$ in a fixed vertical strip with $\Re s<1-\theta$ and $|t|=|\Im s|$ sufficiently large,
$$
         \zeta^{(k)}(s)\ne0,\qquad \eta^{(k)}(s)\ne0
             \quad\text{if }1\le k\le c\sqrt{|t|}\log |t|
                                                        \tag{5}
$$
for some $c>0$ independent of $k,t$. On the boundary $\Re s=1-\theta$ the only exceptions at these heights are zeros inherited from zeros of $\xi$ of multiplicity greater than $k$.

**Proof.** We first record an elementary stability estimate. Let $P(z)$ be a polynomial all of whose zeros have nonpositive real part. Let $H(z)=e^{\lambda z}P(z)$ with $\Re\lambda>0$. Then
$$
                   |H^{(j+1)}(0)|\ge
                     (\Re\lambda)|H^{(j)}(0)|.           \tag{6}
$$
In fact $\Re(P'/P)\ge0$ on the open right half-plane by partial fractions. Hence $P'+\lambda P$ still has all roots in the closed left half-plane. Iterate and take limits at zero. Inequality (6) passes to locally uniform limits of these polynomials times the same exponential.

Remove from $\xi$ the finite product $Q$ of the factors for the exceptional zeros and their reflections about $1/2$, with multiplicities. The paired Hadamard product from §3 of the limiting-curve proof shows that for $w=1-s$ the function $\xi(w+z)/Q(w+z)$ is a locally uniform limit of polynomials with zeros in the closed left half-plane of $z$. Use $Q=1$ if no factor is removed. By the functional equation,
$$
 \zeta(s-z)=
      C(z)\frac{\xi(w+z)}{Q(w+z)},\qquad
 C(z)=\frac{2\pi^{(s-z)/2}Q(w+z)}
               {(s-z)(s-z-1)\Gamma((s-z)/2)} .
$$
On $|z|\le |t|/4$ at sufficiently large $|t|$, $C$ is nonzero and analytic. Write $C(z)=C(0)e^{\lambda z}R(z)$, with $\lambda=C'(0)/C(0)$. Stirling gives
$$
 \Re\lambda=\tfrac12\log(|t|/(2\pi))+O(1/|t|),
 \qquad |(\log C)''(z)|\ll 1/|t|.
$$
The constants can depend on the exceptional polynomial. For $\eta(s-z)$ one must multiply by $1-2^{w+z}$. Write this as
$$
     -2 e^{(\log 2)(w+z)/2}\sinh((\log 2)(w+z)/2).
$$
Absorb the exponential into $C$, adding $\tfrac12\log 2$ to $\Re\lambda$. The hyperbolic sine has the required polynomial approximation by its ordinary paired product, since its zeros after translation by $w$ have strictly negative real parts. Thus in either case the function has the form $C(0)H(z)R(z)$ with (6).

Take $p=2k/\Re\lambda$. For the stated range of $k$ with $c$ sufficiently small, $p\le |t|/4$ and $|R(z)-1|\le1/2$ on $|z|=p$ by integrating the second derivative bound. Using (6), Cauchy's estimate and $R(0)=1$ gives
$$
 \begin{split}
 |(HR)^{(k)}(0)-H^{(k)}(0)|
 &\le\frac12 |H^{(k)}(0)|
           \sum_{j=1}^k\frac{k!}{(k-j)!\,p^j(\Re\lambda)^j}\\
 &\le\frac12 |H^{(k)}(0)|.
 \end{split}
$$
If $H(0)\ne0$, (6) gives $H^{(k)}(0)\ne0$. At a zero of $H$ of multiplicity $m$, the same argument starts at $H^{(m)}(0)\ne0$ when $k\ge m$, and the derivative plainly vanishes if $k<m$. This proves the lemma. $\square$

Taking $\theta=1-B$ excludes all heights above $\exp(\sqrt k/2)$ in the open strip of (1) for large $k$. For the eta comparison use $\theta=1/2$ and the lemma on $0\le\Re s<1/2$ above that height. At smaller heights this strip lies in (E8), where (E9) forces all zeros within $o(1)$ of real level points. To use the radius $1/8$ disk there at the strip edge, one may enlarge the domain of (E8) from $x\ge-1/2$ to $x\ge-3/4$. The saddle disks still have real part of $w+z$ bounded below by a multiple of $\sqrt{k}$ in the present height range. In the complementary arc estimate, $H(s)\gg (1+|t|)^{-1/4}$ in place of $H(s)\gg1$, so only an extra $\exp(O(\sqrt k))$ factor enters the exponentially negligible term. All the remaining estimates in (E8)–(E9) are unchanged with $\Re w\ge1/4$. The same disk argument therefore excludes nonreal zeros. For $\Re s\le0$ the high-order eta theorem applies outright. $\square$
