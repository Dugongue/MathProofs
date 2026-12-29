# Correcting finite cocycles and almost associative group extensions

Let $G,K$ be finite groups. For each $g,h\in G$ let $T_{g,h}$ be an arbitrary permutation of the set $K$, with $T_{1,h}$ the identity. Put a multiplication on $K\times G$ by
$$
(a,g)*(b,h)=(a T_{g,h}(b),gh).
$$
It is a quasigroup operation, since both division problems have unique solutions. Write $\epsilon$ for the fraction of ordered triples at which associativity fails. Distances between multiplication laws are fractions of ordered pairs on which they disagree.

**Theorem 1.** There is a group law on this same set within distance $400000\epsilon$ of $*$, with the same products $(a,1)(b,h)=(ab,h)$ and the same projection to $G$. In particular it gives an extension of $G$ by the specified copy of $K$. The estimate is independent of both group orders. The constant is not optimized.

The hypothesis allows the permutation of the second kernel coordinate to depend on both quotient labels. No prior action by automorphisms or compatible outer action is required. The proof extracts these two structures in turn and then corrects a central obstruction. We first prove a bound for group cochains in all degrees.

## 1. Linear estimates by dimension shifting

For context, see Tim Austin and Calvin C. Moore, [Continuity properties of measurable group cohomology](https://arxiv.org/abs/1004.4937), Section 3.3, for quantitative regularization by dimension shifting. The coinduced embedding and its cokernel also occur in the anonymous [acyclic module argument](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ArtinConjecture/AllFieldsProofs/HomologicalAlgebra/AcyclicModules/DimensionShifting.lean). We use the normalized mean metric at every stage to retain linear dependence in the finite case.

Let $M$ be an abelian $G$-module with a translation-invariant metric preserved by $G$ and having only finitely many distinct distances. The group $M$ need not be finite. Write $|u|$ for distance to zero. Use homogeneous cochains, equivariant maps $G^{p+1}\to M$ of degree $p$, with $\delta$ the alternating sum of omissions starting with plus. Use the mean $\|z\|_1$ and maximum $\|z\|_\infty$ of $|z|$. All averages are uniform. These norms agree with the corresponding norms in inhomogeneous coordinates, since the first coordinate and successive increments of a random tuple are independent uniform elements and equivariance preserves the metric.

**Theorem 2.** Every $p$-cocycle $z$, $p\ge 1$, can be written $z=\delta u+w$ with
$$
 \|w\|_\infty\le (p+1)!\,\|z\|_1,\qquad
 \|u\|_1\le L_p\,\|z\|_1,
 \qquad L_1=0,\quad L_p=1+pL_{p-1}+p!\quad(p\ge2).
$$
In particular $L_p<(p+1)!$, by induction.

For the discrete metric, a cocycle supported on a fraction strictly less than $1/(p+1)!$ is therefore a coboundary with the indicated linear filling bound. A degree $d\ge1$ cochain whose cocycle identity fails with probability $\eta$ can always be changed on at most $(d+2)!\eta$ of its entries to become a cocycle. Apply the theorem to its coboundary and subtract the filling if $\eta<1/(d+2)!$. Otherwise take the zero cochain.

**Proof.** For $p=1$, use $u=0$. In $z(x,y)=z(x,t)+z(t,y)$ average the triangle inequality over $t$. Each term has mean $\|z\|_1$ because of equivariance.

For $p\ge2$ use $B=\operatorname{Map}(G,M)$ with mean metric, and action
$$
 (g f)(t)=g\cdot f(g^{-1}t).
$$
Embed $M$ isometrically as the constants. Give $B/M$ the quotient metric by minimizing distance over constant shifts. The minima exist and the metrics still have finite sets of distances. Every cochain into the quotient lifts to one into $B$ preserving its pointwise norms. Choose minimizing lifts on one representative from each diagonal orbit of tuples and extend equivariantly. This works because that action on tuples is free.

Define $a(x_0,\ldots,x_{p-1})(t)=z(t,x_0,\ldots,x_{p-1})$. This equivariant cochain has mean norm $\|z\|_1$ and satisfies $\delta a=z$ in $B$ by the cocycle identity. Its quotient $\bar a$ is a cocycle. Apply induction to $\bar a=\delta\bar v+\bar r$ and take norm-preserving lifts $v,r$. Then
$$
 u=a-\delta v-r
$$
is constant as a function of the inserted variable, so is $M$-valued. It has mean norm at most $(1+pL_{p-1}+p!)\|z\|_1$ by the triangle inequality, since $\delta v$ has $p$ terms. Finally $w=z-\delta u=\delta r$ is also constant in the inserted variable, and its maximum norm is at most $(p+1)p!\|z\|_1$. This proves the assertion. $\square$

## 2. An exact compatibility condition

Suppose for now that
$$
 T_{g,h}(b)=\alpha_g(b)c(g,h)
$$
where $\alpha_g\in\operatorname{Aut}(K)$, $\alpha_1=1$ and $c(1,h)=1$. Write $c_{g,h}=c(g,h)$. First impose
$$
 \alpha_g\alpha_h=\operatorname{Inn}(c_{g,h})\alpha_{gh}, \tag{1}
$$
where $\operatorname{Inn}(c)$ denotes conjugation by $c$. Then $Z=Z(K)$ is a $G$-module under these automorphisms. Define $z$ by
$$
 \alpha_g(c_{h,k}) c_{g,hk}
   =z(g,h,k)c_{g,h}c_{gh,k}.
$$
The discrepancy $z(g,h,k)$ is central by computing $\alpha_g\alpha_h\alpha_k$ in two ways. The fraction of failed associativity triples is exactly the support fraction of $z$, since (1) removes all dependence on the kernel entries.

The function $z$ is a three-cocycle. Indeed expand
$$
 \alpha_g\alpha_h(c_{k,l})\,\alpha_g(c_{h,kl})\,c_{g,hkl}.
$$
Combining inside $\alpha_g$ first and using the defining relation twice more gives the factor
$$
 \alpha_g(z(h,k,l))\, z(g,hk,l)\,z(g,h,k)
$$
times $c_{g,h}c_{gh,k}c_{ghk,l}$. Using (1) first instead gives the same product with factor $z(g,h,kl)z(gh,k,l)$. Their equality is the identity.

If the failure fraction is $\eta<1/24$, Theorem 2 gives $z=\delta u$ for a central two-cochain supported on at most $16\eta$, since $L_3=16$. Here
$$
 \delta u(g,h,k)=\alpha_g(u(h,k))u(g,hk)u(gh,k)^{-1}u(g,h)^{-1}.
$$
Since $z(1,h,k)=1$, $u(1,h)$ is constant, say $r$. We can arrange $u(1,h)=1$ by dividing $u$ by the coboundary of the one-cochain equal to $r$ at the identity and one elsewhere. When $r\ne1$ this adds at most $2/|G|$ to the support fraction, on $h=1$ or $gh=1$ in coordinates $(g,h)$. The original support fraction was at least $1/|G|$ in this case. The adjusted support is therefore at most $48\eta$.

Replacing $c$ by $u^{-1}c$ now preserves (1) and $c(1,h)=1$ while making every associativity identity hold. An associative quasigroup with left identity is a group, as cancellation first makes the left identity two-sided and then identifies left and right inverses. This gives the specified extension at distance at most $48\eta$.

## 3. Repairing the action on the kernel

We recall a homomorphism correction estimate. See Ben-Or, Coppersmith, Luby and Rubinfeld, [Non-Abelian Homomorphism Testing, and Distributions Close to their Self-Convolutions](https://eccc.weizmann.ac.il/eccc-reports/2004/TR04-052/index.html). For a map $f$ between finite groups let $\beta$ be the probability that $f(xy)\ne f(x)f(y)$. For $\beta<1/6$ there is a homomorphism differing from $f$ on at most $2\beta$.

Indeed for any fixed $x$, the values $f(xt)f(t)^{-1}$ and $f(xtv)f(tv)^{-1}$ agree except with probability at most $2\beta$ for random independent $t,v$. Apply the identity at $(xt,v)$ and $(t,v)$. Since $t,tv$ are independent, the most frequent value $F(x)$ has frequency at least $1-2\beta$. Write
$$
 f(xyt)f(t)^{-1}
 =f(xyt)f(yt)^{-1}\, f(yt)f(t)^{-1}.
$$
With positive probability all three terms assume their most frequent values for fixed $x,y$, so $F(xy)=F(x)F(y)$. The proportion of $x$ with $F(x)\ne f(x)$ is at most $\beta/(1-2\beta)\le 2\beta$, as claimed.

We will also use the following elementary bound. Changing a fraction $\rho$ of a quasigroup table changes the associativity failure probability by at most $4\rho$. The two inner products and the two outer products in the old table each use a uniformly random pair of arguments, since every translation is a bijection. A union bound suffices.

Continue with $T_{g,h}(b)=\alpha_g(b)c_{g,h}$, but drop (1) and let the failure rate be $\eta<1/1368$. For fixed $g,h,k$, associativity on a triple whose last kernel coordinate is $w$ requires
$$
 c_{g,h}\alpha_{gh}(w)c_{gh,k}
 =\alpha_g\alpha_h(w)\alpha_g(c_{h,k})c_{g,hk}.
$$
If (1) fails at $g,h$, this compares two distinct automorphisms of $w$ up to a fixed right multiplier. The solution set is empty or a right coset of their proper equalizer, by comparing any solution to a fixed one. Thus at most half the $w$ succeed. The fraction of pairs violating (1) is at most $2\eta$.

The map $g\mapsto[\alpha_g]$ to $\operatorname{Out}(K)$ has homomorphism error at most $2\eta$. Correct it by the estimate just proved. Choose lifts of the corrected map, keeping $\alpha_g$ wherever its class did not change, so at most $4\eta$ are changed and the lift at the identity stays identity. For every pair choose a new $c_{g,h}$ implementing (1), keeping the old choice whenever it works, including $c_{1,h}=1$. Only pairs originally violating (1) or meeting a changed automorphism at $g,h,gh$ need any table change. Their total fraction is at most $14\eta$.

The resulting failure rate is at most $57\eta<1/24$. Section 2 now corrects the multiplication, with total distance bounded by
$$
 (14+48\cdot57)\eta=2750\eta.
$$

## 4. Extracting automorphisms from permutations

For the general input law let $\epsilon_g$ be the conditional failure probability with the first quotient label fixed at $g$. We will approximate the entire family $T_{g,h}$ at fixed $g$ by maps $b\mapsto\alpha_g(b)c_{g,h}$, with an automorphism independent of $h$, at average error at most $36\epsilon_g$. For $g=1$ take the original maps. When $\epsilon_g\ge1/36$ choose any automorphism and constants.

Otherwise abbreviate $T_{g,h}$ by $R_h$. For independent quotient labels $h,k$ the label $t=hk$ is uniform and independent of $h$. On kernel coordinates $b,w$ the equation for associativity is
$$
 R_h(b)T_{gh,k}(w)=R_t(bT_{h,k}(w)).
$$
Substitute $x=T_{h,k}(w)$, so that $x$ is uniform for each $h,t$. Choose a fixed $t$ with mean failure over $h,b,x$ at most $\epsilon_g$. With $P=R_t$ the equations become
$$
 P(bx)=R_h(b)F_h(x),\qquad F_h=T_{gh,h^{-1}t}\circ T_{h,h^{-1}t}^{-1}.
$$

Choose one $h$ with failure at most $\epsilon_g$ and for it choose an $x_0$ at which the failure over $b$ is at most $\epsilon_g$. Substitute $z=bx_0$, $y=x_0^{-1}x$, and eliminate $R_h(b)$ using the equation at $x_0$. Then
$$
 P(zy)=P(z)H(y),\qquad H(y)=F_h(x_0)^{-1}F_h(x_0y)
$$
except on at most $2\epsilon_g$ of the pairs. Evaluating at $(z,yv),(z,y),(zy,v)$ shows that $H$ has homomorphism error at most $6\epsilon_g<1/6$. By Section 3 there is a homomorphism $\phi:K\to K$ differing from it on at most $12\epsilon_g$.

Consequently $P(zy)\phi(zy)^{-1}=P(z)\phi(z)^{-1}$ except with probability at most $14\epsilon_g$. The arguments $zy,z$ are independent, so there is a constant $d$ with $P(z)=d\phi(z)$ on a fraction at least $1-14\epsilon_g>1/2$. Since $P$ is a permutation, the subgroup $\phi(K)$ has size greater than half of $K$, and $\phi$ is an automorphism.

Return to the equations with $P$ and all $h$. The identity
$$
 R_h(b)=d\phi(bx) F_h(x)^{-1}
       = (\operatorname{Inn}(d)\phi)(b)\ d\phi(x)F_h(x)^{-1}
$$
has mean failure at most $15\epsilon_g$. Choose one $x$ for each $h$ with failure over $b$ at most the corresponding mean over $b,x$. This gives the required automorphism $\alpha_g=\operatorname{Inn}(d)\phi$ and constants $c_{g,h}$.

Averaging in $g$ costs at most $36\epsilon$ in table distance. The resulting law is still a quasigroup operation, with failure probability at most $145\epsilon$. For $\epsilon<1/400000$ this is less than $1/1368$, so Section 3 applies. The total distance is at most
$$
 (36+145\cdot2750)\epsilon<400000\epsilon
$$
when $\epsilon>0$, with equality to zero in the exact case. For larger errors take the direct product. This proves Theorem 1.

The extension viewpoint is related to the anonymous [group extension and multiplier arguments](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/MackeyObstruction/GroupExtensions.lean). Our proof is a finite stability argument. It assumes the stated block form of the quasigroup and gives no correction theorem for unrestricted multiplication tables.
