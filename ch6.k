/ chec.k
/ written for oK

w:{(,0N),x,0N}   / wrap row in null boundary
h:(5 3 4 9 2 4 3 5;8#1)   / white pieces

p:20#0N
b:p,/(w'h),/(4#,w 8#0),(w'|-h),p   / start pos

j:{x,-x}

/ directions
D:j 9 11       / diagonal
R:j 1 10       / rank + file
Q:D,R          / combined
N:j 8 12 19 21 / knight moves


/ Move generation
/ a move is represented as a two-element list: (start; finish)
/ a move generation function accepts x:board y:square and returns all valid destination squares

/ sliding pieces generators
/ x: board, y: square, z: direction
/ ray sliders
S:{[b;p;d],/{{t:y+z;$[0=x@t;t,o[x;t;z];0>x@t;,t;()]}[b;p;x]}'d}
/ single-sliders (knight & king)
s:{m:y+z;m@&1>x@m}

/ List of move generators by piece
/ Each takes x: board, y: current square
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
{S[x;y;Q]})          / queen

/ Pseudolegal moves for a board (for white)
/ x: board
P:{,/{y,'(G@x@y)[x;y]}[x;]'&0<x}

/ reverse the board, white to black and black to white
/ (to handle castling, this may need to become more sophisticated)
r:-|

/ invert moves
i:119-

/ predicate to see if white king is in check
/ king is in check if the other player can make a pseudolegal move ending in its square
/ can use ,/ (including the opponents start squares) because we know the kings' square won't be one of them
c:{~0N=(,/i P r x)?x?2}

/ make a move
/ x: board, y: move
/ TODO: pawn promotion
m:{.[.[x;y@1;x@*y];y@0;0]}

/ legal moves: pseudolegal moves minus moves that leave the king in check
/ x: board
l:{M:P x;M@&~c'm[x;]'M}
