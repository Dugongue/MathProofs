# Finite integral point fibres of smooth quartic complements

For every computably enumerable set \(A\subseteq\mathbb N\), there is a polynomial \(H\in\mathbb Z[t,z_1,\ldots,z_M]\) of total degree at most four such that the smooth family \(X=D(H)\subset\mathbb A^M_{\mathbb Z[t]}\) has finite \(X_t(\mathbb Z)\) for every \(t\in\mathbb N\), and \(X_t(\mathbb Z)\) is nonempty exactly on \(A\). Here \(D(H)\) is the open on which \(H\) is invertible. Every geometric fibre is a nonempty open of affine space. For every real parameter, \(X_t(\mathbb R)=\mathbb R^M\) in the open coordinates. The family has sections over \(\mathbb Z[1/2][t]\) and \(\mathbb Z[1/3][t]\). In particular there is one fixed such family in which integral nonemptiness is undecidable under the promise of finite integral point sets.

More generally, suppose \(P(t,x)\) is an integer polynomial and \(x\) is a tuple of \(d\) natural numbers. The same construction gives the exact formula

\[
 X_t(\mathbb Z)\ \simeq\ \coprod_{x\in\mathbb N^d\, :\, P(t,x)=0}\ \prod_{i=1}^d R_4(x_i),
 \qquad R_4(a)=\{s\in\mathbb Z^4:s_1^2+s_2^2+s_3^2+s_4^2=a\}.
\]

The count is therefore \(\sum_{x:P(t,x)=0}\prod_i |R_4(x_i)|\) when the source fibre is finite. Each \(R_4(a)\) is nonempty by Lagrange's theorem and finite by \(|s_j|\le\sqrt a\). The projection to the source witnesses has a computable section by selecting the least square tuple in lexicographic order within its finite box.

## Construction and proof

Use addition, multiplication and constant gates to evaluate \(P(w,x)\), where \(w\) is an extra wire for the parameter. Introduce one integer wire for each gate and set the final output to zero. Let \(F_j(w,x,y)\) be the resulting residuals, with \(y\) the gate wires. Each has degree at most two. For any fixed \(w,x\), the gate equations determine \(y\) in evaluation order, and the final residual vanishes precisely when \(P(w,x)=0\).

Take extra coordinates \(b,a_1,a_2,c_1,c_2,c_3\) and \(s_i\in\mathbb Z^4\) for each \(i\). Put \(q=2(a_1^2+a_2^2)+3(c_1^2+c_2^2+c_3^2)\). Use the residual list

\[
 b(b-1),\quad q+b-1,\quad w-tb,\quad
 x_i-\sum_{r=1}^4s_{ir}^2\ (1\le i\le d),\quad
 F_j(w,x,y)-(1-b)F_j(0,0,0)\ (\text{all }j).
\]

Define \(H\) to be one plus the sum of the squares of these residuals. It has total degree at most four and is at least one on every real tuple. The open is smooth over \(\mathbb Z[t]\) because it is open in relative affine space. On integral tuples the positive unit condition is exactly \(H=1\), so every residual vanishes. The first two equations force \(b=1\) and \(a_1=a_2=c_1=c_2=c_3=0\), since a nonzero value of \(q\) on integers is at least two. The third equation forces \(w=t\). The remaining equations say that \(y\) is the unique gate evaluation completing the natural witness \(x\), and its four-square coordinates are exactly \(s_i\in R_4(x_i)\). Conversely these data give an integral point with the listed forced coordinates. This proves the formula.

Set \(b=w=x=y=s=0\). All residuals vanish whenever \(q=1\). In the coordinates \((a_1,a_2,c_1,c_2,c_3)\) the tuples \((1/2,1/2,0,0,0)\) and \((0,0,1/3,1/3,1/3)\) give the two stated sections. The two base opens cover \(\operatorname{Spec}\mathbb Z[t]\), so every geometric fibre has a point. At each prime at least one section is integral there, giving an integral adelic point over every integer parameter.

For the first assertion, take \(P\) from the singlefold representation theorem, so the source fibre is empty off \(A\) and a singleton on \(A\). A nondecidable computably enumerable \(A\) gives the claimed fixed family. When its source witness is \(x\), its number of integral points is exactly \(\prod_i |R_4(x_i)|\); this value can vary with the witness. [Cantone and Omodeo, Theorem 1.1](https://arxiv.org/html/2611.38234v1#S6)
