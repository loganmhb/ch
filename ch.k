/ ch.k
/ Chess engine
/ start position
/
/ wrap a row in null boundary squares
r:{(,0N),x,,0N}

/ empty:(20#0N),/(8#,r 8#0),20#0N

/ white pieces
w:(5 3 4 9 2 4 3 5;8#1)
/ start position
b:(20#0N),/(r'w),/(4#,r 8#0),(r'|(-w)),20#0N

/ Sliding piece logic
f:{x,-x}
dg:f 9 11
rf:f 1 10
ds:dg,rf
nds:f 8 12 19 21
/ slider moves
/ x: board, y: square, z: direction
/ cases are in order empty, edge, enemy, (else) friend
sld:{t:y+z;o:x@t;:[0=o;t,_f[x;t;z];0N=o;();o<0;,t;()]}

free:{(~0<x)&~0N=x}
/ index list of move generators by piece value
/ x: board, y: square for all generators
/ move generators TODO:inline
mgs:(
{y+((,20)@&(y<40)&0=x@y+20),((,10)@&0=x@y+10),9 11@&{(x<0)&~x=0N}x@y+9 11}
{y+ds@&free x@y+ds}
{y+nds@&free x@y+nds}
{,/sld[x;y;]'dg}
{,/sld[x;y;]'rf}
;;
{,/sld[x;y;]'ds})

/ pseudolegal moves for a board
p:{[b],/{x,'(mgs@b@x)[b;x]}'&0<b}

/ predicate for check
/ we can use ,/ rather than *:'|:' because we know the king won't be a start square
c:{o:,/119-p[|-x];~(#o)=o?x?2}

/ legal moves are pseudolegal moves that do not leave you in check.
/ x:board
l:{m:p x;m@&~c'mv[x;]'m}

/ evaluate position
e:{+/pv@'x}

/ print board
/ TODO: update for mailbox
/ prn:{|8 8#x}

/ parse move from extended algebraic form (e.g. e2e4)
/ TODO: update for mailbox
/ pm:{t:+0 2_ _ic x;+(-97+*t;-49+*|t)}

/ convert move to square
/ TODO: needed still for mailbox?
/ mts:{+/1 8*x}

/ make move
/ x:board, y:move (a move is a from, delta tuple)
mv:{@[x;y;:;0,*x@y]}
