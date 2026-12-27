# Discrete period volumes for nonconstant stationary profiles

Let $C=C_{\rm LO}$, $U=-e_{\rm UEG}$, $\alpha=4C/3$ and $h=4\pi/\alpha$. Consider the mean-one periodic intensities $u^3$ in [Periodic intensity](PeriodicIntensity.md) with $v-\alpha u$ constant. The following conclusion applies at every contrast and does not require periodic configurations.

**Theorem.** For every finite $M$ there are only finitely many possible period cell volumes at most $M$ among all such nonconstant profiles. This includes nonprimitive periods. In arbitrary units the volume in the theorem is the expected particle count in the cell.

We prove this for the larger class of smooth positive nonconstant periodic solutions of
$$
-\Delta u=h(u^3-1),\qquad
\langle u^4\rangle+2\langle u\rangle=3U/C,\qquad
\langle\nabla u\otimes\nabla u\rangle
=\tfrac13\langle|\nabla u|^2\rangle I ,
\tag{1}
$$
where brackets mean period averages. These equations follow from the cited comparison. The proof is informal. It does not show that the set of admissible volumes is empty or that they have to be integers.

## Compactness under a volume ceiling

Write $V$ for the volume, $L=\max u\ge1$ by $\langle u^3\rangle=1$, and $\ell$ for the shortest nonzero period vector length in the chosen lattice. With $e$ its unit direction, $z=\partial_e u$ is nonzero as a function by isotropy and nonconstancy. It has zero integral on each segment in that direction of length $\ell$. Integrating the one-dimensional periodic Poincaré inequality over starting points and using translation invariance gives
$$
(2\pi/\ell)^2\langle z^2\rangle
\le\langle|\nabla z|^2\rangle
=3h\langle u^2 z^2\rangle
\le 3hL^2\langle z^2\rangle .
$$
Hence $\ell L\ge 2\pi/\sqrt{3h}$. About a maximum point $x$, rescale to $w(y)=u(x+y/L)/L$. This function is between zero and one, with $w(0)=1$ and $|\Delta w|\le h$. The interior gradient estimate on the unit ball gives $w\ge1/2$ on a ball of fixed radius $r>0$. Decrease $r$ so that the corresponding original ball of radius $r/L$ embeds in the torus. Its integral of $u^4$ is at least $c L$, whereas the full integral is at most $3V$. Consequently $L$ is bounded above and $\ell$ is bounded below uniformly for $V\le M$.

The lattice bases can be chosen in a compact subset of the positive determinant matrices. For details, the lattice ball packing gives a positive volume lower bound. Choose a shortest vector $b_1$ and project the lattice orthogonally onto its perpendicular plane. Since $b_1$ is primitive, the projected lattice has area $V/\ell$. Its shortest length is at least $\sqrt3\,\ell/2$, by lifting and reducing the component along $b_1$ to length at most $\ell/2$. Ball packing bounds $\ell$ and this projected shortest length above. Choose a shortest projected vector, complete it to a planar basis and reduce the other basis vector along it. Its remaining perpendicular component has length equal to area divided by the projected shortest length. Lifting both vectors and reducing along $b_1$ gives a bounded basis, which we orient positively. The determinant lower bound controls its inverse.

With basis matrix $P$ pull the profile back to the unit torus by $x=P y$. Uniform ellipticity and the supremum bound give uniform higher derivative bounds by elliptic bootstrapping. Every sequence has a subsequence converging in the basis matrix and in the $H^2$ norm of the pulled-back functions. The limit might be constant or have zeros.

## The volume cannot vary on an arc

In unit torus coordinates let $w$ denote the pulled-back profile and let $g=P^{-\top}\nabla w$. Use the action
$$
A(P,w)=\int_{[0,1]^3}\left(\frac{|g|^2}{2h}-\frac{w^4}{4}+w\right)dy .
$$
The first equation in (1) is precisely stationarity with respect to $w$. Testing that equation with $w$ gives $A=(\langle u^4\rangle+2\langle u\rangle)/4$, fixed on (1). Along any differentiable arc of solutions let $B=P'P^{-1}$. Only the explicit matrix variation contributes to the derivative. By the third equation,
$$
0=A'=-h^{-1}\int g^\top B^\top g
=-\frac{\int |g|^2}{3h}\frac{d}{dt}\log\det P.
$$
On any arc of nonconstant solutions the determinant is therefore constant. This computation requires no sign assumption on the solutions.

## Local finite-dimensional reduction

Suppose infinitely many distinct volumes occur below the ceiling. Extract a convergent subsequence as above with limit $(P_0,w_0)$ of determinant $V_0$, discarding any term of volume $V_0$. In the spaces $H^2\to L^2$ of real periodic functions on the unit torus the equation map
$$
(P,w)\longmapsto -\operatorname{div}(P^{-1}P^{-\top}\nabla w)-h(w^3-1)
$$
is real analytic by Sobolev embedding. At the limit its function derivative is self-adjoint elliptic with finite-dimensional kernel $E$, and is invertible from $H^2\cap E^\perp$ onto $L^2\cap E^\perp$ by the compact resolvent spectral theorem and elliptic regularity. Orthogonality uses $L^2$. The analytic implicit function theorem applied to the projection onto $E^\perp$ expresses nearby solutions as $w_0+z+\psi(P,z)$ for $z\in E$ and an analytic complement $\psi$.

The remaining equation in $E$, the moment and isotropy equations, and the strict inequalities $\int |g|^2>0$ and $(\det P-V_0)^2>0$ define a semianalytic subset of the finite parameter space near $(P_0,0)$. Positivity is deliberately omitted so the description uses only finitely many analytic tests. The limiting parameter belongs to its closure. By [Ruiz, Curve Selection (7.2)](https://www.numdam.org/article/PSMIR_1986___4_29_0.pdf) an analytic arc starts at the limit and satisfies these tests for all sufficiently small positive parameters. Lifting the arc gives nonconstant solutions of (1) on the open arc. Their determinant is constant there and by continuity equals $V_0$, contradicting the last strict inequality. This proves finiteness.
