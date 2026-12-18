/* Mock stand-in for STAT1.German (the course library is not in the repo): 30 deterministic rows */
libname STAT1 ".";
data STAT1.German;
    do i = 1 to 30;
        Group = ifc(mod(i,2)=0, 'Treatment', 'Control');
        Change = round(mod(i*7, 11) - 3 + (Group = 'Treatment')*2.5 + i/10, 0.1);
        output;
    end;
    drop i;
run;

/*German Grammar Training, Comparing Treatment to Control*/
ods graphics;
proc ttest data=STAT1.German plots(shownull)=interval;
   class Group;
   var Change;
   title "German Grammar Training, Comparing Treatment to Control";
run;

title;
