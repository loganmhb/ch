/ ch.k
/ Chess engine
/
/ wrap a row in null boundary squares
w:{(,8),x,,8}

/ empty:(20#8),/(8#,w 8#0),20#8

/ white home row pieces
h:(5 3 4 9 2 4 3 5;8#1)
/ start position
b:(20#8),/(w'h),/(4#,w 8#0),(w'|(-h)),20#8

/ Sliding piece logic
/join with negated self
j:{x,-x}

/ directions
D:j 9 11
R:j 1 10
d:D,R
K:j 8 12 19 21

/ slider moves
/ takes a list of directions
/ returns function that takes x:board, y:square
/ x: board, y: square, z: direction
/ cases are in order empty, enemy, else friend (or edge)
S:{{,/{t:y+z;o:x@t;:[0=o;t,_f[x;t;z];o<0;,t;()]}[x;y]'z}[;;x]}

/ pseudolegal moves for a board
/ uses a list of move generators
/ x: board
/ generators: x=board, y=square
p:{[b],/{y,'((
{v::[y<40;10 20;,10];y+(v@&0=x@y+v),9 11@&0>x@y+9 11}
{y+d@&1>x@y+d}
{y+K@&1>x@y+K}
S D
S R
;;{[x;y]()}
S d)@x@y)[x;y]}[b;]'&0<b}

/ reverse board (accounting for boundary squares, which shouldn't flip)
r:{|-@[x;&8=x;:;-8]}

/ invert moves
i:119-

/ predicate for check
/ we can use ,/ rather than *:'|:' because we know the king won't be a start square
c:{o:,/i p r x;~(#o)=o?x?2}

/ legal moves are pseudolegal moves that do not leave you in check.
/ x:board
l:{p[x]@&~c'm[x]'p x}

/ e[v]aluate position (just sum up the board, special case for checkmate)
v:{:[(c x)&t x;-100;+/x]}

/ make move
/ TODO: pawn promotion
/ x:board, y:move
m:{@[x;y;:;0,*x@y]}

/ terminal position
t:{0=#l x}

/ print board and read next move
P:{`0:"\n"/|12 10#{x@(?b@<b)?y}["qrbnkp.PKNBR/Q"]'|x;+/'(1 10*)'(-96 -47+)'_ic 0 2_ 0:`}

/dbg:{`0:"\n"/|12 10#{x@(?b@<b)?y}["qrbnkp.PKNBR/Q"]'|x}
/negamax search: return score of node
/TODO:inline
/x:board, y:depth, z: color
q:{:[(t b)|0=y;z*v x;|/-q[;y-1;-z]'r'm[x]'i l r x]}

/ Main loop.
/ While the position is non-terminal,
/ make the player's move,
/ then make the legal move leading to the position with the best evaluation.
C:{{~t x} {B:m[x;P x]
M:i l r B
m[B;*M@<q[x;1;-1]'r'm[B]'M]
}/b}