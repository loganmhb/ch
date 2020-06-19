/ chec.k

/ wrap row in null boundary
w:{0N,x,0N}

/ white pieces
h:(5 3 4 2 9 4 3 5;8#1)

/ start position
p:20#0N
b:p,/(w'h),/(4#,w 8#0),(w'|-h),p

/ directions
j:{x,-x}

D:j 9 11
R:j 1 10
Q:D,R
N:j 8 12 19 21

/ print board
pb:{{`0:x,"\n"}'12 10#|,/{:[0N=x;"|";"q...rbnkp.PKNBR...Q"@x+9]}'x}

/ ray sliders
S:{[b;p;d],/{{t:y+z;:[0=x@t;t,_f[x;t;z];0>x@t;,t;()]}[b;p;x]}'d}

/ single-move sliders
s:{m:y+z;m@&1>x@m}

/ generators for each piece
G:(
{d:y+(,10;10 20)(0=x@y+10)&y<40
f:y+9 11
(d@&0=x@d),f@&0>x@f} / pawn
{s[x;y;Q]}           / king
{s[x;y;N]}           / knight
{S[x;y;D]}           / bishop
{S[x;y;R]}           / rook
                     / (leave 6-8 empty so we can index by piece)
                     / (is this cheating?)
                     / (maybe)
{S[x;y;Q]})

/ Pseudolegal moves for a board (for white)
/ x: board
P:{,/{y,'(G@x@y)[x;y]}[x;]'&0<x}