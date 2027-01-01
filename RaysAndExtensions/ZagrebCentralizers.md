# A centralizer inequality for the Zagreb indices

[Das and Nath, §1](https://arxiv.org/pdf/2407.11297#page=2) ask about the Hansen–Vukičević inequality for three super commuting graphs. We settle the equality-relation case for every finite group of order at least two, with the equality cases of the inequality as well. Here all group elements, including the center, are vertices.

**Theorem.** Let a simple graph on $n\ge2$ vertices have at least one edge. Suppose its closed neighborhoods $C_x$ satisfy

$$
n|C_x\cap C_y|\ge |C_x|\,|C_y|\qquad\text{for all }x,y.
$$

Then the normalized second Zagreb index is at least the normalized first. Equality holds precisely for a complete graph or a star.

Write $s_x=|C_x|$, $d_x=s_x-1$, $\mu=n^{-1}\sum_x s_x$ and

$$
E_x=\sum_{y\in C_x}s_y-\mu s_x
=\sum_z\left(|C_x\cap C_z|-\frac{s_xs_z}{n}\right).
$$

The second expression follows by symmetry of closed adjacency. Thus $E_x\ge0$ and the diagonal summand gives strict positivity whenever $s_x<n$. Also $\sum_x E_x=\sum_x(s_x-\mu)^2$ by double counting.

For $m$ edges put $M_1=\sum_x d_x^2$, $M_2=\sum_{xy\in E}d_xd_y$. Removing the self term from the closed sum gives

$$
\sum_{y\sim x}d_y-(\mu-1)d_x=E_x+\mu-s_x.
$$

Multiply by $d_x$ and sum. Since $\mu-1=2m/n$ and $\sum_x d_x(s_x-\mu)=\sum_x E_x$, we obtain the exact identity

$$
2m\left(\frac{M_2}m-\frac{M_1}n\right)=\sum_x(s_x-2)E_x.
$$

The hypothesis forces every pair of closed neighborhoods to intersect, excluding isolated vertices. Thus all summands are nonnegative. Equality requires every nonuniversal vertex to have degree one. If there is a leaf, its neighbor must be universal, since any vertex outside the leaf's closed neighborhood has to be adjacent to that neighbor. This gives a star. Without leaves the graph is complete. Both cases give equality.

## Applications

In the equality super commuting graph the closed neighborhoods are the subgroups $C_G(x)$. The product-set identity $|HK|=|H||K|/|H\cap K|$ gives the hypothesis for any two subgroups. A nonabelian group cannot give a star. Its identity is universal and it has an element of order greater than two, since a group of exponent two is abelian. Such an element has at least two neighbors in its cyclic subgroup. Hence the inequality is strict for every nonabelian group and is equality for abelian groups.

The same proof applies to commutation on all elements of a finite ring, using additive centralizers, and to orthogonality of a biadditive alternating pairing on a finite abelian group. More generally it suffices that all closed neighborhoods are subgroups of a common group on the vertex set.

For the conjugacy version the neighborhood of $x$ is the union of the conjugates of $C_G(x)$. Thus the strict result still holds for nonabelian groups with every centralizer normal, in particular for groups of class two since conjugation changes each element by a central factor. For the order version, if some element realizes the exponent of the group, every element order is represented among its powers and the graph is complete. This includes finite nilpotent groups by choosing elements of maximal order in the Sylow factors. The unrestricted conjugacy and order versions remain separate questions.
