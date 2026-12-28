# Deterministic samples for the isotropic flag theorem

The existence argument in *Large isotropic orbits and generation in every characteristic* can be replaced by a deterministic construction. This also gives a short way to include characteristic two without using the logarithm of a shear.

## A discrepancy lemma

Let $m\ge1$, let $p$ be any prime and let $0<\eta<1$. There is an explicit uniform multiset of size $\operatorname{poly}(m,p,1/\eta)$ in $\mathbf F_p^m$ with additive discrepancy at most $\eta$ for every common zero set of any number of polynomials of degree at most two.

Use the standard additive character $\psi$. Put $\epsilon=\eta^2/16$. Choose the smallest positive $h$ with $p^h\ge m/\epsilon$. For independent uniform $a,b$ in $K=\mathbf F_{p^h}$ let
$$
X=(\operatorname{Tr}_{K/\mathbf F_p}(a b^i))_{0\le i<m}.
$$
Every nonzero linear character has expectation of modulus at most $\epsilon$ by averaging first in $a$ and bounding the roots of the resulting nonzero polynomial in $b$. This includes inseparable polynomials by the elementary root bound. Use the sum $X+Y$ of two independent copies. Listing the four field parameters and finding an irreducible polynomial even by exhaustive trial division take polynomial time in the displayed parameters, since $p^h\le pm/\epsilon$.

For a polynomial $Q$ of degree at most two put $f=\psi(Q)$, let $B$ be the polar bilinear form of $Q-Q(0)$, and write $R$ for its rank. Fourier coefficients below are normalized by uniform averaging. The identity
$$
|\widehat f(\xi)|^2=\mathbb E_u\,{\bf1}_{u\in\operatorname{rad}B}
\psi(Q(u)-Q(0)-\xi(u))
$$
follows by differencing and averaging over the base point. The restriction of $Q-Q(0)$ to the radical is additive and thus prime-field linear as a function, also at two. Consequently nonzero coefficients have modulus $p^{-R/2}$ and their number is $p^R$ by Parseval. Nontrivial linear biases of $X+Y$ have modulus at most $\epsilon^2$. When $p^{-R/2}\ge\eta/4$, Fourier expansion gives discrepancy for $f$ at most $p^{R/2}\epsilon^2<\eta$.

Otherwise Cauchy–Schwarz in $X$ and differencing in $Y$ give
$$
|\mathbb E f(X+Y)|^2
\le \Pr[Y-Y'\in\operatorname{rad}B]+\epsilon
\le p^{-R}+\epsilon^2+\epsilon ,
$$
where $Y'$ is independent. The last step expands the radical indicator as the average of characters of its annihilator. Since $|\mathbb E_{\rm unif} f|\le p^{-R/2}<\eta/4$, the discrepancy is again less than $\eta$. Finally any simultaneous zero indicator is the average of the standard characters of all linear combinations of its equations. No factor depending on the number of equations enters the error.

## Consequence for transporter observations

Use the notation of the isotropic flag theorem, with $Q=p^f$ the field size, $n$ the space dimension and $v_p([I:G])\le fb^2$. Take $m=nf$ and $\eta=Q^{-60b}$. The construction gives size and listing time $Q^{O(b)}\operatorname{poly}(n,f)$. Its guarantee is uniform in the choice of field coordinates and the hidden flag, since prime-field linear substitutions preserve quadratic degree. The same bound works simultaneously on any target by using its own coordinates.

For clarity about the group-theoretic input, at an isotropic cut write a shear as
$$
(x,w,c)\mapsto(x+L_Aw+Bc,w+Ac,c).
$$
The multiplication correction in the upper right block is $L_A A'$. Choose lifts of a prime-field basis of the possible displacements $Ac$ in any subgroup. Ordered products of powers give quadratic expressions for the top displacement, with diagonal terms $\binom{s_i}{2}L_{A_i}A_i c$ zero for binary exponents. Multiplying on the right by elements with $A'c=0$ adds just a fixed linear space of top displacements. Thus the simultaneous-equation guarantee applies even when the parameter set in matrix coordinates is nonlinear.

The cut argument at dimensions $2b,8b,22b$ in the cited theorem now applies to these explicit samples. In particular when $n\ge50b+4$, the stabilizer of one sampled isotropic vector in a largest-sample-mass nonzero isotropic orbit, together with one lift to each sampled member of that orbit, generates the group. The same is true recursively on the perpendicular quotient while the dimension bound holds. This conclusion concerns the number of vector observations. It presupposes access to orbit comparison and the indicated lifts if one wants actual group generators.

The distinction matters for coupled classical actions. For a surjection of finite groups $H\to G$ with kernel $K$, lifting this generating set and adjoining generators of $K$ generates $H$ by taking images and correcting by a kernel element. For a character $\chi$ of $H$ into an abelian group the required kernel information is just $\chi(K)$ if one wants the character image. Each projected element has exactly $|K|$ lifts and its character fiber is a coset of $\chi(K)$ with multiplicity $|K\cap\ker\chi|$ per value. Hence an even kernel can lose parity information that is still recoverable from exact counts by division. The sampling statement alone supplies no kernel orders.

For context see A. Bogdanov and E. Viola, *Pseudorandom bits for polynomials*, and the notes *Coupled classical actions and moving alternating forms* and *Signed transport, minimal cut groups and restricted observations*. The proof of the discrepancy estimate is included here in full.
