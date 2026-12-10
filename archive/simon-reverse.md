# No direct backward rotation in Simon’s four-player game

The [periodic equilibrium proof](simon-periodic-proof.md) settles this example. The analysis below records the restrictions that led to its construction.

Consider a fully absorbing, sequentially perfect path for Simon’s game with partner payoff 100. Restrict attention to a tail where no atom has full support. Write $T_i=\{i,i+1,i+2\}$, with indices modulo four. Two consecutive triple atoms cannot have supports $T_i,T_{i-1}$. This concerns a direct change of support. The proof below allows every possible partial support after the second triple. [Simon’s game](https://doi.org/10.1287/moor.1110.0524) · [Stage equations and transition lemmas](simon-transitions.md)

Write $v,w$ for the equilibrium values immediately before and after an atom, respectively. All values lie in $[0,100]$. We use three path properties established in the transition lemmas. Every pre-value vector sums to at least 100. After $T_i$, an atom starts immediately, and its support is $T_i,T_{i-1},\{i,i+1\},\{i+1,i+2\}$, or $\{i+1\}$. Three consecutive backward rotations are impossible.

## The incoming middle payoff

At a backward arrival, let $i$ denote the arriving triple’s middle player, $h=i-1$ its lead, and $s=i+1$ its last player. Its fourth player $k=i+2$ waits. The previous triple’s lead is $i$, and its post-value gives $v_i<1$. Write $p_j$ for the current hazards. Immediate quitting gives the active middle player

$$
v_i=1-2p_s+98(1-p_s)p_h.
$$

The last player of a triple has odds at most one, hence $p_s\le1/2$. Thus $p_h<1/49$, and the middle hazard $p_i$ is at most $1/2$ as well. Because $i$'s partner is absent, waiting gives $v_i=(1-p_h)(1-p_s)w_i$, so $w_i\le49v_i/24$.

Suppose $v_i\le0.47$. Then $w_i<1$, and the subsequent node must be an atom. Immediate quitting there gives $w_i\ge1-2p'_s$, with a prime denoting the subsequent hazards. Player $h$'s partner is $s$, so $w_h\ge100p'_s\ge50(1-w_i)$. Waiting at the arrival atom gives

$$
v_h\ge100p_s+12.5(1-49v_i/24).
$$

Player $h$ is active, so her immediate quit payoff also gives $v_h\le1+98p_s\le100p_s+v_i$. But $12.5(1-49\cdot0.47/24)>0.47$. Therefore every backward arrival satisfies $v_i>0.47$.

At the preceding triple, write $a_*,b_*,c_*$ for its leading, middle and last odds. Its lead post-value is $1-b_*-c_*-101b_*c_*$. This is precisely the arriving middle value, so $b_*<0.53$. The inactive player's value at the arrival equals the previous last player's post-value and is at most $1+99b_*<53.47$.

## Every backward arrival would require another backward departure

Rotate the arriving triple to $T_0$, and write $x,y,z$ for its three hazards and $a,b,c$ for their odds. Suppose the subsequent atom omits player 3. Equation (5) of the transition lemmas gives $c<50/4949<0.0102$. The incoming middle inequality from the preceding section gives $x<c/49<0.00021$, hence $a<0.00022$.

At the arrival, $v_0\le1+98z<2.01$, $v_1<1$, $v_2\le1+98(x+y)<1.021+98y$, and $v_3<53.47$. The welfare bound forces $y>0.43$, so $b>0.75$.

At the subsequent atom, players 1 and 3 are respectively active and inactive. Its possible supports give $z'=p'_2\le1/2$. By the current triple’s middle post-value and the next middle player’s immediate quit payoff,

$$
98(1-z')x'=w_1-1+2z'=(99-c)a-c+2z'<1.022.
$$

Hence $x'<0.021$. Also $w_0=1-b-c-101bc\ge1-2y'$, so $y'\ge b/2$. From player 2's current post-value and her subsequent waiting payoff,

$$
1+99b-0.00044<w_2=1+99b-(1+b)a
\le100[x'+(1-x')(1-y')]\le100-48.95b.
$$

Here $b\le1$ at the triple and the last inequality uses $1-x'>0.979$. These bounds give $b<0.670$, contradicting $b>0.75$.

It follows that the next atom contains player 3. The transition list then forces $T_3$, another backward rotation. Repetition gives three consecutive backward rotations, already excluded. This proves the claim.
