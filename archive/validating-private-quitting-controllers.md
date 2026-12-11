# Three private states can make exact regret a nonsemialgebraic test

**Theorem.** In a fixed two-player quitting game, a specified profile consisting of an always-wait player and a three-state randomized private controller is a Nash equilibrium at every finite horizon exactly when its parameter is $t=2^{-k}$ for an integer $k\ge0$, in $0<t\le1$. The controller entries are rational functions of $t$ without poles on this interval. The same parameter test characterizes when the specified profile has vanishing regret across all sufficiently large horizons. For this particular unilateral best-response test with at most two private states, a finite semialgebraic criterion is given below.

## A deviation is a lottery over dates

In the one live state both players simultaneously choose quit or wait. The tester receives $1/2$ when it quits alone, $-1/2$ on a joint quit, and zero on rival solo or continued play. A quitting coalition's payoff applies immediately and permanently. The rival always gets zero. The tester's prescribed action is always wait.

Let $\nu$ be a row distribution on the rival's private live states. Its substochastic matrix $T$ specifies the probability of waiting and moving to each next private state. The residual row probability is the probability of quitting. This is an independently randomized finite-state controller. Its survival through $n$ dates is $S_n=\nu T^n\mathbf1$. Before any quit there is just one public history of each length. A tester planning to quit at date $n+1$ has expected terminal gain

$$
G_n=\tfrac12 S_{n+1}-\tfrac12(S_n-S_{n+1})=S_{n+1}-S_n/2.
$$

Its expected $N$-stage average gain is $(N-n)_+G_n/N$. Conditional on the tester's own random draws, its intended first quitting date along the hypothetical all-wait history is deterministic, possibly infinite. That intended date is independent of the rival's private random draws. Thus every unilateral behavioral deviation averages the displayed gains, adding zero for an intended infinite date. The rival is indifferent under all deviations. Consequently all $G_n\le0$ is both necessary and sufficient for the specified profile to be Nash at every finite horizon, and also for this same profile to have arbitrarily small regret at all sufficiently long horizons. If $G_n>0$, a single fixed date has gain tending to $G_n$ as $N\to\infty$.

## Three private states

Put $\eta=1/128$, $\rho=1/2-2\eta t^2$, and take the stochastic matrix

$$
P=\begin{pmatrix}1/4&0&3/4\\0&1/2&1/2\\0&0&1\end{pmatrix}.
$$

Let $\pi=(1/3,1/3,1/3)$ and define

$$
h=\left(1+\frac{3\eta}{1/2-\rho/4},\
        1-\frac{9\eta t}{1/2-\rho/2},\ 1\right)^\top,\qquad
D=\operatorname{diag}(h),\qquad T=\rho D^{-1}PD,\qquad
\nu=\frac{\pi D}{\pi h}.
$$

The two denominators are at least $3/8$ and $1/4$ respectively. Hence $23/32\le h_i\le17/16$ and $0<\rho\le1/2$. In particular $T$ is nonnegative with $T\mathbf1\le(17/23)\mathbf1$. The formulas give valid probabilities on the entire parameter interval.

By similarity, $S_n=\rho^n\pi P^nh/(\pi h)$. The first two coordinates of $P^nh-\mathbf1$ are $4^{-n}(h_1-1)$ and $2^{-n}(h_2-1)$, and the last is zero. Substitution gives the identity

$$
G_n=-\frac{\eta\rho^n}{\pi h}\,(2^{-n}-t)(2^{-n}-2t).
$$

A gain is positive exactly when $t<2^{-n}<2t$. These open intervals of rejection cover $(0,1]$ except the dyadics $2^{-k}$. Endpoints give no positive gain. Every game payoff, including the prescribed honest payoff of zero, is the same across this example. Only the prescribed private controller varies.

An o-minimal predicate in the specified controller's entries could not test exact best response even just on rational inputs. Its one-variable rational-function pullback would contain all the dyadics and no interval in $(0,1]$, by density of rejecting rationals there. At any fixed tolerance $\varepsilon>0$ the tail bound $|G_n|\le S_n/2\le (17/23)^n/2$ gives a finite cutoff uniform over this family. The obstruction appears when all tolerances are imposed. For example, at $t=3\cdot2^{-(k+2)}$, the only profitable date is $k+1$, and its gain tends to zero as $k\to\infty$.

