# Recovering the inner forms of a homogeneous composition

Let $S=k[x_1,\ldots,x_n]$ over an algebraically closed field of characteristic zero. Fix integers $n\ge2$, $d,b\ge2$ and $r\ge1$. A degree-$b$ form $q$ on $k^r$ is **concise** if it cannot be written using fewer than $r$ linear coordinates. Equivalently its order-$(b-1)$ partial derivatives span all linear forms. Indeed a vector annihilating their span is precisely a direction in which the first derivative vanishes identically, by symmetry of the polarized form.

Let $Y$ be any irreducible closed family of degree-$b$ forms in $r$ variables containing a concise member. Write
$$
 X=\overline{\{q(f_1,\ldots,f_r):q\in Y,\ f_i\in S_d\}}\subset S_{bd}.
$$
The cases of a single fixed concise outer form and of all outer forms are both allowed. Assume either $r\le n-1$ or
$$
 bd\le c_d\left(\frac{(n-1)^d}{\max(n-1,r)}\right)^{1/(d-1)}, \tag{1}
$$
where $c_d$ is the constant in the [order-sharp Koszul interval theorem](TensorInterval.md). In particular for every fixed $b,d$ this permits $r$ up to a positive constant times $n^d$ for large $n$.

**Theorem.** For general $(q,f)\in Y\times S_d^r$ put $F=q(f)$. Every expression
$$
 F=p(h_1,\ldots,h_r),\qquad p\in Y,\quad h_i\in S_d
$$
has the form $h=Af$ and $p\circ A=q$ for some $A\in\mathrm{GL}_r(k)$. This describes the full fiber, including special expressions. In the unrestricted case $F$ cannot be expressed using fewer inner forms. For a fixed $q$ the ambiguity is exactly its linear stabilizer.

Moreover, the span $W$ of the $f_i$ is recovered from the local geometry of $X$ by
$$
 W=\{h\in S_d:h S_{(b-1)d}\subseteq \operatorname{Osc}^{b-1}_F X\}. \tag{2}
$$
Here the affine osculating space is the linear span of the coefficient vectors of orders zero through $b-1$ in a smooth local parametrization at $F$, including $F$ itself. The result is relative to the chosen family. For a fixed outer form the comparison is with other expressions using that same form.

## 1. Two algebraic properties

Let $I=(f_1,\ldots,f_r)$ for a general tuple. In both $S$ and $S/(x_n)$ the list has zero positive Koszul homology through degree $bd$. For $r\le n-1$ this follows by regular sequences, witnessed by distinct pure powers. Otherwise apply (1) in both dimensions. These conditions hold together because restriction is surjective on coefficient spaces and exactness of each strand is open by minors.

Euler characteristics imply that the Hilbert series of $S/(I,x_n)$ agrees through $bd$ with $(1-z)H_{S/I}(z)$. By the exact sequence of multiplication, $x_n$ acts injectively on $S/I$ in target degrees through $bd$. In particular
$$
 \{h\in S_d:h S_{(b-1)d}\subseteq I_{bd}\}=I_d=W, \tag{3}
$$
since it suffices to test $x_n^{(b-1)d}$ for the reverse inclusion.

Also the substitution $y_i\mapsto f_i$ is injective on forms of each degree through $b$. Indeed give the variables of $P=k[y_1,\ldots,y_r]$ weight $d$. Lift a graded vector space basis of $S/I$ to homogeneous elements $u$ of $S$, lifting $1$ to $1$. Multiplication gives
$$
 \bigoplus_u P(-\deg u)\longrightarrow S
$$
by substitution, surjective by induction on degree after reduction modulo $I$. The series of the source is $H_{S/I}(z)/(1-z^d)^r$, equal to that of $S$ through $bd$ by exactness. Thus the map is injective in this range, in particular on the summand for $1$.

## 2. The osculating space

At a smooth point of an affine variety $X$ the order-$a$ osculating space can equivalently be defined by its annihilator. These are the ambient linear functionals whose restrictions belong to the $(a+1)$-st power of the maximal ideal in the local ring of $X$. In completed regular parameters this is exactly the vanishing of all coefficients through order $a$. In particular the coefficient vectors through order $a$ of **any** family in $X$ parametrized by affine space through the point belong to its osculating space, by pullback of the maximal ideal.

For a dominant map between irreducible varieties in characteristic zero, at a general source point we may compute the osculating space of the target by local expansion of the map on the source. Indeed both points may be taken smooth and the differential surjective by separability. Pullbacks of regular parameters on the target have independent linear parts and extend to a regular system of parameters on the source. A nonzero lowest homogeneous term in target parameters retains its order under this substitution, proving the assertion by the annihilator characterization.

