# A limit on retiming discounted Nash equilibria

## Question and result

A natural adaptation of the vanishing-discount construction prescribes, at each public history, a stationary discounted Nash move of the underlying game. Allow even the choice of the stationary equilibrium and each player's discount rate to depend on that history. The following bound rules out this construction as a general answer to [FC #7957](https://github.com/google-deepmind/formal-conjectures/issues/7957).

**Theorem 1.** There is a finite three-player stochastic game in which, for every profile generated in this fashion and every $\eta<1/42$, some player has a single fixed behavioral deviation with gain greater than $\eta$ at every sufficiently large horizon. The game itself has an unrestricted uniform Nash equilibrium payoff.

The example modifies the cyclic quitting payoffs studied by Flesch, Thuijsman and Vrieze. Their game has different payoffs when two players quit. The aggregate bound below is derived for the specified modification. No priority claim is made. [Flesch, Thuijsman and Vrieze (1997), §2](https://dke.maastrichtuniversity.nl/f.thuijsman/cyclic%20Markov%20equilibria.pdf)

### The game

Use players $1,2,3$ in cyclic order. In the single live state they choose continue or quit. All continue gives reward zero and returns to the live state. For each nonempty set of quitters there is a separate absorbing state, with a singleton action per player. Its reward applies starting at the stage of quitting. Every quitter gets 1. A continuing player gets 3 if only their predecessor quits, 0 if only their successor quits, and $3/2$ if both quit. All realized actions and states are public. Along survival the only public history at a given date is the sequence of unanimous continuations.

For any fixed behavioral profile, the realized stage reward converges on every path to the terminal reward, with zero assigned to never quitting. Bounded convergence applies to the Cesàro averages. This observation also applies to any **fixed** deviation. No uniformity of that convergence over deviations will be assumed.

### Stationary discounted actions

Give player $i$ any normalized discount rate $\lambda_i\in(0,1)$, with weights $\lambda_i(1-\lambda_i)^{t-1}$. Suppose a stationary discounted Nash equilibrium at the live state has quitting probabilities $p_i$. If $p_{i-1}=0$, continuing at the first stage earns at most $1-\lambda_i$: the other possible quitter gives $i$ zero, and the highest attainable future payoff in this situation is 1. Quitting immediately gets 1. Hence $p_i=1$. If $p_{i-1}=1$, continuing earns at least $3/2$ immediately and forever, while quitting gets 1. Hence $p_i=0$. Propagating a boundary value around the odd cycle gives a contradiction. All players mix, so their discounted live values equal 1, the payoff from immediate quitting. These Bellman arguments use unilateral deviations and public timing only. The class is nonempty: for a common rate $\lambda$, the common hazard $p$ solving $p-p^2/2=\lambda(1-p)^2$ lies in $(0,1)$ by the intermediate value theorem. Quit and continue both yield discounted value 1. Iteration of the discounted Bellman equality bounds every behavioral deviation.

At one date let $z=p_{i-1}$, $y=p_{i+1}$, $c_i=(1-y)(1-z)$, and $b_i=3z(1-y)+(3/2)zy$, the expected payment to player $i$ from others quitting if $i$ continues. Indifference to continuing gives $1=b_i+(1-\lambda_i)c_i$. Consequently the undiscounted one-step difference from the promise 1 is
$$
d_i=b_i+c_i-1=2z-y-zy/2=\lambda_i c_i\ge0.
$$
This implies $y\le2z$. Cycling yields $\sum_jp_j\le7p_i$ for every $i$. Set $H=1-\prod_j(1-p_j)$. Then
$$
\sum_i d_i-H=\tfrac12(p_1p_2+p_2p_3+p_3p_1)-p_1p_2p_3\ge0,
$$
since each pair product dominates the triple product. These inequalities apply separately at each live history even when all equilibrium choices change.

### The timing deviation

Write $T_i(t)=\prod_{k=1}^t(1-p_i(k))$, $Q_i(t)=\prod_{j\ne i}T_j(t)$, $S_t=\prod_j T_j(t)$, with empty products 1 and $s_*=\lim_t S_t$. The product expressions follow from behavioral independence at the single live history. In particular $S_{t-1}H(t)=S_{t-1}-S_t$. For every $i$ and $t$,
$$
1-S_t=\sum_{k=1}^t S_{k-1}H(k)
 \le \sum_{k=1}^t T_i(k-1)\,7p_i(k)=7(1-T_i(t)).
\tag{1}
$$
Here $H\le\sum_jp_j$ is the union bound.

Let $F_i$ denote the prescribed expected terminal payment. A player who always intends to quit on date $m$ if still live has expected terminal payment
$$
D_i(m)=1+\sum_{t<m}Q_i(t-1)d_i(t).
\tag{2}
$$
To verify, $D_i(1)=1$. Delaying the planned quit from $t$ to $t+1$ replaces 1 by $b_i(t)+c_i(t)$ conditional on opponent survival. For the prescribed profile the identity is
$$
F_i=1-s_*+\sum_{t\ge1}S_{t-1}(1-p_i(t))d_i(t).
\tag{3}
$$
Indeed, conditional on being live, the expected terminal payment *made at that stage* is $p_i+(1-p_i)b_i$. Subtracting $H$ gives $(1-p_i)d_i$. Summing gives (3). The sums converge since terminal payments are bounded and $d_i\ge0$. Equations (2) and (3) give the gain in the limit of **finite-date** deviations
$$
G_i=\lim_{m\to\infty}D_i(m)-F_i
=s_*+\sum_{t\ge1}Q_i(t-1)(1-T_i(t))d_i(t).
$$
Taking $m\to\infty$ in (2) can differ from actually never quitting; this distinction matters if opponents may never quit.

Since $Q_i(t-1)\ge S_{t-1}$, (1) gives
$$
\sum_i G_i \ge 3s_*+
 \tfrac17\sum_{t\ge1}(1-S_t)(S_{t-1}-S_t)
 \ge 3s_*+\tfrac1{14}(1-s_*)^2\ge \tfrac1{14}.
$$
The middle bound follows by summing $2b(b-a)\ge b^2-a^2$ for $a=1-S_{t-1}, b=1-S_t$. Thus $G_i\ge1/42$ for some player. For $\eta<1/42$ pick a **finite** $m$ with $D_i(m)-F_i>\eta$. Convergence of the two fixed profiles' expected averages now gives the same strict inequality for every sufficiently large $N$. This proves the obstruction with the relevant order of quantifiers.

### A genuine uniform equilibrium in the same game

At live phase $j$, player $j$ alone may quit and does so with probability $1/2$. After continuation advance to $j+1$. Let $V_i(j)$ in the order $i=j,j+1,j+2$ be $1,2,1$. If $r(j)$ is the single-quitter vector, $V(j)=(r(j)+V(j+1))/2$. Against the opponents' prescriptions, quitting gives any player exactly 1. Continuing gives the active player $V_j(j+1)=1$. For inactive players the expected value of continuing equals the displayed recursion. As $V_i(j)\ge1$, every behavioral deviation gives a supermartingale when the pre-action promise $V_i(j)$ is replaced at absorption by the actual terminal reward. On the profile this process is a martingale. At the end of stage $t$ the actual stage reward equals the process if absorption has occurred and is zero otherwise. Consequently every deviator earns at most $V_i(j)$ in expectation at each stage. On the profile the expected stage reward is $V_i(j)-2^{-t}V_i(j+t)$. Its average differs from $V_i(j)$ by at most $2/N$, hence so does the largest possible regret. With phase 1 initially this gives $v=(1,2,1)$ in the live state. In absorbing states use the prescribed terminal vector. One profile works at every tolerance with $N_\varepsilon=\max(1,\lceil2/\varepsilon\rceil)$.

### What the theorem isolates

Discounted indifference at a constant live promise makes every $d_i$ nonnegative and the three hazards comparable. An excluded player can wait while the other players accumulate the gains from delaying. The cycle changes the live promises with the phase and permits two zero hazards at each date; this breaks the constraints used in (1). The cycle is a legal strategy even against a deviator who knows the horizon.

Solan and Vieille's earlier four-player example separately rules out profiles with uniformly small hazards in a specific game. Theorem 1 allows arbitrary rates and branch choices and gives an explicit gain bound for its own table. The question of selecting suitable history-dependent continuation promises in every finite stochastic game remains. [Solan and Vieille, *Quitting games – An example*, Propositions 2 and 3](https://www.math.tau.ac.il/~eilons/notequitting4.pdf)
