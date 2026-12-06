# Odd cycles of bounded deficit in generalized pancake graphs

The undirected generalized pancake graph $P_m(n)$ has an odd cycle of length
$$
m^n n!-2m^2+5
$$
for every $m\ge3$ and $n\ge3$. Thus for fixed $m$ the number $2m^2-5$ of omitted vertices is independent of the number of pancakes. The construction gives a cycle that uses a full-length flip.

A positive move $r_j$ reverses the first $j$ pancakes and increments their colors modulo $m$, while $r_j^{-1}$ decrements their colors. The vertices with one fixed colored bottom pancake form a layer isomorphic to $P_m(n-1)$. Relabeling the pancakes and adding a fixed color shift independently to each label preserve the graph and carry any edge of a given length and direction to any other of that type. We can orient an undirected path in either direction.

## A layer construction

The closed word $(r_{n-1}r_n^{-1})^{mn}$ visits each bottom-pancake layer in exactly two consecutive vertices, joined by $r_{n-1}$. Indeed, each pair of moves sends the old bottom pancake to the top and decrements its color. The other pancakes shift down one position with their colors unchanged. After $n$ pairs the order returns and every color has decreased by $1$, and the successive bottom labels cycle through all $n$ labels. The length-$2mn$ word is a simple cycle because it enters each layer only once and uses two different vertices there.

In this cycle, replace the internal edge of a layer by the complementary path in a Hamilton cycle of that layer aligned to the same edge. The path visits every vertex of the layer, and the rest of the cycle stays outside the layer. Performing this in all layers constructs an undirected Hamilton cycle for every $m\ge3$ by induction from the length-$m$ cycle on one pancake. At each stage the cycle uses a full-length flip to pass between layers. In two pancakes, we will also use the Hamilton cycle $(r_1^{m-1}r_2)^{2m}$. Each block visits all $m$ vertices of its current layer and moves from the stack $(a^x,b^y)$ to $(b^{y+1},a^x)$. This cycles through all $2m$ layers and shows that a Hamilton cycle can be aligned to any one- or two-edge path of successive length-one flips in the same direction.

## Three pancakes

Let $W$ denote the simple signed cycle with successive moves
$$
(1,2,1,-3,1,2,-3,2,-3),
$$
starting at $W_0=(1^0,2^0,3^0)$. Its vertices before returning are as follows.

| Index | Vertex |
| ---: | --- |
| 0 | $1^0,2^0,3^0$ |
| 1 | $1^1,2^0,3^0$ |
| 2 | $2^1,1^2,3^0$ |
| 3 | $2^2,1^2,3^0$ |
| 4 | $3^{-1},1^1,2^1$ |
| 5 | $3^0,1^1,2^1$ |
| 6 | $1^2,3^1,2^1$ |
| 7 | $2^0,3^0,1^1$ |
| 8 | $3^1,2^1,1^1$ |

Start the layer cycle $(r_2r_3^{-1})^{3m}$ at $W_5$. Its first four moves follow the last four edges of $W$, from $W_5$ to $W_0$. The next move is $r_2$ to $D=(2^1,1^1,3^0)$. Replace the first four edges by the other five edges of $W$, from $W_5$ through $W_4,W_3,W_2,W_1$ to $W_0$. This remains simple. In the bottom-$2^1$ layer, the original two vertices $W_5,W_6$ are replaced by $W_5,W_4$. In the bottom-$3^0$ layer, the original pair $W_0,D$ is augmented by $W_3,W_2,W_1$, which are distinct and differ from both original vertices. The bottom-$1^1$ layer is temporarily omitted. No other layer changes.

Replace the edge from $W_0$ to $D$ in turn by the five moves
$$
(r_3,r_1^{-1},r_1^{-1},r_3,r_2^{-1}).
$$
They enter the previously omitted bottom-$1^1$ layer at $(3^1,2^1,1^1)$, make two decrementing length-one moves there, and leave from $(3^{-1},2^1,1^1)$. The exit is $(1^2,2^2,3^0)$, which is new in the bottom-$3^0$ layer. The last move reaches $D$. The three visited vertices in the newly entered layer are distinct because $m\ge3$.

In the bottom-$1^1$ layer, replace its two-edge path by the complementary path of a two-pancake Hamilton cycle containing it. This visits $2m^2-1$ vertices, leaving out only the middle vertex of the original two-edge path. In the bottom-$3^0$ layer there are six vertices, as listed in the two replacements. In every other layer there is exactly one internal edge, of length one in the bottom-$2^1$ layer and length two elsewhere. Complete each of those $3m-2$ layers with a complementary Hamilton path as before. The resulting odd cycle misses one vertex of the bottom-$1^1$ layer and $2m^2-6$ vertices of the bottom-$3^0$ layer, for exactly $2m^2-5$ omissions. The paths and layer crossings are simple, since their layer intersections are confined to the stated endpoints.

## More pancakes

For $n>3$, take the length-$2mn$ layer cycle. In one layer align an odd cycle from dimension $n-1$ to its internal edge and replace the edge with the complementary path of the odd cycle. The alignment is possible because that odd cycle uses a full-length flip in its own dimension. In every other layer use a complementary Hamilton path. The new cycle is simple, uses full-length flips between layers, and omits precisely the $2m^2-5$ vertices missed in the exceptional layer. Since the entire graph has $m^n n!$ vertices, its length is the claimed odd number.