Apply this to the parametrization of $X$ at a general $(q,f)$. Every coefficient through order $b-1$ belongs to $I_{bd}$. In fact every monomial of the outer form contributes $b$ inner factors, and replacing all of them by positive-order terms already costs order at least $b$. Variation of the outer coefficients cannot lower this order. Conversely, holding $q$ fixed and varying $b-1$ inner factors by independent parameters yields coefficients
$$
 (\partial_{i_1}\cdots\partial_{i_{b-1}}q)(f)\,
 w_1\cdots w_{b-1},\qquad w_j\in S_d.
$$
These are the coefficients of the squarefree product of the parameters when adding $\sum_j t_j w_j e_{i_j}$ to the column $f$. By conciseness of a general $q$ the first factors span $W$, and the products of the $w_j$ span $S_{(b-1)d}$ by splitting monomials. Thus
$$
 \operatorname{Osc}^{b-1}_F X=I_{bd}.
$$
Equation (3) gives (2).

Now take any expression $F=p(h)$ as in the theorem. Let $U$ be the span of the order-$(b-1)$ derivatives of $p$ in the space of linear forms on $k^r$. Varying the inner factors as before gives $U(h)S_{(b-1)d}\subseteq I_{bd}$, even if the parametrization has deficient differential there. By (3), $U(h)\subseteq W$. In coordinates adapted to $U$, all derivatives of $p$ in the complementary directions vanish, so $p$ is a polynomial in $U$. Therefore $F$ belongs to the span of degree-$b$ products from $U(h)$. If $U(h)\subsetneq W$, injectivity of substitution would express $q$ in fewer than $r$ linear coordinates. This contradicts conciseness. Hence $U(h)=W$, of dimension $r$, forcing the $h_i$ to be a basis of $W$. Write $h=Af$. Substitution injectivity gives $p\circ A=q$, as required. In the unrestricted case an expression with fewer forms could be padded by unused arguments, contradicting this conclusion. $\square$

As a dimension consequence, writing $N_d=\dim S_d$ and $Y'$ for the closure of all invertible linear changes of the outer family, we have
$$
 \dim X=r(N_d-r)+\dim Y'.
$$
Indeed replacing $Y$ by the irreducible family $Y'$ does not change $X$, by absorbing changes into the inner forms and taking closure. For $Y'$ the general fiber is isomorphic to $\mathrm{GL}_r$ via $A\mapsto(q\circ A^{-1},Af)$, with inverse obtained by reading the coordinates of the inner forms in the original basis. The formula follows by the fiber dimension theorem.

## 3. Arbitrarily many layers

Consider homogeneous polynomial maps
$$
 k^{n_0}\xrightarrow{P_1} k^{n_1}\xrightarrow{P_2}\cdots
 \xrightarrow{P_s} k^{n_s},\qquad n_s=1,
$$
with $s\ge2$, each $P_i$ an unrestricted tuple of forms of degree $d_i\ge2$. For $1\le i<s$ suppose $n_{i-1}\ge2$ and impose the preceding numerical hypothesis with
$$
 n=n_{i-1},\qquad r=n_i,\qquad d=d_i,\qquad b=\prod_{j>i} d_j .
$$
For a general sequence of maps, every sequence of the same widths and degrees giving the same composition has the form
$$
 \widetilde P_i=A_i\circ P_i\circ A_{i-1}^{-1},
 \quad A_i\in\mathrm{GL}_{n_i}(k),\qquad A_0=I,\quad A_s=I.
$$

Indeed, the closure of all downstream compositions $P_s\circ\cdots\circ P_{i+1}$ is irreducible. It contains a concise form, obtained by taking the first output of $P_{i+1}$ to be $\sum_{a=1}^{n_i}y_a^{d_{i+1}}$ and then repeatedly powering the first coordinate. This form is concise since the first derivatives are a common nonzero factor times independent pure powers. The theorem therefore applies at each split, simultaneously for general starting parameters by dominance onto each downstream closure. It recovers $P_1$ up to $A_1$, and gives equality of the downstream maps after absorbing $A_1$ into the input of $\widetilde P_2$. Repeat at each split with the original downstream tuple and this adjusted alternative tuple. The final equality gives exactly the displayed transformations. Conversely they cancel under composition.

## Context

For quadratic outer forms, orthogonal identifiability of sums of squares is studied by [Ottaviani and Turatti](https://doi.org/10.1016/j.jalgebra.2024.07.052). For Fermat outer forms of higher degree see [*Waring identifiability for powers of forms via degenerations*](https://arxiv.org/abs/2301.05276). Here the outer family can be arbitrary subject to irreducibility and the existence of a concise member. No assertion is made for an arbitrary special choice of the inner tuple.
