# Five-variable quintics in characteristic two

**Theorem.** The general divided-power quintic in five variables over an algebraically closed field of characteristic two satisfies the small tangent space condition of Iarrobino and Kanev.

The example will be a perturbation of a cyclic quintic. Its initial kernel has a relation among products. Differentiating this relation obstructs an extra direction which survives the initial rank calculation. Throughout, forms mean linear functionals on the polynomial ring by contraction.

## 1. The cyclic kernel

Use variables $x,a,b,d,c$ with indices $0,1,2,3,4$ modulo five, denoted also by $x_i$. The involution denoted by a bar negates the indices. Give a monomial weight equal to the sum of its indices modulo five. Over the rational function field with parameter $s$, put $t=s^2$. Give the quintic $f$ value one on the five monomials $x_i x_{i-1}^2 x_{i+1}^2$, value $s$ on $xabcd$ and zero elsewhere. These monomials have weight zero.

The middle map sends a cubic $A$ to the functional $q\mapsto f(Aq)$ on quadrics. On cubics of weight zero its coordinates are taken against $x^2,ac,bd$. The images of $b^2a,xbd,a^2d$ are $(1,0,0),(0,s,0),(0,0,1)$ respectively, and the image of $xac$ is $(0,1,s)$. The remaining cubics are their inverse partners and $x^3$ which maps to zero. The kernel here has basis $x^3,P_0,Q_0,R_0$ in the first row below. Translating indices by $i$ shifts cubic weight by $3i$, preserves the pairing and gives the other kernel bases $x_i^3,P_i,Q_i,R_i$. We label nonzero centers by their variables. The table gives the centers $0,a,b$. Apply the bar to get the rows for $c,d$.
$$
\begin{array}{c|lll}
 &P&Q&R\\ \hline
0& xbd+t a^2d+s xac& xbd+t c^2b+s xac& b^2a+d^2c\\
a& acd+t b^2c+s abx& acd+t x^2d+s abx& d^2b+c^2x\\
b& bcx+t d^2x+s abd& bcx+t a^2c+s abd& c^2d+x^2a
\end{array}
$$
Thus the middle map is onto. Write $K$ for its kernel. We study functionals $B$ on weight-zero sextics annihilating all products in $K^2$ of that weight.

The following symbols stand for the values of $B$ on monomials, with subscript $a$ given by the displayed formulas. Rotating $(a,b,c,d)$ to $(b,c,d,a)$ rotates subscripts the same way. No invariance of $B$ is assumed.
$$
\begin{array}{c|llll}
1&E=x^6&F=x^2abcd\\
2&A_a=x^4ac&B_a=x^2a^2c^2&C_a=a^3c^3&D_a=a^2c^2bd\\
4&G_a=a^5x&H_a=a^4d^2&I_a=a^4bc&J_a=x^3a^2d\\
4&K_a=x^2a^3b&L_a=a^3b^2d&M_a=xa^3cd&N_a=xa^2b^2c
\end{array}
$$
The first column is the orbit length. The $42$ monomials exhaust weight zero by the bijections between weights induced by index translations in degree six.

## 2. Equations on the initial kernel

All equations in this section follow by evaluating products in the displayed kernel. We list the entries so the elimination can be performed in characteristic two without dividing by two. In every equation also take the bar, interchanging subscripts $a,c$ and $b,d$.

The products of pure cubes give $E=C_a=C_b=0$. Products involving a cube and one of $P,Q,R$ give
$$
\begin{aligned}
 tJ_a&=A_b+s A_a,\qquad J_b=J_d,\\
 K_a&=H_a,\qquad I_a=tH_a+s M_a,\qquad G_a=L_a,\\
 K_b&=H_b,\qquad M_b=tL_b+sI_b,\qquad G_b=L_b .
\end{aligned}
\tag{1}
$$
In particular $J_a=J_c$. Write
$$
 U=M_a+M_c,\quad V=M_b+M_d,\quad S=N_a+N_c,\quad T=N_b+N_d .
