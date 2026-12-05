# Row-sensitive multiplicative tags can require exponential dimension

Let $P_n^{\otimes k}$ denote the external permanent power with all $N=nk$ row factors separate. Work over an algebraically closed field of arbitrary characteristic. In each copy distinguish one anchor label. The remaining labels, counted separately for each copy, are indexed by $h\in[D]$, where $D=k(n-1)\ge 2$. Write $x_{r,h}$ for the non-anchor coordinate in physical row $r$ with label $h$, and $\beta=(1,\ldots,1)$ for the permanent label weight.

Dehomogenize each row by its anchor coordinate. A visible monomial uses at most one non-anchor coordinate per row. Genuine permanent monomials are the visible monomials of weight $\beta$. For a functional $F$ on the affine polynomial ring $R=K[x_{r,h}]$, let $H_F$ be the pairing $(p,q)\mapsto F(pq)$. Its radical is an ideal, and when $H_F$ has finite rank its rank equals the length of the quotient by that ideal. A finite-rank functional that agrees with the permanent on every visible word gives an apolar affine scheme in the anchor chart, by tensorwise evaluation.

## A near-Boolean witness

**Theorem.** There is a punctual, inclusion-minimal standard-graded Gorenstein apolar scheme for $P_n^{\otimes k}$ of length $2^D+O(DN)$ and degree-$D$ parity deficit $D-1$. Every multiplicative tag repair of its evaluating functional needs a tag algebra of dimension at least $\binom{D}{\lfloor D/2\rfloor}$. This holds with a separate tag for every individual row coordinate.

Here a multiplicative tag repair chooses elements $b_{r,h}$ of a finite commutative algebra $T$ and a scalar functional $\tau:T\to K$, and replaces the moment of any monomial $m$ by $F(m)\tau(b^m)$. A successful repair preserves the genuine permanent moments and gives zero on every degree-$D$ monomial of label weight different from $\beta$.

**Proof.** Let $B=K[z_1,\ldots,z_D]/(z_1^2,\ldots,z_D^2)$. In the Boolean evaluation $F_B$, each $x_{r,h}$ maps to $z_h$, and evaluation selects the coefficient of $z_1\cdots z_D$. In particular $F_B(m)=1$ precisely at label weight $\beta$. Choose scalars $\alpha_r$ with no nonempty subset sum zero. Such a choice exists because the field is infinite and there are only finitely many proper linear hyperplanes to avoid.

Construct the graded commutative algebra

$$
C=K[t]/(t^{D-1})\otimes_K (K\cdot1\oplus\textstyle\bigoplus_{r=1}^{N}K\epsilon_r\oplus Kz),
$$

where $t,\epsilon_r$ have degree one, $z$ has degree two, and multiplication in the second factor satisfies $\epsilon_r\epsilon_s=\delta_{rs}\alpha_rz$ and $\epsilon_rz=z^2=0$. Evaluate every non-anchor coordinate in row $r$ at $t+\epsilon_r$, and let $F_C$ select the coefficient of $t^{D-2}z$. For a degree-$D$ monomial $m$ with row counts $d_r(m)$, expansion gives

$$
F_C(m)=\sum_{r=1}^{N}\alpha_r\binom{d_r(m)}2.
$$

The expansion has exactly two $\epsilon$-factors in every nonzero top coefficient, and these two must be in the same row. Consequently $F_C$ annihilates all visible monomials, including those of other total degrees. Put $F=F_B+F_C$, and set $A=R/\operatorname{rad}H_F$.

Both functionals have only degree $D$ moments, and $F$ is nonzero on every genuine permanent monomial. It follows that $A$ is standard graded with top degree $D$, and that its positive-degree part is its unique maximal ideal. The pairing induced by $F$ is nondegenerate, so its socle is the one-dimensional degree-$D$ space. The latter statement also follows directly by pairing a nonzero homogeneous socle element of degree less than $D$ with something of complementary positive degree. Every nonzero ideal of $A$ meets the socle, by nilpotence of the maximal ideal. Since a visible genuine monomial gives a nonzero socle element, no proper quotient can yield a scheme apolar to the same tensor. All functionals on $A$ realizing the permanent must give the same values on degree $D$, since that degree is spanned by any such genuine monomial. Normalized changes of unit anchors retaining the non-anchor covectors also leave these products unchanged, since degree $D+1$ vanishes.

