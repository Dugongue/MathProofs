# One shared bit and the continuity of Nash equilibria

Consider a three-player zero-sum game. Two teammates have four actions each and the opponent has two. The teammates each receive half the team score, and the opponent receives its negative. The parameter space is a fixed smooth closed simply connected six-manifold $M$. The input triangulates this space and assigns a game to every point by piecewise quadratic formulas.

**Theorem.** There is an effective family with all the following properties.

* At every point a pure Nash equilibrium scores one, the maximum equilibrium score.
* A continuous selection of Nash equilibria always exists. Whether one can score one everywhere is computably enumerable complete.
* Fix any guaranteed team score $0\le\delta\le1$. Among continuous independent profiles scoring at least $\delta$ everywhere, minimize the largest unilateral gain anywhere by any player. In the positive instances the minimum is zero. In the negative instances it is exactly $\delta$.
* If the teammates can share one fair bit hidden from the opponent, in addition to private randomness, they always have a continuous correlated equilibrium scoring one everywhere. In every negative instance, any continuous correlated equilibrium scoring one everywhere must somewhere have teammate joint law at total variation distance at least $1/324$ from the product of its marginals.

Here an ordinary profile consists of three independent mixed strategies. A correlated equilibrium is a joint law on recommendations under which no player benefits from changing action as a function of their own recommendation. Continuity means continuity of probabilities. The input needs only finitely many vertex labels from one fixed alphabet and the same payoff formula on every simplex.

## The parameter field

Use a connected nonempty subcomplex $A$ of a finite triangulation $K$, and a simplicial map $h:A\to\partial[-1,1]^3$ into a fixed triangulation of the cube boundary by triangles with cube vertices. Take one barycentric subdivision of $K$ and $A$ so that $A$ is full. In each simplex the subset of vertices belonging to $A$, if nonempty, then spans a face in $A$. Keep $h$ affine on the subdivided faces.

Assign labels $(t,b)=(1,h(a))$ at vertices $a$ of $A$ and $(0,0)$ at all other vertices. Interpolate linearly. Each new label on $A$ is the average of the images of a face's vertices, with at most $\dim K+1$ terms. This gives a fixed finite alphabet in bounded dimension.

At each $x$ with $t(x)>0$, dividing the barycentric coordinates belonging to $A$ by their sum $t(x)$ and discarding the rest gives $p(x)\in A$. Then
$$
 b(x)=t(x)h(p(x)),\qquad \|b(x)\|_\infty=t(x).
$$
Define the positive semidefinite matrix
$$
 B(x)=2\big((1-t(x)^2)I_3+b(x)b(x)^{\mathsf T}\big).
$$
On $A$ it has rank one. Away from $A$ it is positive definite.

## A fixed payoff table with a variable matrix

Use the same four actions $3d$ for each teammate, where $d\in\{-1,1\}^3$ has coordinate product one. Their convex hull contains the cube. Indeed for any cube point $v$, the probabilities
$$
 \pi_d(v)=\frac{3+d\cdot v}{12}
$$
are nonnegative, sum to one and give mean $v$ on the actions $3d$. These identities follow from $\sum d=0$ and $\sum dd^{\mathsf T}=4I_3$.

The opponent chooses either a constant score of one or the test score $a^{\mathsf T}B(x)c$ on actions $a,c$. For independent mixed actions with means $v,w$ the expected test score is $F=v^{\mathsf T}B(x)w$. For a profile of score $P$ the opponent's best unilateral gain is exactly
$$
 P-\min(1,F).
$$

At any point there is a matching pure pair $a=c$ with test score at least one. Indeed the average over the four matching pairs is $9\operatorname{tr}B\ge18$, since $\|b\|_2\ge t$. Use such a pair and the constant action. Neither teammate can affect the score, and the opponent cannot decrease it. This gives a pure equilibrium. The opponent's constant action also bounds every equilibrium score by one.

There is always a continuous zero-score equilibrium. Both teammates mix uniformly, with zero means, and the opponent tests. Against a zero mean no unilateral change of a teammate affects the expected test.

## Recovering extension from a strict score

