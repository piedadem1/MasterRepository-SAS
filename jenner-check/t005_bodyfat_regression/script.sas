/* Mock stand-in for STAT1.BodyFat2 (the course library is not in the repo): 40 deterministic rows */
libname STAT1 ".";
data STAT1.BodyFat2;
    do i = 1 to 40;
        Weight = 130 + mod(i*17, 90);
        PctBodyFat2 = round(5 + Weight*0.09 + mod(i*5, 9) - 4, 0.1);
        output;
    end;
    drop i;
run;

/*Regression of % Body Fat on Weight*/
ods graphics on;

proc reg data=STAT1.BodyFat2;
    model PctBodyFat2=Weight;
    title "Regression of % Body Fat on Weight";
run;
quit;

title;

