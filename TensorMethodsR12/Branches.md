# A complexity classification for every fixed scalar integer bilinear form

Fix an integer matrix $G$ of arbitrary rectangular shape. The input is a bipartite graph labeled by binary integers $c_{ij}$. Seek integer vectors with

$$u_i^\top G v_j=c_{ij}$$

on its edges. With one pairing per edge, the answer depends only on the rational rank of $G$.

| Rank | Complexity |
|---|---|
| 0 or 1 | Deterministic polynomial time |
| 2 | NP-complete |
| At least 3 | Computably enumerable complete |

The hardness statements use just a finite label set depending on $G$. This extends the [width-two result](../TensorMethodsR11/Branches.md) and removes the equal-invariant-factor hypothesis of [Corollary 12.8 of The decidability frontier of Diophantine problems](https://hexagonmath.org/pdf/2612.00860v1#page=169). The gate construction below adapts that work's Theorem 12.2. No claim is made for sums of different pairings in a single equation.

By Smith normal form use the nonzero diagonal $D=\operatorname{diag}(d_1,\ldots,d_r)$ with positive $d_i\mid d_{i+1}$. Unimodular coordinate changes preserve integer solvability. Unused coordinates may be dropped.

## Rank at most one

For rank zero check all labels vanish. For rank one divide through by $d_1$, rejecting failures of divisibility. Set vertices with no nonzero incidence to zero. A remaining zero edge makes the instance impossible. In each remaining component choose a left root and temporarily set its value to one. Propagate nonzero rational values $a_i,b_j$ by division and verify every product. Every rational solution in this component has the form $t a_i,b_j/t$ for a nonzero rational $t$.

For integer solutions $t$ is an integer multiple of the least common multiple $L$ of all left denominators. An integer solution therefore exists exactly when every $b_j/L$ is integral, in which case use $t=L$. Propagation takes products and quotients along simple paths, so the bit lengths of the rationals and of $L$ are polynomial. Factoring is unnecessary.

## Rank two with a congruence restriction

Divide by $d_1$ as above and write $d=d_2/d_1$. Replacing right vectors by $(-d y_2,y_1)$ turns the pairing into determinant with the right side restricted to

$$\Lambda=d\mathbb Z\times\mathbb Z.$$

For the upper bound take the minimizing configuration in each active component as in the [slope proof](../TensorMethodsR11/Branches.md), now subject to the restriction. Write $H$ for the maximum of one and the absolute divided labels, $J=\max(H,d)$. After moving any pivot to horizontal by a common integral determinant-one change $T$, compress a gap greater than $J$ by subtracting **$d$** from the slopes above it. In original coordinates this acts on those vectors by

$$T^{-1}\begin{pmatrix}1&-d\\0&1\end{pmatrix}T\equiv I\pmod d.$$

Thus all right vectors remain in the required lattice after returning to the original coordinates. As before the crossing pairs are free and the potential strictly drops. It follows that the same determinant and coordinate estimates with $J$ in place of $H$ hold, except that the final common normalization $U$ producing small coordinates may move the lattice.

Here is an explicit restoration, even for varying $d$. Take the first row $(a,b)$ of $U^{-1}$ modulo $d$, using $0\le a<d$ and $1\le b\le d$. Since $\gcd(a,b,d)=1$, there is a $0\le t<b$ making $A=a+td$ coprime to $b$. Indeed, for each prime dividing $b$ but not $d$ avoid one residue of $t$ by the Chinese remainder theorem. The product of the relevant primes divides $b$. For primes dividing both $b$ and $d$ the condition is automatic. Choose $0\le h<b$ with $Ah\equiv1\bmod b$, using $h=0$ if $b=1$. Now

$$W=\begin{pmatrix}A&b\\ (Ah-1)/b&h\end{pmatrix}$$

has determinant one and entries bounded by $d^2$ in absolute value. The first row of $WU$ is $(1,0)$ modulo $d$. Applying $W$ to all small normalized vectors therefore restores the right lattice. Inverting the right-coordinate substitution yields witnesses bounded by $4d^2(nJ^2)^n$. No factorization is required to verify the certificate.

In particular the rank-two problem stays in NP even with the form as part of the input. Its two Smith factors are obtained from the gcd of the entries and the gcd of the two-rowed minors, which are respectively $d_1$ and $d_1d_2$. It suffices to verify witnesses in Smith coordinates, since unimodular equivalence guarantees existence in the original coordinates.

For hardness multiply the matching and path labels of the width-two reduction by $d$. For each original left vector $u$, add a private right vector $v\in\Lambda$ and a fresh left vector $w$ with

$$[u,v]=d,\qquad [w,v]=1.$$

The second equation forces $v_2$ coprime to $d$, so the first forces $d\mid u_1$. Dividing the first coordinate of every original vector on both sides by $d$ recovers a solution of the original determinant instance. Conversely the three-color lift, after scaling first coordinates by $d$, uses left vectors $(d,0),(0,1),(d,1)$ up to signs. Take respectively $v=(0,1),(-d,1),(0,1)$ with the same sign. Each is primitive and admits the required $w$. Multiply all labels back by $d_1$.

## Rank at least three with arbitrary invariant factors

Prescribe full left and right frames with pairing matrix $D$. If their column matrices are $E,F$, then $E^\top D F=D$ forces both determinants to be units. Working in those frames keeps the form $D$ and all coordinates integral. Pin coordinates beyond three to zero for all new vectors by pairing against the frames.

Read a left vector $x$ as an **effective** row

$$L=(d_1x_1/d_3,d_2x_2/d_3,x_3),$$

and a right vector as its ordinary integral column $R$. The pairing is $d_3 L R$. All integer effective rows are available. Potentially fractional coordinates are the obstruction in the reverse direction. Every free coordinate used for an arithmetic value will be forced integral by pairing against an integral right column.

A prescribed effective row coordinate $a$ uses label $d_3 a$ against the corresponding right frame vector. A prescribed right coordinate $a$ in position $i$ uses label $d_i a$ against the left frame. In the following instructions all other displayed pairings vanish. Use fresh auxiliary vectors and omit any redundant equality of a coordinate with itself.

1. Give each wire a carrier $(1,x,0)$. Pair it to zero with $(t,1,0)^\top$. This forces $x=-t$ to be integral. The same column copies $x$ to the second position of any row starting with one. Pins to zero and one are available via the frame.
2. Create $(1,x,x)$ by copying the second coordinate and pairing with $(0,1,-1)^\top$. A column $(t,0,1)^\top$ annihilating this row copies $x$ to the last coordinate of any other row starting with one.
3. Form right columns $(-x,0,1)^\top$ and $(-x,x,1)^\top$. To force their first entry use the effective row $(1,0,x)$ from step 2. For the second column impose the additional row $(1,1,0)$. To copy the first or second entry between two right columns ending in one, annihilate both with a shared row $(1,0,s)$ or $(0,1,s)$. The resulting $s$ is integral because the right columns are integral.
4. For $z=xy$ pair $(1,x,0)$ with $(-z,y,1)^\top$. For $z=x+y$ pair $(1,x,y)$ with $(-z,1,1)^\top$. Use the copies just described to force the indicated values.

Thus every solution reads back as an integer circuit solution. Conversely all necessary effective rows are integral on genuine solutions, and divisibility $d_i\mid d_3$ makes them available. Subtraction can be encoded using addition and zero. Integer polynomial solvability reduces to such circuits by moving negative terms to the other side, with constants built by doubling and addition. [Diophantine representation](https://www.isa-afp.org/browser_info/current/AFP/DPRM_Theorem/outline.pdf) gives hardness, and enumeration gives membership.

The three regimes use different mechanisms. At rank one a single scale remains in each component. Rank two admits integral shears that shorten unobserved determinants. At rank three a permanent unit coordinate permits copying and arithmetic, even when the left and right lattices differ. Priority for the combined classification is unverified.