The Boolean and auxiliary evaluations factor through the connected sum of $B$ and $C$, formed by taking the fiber product over $K$ and identifying $z_1\cdots z_D$ with $t^{D-2}z$. The shared degree-zero component and the identification each remove one dimension. The sum functional descends because it is zero on the difference of the two top elements. The factorization gives the upper bound below. For the lower bound, use $H_{F_B}=H_F-H_{F_C}$ and $\operatorname{rank}H_{F_B}=2^D$, since every $z_h$ is a coordinate image and the Boolean top pairing is perfect. Thus

$$
2^D-(D-1)(N+2)\le\dim A\le 2^D+(D-1)(N+2)-2.
$$

Fix a genuine monomial $M=\prod_{h\in[D]}x_{r_h,h}$. Its $D$ rows $r_h$ are pairwise distinct. For any equal-size subsets $S,U\subseteq[D]$, form

$$
m_{S,U}=\prod_{h\in S}x_{r_h,h}\prod_{h\notin U}x_{r_h,h}.
$$

When $S=U$ this equals $M$. When $S\ne U$ it has wrong label weight and its repeated rows are exactly the rows $r_h$ with $h\in S\setminus U$, each repeated twice. In this case $F_B(m_{S,U})=0$ and $F_C(m_{S,U})=\sum_{h\in S\setminus U}\alpha_{r_h}\ne0$.

In the bounded algebra $A$, all these moments correspond to nonzero multiples of the shared socle. For singleton $S=\{h\}$, $U=\{j\}$ with $h\ne j$, the label parity of $m_{S,U}$ differs from that of $M$ by $e_h+e_j$. In any quotient parity grading for which the degree-$D$ kernel is homogeneous, their parity classes must coincide because the two monomials map to nonzero proportional elements. The pairwise differences generate the even-weight subspace of dimension $D-1$, which is the largest possible deficit since total parity is fixed in degree $D$.

For the tag claim take $|S|=|U|=\lfloor D/2\rfloor$. Since the input moments off the diagonal are nonzero, success forces

$$
\tau\left(\left(\prod_{h\in S}b_{r_h,h}\right)
\left(\prod_{h\notin U}b_{r_h,h}\right)\right)=\delta_{S,U}.
$$

The left side factors through the multiplication pairing on $T$, so its matrix has rank at most $\dim T$. The right side is the identity of size $\binom{D}{\lfloor D/2\rfloor}$ over every field. $\square$

## Additive repair for low-degree row profiles

There is an exact repair of the witness above. Subtract the invisible auxiliary evaluator $F_C$, leaving the Boolean evaluator of length $2^D$. More generally, low-degree expansions in the row counts give a sufficient condition for additive repair.

**Proposition.** Suppose $F$ is homogeneous in degree $D$ and comes from an apolar scheme of length $L$. Suppose the degree-$D$ moments of nonpermanent label weight agree with a sum of $M$ profiles of the form

$$
\mu(m)=\left(\prod_{r,h}a_{r,h}^{\deg_{x_{r,h}}(m)}\right)
\sum_{|\nu|\le s}c_\nu\prod_r\binom{d_r(m)}{\nu_r}.
$$

Here $\nu\in\mathbb N^N$, $|\nu|=\sum_r\nu_r$, $0\le s\le D$, and the sum of the profiles vanishes on every visible degree-$D$ monomial. Then a label-torus-invariant apolar scheme exists of length at most

$$
L+M(D+1)\binom{N+s}{s}.
$$

