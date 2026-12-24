# Second checker, two-pointer in-place reversal: awk -v n=28 -f verify2.awk solutions.txt
{for(i=1;i<=n;i++)p[i]=-i;for(j=1;j<=NF;j++){a=1;b=$j;while(a<b){t=p[a];p[a]=-p[b];p[b]=-t;a++;b--}if(a==b)p[a]=-p[a]}
 bad=0;for(i=1;i<=n;i++)if(p[i]!=i)bad++;print n,NF,bad?"BAD":"OK"}
