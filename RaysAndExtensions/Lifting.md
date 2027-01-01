# Integral lifting in nilpotency class three

For [Bardakov and Sangare, Question 8.1](https://arxiv.org/pdf/2612.47125v1#page=26) take the integral associated graded Lie ring as in their §3.2. We prove that every graded weight-one Rota–Baxter operator lifts in rank two and class three. In class three of arbitrary rank we give an exact integral linear criterion and prove lifting under an odd determinant hypothesis. The unrestricted question in higher ranks and classes is left open. For class two see the [classification](RotaBaxter.md).

Let $G=N_{n,3}$ be the free nilpotent group with lower central series $G_i$, and let $V,C,W$ be its graded pieces in degrees 1, 2 and 3. Use $C=\bigwedge^2 V$. Write $A,S,T$ for the degree maps of the Lie operator. The weight-one identities are

$$
D(v\wedge u)=v\wedge u+Av\wedge u+v\wedge Au,\quad SD=\bigwedge^2 A,
$$

$$
T([v,z]+[Av,z]+[v,Sz])=[Av,Sz]\quad(v\in V,\ z\in C).
$$

Fix a free basis $e_i$ in degree one. Write $Q(v)=\sum_{i<j}v_i v_j[e_i,e_j]$. Define $J$ linearly on the basis of $C$ by $J([e_i,e_j])=[e_i+e_j,[e_i,e_j]]$ for $i<j$.

**Criterion.** A filtration-preserving lift exists exactly when there are integral linear maps $\alpha\colon V\to C$, $\beta\colon C\to W$ satisfying

$$
\begin{aligned}
\alpha(e_i)&\equiv Q(Ae_i)-S[e_i,Ae_i]\pmod 2,\\
\beta&\equiv JS-TJ\pmod 2,\\
\beta D(v\wedge u)&=[Av,\alpha(u)]+[\alpha(v),Au]\\
&\quad-T([v,\alpha(u)]+[\alpha(v),u]).
\end{aligned}\tag{1}
$$

## Pair collection

Use the rational class-three Baker–Campbell–Hausdorff group, sending each group generator $x_i$ to $\exp e_i$. This is faithful since on successive lower central quotients the leading logarithms of the basic commutators give the free Lie bases. In particular the degree-two logarithm above $v$ ranges over $Q(v)/2+C$ by multiplying ordered generator powers and commutators. For elements of $G_2$ above $z$ the degree-three logarithm ranges over $J(z)/2+W$. Indeed with commutator $xyx^{-1}y^{-1}$ the logarithm of a basic weight-two commutator is

$$
[e_i,e_j]+\tfrac12[e_i+e_j,[e_i,e_j]],
$$

products inside $G_2$ have additive logarithms, and $G_3$ maps onto $W$.

Use the subgroup of pairs $(gB(g),B(g))$ from the [class-two proof](RotaBaxter.md), whose equivalence with the operator identity holds in any group. For a filtered lift, the pairs in $G_3^2$ must form exactly the graph $Z=\{((I+T)w,Tw):w\in W\}$ in additive notation. Take pairs $X_i=(x_i f_i,f_i)$ over the generators and $Y_j=(c_j h_j,h_j)$ over basic commutators of weight two, with $f_i$ above $Ae_i$ and $h_j\in G_2$ above $Sz_j$, where $z_j$ is the leading term of $c_j$.

For a pair in degree two put $\partial_S(a,b)=b-S(a-b)$, and use $\partial_T$ similarly in degree three. Define $\alpha(e_i)=2\partial_S(\log_2 X_i)$ and $\beta(z_j)=2\partial_T(\log_3 Y_j)$, taking homogeneous components coordinatewise. The degree-two difference in $\log X_i$ is $[e_i,Ae_i]/2$, and the degree-three difference in $\log Y_j$ is $J(z_j)/2$. The two lattice descriptions give precisely the first two congruences in (1), and all such choices are independently attainable.

Write $\Gamma_A(v)=((I+A)v,Av)$, with analogous notation for $S,T$. The Lie identities say brackets of two $\Gamma_A$ terms lie in $\Gamma_S(C)$ and brackets of $\Gamma_A,\Gamma_S$ terms lie in $\Gamma_T(W)$. The leading term of $[X_i,X_j]$ is $\Gamma_S(D(e_i\wedge e_j))$. Compare it with the product of $Y$-powers indexed by the coordinates of $D(e_i\wedge e_j)$. Their discrepancy lies in $G_3^2$.

In the logarithm of this commutator the triple bracket term has zero $\partial_T$ by the Lie identities over the rationals. In its ordinary Lie bracket part write each degree-two input $(a,b)$ as $\Gamma_S(a-b)+(\alpha(e_i)/2,\alpha(e_i)/2)$ for the corresponding index. The first term has zero contribution to $\partial_T$ for the same reason. Twice the defect of the remaining brackets is exactly the right side of (1), whereas the product of $Y$-powers has doubled defect $\beta D$. This proves the equation is equivalent to the discrepancy lying in $Z$.

Conversely, given (1), take the indicated pairs together with $Z$. Mixed commutators of $X$ and $Y$ lie in $Z$ by the second Lie identity. All $Y$ commute. Thus the subgroup collects into ordered $X$-powers, then $Y$-powers, then one element of $Z$. Its difference map $(p,q)\mapsto pq^{-1}$ is bijective. Indeed degree one determines the $X$-exponents. After fixing those, degree two determines the $Y$-exponents, since modulo $G_3$ the $Y$ differences are the central basis $z_j$. Finally degree three determines the last element by centrality. With zero lower coordinates the corresponding lower exponents vanish, so the resulting operator preserves the filtration and induces precisely $A,S,T$.

## Odd determinant

Denote the last right side in (1) by $\mathcal L(\alpha)$. For any representatives $\alpha_0,\beta_0$ of the prescribed parities, $\mathcal L(\alpha_0)\equiv\beta_0D\bmod 2$. Indeed the discrepancy just described always belongs to $G_3^2$, so twice its defect is even. If $d=\det D$ is odd, take

$$
\alpha=d\alpha_0,\qquad \beta=\mathcal L(\alpha_0)\operatorname{adj}(D).
$$

Both congruences and the equality follow.

## Rank two with even determinant

Identify $C=\mathbb Z z$ for $z=[e_1,e_2]$, and $W=V$ via $v\mapsto[v,z]$. Write $S=s$, $d=1+\operatorname{tr}A$ and $U=A+(s+1)I$. The Lie identities give

$$
sd=\det A,\qquad TU=sA.
$$

For even $d$, reduction of $A$ modulo two has distinct eigenvalues 0 and 1 by trace and determinant. Choose a free basis diagonalizing it modulo two, lifting elementary basis operations by generator swaps and multiplications. Then $\alpha\equiv0$ and $\beta(z)\equiv(sI-T)(e_1+e_2)$. Writing $\alpha(e_i)=a_i z$ and $u=a_2 e_1-a_1 e_2$, the equation is

$$
(A-T)u=d\beta(z).
$$

For $d=0$ take $u=0$ and any allowed $\beta$. Otherwise $U$ is invertible over the rationals. Indeed $(sI-T)U=s(s+1)I$ suffices unless $s=0,-1$, in which cases $\det U=(2s+1)d\ne0$. Hence $T=sAU^{-1}$ commutes with $U$. Put

$$
v=(sI-T)(e_1+e_2),\qquad u=Uv,\qquad \beta(z)=(A-sI)v.
$$

Then $u=s(s+1)(e_1+e_2)$ is even, and $\beta(z)\equiv v\bmod 2$ since $U-(A-sI)=(2s+1)I$. Finally Cayley–Hamilton gives $(A-T)U=A^2+A=d(A-sI)$, proving the required equality.
