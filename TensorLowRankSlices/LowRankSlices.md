# Worst-case tensor isomorphism from low-rank slice subspaces

*Research note with informal proofs*

For a class of ordinary three-tensors over finite fields of odd order, we give a deterministic decision and witness algorithm whose exponential cost depends on three codimensions. No bases, subspaces or splittings need be supplied. The class includes concise balanced tensors of unbounded dimension in all three modes. A refinement using ranks of combinations gives sublinear exponents on examples even when enumerating all quotient maps would exceed the general linear exponent.

## 1. Scope

Let $T:X_1\times X_2\times X_3\to k$ be trilinear, $k=\mathbb F_q$, and put $N=\sum_i\dim X_i$. Isomorphisms act independently in each mode and do not permute the modes. Fix positive integers $r_i<\dim X_i$, put $r=\max r_i$ and $h_i=r_j+r_k$ for the other indices $j,k$. Write $T_i(x)$ for the matrix obtained by fixing argument $i$ to $x$.

We consider the following conditions.

1. There are subspaces $L_i$ of codimension $r_i$ on whose product $T$ vanishes.
2. Put $Q_i=X_i/L_i$. The induced maps $B_i:Q_i\to\operatorname{Bil}(L_j,L_k)$ have $\operatorname{rank} B_i(u)>h_i$ whenever $u\ne0$. Here and below the slots retain their original order.
3. There exist linear sections $s_i:Q_i\to X_i$ for which all evaluations with two section arguments and one $L$ argument vanish.

**Theorem.** For odd $q$ these conditions are recognizable in $q^{O(r)}\operatorname{poly}(N,\log q)$ time. Given a source satisfying them and an arbitrary target, isomorphism and a witness can be computed deterministically in

$$
 q^{r_1^2+r_2^2+r_3^2}\operatorname{poly}(N,q)
$$

time, with polynomial space in $N,q$. Under the path condition in §5 the time is $q^{O(r)}\operatorname{poly}(N,\log q)$. The parameters can be searched in increasing maximum order with polynomially many triples per order.