**Proof.** Realize each profile by assigning $x_{r,h}\mapsto a_{r,h}(t+\epsilon_r)$ in $K[t]/(t^{D+1})\otimes K[\epsilon_1,\ldots,\epsilon_N]/(\epsilon_1,\ldots,\epsilon_N)^{s+1}$. Let its functional send $t^{D-|\nu|}\epsilon^\nu$ to $c_\nu$ and vanish on all other basis monomials. The binomial theorem gives the displayed moments. Its Hankel rank is at most the algebra dimension $(D+1)\binom{N+s}{s}$. Subtract all the profile functionals from $F$, leaving a functional $F'$ with the same visible values and only weight-$\beta$ moments. Its radical quotient remains apolar and is torus invariant. Indeed the radical of $H_{F'}$ is multigraded because each multidegree pairs only against its complementary multidegree relative to $\beta$. By rank subadditivity, $\operatorname{rank}H_{F'}\le L+M(D+1)\binom{N+s}{s}$. $\square$

At fixed $n$, if $s=o(k)$ and $M=\exp(o(k))$, the additive length cost is $\exp(o(k))$. The conclusion allows arbitrary parity deficit. No expansion of this size is assumed for general apolar evaluators.

## Preprocessing arbitrary apolar schemes

An arbitrary apolar scheme $Z$ of length $L$ admits a punctual homogeneous Gorenstein replacement of length at most $(D+1)L$, before imposing any parity conditions. In every row choose an anchor covector $a_r=e_1^*+\sum_{h}c_{r,h}e_h^*$ nonzero at its finitely many projected support points. Such a choice exists by avoiding finitely many affine hyperplanes. Keep the original non-anchor covectors and normalize them by $a_r$. The affine coordinate algebra in this chart has an evaluating functional by apolarity and trivialization of the Segre line bundle by the anchors.

In the transformed coordinates, a visible degree-$D$ word can evaluate nonzero only when each copy has at most $n-1$ non-anchor factors. The total number of such factors is $k(n-1)$, so each block has exactly $n-1$. In each block the lone anchor covector must supply label one, and its coefficient there is one. Thus the transformed degree-$D$ visible moments are the original permanent values. Tag every affine variable with $t\in K[t]/(t^{D+1})$ and select the coefficient of $t^D$. In the original anchor chart the resulting functional agrees with the permanent on all visible words, and factors through the tensor product of the chart algebra with $K[t]/(t^{D+1})$. Its Hankel radical quotient gives the asserted replacement.

## Exact checker

~~~python
from collections import defaultdict
from itertools import combinations, product


def ghost_top_product(rows, degree, characteristic):
    # Marker zero represents 1, marker r+1 represents epsilon_r, and
    # marker -(r+1) represents the formal coefficient alpha_r times z.
    state = {(0, 0): 1}
    for row in rows:
        epsilon_marker = row + 1
        next_state = defaultdict(int)
        for (t_power, marker), coefficient in state.items():
            if t_power + 1 < degree - 1:
                next_state[t_power + 1, marker] += coefficient
            if marker == 0:
                next_state[t_power, epsilon_marker] += coefficient
            elif marker == epsilon_marker:
                next_state[t_power, -epsilon_marker] += coefficient
        state = next_state
    return {
        -marker - 1: coefficient % characteristic
        for (t_power, marker), coefficient in state.items()
        if t_power == degree - 2 and marker < 0 and coefficient % characteristic
    }


def check(n, k, characteristic):
    degree = k * (n - 1)
    row_count = n * k
    genuine_rows = tuple(block * n + row for block in range(k) for row in range(n - 1))
    for visible_rows in combinations(range(row_count), degree):
        assert ghost_top_product(visible_rows, degree, characteristic) == {}
    for size in range(degree + 1):
        subsets = [set(indices) for indices in combinations(range(degree), size)]
        for left, right in product(subsets, repeat=2):
            cross_rows = [genuine_rows[h] for h in left]
            cross_rows += [genuine_rows[h] for h in range(degree) if h not in right]
            top = ghost_top_product(cross_rows, degree, characteristic)
            assert top == {genuine_rows[h]: 1 for h in left - right}
            assert bool(top) == (left != right)
    if degree <= 4:
        for word in product(range(row_count), repeat=degree):
            counts = defaultdict(int)
            for row in word:
                counts[row] += 1
            truth = {
                row: (count * (count - 1) // 2) % characteristic
                for row, count in counts.items()
            }
            truth = {row: value for row, value in truth.items() if value}
            assert ghost_top_product(word, degree, characteristic) == truth


for characteristic in (2, 3, 101):
    for n, k in ((2, 2), (2, 4), (3, 1), (3, 2), (4, 1), (4, 2)):
        check(n, k, characteristic)
        print(f"PASS n={n}, k={k}, characteristic={characteristic}")
~~~
