/ ch.k
/ Chess engine
/ start position
/
// row:{(,0N),x,,0N}
// empty:(10#0N),/(8#,row 8#0),10#0N
/
/ Sliding piece logic
/ variables: board, square, direction, target square, occupant
/ cases are in order empty, edge, enemy, (else) friend
dg:-11 -9 9 11
rf:-10 -1 1 10
ds:dg,rf
knds:{x,-x}8 12 19 21

/ slider moves
/ x: board, y: square, z: direction
sld:{t:y+z;o:x@t;:[0=o;t,_f[x;t;z];0N=o;();o<0;,t;()]}
/ pseudolegal moves for a board
/ index list of move generators by piece value
/ x: board, y: square for all generators
plm:{{(
{y+(10@&0=x@y+10),9 11@&{(x<0)&~x=0N}x@y+9 11}
{y+ds@&1>x@y+ds}
{y+knds@&1>x@y+knds}
{,/sld[x;y;]'dg}
{,/sld[x;y;]'rf}
;;
{,/sld[x;y;]'ds}
)@x}'&~0N=x}

/ evaluate position
eval:{+/pv@'x}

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
mv:{f:ms[*x];t:ms[*|x];b[t]:b[f];b[f]:"."}