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

/*Association between Unsafe and Region*/  /*Part A*/
ods graphics off;
proc freq data=STAT1.safety;
    tables Unsafe Type Region Size;
    title "Safety Data Frequencies";
run;

ods graphics on;

/*Part B*/
proc format; 
   value safefmt 0='Average or Above'
                 1='Below Average';
run;

proc freq data=STAT1.safety;
    tables Region*Unsafe / expected chisq relrisk;
    format Unsafe safefmt.;
    title "Association between Unsafe and Region";
run;

/*Part C*/
proc freq data=STAT1.safety;
    tables Size*Unsafe / chisq measures cl;
    format Unsafe safefmt.;
    title "Association between Unsafe and Size";
run;