Suppose a continuous independent profile has $F>0$ everywhere. Write $m=(v+w)/2$. Since $B$ is positive semidefinite,
$$
 m^{\mathsf T}Bm=F+\tfrac14(v-w)^{\mathsf T}B(v-w)>0.
$$
Thus $m$ never vanishes, and $m\cdot h$ never vanishes on $A$. Connectedness of $A$ makes its sign constant. After one global sign change if necessary, $m$ has positive dot product with $h$ throughout $A$. Normalize $m$ in the maximum norm to obtain a cube-boundary map. Its restriction is homotopic to $h$ by straight interpolation followed by normalization, since the interpolated vectors have positive dot product with $h$. Homotopy extension for the subcomplex gives an extension of $h$.

Conversely let $r:K\to\partial[-1,1]^3$ extend $h$, identifying complexes with their realizations. We may arrange $r(x)=h(p(x))$ wherever $t\ge1/2$. In fact precompose $r$ with the map moving $x$ toward $p(x)$ by fraction $\min(1,2t)$ within the same simplex, fixing points with $t=0$. It is continuous even as $t$ tends to zero since the displacement tends to zero. This modification fixes $A$.

Use means $v=w=r(x)$ via the displayed probabilities. If $t\ge1/2$, writing $s=h(p(x))$ gives
$$
 F=2\big((1-t^2)\|s\|_2^2+t^2\|s\|_2^4\big)\ge2.
$$
Otherwise $F\ge2(1-t^2)\|r(x)\|_2^2\ge3/2$. The constant action now gives a continuous equilibrium scoring one.

When no extension exists, every continuous independent profile therefore has some point with $F\le0$. At that point a guarantee of $P\ge\delta$ forces opponent regret at least $\delta$. Attain equality everywhere by taking uniform teammate strategies and playing the constant action with probability $\delta$, testing otherwise. The teammates have zero regret and the opponent has regret $\delta$.

## One bit removes the obstruction

No extension is needed for the following construction. In the first branch both teammates independently use $\pi(v)$ for
$$
 v(x)=\frac{b(x)}{\max(t(x),1/2)}.
$$
This is a continuous cube-valued map and equals $h(p(x))$ for $t\ge1/2$. In the second branch both use a single fixed matching pure pair. Give the branches equal probabilities. The opponent always receives the constant action.

Both branches have nonnegative expected test score. On $t\ge1/2$ the first branch gives at least two by the preceding calculation. On $t\le1/2$ the second gives at least $2(1-t^2)\cdot27\ge 81/2$. Thus even without knowing the branch the opponent cannot improve by testing. The teammates cannot alter the constant score. This proves the correlated equilibrium assertion.

Finally consider any continuous correlated equilibrium of score one throughout a negative instance. Its teammate marginals have continuous means $v,w$, so somewhere $v^{\mathsf T}Bw\le0$. At that point the joint law gives expected test score at least one by the opponent's unconditional deviation to testing. The absolute test payoff is bounded by $162$ since both action lengths are $\sqrt{27}$ and $\|B\|\le 2(1-t^2+3t^2)\le6$. The difference of the two expectations is at most $324$ times total variation distance, proving the stated separation.

## Dimension and effectiveness

For hardness take the [marked two-spheres in a fixed six-manifold](../DecemberTheoremsAndApplications/SphereRetractions.md) and choose $h$ of degree one. Such a simplicial map is found by successive subdivisions and enumeration, testing degree by simplicial homology. Termination follows by simplicial approximation of an orientation-preserving homeomorphism. A degree-one map between two-spheres is homotopic to that homeomorphism by [the degree theorem](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf#page=369). Thus extension is equivalent to retraction. All payoff coefficients on simplices are rational in barycentric coordinates. The constructive direction works for every connected $A$ as above.

For this same family construction on triangulated closed simply connected smooth manifolds through dimension five and connected subcomplexes of dimension at most two, the [extension algorithm](../DecemberTheoremsAndApplications/SphereCutoff.md) decides the score-one equilibrium question. This dimension bound concerns games produced from the supplied simplicial data.
