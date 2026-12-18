/* Mock stand-in for STAT1.safety (the course library is not in the repo): 80 deterministic rows */
libname STAT1 ".";
data STAT1.safety;
    do i = 1 to 80;
        Region = ifc(mod(i,3)=0, 'Asia', ifc(mod(i,3)=1, 'N America', 'Europe'));
        Size = 1 + mod(floor(i/3), 3);
        Type = ifc(mod(i,4)=0, 'Large', ifc(mod(i,4)=1, 'Small', 'Medium'));
        Weight = round(2.0 + mod(i*7,13)/4, 0.01);
        Unsafe = (mod(i*i + i, 7) < 3 + (Region = 'Asia'));
        output;
    end;
    drop i;
run;

/*LOGISTIC MODEL 2 Unsafe equals Weight*/
ods graphics on;
proc logistic data=STAT1.safety plots(only)=(effect oddsratio);
    class Region (param=ref ref='Asia')
          Size (param=ref ref='3');
    model Unsafe(event='1')=Weight Region Size / clodds=pl;
    title 'LOGISTIC MODEL (2):Unsafe=Weight Region Size';
run;