## Two private states suffice for a finite test

For any two-state substochastic $T$, set $w=(T-I/2)\mathbf1$ so that $G_n=\nu T^n w$. The eigenvalues of $T$ are real, since its characteristic discriminant is $(T_{11}-T_{22})^2+4T_{12}T_{21}\ge0$. Hence the eigenvalues of $B=T^2$ are real $a\ge b\ge0$. The exact condition in this fixed game is

$$
G_0\le0,\qquad G_1\le0,\qquad
G_2\le bG_0,\qquad G_3\le bG_1 .
$$

Indeed each parity $f_k=G_{2k+j}$, $j=0,1$, obeys the recurrence with roots $a,b$ by Cayley–Hamilton. For $a>b$, $f_k/a^k=A+B_0(b/a)^k$ for suitable scalars, with $A=(f_1-bf_0)/(a-b)$. All terms are nonpositive exactly when the initial value and the limit $A$ are nonpositive. This includes $b=0$, when all normalized terms after the initial one are $A$. For $a=b>0$ the normalized sequence equals $f_0+k(f_1/a-f_0)$. For $a=b=0$ all terms after the first two vanish. These cases give the same four inequalities. The smaller eigenvalue $b$ is specified semialgebraically by the characteristic polynomial and the trace. Thus the three-state example is minimal for this tester and physical game.

## Arbitrary rational recurrence sequences

The same physical game can test the sign of any supplied sequence $u^\top L^n v$, with rational $d$-vectors $u,v$ and a rational $d$-by-$d$ matrix $L$, using $2d+1$ rival states. This is an encoding of the sign question, independent of its algorithmic status.

Choose rational $\lambda>\max(1,\max_i\sum_j|L_{ij}|)$ and put $R=L/\lambda$. Write $R=R^+-R^-$ for its nonnegative parts and set $s=\mathbf1-(R^++R^-)\mathbf1$. Define the stochastic matrix

$$
P=\begin{pmatrix}R^+&R^-&s\\R^-&R^+&s\\0&0&1\end{pmatrix}.
$$

On vectors $z^\pm=(z,-z,0)^\top$ interpreted as three stacked blocks it acts by $Pz^\pm=(Rz)^\pm$. Put $c=(R-I)^{-1}v$, which exists by the strict row-norm bound. Take rational $\delta>0$ with $\delta\|c\|_\infty\le1/8$ and let $h=\mathbf1+\delta c^\pm$. Thus $(P-I)h=\delta v^\pm$ and $7/8\le h_i\le9/8$. Use the probability row $\alpha=((u^+)^\top,(u^-)^\top,1)/(1+\|u\|_1)$. With $D=\operatorname{diag}(h)$ choose $T=D^{-1}PD/2$ and $\nu=\alpha D/(\alpha h)$. Every row sum of $T$ is at most $9/14$. All probabilities are rational. The exact gain becomes

$$
G_n=\frac{\delta\,2^{-(n+1)}\lambda^{-n}}
 {(\alpha h)(1+\|u\|_1)}\,u^\top L^n v .
$$

Consequently validation of this prescribed profile against every behavioral deviation decides whether the supplied sequence is everywhere nonpositive. Changing the sign of $v$ tests everywhere nonnegative sequences.

## What the validation result leaves open

The witness being tested here includes the controller matrices and their initial distributions. Existence of *some* controller of a prescribed size for each tolerance is a different question. In this very game both players can realize the same zero payoff at equilibrium by having the rival quit immediately and the tester wait, requiring one private state. The three-state test also gives no private-memory lower bound for an efficient payoff in the [nine-player clock game](nine-player-dyadic-welfare-line.md). Such a lower bound must exclude every allowed private controller producing that payoff, including sequences of controllers that vary with the tolerance. Finiteness of the private state space alone does not make its surviving distribution eventually periodic.

All results here are paper proofs. An independent check reconstructed the three-state constants, the gain factorization, and the finite-horizon deviation calculation. No Lean or numerical verification was used.
