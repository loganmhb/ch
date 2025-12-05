/ chec.k

/ wrap row in boundary
w:{8,x,8}

/ white pieces
h:(5 3 4 2 9 4 3 5;8#1)

/ start position
p:20#8
b:p,/(w'h),/(4#,w 8#0),(w'|-h),p

/ directions
j:{x,-x}

D:j 9 11
R:j 1 10
Q:D,R
N:j 8 12 19 21

/ ray sliders
S:{[b;p;d],/{{t:y+z;:[0=x@t;t,_f[x;t;z];0>x@t;,t;()]}[b;p;x]}'d}

/ single-move sliders
s:{m:y+z;m@&1>x@m}

/ generators for each piece
G:(
{d:y+(,10;10 20)(0=x@y+10)&y<40
f:y+9 11
(d@&0=x@d),f@&0>x@f}
{s[x;y;Q]}
{s[x;y;N]}
{S[x;y;D]}
{S[x;y;R]};;
{[x;y]()}
{S[x;y;Q]})

/ Pseudolegal moves for a board (for white)
/ x: board
p:{,/{y,'(G@x@y)[x;y]}[x;]'&0<x}

/ reverse board, accounting for boundary squares
/ TODO: figure out what is causing this to sometimes stop returning anything
r:{|-@[x;&8=x;:;-8]}

/ invert move
i:119-

/ make move
m:{`0:"making move: ",(,/3$y),"\n";@[x;y;:;0,x@*y]}

/ check predicate (see if king's square is in opponent's pseudolegal moves)
c:{o:,/i p r x;(#o)<o?x?2}

/ legal moves
l:{M:p x;M@&~c'm[x;]'M}

/ terminal position?
t:{0=#l x}

/ print board and read next move
P:{{`0:x,"\n"}'12 10#|,/{"q...rbnkp.PKNBR..|Q"@x+9}'x;+/'(1 10*)'(-96 -47+)'_ic 0 2_ 0:`}

/{~t x}
{B:m[x;P x]; m[B;1?i l r B]} b