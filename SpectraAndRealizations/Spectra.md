# Every computably enumerable prime spectrum at four transmissions

There is one independent message per receiver. Each receiver knows a specified subset of the other messages and demands its own. An encoder sees everything and sends one common broadcast. All functions may be arbitrary. Require exact recovery on all inputs. For alphabet size $q$ let $N(q)$ be the minimum number of broadcast values.

**Theorem 1.** From a program enumerating any set $S$ of primes one can effectively construct a finite directed single-unicast instance with the following properties.

* For every base $b\ge2$ and width $t\ge1$, messages of $t$ base-$b$ symbols require either $4t$ or $4t+1$ broadcast symbols. The limiting rate and maximum induced acyclic set size are four.
* There are positive integer thresholds $d_p$ for $p\in S$. Put $d_p=\infty$ otherwise. For every $q>1$,
$$
N(q)=q^4\quad\Longleftrightarrow\quad v_p(q)\ge d_p\text{ for every prime }p\mid q.
$$
* At prime bases the optimum length always has a vector linear code. For general bases the equality above always has a witness built from linear codes on the primary factors.

Thus a fixed instance can have an undecidable set of bases admitting a finite attaining width. At a specified finite width exhaustive search always terminates. Section 3 gives the exact first width in terms of halting time.

## 1. Encoding arbitrary matrix equations

Use a finite system of noncommutative polynomial equations with integer coefficients and identity. Write it as gates $BA=C$ and $A+B=C$ with an identity symbol. Impose $0+0=0$ for zero, use sum equations for negatives and compare by multiplying by the identity.

**Lemma.** One can construct an instance with $N(q)\ge q^4$, with equality exactly when the system has a solution in the endomorphisms of an abelian group of order $q$. Equivalently it must have a solution in $M_a(\mathbb F_p)$ for every $p^a$ exactly dividing $q$.