$$
The squares of $P_0,Q_0,R_0$ give
$$
 B_b+t^2H_a+t B_a=0,\qquad H_a=H_c,\quad H_b=H_d.
$$
Set $H=H_a$, $H'=H_b$. The $P_0Q_0,P_0R_0$ entries are
$$
 B_b+t T+t^2D_a+st U+t B_a=0,\qquad
 V+t(L_a+L_d)+s S=0 .
\tag{2}
$$
In particular $L_a+L_c=L_b+L_d$, denoted by $Y$.

The two tables below give values of products with the indicated first center and opposite second center, so $PQ$ in the first table means $P_a Q_c$. All entries vanish. Each table and its bar cover the entire matrix. We have used (1), the cube products and the square equations.
$$
\begin{array}{c|l}
a&\\\hline
 PP&D_a+tY+t^2D_b+s S+st T+tF\\
 PQ&D_a+t(F+L_b)+t^2H'+s S+st(J_b+N_b)+tF\\
 PR&D_b+M_a+t(I_b+N_a)+s(M_b+H)\\
 QQ&D_a+t^2A_b+s S+tF\\
 QR&D_b+M_a+t(B_b+J_a)+s(M_b+H)\\
 RR&T+B_a
\end{array}
$$
$$
\begin{array}{c|l}
b&\\\hline
 PP&F+t^2 B_b+s T+st V+t D_b\\
 PQ&F+t(M_c+H')+t^2N_c+s T+st(D_a+M_d)+tD_b\\
 PR&N_a+J_c+t(N_d+J_d)+s(L_a+F)\\
 QQ&F+tU+s T+tD_b\\
 QR&N_a+J_c+t(I_a+B_a)+s(L_a+F)\\
 RR&D_a+A_a
\end{array}
$$
For example, multiplying $P_b=(bcx+t d^2x+s abd)$ by $Q_d=(adx+t c^2a+s cbd)$ gives the second row of the latter table.

## 3. Reduction to one possible extra value

The $a$ table gives $B_a=T$. Add each specified entry to its bar. The $a$ entries $QR,PQ$ give $U=sV$, $Y=sT$. Adding the two resulting equations from the $b$ entries $PR,QR$ gives $T=sU$ by (1), and $PR$ gives $S+t T+s Y=0$, so $S=0$. The $a$ entry $PR$ and its bar now give $I_b=I_d$. Thus $V=tY$ by (1). Since $T=tV$ and $Y=sT$, we get $(1+st^2)V=0$, forcing
$$
 V=U=S=T=Y=0 .
$$
By (2) all four $L$ values agree. The $b$ entries $PP,QQ$ give $B_b=0$ and $F=tD_b$. Hence $H=0$ and by (2) also $D_a=0$. The $b$ entry $RR$ gives $A_a=0$, and the $a$ entry $QQ$ gives $A_b=F/t$.

By (1) we have $J_a=F/t^2$. Write
$$
 M=M_a,\quad W=M_b,\quad L=L_a,\quad I=I_b,\quad N=N_a.
$$
The $a$ entries $QR,PR$ give $M=sW$ and $I+N=J_a$. From $QR,PR$ at $b$,
$$
 I+st M+s(L+F)=0,\qquad J_b+N_b=s M .
$$
From $PQ$ at $a$ and then $PQ$ at $b$,
$$
 H'=L/t+M,\qquad L/t+tN+s W=0 .
$$
Using $W=tL+sI$ and $N=F/t^2+I$ in the latter equation yields
$$
 (1+st^2)L=F.
$$
Substitute this and $M=s(tL+sI)$ into $I+st M+s(L+F)=0$. The result is $(1+st^2)I=0$. Consequently
$$
 I=0,\qquad W=tL,\qquad M=stL,\qquad F=(1+st^2)L .
\tag{3}
$$
All entries are now determined by $L$ and $N_b$. In particular the subspace with $L=0$ has dimension at most one. It contains the translation in the $x$ direction, the functional $q\mapsto f(\partial_x q)$, by the product rule. This translation has $N_b=1$ and $L=0$.

## 4. A perturbation at one variable

Add to $f$ the functional taking value $\epsilon$ on $a^5$ and zero on other monomials. This only changes the kernel basis vector $a^3$, replacing it by
$$
                      a^3+\epsilon d^2 b .
$$
Indeed $d^2 b$ is the translate of $b^2a$ at center $a$, dual to the $a^2$ coordinate, and $a^3$ is the only basis vector affected by the new functional. Surjectivity persists.

Suppose a functional annihilates the perturbed products over the power series ring. Use lower index zero in parentheses for the reduction at $\epsilon=0$, so $L_{(0)}$ is the common $L$ from §3 for the reduction. Put $l=\epsilon L_{(0)}$ and work modulo $\epsilon^2$. The cube product $a^3 c^3$ now gives $C_a=l$ since $d^2bc^3$ has value $L_c$. In (1) the modified equations needed below are
$$
 I_a=t H_a+s M_a+l/t,\qquad K_a=H_a .
\tag{4}
$$
In fact $d^2b$ against $P_c$ gives $D_b+t I_d+s M_d$ which reduces by (3) to $L_{(0)}/t$. Against $P_c+Q_c$ it gives $t(I_d+B_b)$ reducing to zero. The equation on $G_a$ will not be used. All other cube equations, in particular the ones with $c^3$ against $P_a,Q_a,R_a$, are unchanged.

In the tables the only alteration is an additional term $t^2l$ in $QQ$ at $b$, coming from $t^2 a^3 c^3$. Here the $I$ symbols still denote monomial values, so the correction in (4) is used only when eliminating them. Equations (2) and the square equations remain unchanged.

Repeat the sums with inverse partners in §3. They give
$$
 B_a=T,\quad U=sV,\quad Y=sT,\quad
 T=sU+l/t,\quad S=0,\quad I_b=I_d,\quad V=tY.
$$
The correction in $T$ arises from $I_a+I_c=sU+l/t$ in the $b$ entry $QR$. Hence
$$
                       (1+st^2)T=l/t.
\tag{5}
$$
Adding $PP,QQ$ at $b$ gives $B_b=l$. The first equation in (2) now gives
$$
 D_a=l/t^2+sU/t=l/t^2+stT .
$$
On the other hand add $PP$ at $a$ to $t$ times $PP$ at $b$. Using $Y=sT$ and $V=tsT$ gives
$$
 D_a=t^3 l+stT+st^2 V=t^3 l+stT+t^4 T .
$$
Equating the two expressions and using (5) yields
$$
               \big((1+t^5)(1+st^2)+t^5\big)l=0.
$$
The prefactor is nonzero over the rational function field, by its constant term. Thus every reduction has $L_{(0)}=0$.

## 5. Passing to the general form

If the annihilator of weight-zero products had dimension greater than one over the Laurent series field, imposing $N_b=0$ would still leave a nonzero solution. Multiplying by a power of $\epsilon$ to obtain an integral solution with nonzero reduction would contradict §§3–4. Thus the annihilator has dimension one, generated by the translation in the $x$ direction.

The middle map and product ranks are tested by minors on the chart of full middle rank. This gives a nonempty open condition on the space of quintics supported at weight zero, with the indicated nonzero translation. Translating indices by a constant preserves that space and permutes the five weights transitively in degree six. Thus the five nonempty open conditions intersect there. For a form in the intersection the annihilator of all products of middle kernel cubics has dimension five and is generated by translations, which have distinct weights. The same conclusion holds on a nonempty open in the full quintic space by minors and the product rule.

Finally, [the star configuration argument, §5](StarTangents.md) applies in dimension five to give the open condition excluding a prolongation of these translations to degree seven. Intersecting the two opens proves the asserted condition. $\square$
