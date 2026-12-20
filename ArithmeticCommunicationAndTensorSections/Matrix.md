# The communication jump already occurs for rank-three completion

There is a fixed partial matrix with an identity pivot of size three and public input $e$, one entry held by Alice and one by Bob, for which every integer instance admits a rank-three completion. Alice outputs the left factor and Bob the right factor. As in [Exchange](Exchange.md), take $S$ any computably enumerable set.

* For $e\in S$ three inner coordinates suffice with zero communication on all integer inputs.
* For $e\notin S$ these same three coordinates require at least $2\log_2 N$ bits for exact communication on $[N]^2$ and success is at most $2^{c/2}/N$ with $c$ bits.
* Four inner coordinates always suffice with zero communication.
* After inverting any prime, three suffice with zero communication for every $e$. The actual rank-three completion scheme is smooth over the input space with geometrically integral rational fibers.

## A unique circuit realization

Use the scalar version of [the smooth construction](Smooth.md) over $\mathbb Z$ with no integer tests. The guard is $h=(2+\sum q_i^2)t-1$ and each residual $G$ is imposed through an inverse of $1+3G$. Use the private terms $Cx,Cy$ with $C=h(1-s)$. All witnesses except the external input positions can be chosen constant in the labels on the positive branch and on the localized branches. On the negative branch $u=x,v=y$.

Fix the pivot $I_3$. All other entries of a rank-at-most-three completion must be products of their rows on the pivot columns and columns on the pivot rows by the bordered minors. Conversely these coordinates and products suffice over any commutative ring. A row or column can therefore have any coordinates prescribed, and a dot product is a single observed cell.

For each ordinary register $z$ keep a master row $(1,z,z)$ using a zero test against $(0,1,-1)^t$. Zero tests against the master define columns $(-z,1,0)^t,(-z,0,1)^t,(0,-z,1)^t$, with the two constant entries of each prescribed. The first two column types create rows $(1,a,b)$, and the third creates $(0,1,z)$. To impose $a+b=z$ pair $(1,a,b)$ with $(-z,1,1)^t$ at zero, creating the column by a zero test against $(1,0,z)$. For $ab=z$ pair $(1,a,0)$ against $(-z,b,-1)^t$, defined by tests against $(1,0,-z)$ and $(0,1,b)$. Negatives use addition to zero. Ordinary gate auxiliary coordinates are unique. Constants come from zero, one, addition and negation.

Use a single external row $(1,x,0)$ against $(-D_x,C,-1)^t$ to impose $D_x=Cx$. For Bob use the single external column $(0,y,1)^t$ against $(1,C,-D_y)$ to impose $D_y=Cy$. Both tests prescribe zero. External coordinates are fixed directly. The row and column do not interact in any prescribed cell. All other tests are ordinary. Thus the actual completion scheme is the scalar principal open in affine space, with unique circuit and inverse coordinates. In particular the smoothness statement needs no saturation.

At inner dimension three any factors have inverse pivot blocks. Alice normalizes using the inverse of her own pivot and Bob using the inverse of his. Each can read the two stored registers from master rows or copy columns respectively. The matching argument gives the lower bounds. The positive and localized sections give the corresponding upper bounds.

## Why just one more coordinate suffices

At fixed $e$ choose one integral solution at $x=y=0$ on the branch $s=0,t=0$. Then $C=-1$. Keep all ordinary vectors fixed and append a fourth coordinate, initially zero. Change the private row and column to the desired inputs. These changes spoil only their two product tests, apart from implementing the new prescribed pivot entries.

Give the private row fourth coordinate $x$ and its test column fourth coordinate $-C$. Give the private column fourth coordinate $y$ and its test row fourth coordinate $-C$. To avoid changing a prescribed cell at the intersection of the two test vectors, construct them in distinct fresh slots with **no test between them**. All other added products vanish at prescribed positions. In particular the intersection of the private row and private column is unobserved. Hence width four works with separated affine factors. This argument uses the specific observation pattern, not a general assertion that every rank-three protocol becomes local at width four.

For background on the rank-three arithmetic encoding see [The decidability frontier of Diophantine problems, Corollary 12.9](https://hexagonmath.org/pdf/2612.00860v1). The separation of private inputs and the fourth-coordinate repair are the features used for communication here.