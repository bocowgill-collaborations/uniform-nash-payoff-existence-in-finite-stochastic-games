# A boundary obstruction to a global stopping correction

The [interior estimate](uniform-subgame-perfection-stopping-prices.md#a-uniform-estimate-inside-a-neighborhood-of-the-prices) controls the discounted stopping gap on every strictly smaller neighborhood of a profile's prices. Consider keeping the **closed** neighborhood of radius $R$ and adding a nonnegative correction $F$ to the running reward. A global bound
$$
                 w_z^F(x)\le p_i(x)+F(x)+\delta                 \tag{1}
$$
would give a physical cap by telescoping. Here $x$ is a price node, the stopping price is $p_i(x)$, and the one-date reward before stopping is $g_i+F(x)$. A two-player game with one profile giving vanishing regret at every history rules out (1) with finite values at all nodes of the closed neighborhood. Even in the open neighborhood the corresponding total-reward potential must grow at least inversely with distance to one face.

## The total-reward inequality

Write $P_a$ for the successor row when $i$ uses action $a$ against a chosen prescription and $g_a$ for its physical expected reward. All rows assign successors at the actual state and satisfy the exact paired-price recursions of the [stopping comparison](uniform-subgame-perfection-stopping-prices.md#prices-from-the-same-sequence-of-horizons). Let $B'$ bound the absolute physical and terminal prices. If a finite-valued stopping solution satisfies (1) at odds $z>0$, then
$$
 V=(w_z^F+B')/z\ge0,\qquad
 V(x)\ge \inf_{\rm rows}\max_a\{g_a-p_i(x)-\delta+P_aV\}.
 \tag{2}
$$
Indeed $w_z^F\ge p_i$, and the discounted inequality for the maximum of the physical terms gives
$$
 \inf_{\rm rows}\max_a\{zg_a+P_aw_z^F\}
       \le (1+z)w_z^F-zF\le w_z^F+z(p_i+\delta).
$$
All successor expectations here are finite sums, even for an unbounded finite-valued $V$.

Conversely, given a nonnegative finite-valued $V$ satisfying (2), put $H=B'+zV$ and $F=H-p_i\ge0$. The discounted stopping operator with this correction maps $H+\delta$ below itself. Indeed the right side of (2) implies
$$
 \inf_{\rm rows}\max_a\{z(g_a+F)+P_a(H+\delta)\}
       \le z(p_i+\delta+F)+H+\delta=(1+z)(H+\delta),
$$
and $p_i\le H$. For bounded $V$, contraction gives (1). For unbounded $V$ the same comparison bounds every finite iteration of the stopping operator starting at the stop price. It also bounds the discounted payoff from above against every response by recursive selection with arbitrarily small row errors. To see the latter, iterate the inequalities for $H+\delta$ until Stop or a finite deadline, using $H+\delta$ as the deadline payment. One may add $B'$ to all flows and payments to make them nonnegative, discard the deadline term and apply monotone convergence. The discounted sum of a uniform per-row error $\xi$ in the normalized comparison is at most $(1+z)\xi/z$.

The physical content of (2) follows directly. At each record choose a row within $\epsilon$ of the infimum. Against any unilateral continuation, sum the inequalities to a bounded stopping time $T$ to get
$$
      \mathbb E\sum_{\ell<T}(g_{i,\ell+1}-p_i(x_\ell)-\delta-\epsilon)
              \le V(x_0)-\mathbb E V(x_T)\le V(x_0).           \tag{3}
$$
In particular at deterministic times the average physical payoff is bounded above by $p_i(x_0)+\delta+\epsilon+V(x_0)/n$, since $p_i$ is a supermartingale. The same row selection works for every horizon.

## A game with a missing minimum on the original tree

At the live state player $i$ chooses Wait or Quit and the rival chooses Wait or Trigger. Both waiting pays $i$ one and keeps the state live. Every other action pair absorbs immediately. The exit date and all subsequent dates pay $i$ one on simultaneous Quit and Trigger, and zero on either unilateral exit. Use separate absorbing states with those rewards and single actions. The rival receives zero everywhere.

At live age $k\ge0$ prescribe Quit and let the rival choose Trigger with probability $t_k=1/(k+2)$. These prescriptions apply after every feasible history, including every string of joint Wait actions. Honest play has expected average $t_k$ at every horizon. Under any deviation the probability of a simultaneous Quit and Trigger by any horizon is at most $t_k$, by conditioning on the date of the first live Quit before the simultaneous draws. The probability of still being live after $m$ dates is at most
$$
            \prod_{\ell=0}^{m-1}(1-t_{k+\ell})
             =\frac{k+1}{k+m+1}.
$$
The expected number of joint Wait dates divided by the horizon therefore tends to zero for fixed $k$, uniformly over the deviating policy. Thus the optimal averages tend to $t_k$ at every live history. All other comparisons hold exactly. The profile supplies the common-sequence witnesses with zero limiting regret even along the full sequence of horizons.

At the live state the closure of the upper prices of $i$ contains zero. At the two absorbing states their prices are zero and one. In the closed neighborhood of any radius $0<R\le1$ all successor prices of $i$ are at least $-R$, and those at the high absorbing state are at least $1-R$.

## Failure on the face and a lower bound near it

Take any live node with $p_i=-R$. Such nodes exist by translation from the closure point with zero price. If $h$ is the probability of Trigger under an admissible row, the Quit comparison gives
$$
                       -R=p_i\ge h-R .
$$
Hence $h=0$. The Wait comparison then forces the next live price to be $-R$. Waiting pays one forever from this face for every choice of rows. By (3) a finite $V$ there is impossible for $\delta<1+R$. In particular allowing arbitrary dependence on the full price vector cannot give a finite correction on this closed domain.

Now let the initial live price be $p_i=-R+a_0$ with $0<a_0<1/2$. Along the path where $i$ always waits write $a=p_i+R$ at a surviving live node. The same comparisons give
$$
                  h\le a,\qquad (1-h)a'\le a
$$
for its surviving Wait child when $h<1$. If $S_m$ is survival probability through date $m$, these inequalities imply $S_m a_m\le a_0$ along the unique live branch and $S_m-S_{m+1}\le a_0$, with zero loss after extinction. Thus $S_m\ge1-ma_0$. The expected physical reward at date $m$ is $S_m$, while the expected upper price is at most $-R+a_0$. Apply (3) to the first $N$ dates and let the selection error tend to zero. Every solution of (2), even on the open neighborhood with successors required to stay inside it, satisfies
$$
              V(x_0)\ge N(1+R-a_0-\delta)-a_0 N(N+1)/2 .       \tag{4}
$$
For fixed $\delta<1+R$ take $N=\lfloor(1+R-\delta)/a_0\rfloor$. The lower bound is $(1+R-\delta)^2/(2a_0)-O(1)$ as $a_0\downarrow0$. For a fixed $z>0$ the same growth is necessary for $F$ in (1), up to the factor $z$ and a bounded additive term, by (2).

In fact (2) has a finite solution on the open neighborhood in this example whenever $\delta\ge R$. For each live node choose the largest $t_k=\lambda>0$ whose original pair is within distance strictly less than $R$. There is one by density. Prescribe Quit and Trigger probability $\lambda$, return to the same node on joint Wait, and assign the absorbing children their true pairs translated by the difference between the current pair and the chosen original pair. Use self-loops at the absorbing nodes. The honest equalities follow by translation and the rival's coordinates stay constant. Quit attains $p_i$ and Wait gives expected next price $p_i-\lambda^2$. Put $V=0$ at absorbing nodes and $V=(1+R)/\lambda$ at live nodes. The adjusted flow $g_a-p_i-\delta$ is nonpositive at absorption and on Quit. On Wait it is at most $1+R$, which equals $V-P_aV$. This proves (2). Along the line of live nodes with both target prices equal to $-R+a_0$ and rival prices zero, for sufficiently small $a_0>0$ the selected $\lambda$ is the largest $t_k<a_0$ and is at least $a_0/2$. This matches the order in (4).

The obstruction concerns a finite correction on **every** translated boundary price, including prices obtained only from a limit of recorded histories. A divergent barrier at the missing face suffices here. The original game itself has the all-history profile just proved.