For comparison, the November 2026 preprint of [Qiao and Zhang, Theorems 1.2 and 8.1](https://group-iso.github.io/main.pdf) states $q^{O(N)}$ time for unrestricted tensors, including a compressed transporter in the stronger version. Our argument is independent of that result. It gives a sublinear exponent for fixed $q$ when $\sum r_i^2=o(N)$, or when $r=o(N)$ under the path condition. It leaves the unrestricted exponent open.

## 2. Finding the subspaces

For $x\in L_i$ the matrix $T_i(x)$ is zero on $L_j\times L_k$, so has rank at most $h_i$ by counting the remaining rows and columns. Outside $L_i$ its restriction already has rank greater than $h_i$. Thus membership in $L_i$ is exactly a rank test.

Process a basis of $X_i$ in order, maintaining a list of representatives independent modulo $L_i$. For a new vector try subtracting each linear combination of the list. If the difference passes the rank test, save that difference as a kernel vector. Otherwise append the vector to the list. Stop and reject if the list would exceed $r_i$. For valid inputs the passing combination is unique. The resulting differences are independent by triangularity, and together with the representatives they span the input.

Check dimensions, vanishing on the three subspaces and the restricted rank inequality by testing each nonzero quotient vector. These checks certify the answer even on invalid inputs where the membership test alone might give a set that is not a subspace. The same procedure works in each mode with at most $q^{r_i}$ combinations per step.

## 3. Changing sections

Start with arbitrary sections. Replacing $s_i$ by $s_i+d_i$ for linear $d_i:Q_i\to L_i$ changes the block with two sections and one large-space argument by a linear expression in the $d_i$. Its quadratic term vanishes by condition 1. Solve all three systems jointly by elimination. Failure rejects the input. A solution gives the following expression in coordinates $x_i=s_i u_i+v_i$ with $v_i\in L_i$,

$$
 T(x_1,x_2,x_3)=C(u_1,u_2,u_3)+\sum_i B_i(u_i)(v_j,v_k).
$$

**Independence of the core.** For odd $q$ the tensor $C$ on the quotients does not depend on the successful sections. Indeed suppose the sections change by $d_i$ and are again successful. At a fixed triple $u$ put $a_i=B_i(u_i)(d_j u_j,d_k u_k)$. Evaluating the three vanishing mixed blocks of the new sections with the remaining argument $d_k u_k$ gives $a_i+a_j=0$ for each pair. Hence all three vanish. The change in the core is their sum. This is precisely where division by two matters.

In particular, an isomorphism carries the subspaces to their counterparts by §2, and carries successful sections to successful sections after composing with the inverse quotient maps. Its induced maps $A_i$ on the quotients and $P_i$ on the subspaces therefore obey

$$
 C(u)=C'(A_1u_1,A_2u_2,A_3u_3),\qquad
 B_i(u_i)(v_j,v_k)=B_i'(A_i u_i)(P_jv_j,P_kv_k).
$$

Conversely these equations suffice by taking block diagonal maps in the chosen splittings. This avoids guessing the off-diagonal blocks, even if particular witnesses have nonzero ones.

## 4. Solving the three coupled families

Enumerate the invertible $A_i$ in fixed quotient bases and check the core. For each surviving choice the remaining equations on $P_i$ form a single simultaneous alternating-form isometry problem.

Here are explicit details to ensure the solution respects all three summands. Form a direct sum $D$ of the $L_i$ and two private copies of each $L_i^*$. Include six alternating forms, each pairing one $L_i$ with one private copy by evaluation and its negative transpose, and zero elsewhere. For each quotient basis vector include the corresponding bilinear matrix on $L_j\times L_k$ and its negative transpose in the reverse position, zero elsewhere. On the target use the images of the quotient basis vectors under $A_i$.

The radical of each private pairing is the sum of all summands except its two participating spaces. The sum of the radicals of the two pairings for $i$ is therefore the sum of all summands except $L_i$. Every simultaneous isometry induces an invertible map on the quotient by this sum, yielding exactly $P_i$. The remaining forms depend only on these projections. Conversely extend any solution by the inverse transposes on both private copies.

Apply [Ivanyos and Qiao, Theorem 7(1)](https://arxiv.org/pdf/1708.03495) for odd fields. Their deterministic bound is polynomial in the dimensions, number of forms, field bit length and characteristic. The construction uses dimension $3\sum\dim L_i$ and $6+\sum r_i$ forms. Extract the three induced maps and assemble a witness as in §3. Testing matrices one at a time proves the time and space claims. A nonisomorphic target violating any recognition condition can be rejected because the conditions are invariant.

## 5. A smaller search using projective lines

For each quotient let $w(u)=\operatorname{rank} B_i(u)$ on nonzero vectors, constant on projective lines. Use the following sufficient condition in dimensions $a=r_i\ge3$.

* The $a$ lowest-weight projective points, with a strict gap after the last, form a projective basis in the sense that representatives form a vector space basis.
* Join two of these points when $w(x+t y)$ for $t\in k^\times$ is nonconstant. The graph is a path, and on every edge the minimum occurs at exactly one $t$.

These tests are independent of representatives. They cost $q^{O(r)}\operatorname{poly}(N,\log q)$ by scanning points, keeping only the lowest $a+1$ and then testing pairs. An isomorphism must carry the path to the target path, leaving at most two vertex orders. For a fixed order write $A x_j=c_j y_j$ in the matched bases. If the minimizing parameters on an oriented edge are $t$ and $t'$ respectively, then $t c_{j+1}/c_j=t'$. Only the first scalar is free. Thus at most $2(q-1)$ candidates per mode remain. Use §4 to check them. Dimensions below three may simply be enumerated.

## 6. Concise examples

Take all quotient dimensions equal to $a\ge3$. Let each $L_i$ have dimension $m+5a-1$ with $m>2a$. For each of the three families take a block diagonal matrix depending linearly on $u\in k^a$.

* On the first $m$ coordinates use multiplication in $\mathbb F_{q^m}$ by an injective linear image of $u$, written in fixed bases.
* On the remaining coordinates use diagonal entries consisting of four copies of each $u_j$ and one copy of each $u_j+u_{j+1}$ for $1\le j<a$.

Use any core and the expression in §3. Each nonzero quotient vector has rank

$$
 m+4|\{j:u_j\ne0\}|+|\{j:u_j+u_{j+1}\ne0,\ 1\le j<a\}|.
$$

The coordinate lines have excess five or six, and all other lines have excess at least eight. For two coordinate vectors only adjacent indices have a common sum entry, which vanishes precisely at $t=-1$. Hence the path condition holds. Each family has zero common left and right kernel because the field block is invertible at every nonzero point and each diagonal functional is nonzero somewhere. Any vector in a mode radical must first lie in $L_i$ by the rank inequality, then vanish by these common kernel tests. Thus the tensors are concise in every mode.

For $m=\lceil a^{3/2}\rceil+2a+1$ the side length is $n=m+6a-1$. The refined bound becomes $q^{O(n^{2/3})}\operatorname{poly}(n,\log q)$ even after arbitrary changes of basis, against any target. The unrestricted quotient enumeration here would cost $q^{\Theta(n^{4/3})}$ for a full scan. The example illustrates the parameter range and gives no lower bound for other algorithms.

The recognition hypotheses have real force. For instance in a diagonal tensor $\sum x_i y_i z_i$ every coordinate vector has slice rank one. They span the mode, so the low-rank test cannot define a proper subspace for any of the positive thresholds above. Low slice rank of a tensor alone is also insufficient to justify the rank gap or the splitting step.
