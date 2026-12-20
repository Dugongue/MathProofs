# One missing decision in a rank-three matrix

There exists a fixed partial matrix with one prescribed entry $n$ varying, all remaining prescriptions in $\{0,1,-1\}$, with the following simultaneous properties.

* Its integral minimum completion rank is 3 or 4. The inputs of rank 3 are computably enumerable complete.
* The scheme of rank-at-most-three completions over the input line is isomorphic to a principal open in a relative affine space. It is smooth and surjective with geometrically integral rational fibers over all characteristics.
* Over every $\mathbb Z[1/p]$ there is a simultaneous completed matrix $M_0+nM_1$ of rank three with $M_1$ supported in just one row. The entire line has one common right factor in a three-dimensional factorization. The coefficient of the varying prescribed entry in $M_1$ is 1.

This is a refinement of the universal rank-three encoding discussed in [The decidability frontier of Diophantine problems, Corollary 12.9](https://hexagonmath.org/pdf/2612.00860v1). The proof below tracks the actual scheme of completions, even over rings with nilpotents.

## Coordinates with no change-of-basis ambiguity

Prescribe an identity block $I_3$. A matrix with that block has vanishing four-rowed minors exactly when its remaining block is $UV$, where $U$ consists of the first three entries of the remaining rows and $V$ of the first three entries of the remaining columns. Indeed each entry follows from one bordered minor, and the product formula gives a factorization through rank three. Thus each row or column vector can have coordinates prescribed individually. A dot product test is one more prescribed entry. These statements are identities over every commutative ring.

Here is a register construction giving unique auxiliary coordinates. Use fresh slots except when explicitly sharing them. For each register $x$ make a row $(1,x,x)$ by testing a row with first coordinate 1 against the fixed column $(0,1,-1)$ at zero. Using this row, zero tests uniquely create the three columns

$$
 C_x=(-x,1,0)^t,\quad D_x=(-x,0,1)^t,\quad H_x=(0,-x,1)^t.
$$

In each case prescribe the two displayed constant coordinates. Against $C_x,D_y$ a row with first coordinate 1 becomes $(1,x,y)$. Against $H_y$ a row starting with $0,1$ becomes $(0,1,y)$.

To impose $x+y=z$, test $(1,x,y)$ against $(-z,1,1)^t$ at zero. Force this column by prescribing the last two entries and testing against $(1,0,z)$ at zero. To impose $xy=z$, test $(1,x,0)$ against $(-z,y,-1)^t$ at zero. The latter column has last entry prescribed and is fixed by zero tests against $(1,0,-z)$ and $(0,1,y)$. The negative register is obtained by addition to zero. There is no circular construction since addition uses no negative register. Rows with fixed zero coordinates use the corresponding direct prescriptions. Constants use registers for zero and one and successive addition and negation. Every auxiliary coordinate is uniquely determined by the registers. A gate with given inputs determines its output, and a unit test $az=1$ determines the inverse uniquely wherever it exists.

## A parameter that moves only one row

Take the integer [open family](Open.md) for a complete set containing zero. Implement the arithmetic circuit on the internal variables and the inverse tests just described. Use the input only in $h(n-b')$. Compute $w=hb'$ internally. Introduce a register $v$ for $hn$ and impose that equation by the single zero test

$$
 (1,n,0)\cdot(-v,h,-1)^t=0.
$$

The column is fixed by the multiplication construction and the input row has its coordinates prescribed directly. Use $v-w$ thereafter. No input register, duplicate input or column carrying $n$ is needed. Constants can always be synthesized before use. The preceding uniqueness statements exhibit inverse polynomial coordinate maps after localization at the product of the required units. Thus the completion scheme itself is the open family. The free choice of a basis that occurs in unanchored factorizations has disappeared.

On the section over $\mathbb Z[1/p]$, $h=0$ and $v=0$. Every coordinate except the one input coordinate in $U$ is constant. Multiplication by the fixed right factor gives exactly the asserted affine line, including the unspecified entries. The slope is an outer product with a coordinate vector on the left.

Finally take an integral completion at zero and change only the one prescribed entry to $n$. The rank increases by at most one. The identity block gives the lower bound, and failure of the rank-three test therefore means rank exactly four. Over $\mathbb Z$ the ordinary rational rank of an integral matrix equals its minimum inner dimension over the integers by Smith normal form.

## Quantitative and geometric consequences

Every rational or finite-field input has a rank-three completion. Every natural input has compatible such completions modulo all positive integers. Nevertheless no recursive function of $n$ bounds the minimum maximum absolute entry among rank-three integral completions on the positive instances. Otherwise finite search would decide the complete set.

The construction works for many parameters with one row per parameter. It also works for any fixed inner dimension $r\ge3$ by enlarging the identity pivot to $I_r$ and padding every register with prescribed zeros. The jump becomes $r$ versus $r+1$ in the one-parameter case. In tensor language this is partial restriction of the two-site dot product with a fixed observation pattern.