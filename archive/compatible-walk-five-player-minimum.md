# When repeated players strictly enlarge the cyclic sign criterion

Let $A_{ii}=0$ and assume every off-diagonal entry is nonzero. There is a compatible arc $j\to k$ when $A_{jk}<0$ and no $i\notin\{j,k\}$ has $A_{ij}>0>A_{ik}$. Along any path that omits $i$, its sign as read in row $i$ can thus change only from negative to positive. Equivalently, if the sign at the end is negative, the sign was negative at the start.

**Proposition.** Every strongly connected compatibility graph of order two, three or four has a Hamiltonian directed cycle. This fails at order five.

First observe that a bidirected path $u\leftrightarrow v\leftrightarrow w$ on three distinct vertices produces both shortcut arcs between $u,w$. As both $u,w$ precede $v$, the row of $u$ is negative at $w$ (apply $w\to v$ and $A_{uv}<0$), and likewise with the roles reversed. The row of $v$ is negative at both $u,w$. All remaining rows permit the shortcut by monotonicity along the two-step path.

In any strongly connected graph each arc belongs to a simple directed cycle. If none has length at least three, all arcs are therefore bidirected and the underlying undirected graph has no undirected cycle of length at least three. A connected tree on at least three vertices contains a bidirected two-edge path, whose shortcut supplies a triangle. This proves the assertion through order three and guarantees a triangle at order four unless there is already a Hamilton cycle.

For order four choose a directed triangle and denote its fourth vertex by $x$. If a triangle vertex $v$ is bidirectionally linked to $x$, label the triangle $v\to a\to b\to v$. The row of $x$ is negative at $v$ and hence at $a$ by the path $a\to b\to v$ avoiding $x$. The row of $v$ is negative at both $x,a$. All remaining outsider rows permit $x\to a$ by $x\to v\to a$. Therefore $v\to x\to a\to b\to v$ is Hamiltonian.

Otherwise the triangle predecessors and successors of $x$ are nonempty disjoint sets. For each $p\to x\to q$, if $q$ follows $p$ on the triangle we can insert $x$ between them. If there is no such pair, then $q$ must be the unique triangle predecessor of $p$ for every choice of $p,q$. Hence the predecessor and successor sets are singletons. The graph contains $a\to b\to c\to a$ and $a\to x\to c$. Since $b,x$ both precede $c$, their reciprocal signs are both negative. The row of $a$ is negative at both. The only remaining row that could prevent either shortcut between $b$ and $x$ is that of $c$, and it cannot prevent both directions. One of $a\to b\to x\to c\to a$ and $a\to x\to b\to c\to a$ works.

On five vertices $v,a,b,c,d$ assign the following negative entries by row, with all other off-diagonal entries positive:

| Row | Negative columns |
| --- | --- |
| $v$ | $a,c$ |
| $a$ | $b$ |
| $b$ | $v,c,d$ |
| $c$ | $d$ |
| $d$ | $v,a,b$ |

The compatibility graph consists of the two directed triangles $v\to a\to b\to v$ and $v\to c\to d\to v$. The only extra candidate arcs are $b\to c,d$ and $d\to a,b$. Row $v$ forbids $b\to c$ and $d\to a$. Row $c$ forbids $b\to d$, and row $a$ forbids $d\to b$. Both $b$ and $d$ would need to precede $v$ in a Hamilton cycle, which is impossible. The repeated word $(v,a,b,v,c,d)$ is a spanning directed closed walk.

## Degree and physical calendar

For a spanning closed walk with distinct neighboring letters, let $P$ send slot masses to the total mass of each owner. Its endpoint matrix is $B=P^\top A P$. A nonzero homogeneous complementary solution for $B$ aggregates to one for $A$, and any such solution for $A$ can be distributed on one copy of each active owner to give one for $B$. Hence the two $R_0$ properties are equivalent.

For the associated normal maps $L_B(z)=Bz^+-z^-$ and $L_A$, their local degrees at zero agree in the $R_0$ case. Choose a small generic target vector for the slots, with unique maximizing entry $q_i^*$ among every owner's copies, and $q^*$ a generic regular target for $L_A$. At a preimage let $\alpha=z^+$ and $u=P\alpha$. For every slot $s$ of owner $i$ one has $(Au)_i\ge q_s$, with equality when $\alpha_s>0$. Hence all nonmaximizing slots are strictly negative coordinates of $z$, and the maximizing slots solve precisely the $L_A$ problem at $q^*$. Every such original preimage has a unique lift: set each nonmax slot $z_s=q_s-(Au)_i<0$. At the lift the derivative columns of nonmax slots are their standard coordinate vectors. Simultaneously moving maximal slots first in the source and target leaves a block triangular derivative with diagonal blocks $DL_A$ and the identity. Thus preimage signs agree. Homogeneity and $R_0$ ensure all preimages of sufficiently small targets are in the respective degree neighborhoods.

In the [cyclic continuation argument](cyclic-interval-quitting.md), discount slot columns by successive powers in the word. The zero-parameter matrix is a negative weighted cyclic permutation; the endpoint is $B$. If $d(A)=1$ the crossing supplies a nonzero complementary slot vector at some interior discount. Its support contains at least two physical owners: if only owner $j$ supplied mass, any compatible arc $i\to j$ would give a strictly negative row for a slot of $i$. The price from every slot of its own owner is nonnegative and is zero when the slot carries mass, by the geometric-series formula using a complete word, including all zero-payoff copies of this owner. Between consecutive own slots its row starts with a negative successor entry and cannot change positive to negative. Deleting an initial negative part only improves the remaining signed mass, and the subsequent positive tail together with the next own-slot value is nonnegative. Thus the established nonnegative-price and indifference arguments, with subdivision for arbitrary joint payoffs and bounded residual time under deviations, apply to the same physical owner at every copy. The other degree alternatives in the cited note use the original player matrix. This proves a strict extension of that sign criterion for ordinary uniform equilibrium payoffs. It does not settle arbitrary quitting games.