This is an incidence construction related to [Kühne, Pendavingh and Yashfe on von Staudt constructions](https://arxiv.org/abs/2012.07361). Here the converse starts from a fiber of an arbitrary encoder.

An assignment in $M_t(F)$ over a finite field with every gate residual of rank at most $d$ and exact identity gives a linear broadcast of length $4t+d$. Intermediate expressions may be evaluated exactly with errors only at final comparisons.

### The messages

Besides the outputs at sites $1,2,3,4$, all messages are inputs. The following rules specify both inputs and side information. In descriptions of intended contributions to a broadcast a missing coordinate means zero.

* An oriented edge $i\to j$ labeled $A$ has intended contributions $x,-Ax$ at $i,j$. A **strong** edge has identity label. Its orientation can be reversed by negating the parameter. Other edges are called weak, with no invertibility requirement. Each ordinary edge receiver knows all other inputs and the output at its tail.
* A test on a list of inputs and a list of sites is a fresh input. Its receiver knows the listed outputs and every input except itself and the listed inputs. Each test has its own receiver.
* Output receiver $i$ knows all tests, every edge incident with $i$ including copies, and all three-site inputs incident with $i$ defined below. It knows no other outputs.

Use a strong edge on each of the six pairs and a weak edge for each variable on each of $12,23,13$, oriented in increasing order. These are the main edges. Use the strong edges for the identity symbol. A triangle test lists the three edges of a triangle and its three sites.

1. Test all strong triangles. For each main weak edge and each main strong edge meeting it at one endpoint with a different other endpoint, complete a triangle with a fresh auxiliary edge and test it. The auxiliary edge has the weak label. For $i\to j$ and a strong edge $ik$ use $k\to j$. For $i\to j$ and a strong edge $jk$ use $i\to k$. No iteration is needed.
2. On $12,23,13$ test the triangles with labels $(A,I,A)$ and $(I,A,A)$ for every variable, and $(A,B,C)$ for every product $BA=C$.
3. For each sum $A+B=C$ add a fresh input $H$ incident with $1,2,3$ with intended contributions $(x,-Ax,-Bx)$. Its receiver knows the first output and all other inputs. Test $H$ together with edge $12$ labeled $A$ on sites $1,2$, and separately with edge $13$ labeled $B$ on sites $1,3$. Finally test $H$, edge $13$ labeled $C$ and the strong edge $23$ on sites $1,2,3$.
4. For each strong edge add a parallel copy whose receiver observes the other endpoint output and all other inputs. Test the pair on the two endpoints.

A test never includes another test in its list. The number of messages is linear in the gate description.

### A single broadcast fiber

Fixing the inputs, the outputs must give $q^4$ distinct broadcasts since none of their receivers knows another output. At equality fix one broadcast value. Every tuple of inputs occurs exactly once in this fiber. Each site output $f_i$ therefore depends only on its incident inputs and the tests. Varying a single edge permutes its tail output in any context by its receiver rule. The same holds at site one for $H$.

Fix all inputs except those on a test list and the test itself. Different values of the test give disjoint sets of observed output tuples. Thus if every test value gives at least $q^{s-1}$ tuples on $s$ observed sites, each gives exactly that many. For a strong edge and its copy both endpoint projections are onto, so the attainable pairs form the graph of a bijection. The original strong edge consequently permutes both outputs when varied alone.

For a strong triangle or a closing triangle from step 1 there are exactly $q^2$ triples at fixed test value. Indeed, at the common site $i$ of the pair being closed, vary the incident strong edge to prescribe output $i$, then vary the closing edge to prescribe its tail output outside $i$ (either endpoint for a strong closing edge). The latter edge does not affect $i$. This proves the needed lower bound even at the head of a singular edge.

**Transport.** At fixed test value, for each value at $i$ there are exactly $q$ possible pairs at the other sites. Indeed there are at least $q$ for each by the same argument. With the two incident variables fixed, varying the closing edge exhausts that class. Consequently two choices of the incident variables have equal output at $i$ exactly when they give the same sets of pairs. Changing an edge from $i$ to the remaining fourth site cannot change those sets. It thus preserves these equalities. This argument uses only one permuted endpoint on the closing edge.

### Recovering addition even for singular edges

Fix all base inputs. At each site call the base output zero. Use the unary outputs of the three incident strong edges as their respective coordinates at this site. When varying just these three edges we get a ternary function $f$ with $f(x,0,0)=x$ and the analogous identities. By transport, equality of outputs on any pair when the third slot is zero persists when that slot takes any common value. Moving a single nonzero entry between two slots with the third fixed gives

$$
f(x,y,0)=f(x,0,y)=f(0,x,y)=f(y,x,0).
$$

Writing $x+y=f(x,y,0)$, collapse either pair into one slot to obtain $f(x,y,z)=(x+y)+z=x+(y+z)$. Both translations are bijective, so this defines an abelian group.

Suppose a main weak edge has unary output $a(x)$ here. Pair it with a strong edge to a different neighbor. Their joint output is $a(x)+w$, where $w$ is the strong unary output. Indeed use the strong edge to the remaining neighbor as a spare slot. On the pair consisting of the weak edge and spare slot one can replace $x$ and the base spare by the base weak input and spare value $a(x)$. Transport this equality with $w$ varying. This uses no inverse for $a$.

Now take two main weak edges to different neighbors with unary outputs $a(x),b(y)$. Use the spare strong slot as before. Transport the replacement of $x$ by spare value $a(x)$ with $y$ varying. The preceding weak-strong formula gives $a(x)+b(y)$. Thus every main pair going to distinct neighbors adds, with all other inputs at base. No assertion about parallel pairs is needed.

### Recovering the gates

Write a main edge as $(x,-A(x))$ in unary coordinates, using its tail bijection. $A$ preserves zero. For any triangle from step 2 or the strong triangle on $123$, varying its edges gives

$$
x+z,\qquad -A(x)+y,\qquad -B(y)-C(z).
$$

The first two range freely even with $x$ fixed, hence determine the third by test counting. Put $y=A(x)$ and compare with $(0,0,x+z)$. This gives $C(x+z)=B(A(x))+C(z)$. Therefore $C=BA$ and $C$ is additive. In the strong triangle we may reverse orientations and repeat with each edge direct, since each is bijective at both ends. Thus the three strong maps are isomorphisms identifying the three groups consistently. After identification the triangles with one identity factor make all three copies of each variable a single additive map. The other product triangles impose the required products.

For a sum, each two-site test in step 3 gives exactly $q$ pairs indexed by the first output. Comparing $H$ alone with the corresponding edge alone shows that its unary triple is $(x,-Ax,-Bx)$. The three-site test has all first two output pairs from the two ordinary edges alone. Thus those pairs determine the third output. Matching the unary triple of $H$ by using $x$ on edge $13$ and $-Ax$ on edge $23$ gives $-Bx=-Cx+Ax$, as required. This avoids assuming any addition rule for $H$ interacting with another input.

### Constructing a broadcast

Send the four output messages plus the respective contributions of inputs. Each test contributes only at its observed sites, and also in the $d$ spare coordinates in the vector case. Every other receiver knows the test. All nontest receivers can decode by subtraction at their own site or tail.

In each two-site test the listed contributions sum into the graph of a homomorphism, so the test can use the second site. For a product triangle, writing the first two contributions as $u,v$, the third is

$$
-Bv-Cu+(C-BA)x.
$$

Closing triangles are exact, with the strong edge first when it joins the two tails and last when it joins the two heads. For a sum test the third coordinate is $-Cu-v+(C-A-B)x$ with $x$ the parameter of $H$. At exact equality put the test on the last site in each ordered triple. In the vector case the unwanted subspace in the three observed blocks and the spare coordinates has dimension at most $2t+d$. Use any disjoint $t$-space for the test. Each test can choose independently.

Finally, endomorphisms preserve the primary components of $G$ and the filtration by powers of each prime. On the $p$-component the direct sum of successive quotients is an $\mathbb F_p$-space of dimension $v_p(q)$, and passing to it respects addition, composition and identity. Conversely use the product of the prescribed vector groups. This proves the lemma.

## 2. Finite matrix models for computation in characteristic p

Take a deterministic counter program halting on input $p$ exactly when $p$ occurs in the enumeration. Use finitely many natural counters, increments, zero tests and guarded decrements, and finite control. This is the standard universal register model. For example stacks can be encoded by digits $1,\ldots,b-1$ in base $b$, with zero the empty stack. Push multiplies and adds a digit, pop divides with remainder, both implementable with scratch counters by repeated unit transfers. Two stacks suffice to simulate a tape. See also [Dudenhefner on counter machines](https://doi.org/10.4230/LIPIcs.FSCD.2022.16).

We build **one** finite system independent of the characteristic. A scalar configuration has a state, an invertible parameter $u$, a clock $c$, an additive register $a$ and invertible registers $z_i$. The start state is never reentered. It has $c=1,a=0,z_i=1$ and arbitrary nonzero $u$. All other states require $c\ne1$. Each transition preserves $u$ and multiplies $c$ by $u$. The intended value of $z_i$ is $u$ to the power of counter $i$.

Initially count the characteristic. On the first step and each counting step increment $a$ by one and multiply $z_1$ by $u$. Test the updated $a$ for zero to leave the loop. This takes precisely $p$ steps over characteristic $p$. Now simulate the counter program, testing $z_i=1$ for zero and multiplying by $u$ or $u^{-1}$ for increment or decrement. Unchanged registers are copied. Only a designated halt has no outgoing transition. Split conditional instructions into mutually exclusive branches with polynomial zero or nonzero guards. Let $T$ be the total number of steps through the first halt including initialization, or infinity.

### Explicit equations on an active space

In this paragraph $I$ denotes the identity on an active vector space. Everything below is expressible by finite matrix polynomial equations.

1. Take commuting matrices for the scalar coordinates including inverses for the units. Give each branch (including halt) a projection $P_b$. These are pairwise orthogonal idempotents summing to $I$, commuting with the coordinates. State projections are sums of branch projections. Use $P$ for the start projection. Impose the initial values there. Impose every zero guard $g$ by $gP_b=0$ and every nonzero guard by requiring $P_b g P_b$ invertible in its corner, with an inverse variable and unit $P_b$. This includes the nonreturn guard on $c$.
2. For each nonhalting branch $b$ going to state $s$, take two maps $L_{b1},L_{b2}$ supported from $P_b$ into the state projection $P_s$ (use distinct notation for branches and states). Require
$$
R_{b1}L_{b1}+R_{b2}L_{b2}=P_b,\qquad
 Z L_{bi}=L_{bi} f_{b,Z}
$$
for each coordinate matrix $Z$, including $u,c$, with $f_{b,Z}$ its prescribed updated polynomial. The first equation says the pair is jointly injective on the branch. Conversely such a pair admits a left inverse by extending bases.
3. Impose
$$
\sum_{i=1}^3 U_i P V_i=I.
$$
This is equivalent to the active dimension being at most three times the start dimension. Necessity follows by rank. For sufficiency split a basis into three sets, send each set injectively into a basis of the start space and back, and kill the other sets in that term.

To allow padding, implement the active system in a corner with idempotent $E$, requiring each of its variables $X$ to equal $EXE$ and using $E$ for its identity. In the ambient space impose $\sum_{i=1}^2 U'_i E V'_i=I$ with fresh unrestricted variables. Thus every positive ambient dimension requires a positive active dimension at least half as large.

### Why the trajectory is compulsory

Extend scalars from $\mathbb F_p$ to its algebraic closure. In each state decompose into simultaneous generalized eigenspaces for the commuting coordinates, by successively applying primary decomposition. Each such space lies in the unique allowed branch. Indeed the branch projections preserve it, and a polynomial on it is its scalar evaluation plus a nilpotent operator, by commutativity. A zero scalar cannot satisfy a nonzero guard on a nonzero summand, nor conversely.

A nonzero start space exists. From a joint generalized eigenspace of dimension $m$ on its trajectory, both transition maps land in the prescribed next joint generalized eigenspace. This follows by taking powers of $Z-f_{b,Z}(\lambda)I$ in the intertwining identity for a source tuple $\lambda$. The target has dimension at least $\lceil m/2\rceil$ by joint injectivity.

The scalar $u$ on this trajectory has finite multiplicative order $h$. Before step $h$ every counter exponent after $j$ steps is between zero and $j<h$, so the simulation is faithful, by induction. Step $h$ would enter a nonstart state with clock one, which is forbidden even at halt. Thus the computation halts and $h>T$. This argument also excludes spurious solutions with nontrivial Jordan blocks.

## 3. The exact dimension cutoff

When $T$ is finite put

$$
r=\min\{e\ge1:p^e-1>T\},\qquad
s_T(m)=\sum_{j=0}^T \left\lceil m/2^j\right\rceil,\qquad
m_*=\min\{m\ge1:s_T(m)\le3m\}.
$$

The last minimum exists since $s_T(m)\le2m+T$. The exact answer is

$$
d_p=r\,s_T(m_*).
$$

Indeed take all start tuples, one per distinct $u$, with dimensions $m_u$. Their trajectories are disjoint because $u$ persists and the clock is distinct along each trajectory. The active dimension is at least $\sum_u s_T(m_u)$ and at most $3\sum_u m_u$. Some $m_u$ therefore qualifies in the minimum. Its entire Frobenius orbit has the same dimension since the matrices are over the prime field. The orbit length is at least $r$ by the order bound. Monotonicity of $s_T$ gives the lower bound.

Conversely choose a generator of the multiplicative group of $\mathbb F_{p^r}$. Along its trajectory put a scalar block of dimension $\lceil m_*/2^j\rceil$ at step $j$. Map it injectively into two copies of the next block whenever it is nonterminal. The coordinates act by their prescribed scalars and guards hold. Combining the maps by direct sum within each branch gives the required left inverses. The rank condition holds by the choice of $m_*$. Restrict scalars to obtain active dimension $d_p$ over the prime field.

Take $k$ copies of this active model. The ambient rank condition permits every width from $kd_p$ through $2kd_p$, by choosing the remaining space as the zero corner. These intervals cover all integers from $d_p$ onward. If the computation never halts there is no positive model. This proves the exact dimension claim.

## 4. Spending just one extra symbol

The following system has no positive finite-dimensional model over any field. Include a two-sided inverse for $S$ and impose

$$
 SX=X^2 S,\qquad AX^2=X^2A,\qquad (AX-XA)B=I.
$$

Conjugation by $S$ identifies the centralizers of $X$ and $X^2$. The former is contained in the latter, so equality of dimensions makes them equal. Hence $A$ commutes with $X$, a contradiction.

At every width $t$ let $X$ be the nilpotent forward shift on $t$ consecutive positions and $A$ projection onto the odd positions. The commutator is a shift with weights $\pm1$ and rank $t-1$. Choose $B$ giving a right inverse on its image and zero on a complement. The last residual has rank one. The two chains of $X^2$ can be joined by one arrow to make an operator conjugate to $X$ (no change for $t=1$). Use the resulting conjugator for $S$. The first residual has rank at most one, and the middle equality holds exactly.

For **any** original system, put it in one corner with unit $D$ and this shift system in the other with unit $I-D$, where $D^2=D$. Restrict variables to their respective corners as before. This outer splitting has no additional rank condition. Every exact solution must have $D=I$, preserving precisely the allowed dimensions. At every width take $D=0$, all original variables zero, and the approximate shift assignment. The lemma gives length at most $4t+1$ over every prime field.

For base $b=\prod p^{a_p}$ use parallel codes of widths $a_pt$ over the corresponding prime fields. The spare symbols have at most $\prod_{p\mid b}p\le b$ possibilities together. They fit in one base-$b$ symbol. The converse of the lemma applies directly to the entire alphabet of size $b^t$, including encoders which mix the factors. This proves the length claims. The four outputs form an acyclic set. Given outside messages, receivers in any acyclic induced set can decode successively by removing sinks in the side-information graph. The upper bound at large widths excludes five such receivers. This completes Theorem 1.

## 5. Consequences and other spectra

**Classification.** Among instances satisfying the one-spare promise above, the sets of primes admitting some exact width are precisely the computably enumerable sets of primes. The converse is finite search dovetailed over primes and widths. On the instances of Theorem 1, existence for a base $b$ is equivalent to every prime divisor being admitted. When so, the first width is $\max_{p\mid b}\lceil d_p/v_p(b)\rceil$.

**Quantifier complexity.** Even within this promise, existence of a successful width at base two is computably enumerable complete. Let the program halt on two exactly when a specified computation halts. Success at some width for each prime, with width allowed to depend on the prime, is $\Pi^0_2$-complete. Membership follows from the universal prime and existential width followed by finite search. For hardness, admit the $i$th prime exactly when a given program halts on input $i$, reducing totality. Totality is complete since a condition $\forall i\,\exists j\,R(i,j)$ with computable $R$ is exactly totality of the search for such a $j$. The same proof works for all integer bases by the prime divisor criterion. Even on a single instance with undecidable prime spectrum, no computable function of $p$ bounds the first successful widths on admitted primes, or bounded search would decide that spectrum.

**Finite lists of characteristics.** Independently prescribe an additive submonoid of nonnegative widths at each of finitely many primes and one default monoid elsewhere. Zero is included by convention. Each nonzero monoid has finite positive generators, by taking its smallest positive element and the least element of each other occupied residue class modulo that element. For generators $d_i$ use the matrix-unit relations

$$
E^i_{ab}E^j_{cd}=\delta_{bc} E^i_{ad}
\quad\text{when }i=j,\qquad
E^i_{ab}E^j_{cd}=0\quad(i\ne j),\qquad
\sum_{i,a} E^i_{aa}=I,
$$

with indices from $1$ to $d_i$ in family $i$. Diagonal images split the space and the off-diagonal maps identify them within a family. Thus precisely the desired positive dimensions occur by sums of standard modules. For the zero monoid impose $0=I$.

Split into orthogonal corners summing to the identity. On a designated prime corner with unit $P_p$ require $pP_p=0$, and on the default corner require the product of the listed primes times its unit to be invertible there. Exactly the appropriate corner fills the space. Apply the shift construction and the lemma. This includes arbitrary monoids of binary attaining widths with unrestricted decoders and encoders. No classification of arbitrary infinite families of width monoids is asserted.

The argument is a written proof. [A Lean lemma](Triangle.lean) checks extraction of the product and additivity identities from the triangle condition. It does not formalize the coding construction or the machine simulation.
