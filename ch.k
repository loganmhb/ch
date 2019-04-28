/ ch.k
/ Chess engine
/
/ wrap a row in null boundary squares
w:{(,8),x,,8}

/ empty:(20#8),/(8#,w 8#0),20#8

/ white home row pieces
h:(5 3 4 2 9 4 3 5;8#1)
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
s:{t:y+z;o:x@t;:[0=o;t,s[x;t;z];o<0;,t;()]}
S:{{,/s[x;y;]'z}[;;x]}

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

/ reverse board
r:{|-x}

/ predicate for check
/ we can use ,/ rather than *:'|:' because we know the king won't be a start square
c:{o:,/119-p r x;~(#o)=o?x?2}

/ legal moves are pseudolegal moves that do not leave you in check.
/ x:board
l:{p[x]@&~c'm x'p x}

/ e[v]aluate position (just sum up the board, special case for checkmate)
v:{:[(c x)&t x;-100;+/x]}

/ make move
/ TODO: pawn promotion
/ x:board, y:move
m:{@[x;y;:;0,*x@y]}

/ terminal position
t:{0=#l x}

/ print board and read next move
P:{`0:"\n"/|12 10#{x@(?b@<b)?y}["qrbnkp.PKNBR/Q";]'|x;+/'(1 10*)'(-96 -47+)'_ic 0 2_ 0:`}

/negamax search: return best child of root node
/TODO:inline
/x:board, y:depth, z: color
q:{:[(t b)|0=y;z*v x;|/-q[;y-1;-z]'r'm[x;]'119-l r x]}

/{~t x} {b:m[x;P[]];M:l b;m[b;q[r b;3;-1];b]}/b