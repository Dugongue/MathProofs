# An unconditional smooth family for bilinear reductions

The [diagonal family](SmoothDiagonal.md) uses a Büchi length to retain a severe restriction on the equations. For applications permitting products of distinct variables one can remove that input altogether. The following argument gives rational fibers and smooth integral local sections as well. It uses the same two denominators as the [earlier construction](Sections.md).

**Result.** There is a fixed finite list of integral polynomials $f_i(x)$ of degree at most two and a line $b(t)=b_0+t e_1$, $t\ge0$ integral, with the following properties.

* Every affine fiber $f(x)=b(t)$ over $\mathbb Q$ is a smooth geometrically integral rational complete intersection of positive dimension.
* There are polynomial sections over $\mathbb Z[1/2]$ and $\mathbb Z[1/3]$. Both lie in the relative smooth locus, including in positive characteristic wherever they are defined.
* The set of $t$ admitting an integral solution is computably enumerable complete under many-one reductions.

The quadratic system can be written with only products between two separate lists of variables and linear equations equating copies. In this sense it fits the bilinear encoding of [Manin, §7](https://arxiv.org/pdf/2007.10632). It does not give diagonal equations. Compare [Poonen, Corollary 4.3](https://arxiv.org/pdf/0902.3571) for the earlier smooth projective closure result. Here the emphasis is a fixed affine family with a rational parametrization and sections on two open sets covering the integral base. The argument makes no priority claim.

## One equation, with good reduction even at two

Take an integral polynomial $P(t,z)$ representing a fixed computably enumerable complete set by [Davis–Putnam–Robinson–Matiyasevich](https://math.mit.edu/~poonen/slides/h10.pdf), using four squares to replace nonnegative witnesses by unrestricted integers. Take new coordinates $a,b,u,v,w$ and put
$$
 H=(2a-1)(3b-1)P(t,z),\qquad
 F=H^2+u(u+1)+v^2+w^2.
$$
Over the integers every summand is nonnegative and neither prefactor of $P$ vanishes. Thus solvability of $F=0$ is equivalent to the original condition. Conversely one can take all the new coordinates zero for a solution of $P=0$. With $z,u,v,w$ zero, either $(a,b)=(1/2,0)$ or $(0,1/3)$ gives the promised section. Along both sections the derivative with respect to $u$ is one.

In fact **the entire morphism to the parameter line over the integers is smooth**, and the fibers over any field are geometrically integral and rational over that field. In characteristic two the derivative in $u$ is one. The invertible change $U=u+v+w+H$ gives $U^2+U+v+w+H=0$, eliminating $w$ and exhibiting affine space. In other characteristics, if the derivatives in $u,v,w$ vanish, then $u=-1/2$, $v=w=0$. Hence $H^2=1/4$ on the hypersurface, so $\partial F/\partial a=4H(3b-1)P$ is nonzero. This covers all residue fields, giving relative smoothness by the hypersurface Jacobian criterion.

Fix an odd or zero characteristic and a parameter value. Over the fraction field of the polynomial ring in $(a,b,z)$ the equation is irreducible in $(u,v,w)$, since a product of two linear factors has quadratic part of rank at most two. Monicity in $u$ and the same argument after extending the constant field give geometric integrality. If $P(t,z)$ is not identically zero, invert $(3b-1)P$ and replace $a$ by $H$. This gives a product of an open set and the quadric
$$
 H^2+(u+1/2)^2+v^2+w^2=1/4.
$$
Projection from the point $H=u=v=w=0$ gives a rational parametrization, since the second intersection of a general line through that point is rational in its direction. If $P$ vanishes identically use the quadric with $H$ omitted, leaving $a,b,z$ free. This proves rationality in all cases.

## Keeping the parameter out of the coefficients

Introduce a variable $T$ with first equation $T=t$. Compute $F(T,z,a,b,u,v,w)$ by a fixed arithmetic circuit, adjoining an output variable and defining equation at each gate, then requiring final output zero. Solving the defining equations successively gives a scheme isomorphism over the parameter line, preserving both sections. Each gate adds one equation and one variable. Eliminating the gate variables and $T$ leaves the single nonzero hypersurface equation, so the equations form a complete intersection.

For the bilinear version make two lists of copies, equate corresponding entries, and write each product with its first factor from one list and its second from the other. The copies again eliminate over every ring. This proves the claimed assertions without a December manuscript assumption.
