/ ch.k
/ Chess engine
/ start position
/
/ wrap a row in null boundary squares
r:{(,0N),x,,0N}

/ empty:(20#0N),/(8#,r 8#0),20#0N

/ white pieces
w:(5 3 4 2 9 4 3 5;8#1)
/ start position
b:(20#0N),/(r'w),/(4#,r 8#0),(r'|(-w)),20#0N

/ Sliding piece logic
/join with negated self
j:{x,-x}
dg:j 9 11
rf:j 1 10
ds:dg,rf
nds:j 8 12 19 21
/ slider moves
/ x: board, y: square, z: direction
/ cases are in order empty, edge, enemy, (else) friend
s:{t:y+z;o:x@t;:[0=o;t,_f[x;t;z];0N=o;();o<0;,t;()]}

/ "free" square, either empty or enemy
f:{(~0<x)&~0N=x}
/ index list of move generators by piece value
/ x: board, y: square for all generators
/ move generators TODO:inline
mgs:(
{y+((,20)@&(y<40)&0=x@y+20),((,10)@&0=x@y+10),9 11@&{(x<0)&~x=0N}x@y+9 11}
{y+ds@&f x@y+ds}
{y+nds@&f x@y+nds}
{,/s[x;y;]'dg}
{,/s[x;y;]'rf}
;;
{,/s[x;y;]'ds})

/ pseudolegal moves for a board
p:{[b],/{x,'(mgs@b@x)[b;x]}'&0<b}

/ predicate for check
/ we can use ,/ rather than *:'|:' because we know the king won't be a start square
c:{o:,/119-p[|-x];~(#o)=o?x?2}

/ legal moves are pseudolegal moves that do not leave you in check.
/ x:board
lm:{m:p x;m@&~c'mv[x;]'m}

/ evaluate position
e:{+/pv@'x}

/ print board
/ TODO: update for mailbox
/ prn:{|8 8#x}

/ read move from input in extended algebraic form (e.g. e2e4)
i:{{(10*-97+_ic *x)+-47+_ic *|x}'0 2_ 0:`}

/ make move
/ x:board, y:move (a move is a from, delta tuple)
mv:{@[x;y;:;0,*x@y]}

/ print board TODO: combine with read move
pb:{{`0:,/" ",'x,"\n"}'12 10#{"/qrbnkp.PKNBRQ"@(?b@<b)?x}'|x}

/negamax search
/x:board, y:depth
/q:{:[0=y;e x;t y;e x;|/_f[;d-1]'mv[x;]'l x}

/ while[#lm b
/ g:b
/ pb[]
/ m:mv[g;i[]]
/ g:mv[q[g;3];g]
/ ]