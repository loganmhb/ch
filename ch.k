/ ch.k
/ Chess engine
/
/ wrap a row in null boundary squares
w:{(,0N),x,,0N}

/ empty:(20#0N),/(8#,w 8#0),20#0N

/ white home row pieces
h:(5 3 4 2 9 4 3 5;8#1)
/ start position
b:(20#0N),/(w'h),/(4#,w 8#0),(w'|(-h)),20#0N

/ Sliding piece logic
/join with negated self
j:{x,-x}

/ directions
D:j 9 11
R:j 1 10
d:D,R
K:j 8 12 19 21

/ slider moves
/ x: board, y: square, z: direction
/ cases are in order empty, edge, enemy, (else) friend
s:{t:y+z;o:x@t;:[0=o;t,_f[x;t;z];0N=o;();o<0;,t;()]}

/ "free" square, either empty or enemy
f:{(~0<x)&~0N=x}
/ index list of move generators by piece value
/ x: board, y: square for all generators

/ pseudolegal moves for a board
/ TODO: fix pawn generator to reuse code for advancing cases
/ something like v:if[y<40;10 20;,10];...
p:{[b],/{x,'((
{y+((,20)@&(y<40)&0=x@y+20),((,10)@&0=x@y+10),9 11@&{(x<0)&~x=0N}x@y+9 11}
{y+d@&f x@y+d}
{y+K@&f x@y+K}
{,/s[x;y;]'D}
{,/s[x;y;]'R}
;;
{,/s[x;y;]'d})@b@x)[b;x]}'&0<b}

/ predicate for check
/ we can use ,/ rather than *:'|:' because we know the king won't be a start square
c:{o:,/119-p[|-x];~(#o)=o?x?2}

/ legal moves are pseudolegal moves that do not leave you in check.
/ x:board
l:{M:p x;M@&~c'm[x;]'M}

/ evaluate position (just sum up the board, special case for checkmate)
e:{:[(c x)&t x;-100;+/x]}

/ make move
/ x:board, y:move
m:{@[x;y;:;0,*x@y]}

/ print board and read next move
P:{{`0:'x,"\n"}'12 10#{"/qrbnkp.PKNBRQ"@(?b@<b)?x}'|x;{(10*-97+_ic *x)+-47+_ic *|x}'0 2_ 0:`}

/ terminal position
t:{0=#l x}

/negamax search: return best child of root node
/x:board, y:depth, z: color
q:{:[(t b)|0=y;:z*e x;:|/-_f[;y-1;-z]'|:'-:'m[x;]'119-l[|-x]]}

/while[~t b
/b:m[x;P[]]
/]
/{~t x} {b:m[x;P[]];M:l b;m[b;q[|-b;3;-1];b]}/b