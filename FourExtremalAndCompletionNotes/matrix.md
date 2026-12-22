# Rank-two universality with five observations per line

A binary partial matrix specifies entries as zero or one. Its completion scheme is cut out in the remaining entries by all minors of order three. We require a specified identity block of order two, so all field points have rank exactly two.

**Theorem.** Every affine scheme $X$ of finite type over the rationals has a dense principal open subscheme isomorphic to such a completion scheme over the rationals with at most five observations per row and per column. One may require the open to contain any prescribed finite set of points. Thus **every finite scheme over the rationals occurs exactly**, including its nilpotents. Every local ring of $X$ occurs unchanged at a corresponding point of some such scheme.

For example, a unique geometric completion can have local algebra over the rationals

$$
\mathbb Q[t_1,\ldots,t_k]/(t_1^{d_1},\ldots,t_k^{d_k})
$$

for arbitrary integers $d_i\ge2$. Its length is $\prod_i d_i$ by the monomial basis and its tangent dimension is $k$.

**Integral version.** Any scheme given by equations $xy=z$, $x+y=z$ and $x=1$ among invertible variables over the integers is itself such a completion scheme over the integers with the same degree bound.

## Passing to units

Clear denominators and name intermediate sums, products and constants zero and one, using sums equal to zero for negations. Taking graphs of polynomial maps preserves the scheme. Include the generic points of all components in the finite set to retain. For each named value $x$ choose a positive integer $c_x$ so that $X_x=x+c_x$ avoids zero at every retained point. Each residue field has characteristic zero and rules out at most one integer. Build positive integer constants uniquely by successive additions of one. A constant pin now identifies a shifted value with a positive integer. The two gate types become

$$
X_x+X_y+c_z=X_z+c_x+c_y,
$$

$$
X_xX_y+c_xc_y+c_z=X_z+c_yX_x+c_xX_y.
$$

After inverting the shifted values all summands are units. Start both sides of each equality with the same positive integer offset chosen to make every partial sum nonzero at all retained points. Again only finitely many integers are forbidden. Identify the final sums. On the principal open where the product of all required values is invertible, the auxiliary unit variables are uniquely determined. Conversely subtracting the shifts recovers the original equations over every rational algebra. This proves the reduction, including for nonreduced schemes. For a finite scheme retain every point.

## Binary coordinates

We recall the unit construction from the earlier note *Rank-two partial matrix completion is existentially complete*, tracking uniqueness over arbitrary commutative rings with identity.

The anchors fix two standard rows and columns. Represent each other row or column by its two entries against the opposite standard basis. The minor using both anchors and one additional row and column says exactly that the remaining entry equals the dot product of their pairs. Conversely the resulting factorization kills all minors of order three.

In both orientations pin $(1,1)$ directly. Force $(1,-1)$ by first coordinate one and zero pairing with $(1,1)$, and similarly force $(-1,1)$. Pairing to one with the appropriate signed vector and pinning the other coordinate to zero gives $(-1,0)$ and $(0,-1)$. Thus pins to minus one are available.

For each unit label $x$ start with a row $R=(x,1)$ whose first coordinate is initially free. A diagonal vector has equal coordinates, imposed by zero pairing with $(1,-1)$. Use fresh vectors as follows.

| New vector | Pairing | Forced value |
|---|---|---|
| Column $U$ with second coordinate zero | $RU=1$ | $(x^{-1},0)$ |
| Diagonal row $D$ | $DU=1$ | $(x,x)$ |
| Column $V$ with first coordinate zero | $DV=1$ | $(0,x^{-1})$ |
| Column $K$ with first coordinate minus one | $RK=0$ | $(-1,x)$ |
| Row $Q$ with first coordinate zero | $QK=1$ | $(0,x^{-1})$ |
| Diagonal column $L$ | $QL=1$ | $(x,x)$ |
| Row $P$ with second coordinate zero | $PL=1$ | $(x^{-1},0)$ |

The first pairing forces invertibility. Each subsequent equation then gives the unique indicated value. Pairings to one with $U,V$ copy $x$ into either coordinate of a row and those with $P,Q$ do the same for a column. Pin the first coordinate of $R$ to one when required.

For $xy=z$ pair a fresh row $(x,z)$ with a fresh column $(y,-1)$ to zero. For $x+y=z$ introduce units $u,v$ with $uz=x$, $vz=y$ and pair a fresh row $(u,v)$ to one with the fixed column $(1,1)$. These auxiliaries are unique since $z$ is invertible. Every vector used has a designated unit coordinate.

## Distributing observations without introducing parameters

Start a chain of alternating two-row and two-column frames with the anchored rows followed by the anchored columns. Prescribe the identity matrix between every consecutive pair. In anchor coordinates every frame is standard by induction. Each vector uses at most four observations within the chain. Extend it so every external use of a basis vector can take a separate slot of the required orientation and index.

For each original nonanchor vector start a disjoint chain of its own, with that vector first in the initial frame. Take as companion a new copy of the basis vector complementary to the designated unit coordinate. Pin its two coordinates using separate slots on the standard chain. Again prescribe identity matrices between consecutive frames, with at least one transition. The initial frame is invertible on the original scheme because its determinant is a signed unit. Successive frames are uniquely forced by inversion, and every second frame repeats the initial one. Conversely the first transition already forces invertibility by determinants in any solution, so the repetitions hold before recovering the old equations.

Place each original observation other than the anchor block between separate copies of its endpoints. Use the first member of a repeated frame for each nonanchor incidence and standard slots for anchors. Choose different copies for different incidences, extending the chains beforehand. The observations join different chains since opposite nonanchor vectors have distinct chains. Each initial companion uses two pins and two transition observations. Every other vector uses at most four transition observations and one external observation.

Restriction to the original vectors and unique extension are inverse naturally over all rings. Thus the degree bound costs no extra parameters, proving the integral assertion and the theorem. This concerns specially prescribed entries. It gives no random sampling threshold or optimality assertion for five.
