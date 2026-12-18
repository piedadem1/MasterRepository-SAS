/* Mock stand-in for STAT1.Garlic (the course library is not in the repo): 32 deterministic rows */
libname STAT1 ".";
data STAT1.Garlic;
    do Fertilizer = 1 to 4;
        do rep = 1 to 8;
            BulbWt = round(0.20 + Fertilizer*0.012 + mod(rep*Fertilizer*5, 7)/100, 0.001);
            output;
        end;
    end;
    drop rep;
run;

/*Bulb Weight Differences across Fertilizers*/  /*Part A*/
proc means data=STAT1.Garlic; 
   var BulbWt;
   class Fertilizer;
   title 'Descriptive Statistics of BulbWt by Fertilizer';
run;

proc sgplot data=STAT1.Garlic;
    vbox BulbWt / category=Fertilizer 
                  connect=mean;
    title "Bulb Weight Differences across Fertilizers";
run;

title;

/*st102s01.sas*/  /*Part B*/
ods graphics;

proc glm data=STAT1.Garlic plots=diagnostics;
    class Fertilizer;
    model BulbWt=Fertilizer;
    means Fertilizer / hovtest=levene;
    title "One-Way ANOVA with Fertilizer as Predictor";
run;
quit;

title;

