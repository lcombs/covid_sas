/* cap input rows for the captured run */
options obs=100;
/* stand-in for the author's mylib: nine small daily tables (cd0531-cd0607) and a region table */
libname mylib (work);
data base;
  input Province_state &$20. Confirmed Deaths People_Tested People_Hospitalized Hospitalization_Rate step;
  datalines;
Massachusetts  100000 6500 700000 9000 12.5 3800
Connecticut  44000 4000 300000 8000 18.0 400
Georgia  52000 2300 500000 9500 14.2 600
Missouri  14000 800 250000 2500 11.0 200
Washington  25000 1200 450000 3200 9.5 300
California  120000 4500 1200000 15000 10.1 2000
Puerto Rico  3000 140 50000 .  . 10
Texas  70000 1800 900000 5500 8.7 1200
;
run;
%macro mk;
  %let ds=cd0531 cd0601 cd0602 cd0603 cd0604 cd0605 cd0606 cd0607;
  %do i=1 %to 8;
    %let d=%scan(&ds,&i);
    data mylib.&d;
      set base;
      Confirmed = Confirmed + (&i-1)*step + mod(&i*length(Province_state),7);
      drop step;
    run;
  %end;
%mend;
%mk;
data mylib.region;
  input Province_state &$20. Region :$10.;
  datalines;
Massachusetts  NE
Connecticut  NE
Georgia  South
Missouri  MW
Washington  West
California  West
Puerto Rico  Other
Texas  South
;
run;
