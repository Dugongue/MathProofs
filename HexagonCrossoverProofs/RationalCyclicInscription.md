# A rational round inscription of the polar of $C_4(7)$

The polar of the cyclic four-polytope on seven vertices admits an inscribed realization on the standard unit sphere with rational coordinates. This answers Question 6.3 of Doolittle, Labbé, Lange, Sinn, Spreer and Ziegler affirmatively. The seven parameters for the moment curve are $0,1,2,6,7,8,12$. [Question 6.3 in the published paper](https://refubium.fu-berlin.de/bitstream/handle/fub188/29300/mtk.12051.pdf?sequence=1#page=24) · [Graham, real projective inscribability](https://hexagonmath.org/2612.00247v1)

## Oriented polar rays

Write $t=(0,1,2,6,7,8,12)$, indexed starting at zero, and $v(x)=(x,x^2,x^3,x^4)$. For a four-index set $I$, let $n_I$ be the column of coefficients, from constant to quartic, of
$$
g_I(X)=\sigma_I\prod_{i\in I}(X-t_i).
$$
The facet sets and signs are listed below. A string of digits denotes an index set in increasing order.

| Sign | Sets |
| --- | --- |
| $+1$ | $0123,0134,0145,0156,1234,1245,1256,2345,2356,3456$ |
| $-1$ | $0126,0236,0346,0456$ |

This list can be checked just by the alternating sign of the four linear factors. Each listed polynomial is strictly positive on the other three nodes. Each omitted index set has both signs on the other nodes. Any five distinct moment-curve points are affinely independent by the Vandermonde determinant. Consequently every facet has exactly four vertices, and testing all four-index sets gives this complete list.

Let $c=7^{-1}\sum_i v(t_i)$. It lies in the interior of the hull since the hull is full dimensional and every proper supporting hyperplane misses at least one of its seven points. For the translated hull, the facet inequality is $n_{I,0}+\sum_{j=1}^4 n_{I,j}(c_j+x_j)\ge0$. Its polar therefore has homogeneous vertex rays
$$
\left(n_{I,0}+\sum_{j=1}^4 n_{I,j}c_j,\ -n_{I,1},-n_{I,2},-n_{I,3},-n_{I,4}\right).
$$
The first coordinate is positive, and the displayed invertible rational linear operation carries the oriented coefficient rays to these polar rays.

## Rational Lorentz factor

Use the symmetric bilinear form $B(x,y)=x^\mathsf T Qy$ on coefficient columns, where
$$
Q=\begin{pmatrix}
-1705&-7086&-45278&-322632&-2405020\\
-7086&-15624&-74760&-510272&-4005456\\
-45278&-74760&-258944&-1569792&-12766208\\
-322632&-510272&-1569792&-8468992&-66028032\\
-2405020&-4005456&-12766208&-66028032&-472962560
\end{pmatrix}.
$$
For every listed ray $B(n_I,n_I)=0$. Take $a=n_{0123}=(0,-12,20,-9,1)^\mathsf T$ and $b=n_{3456}=(4032,-2088,398,-33,1)^\mathsf T$, and set $h=B(a,b)=-543312000$. The following row of pairings and the vanishing diagonal are obtained by multiplying the integer matrix above by the polynomial coefficients. The columns are in lexicographic order of the fourteen index sets.

$$
\bigl(B(a,n_I)\bigr)_I=
(0,-46569600,-5174400,-11642400,-38808000,-4065600,
-76137600,-116424000,-4527600,-8624000,-25872000,
-51744000,-90552000,-543312000).
$$

For $i=0,1,2$, let
$$
e'_i=e_i-\frac{B(e_i,b)}h a-\frac{B(e_i,a)}h b.
$$
These are orthogonal to $a,b$. Define
$$
w_1=e'_0,\qquad
w_2=e'_1-\frac{34386}{5683}e'_0,\qquad
w_3=e'_2-\frac{14496654}{1407725}e'_1+\frac{35763168}{1407725}e'_0 .
$$
Their Gram matrix is diagonal with entries
$$
\left(\frac{62513}{126},\ \frac{14077250}{39781},\ \frac{106774528}{281545}\right).
$$
For example the Gram matrix of $e'_0,e'_1,e'_2$ before this change is
$$
\begin{pmatrix}
62513/126&63041/21&384502/21\\
63041/21&129624/7&801008/7\\
384502/21&801008/7&4995296/7
\end{pmatrix}.
$$
All three diagonal entries are positive. Thus $a,b,w_1,w_2,w_3$ form a basis and $B$ has one negative and four positive directions.

Put $u=(48,125,445)$ and $z=(-45,149,-37)$. They are orthogonal, with squared lengths $215954$ and $25595$, and $\|u\times z\|^2=5527342630$. Define a rational linear map $L$ by its values on the basis above. The target coordinates are time, one spatial coordinate, and three remaining spatial coordinates.
$$
\begin{aligned}
La&=(1,1,0,0,0),\\
Lb&=(\beta,-\beta,0,0,0), \qquad \beta=-1463h/2,\\
Lw_1&=(0,0,(11/6)u),\\
Lw_2&=(0,0,(55/5683)(u\times z)),\\
Lw_3&=(0,0,(119168/25595)z).
\end{aligned}
$$
For the standard Lorentz pairing $J=\operatorname{diag}(-1,1,1,1,1)$, the table gives
$$
L^\mathsf T J L=1463Q.
$$
Indeed the $a,b$ block has cross pairing $-2\beta$ and zero diagonal. The remaining three squared lengths equal $1463$ times their respective Gram entries. The cross terms vanish by the orthogonality of $u,u\times z,z$.

The null image $Ln_I=(s,x_1,x_2,x_3,x_4)$ has $s>0$. For $n_I=a$ this is immediate. For every other ray its pairing with $(1,1,0,0,0)$ equals $1463B(a,n_I)<0$. This pairing is $-s+x_1$; if $s\le0$, nullness implies $x_1\ge-|s|=s$, a contradiction. Thus dehomogenization yields the fourteen rational points $(x_1,x_2,x_3,x_4)/s$ on $S^3$.

The composite from the original polar rays through coefficient space to the image rays has positive denominator at every vertex, hence on the convex hull. Its projective action preserves the face lattice. The fourteen rational sphere points consequently give an inscribed realization of $C_4(7)^*$. In this proof the candidate parameters were found by screening the rational congruence conditions. The displayed factor verifies the conclusion by elementary exact arithmetic, independently of that screen.

## Lean certificate for the integer identities

Lean verifies the null-ray identities, the one-sheet inequality for the thirteen other rays, and the scaled Gram matrix identity after denominators are cleared column by column. The projective argument above is a written proof.

```lean
namespace RationalCyclicInscription

def dot (x y : List Int) : Int := (x.zipWith (· * ·) y).foldl (· + ·) 0

def pairing (q : List (List Int)) (x y : List Int) : Int :=
  dot x (q.map (fun row => dot row y))

def form : List (List Int) :=
  [[-1705, -7086, -45278, -322632, -2405020],
  [-7086, -15624, -74760, -510272, -4005456],
  [-45278, -74760, -258944, -1569792, -12766208],
  [-322632, -510272, -1569792, -8468992, -66028032],
  [-2405020, -4005456, -12766208, -66028032, -472962560]]

def lorentz : List (List Int) :=
  [[-1, 0, 0, 0, 0],
  [0, 1, 0, 0, 0],
  [0, 0, 1, 0, 0],
  [0, 0, 0, 1, 0],
  [0, 0, 0, 0, 1]]

def rays : List (List Int) :=
  [[0, -12, 20, -9, 1],
  [0, 24, -38, 15, -1],
  [0, -42, 55, -14, 1],
  [0, -56, 71, -16, 1],
  [0, -96, 116, -21, 1],
  [0, 144, -108, 20, -1],
  [0, 504, -198, 25, -1],
  [0, 672, -236, 27, -1],
  [84, -152, 83, -16, 1],
  [112, -198, 103, -18, 1],
  [192, -328, 158, -23, 1],
  [672, -628, 188, -23, 1],
  [1152, -1008, 268, -28, 1],
  [4032, -2088, 398, -33, 1]]

def sourceBasis : List (List Int) :=
  [[0, -12, 20, -9, 1],
  [4032, -2088, 398, -33, 1],
  [-5388768, 4959552, -1180402, 195297, -15569],
  [748196064, -901436544, 205530606, -11651107, -180909],
  [-144469248, 304934208, -145703192, 23899224, -1259012]]

def targetBasis : List (List Int) :=
  [[1, 1, 0, 0, 0],
  [397432728000, -397432728000, 0, 0, 0],
  [0, 0, 341510400, 889350000, 3166086000],
  [0, 0, -168217588000, -43279328400, 30301933200],
  [0, 0, -16221744000, 53711996800, -13337878400]]

theorem raysLyingOnQuadric :
    rays.all (fun v => pairing form v v == 0) = true := by decide

theorem raysOnOneSheet :
    (rays.drop 1).all (fun v => decide (pairing form (rays.headD []) v < 0)) = true := by
  decide

theorem rationalLorentzGramIdentity :
    (targetBasis.map (fun x => targetBasis.map (fun y => pairing lorentz x y))) =
      (sourceBasis.map (fun x => sourceBasis.map (fun y => 1463 * pairing form x y))) := by
  decide

end RationalCyclicInscription
```
