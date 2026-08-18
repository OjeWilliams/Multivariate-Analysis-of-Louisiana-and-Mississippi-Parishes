/* Project */
TITLE 'Multiple Regression';

/* Original script used LIBNAME REGPROJ '/folders/myshortcuts/prof/Project';
   and SET '/folders/myshortcuts/prof/Project/patrick.sas7bdat' — a SAS
   Studio-local path pointing at a permanent .sas7bdat the repo doesn't ship.
   Jenner bundle substitution: the repo's own Data/Pt_new.csv carries the
   exact same parish-level variables this script's VAR/MODEL statements
   reference; a 30-of-146-row sample (15 LA + 15 MS parishes) is inlined
   below via DATALINES so the bundle is self-contained. */
DATA REGRESSION;
  LENGTH Parish $20 State $2;
  INPUT Parish $ State $ Life_Expectancy Population Population_Under_18
        Population_African_American Population_Female Population_Rural
        Median_Household_Income Graduation_Rate Some_College_Rate
        Child_Poverty_Rate Income_Ratio_80pt20pt Food_Insecure_Rate
        Uninsured_Adults_Prev Average_Healthcare_Costs Physically_Inactive_Rate
        Excessive_Drinking_Rate Teen_Birth_Rate;
  DATALINES;
Acadia LA 75.2 62577 26.67 18.21 51.53 51.7 42000 85 43.52 32.5 5.34 14.8 23.44 11513.79 34.5 17.56 62.19
Allen LA 74.8 25683 22.77 22.98 43.47 69.42 42100 91 39.93 24.3 4.9 14.4 23.08 10979.12 28.3 18.59 63.83
Ascension LA 79.2 119455 27.55 22.76 50.56 13.22 74900 88 62.48 14.8 4.43 11.2 15.88 10921.88 27.8 19.9 34.49
Assumption LA 76.9 22842 22.55 29.83 51.15 44.99 48500 81 45 25.2 5.39 15 22.26 10116.86 32.9 17 36.12
Avoyelles LA 74.2 41103 23.92 29.36 49.8 63.78 34800 72 36.56 34.7 5.38 17.5 23.56 12768.18 36 16.58 70.17
Beauregard LA 74.6 36462 24.81 12.85 48.77 66.49 48200 94 44.15 24.8 5.27 13.3 21.23 12314.68 28.1 18.59 53.42
Bienville LA 74.5 13786 22.39 41.19 52.28 79.84 34600 92.5 44.36 37.4 5.99 20.1 20.55 12433.27 34.5 14.82 55.78
Bossier LA 77.5 125175 25.1 21.49 50.57 24.34 55400 85 66.77 20.4 4.61 13.4 18.73 11559.12 26.5 18.13 42.74
Caddo LA 74.8 251460 24.32 48.08 52.49 14.44 41100 75 57.62 34.8 5.58 20 21.36 10838.45 28.3 14.65 59.44
Calcasieu LA 74.9 198788 24.84 25.1 51.23 20.5 46500 83 55.92 26 5.16 14.9 22.34 10300.18 31.7 17.3 48.09
Caldwell LA 73.3 9993 22.82 17 48.84 100 38600 92.5 33.54 32.8 6.66 15.2 23.13 14557.79 32.7 17.05 74.15
Cameron LA 81.3 6817 22.88 4.52 50.04 100 56300 92.5 61.75 17.6 4.19 7.3 19.43 8111.95 27.6 19.68 31.65
Catahoula LA 70.7 10147 22.82 31.57 46.6 100 34000 72.5 35.7 37 6.36 17.4 24.93 12890.97 32.9 16.78 55.53
Claiborne LA 75.6 16295 18.31 50.29 43.55 82.36 33700 82.5 36.53 37.1 5.85 21.3 25.11 12284.7 29.5 15.53 65.85
Concordia LA 73.3 20142 24.08 40.44 49.23 33.45 33100 74 38.81 41.6 5.34 22.4 26.44 12276.93 36.4 14.84 72.35
Adams MS 74.5 31254 21.07 52.5 49.49 37.23 32673 65 47.11 43.8 5.75 25.6 22.2 10165.08 29.4 12.53 64.02
Alcorn MS 73.3 37388 23.86 12.45 51.02 66.35 41383 83.32 53.74 29.5 4.51 17.6 22.83 12045.46 36 13.1 60.96
Amite MS 76.3 12574 20.78 40.14 51.57 100 37085 76 45.98 33.7 5.15 21.6 25.67 9508.51 33.1 10.78 53.15
Attala MS 71.9 19043 25.14 42.25 52.72 64.31 32988 76.01 53.82 34.1 5.55 23.6 23.42 10710.41 39 11.2 59.3
Benton MS 72 8182 22.55 36.01 50.12 100 32467 77.5 42.34 38.3 4.68 20.7 23.85 10630.52 33.1 11.96 58.58
Bolivar MS 71.9 33322 25.22 63.61 53.19 53.96 30311 75.27 55.86 47.8 5.92 29.5 22.86 12036.82 33.5 9.93 67.02
Calhoun MS 74.4 14717 24.21 27.8 51.97 100 33906 82.5 41.91 33.7 5.01 20.1 27.76 10784.86 30.7 11.85 53.11
Carroll MS 78.2 10243 19.81 33.15 48.93 100 39439 72.5 52.2 27.1 7.48 20.3 24.1 11545.31 36 12.85 38.68
Chickasaw MS 74.8 17328 25.11 43.53 51.57 85.3 31937 66.09 42.25 38.8 4.71 23.1 26.12 9921.76 33.9 11.54 74.36
Choctaw MS 75 8299 22.59 29.52 51.63 100 35370 72.5 57.82 36.7 5.97 21.6 21.61 9895.13 33.4 11.7 49.67
Claiborne MS 72.6 9150 21.9 83.84 52.78 100 26959 77.5 56.93 54 5.67 33 22.55 13117.35 34.5 9.27 50.13
Clarke MS 72.3 16006 22.43 34.11 52.91 100 38362 82.38 55.25 33.4 5.22 20.9 21.57 13018.01 34.2 12.25 47.58
Clay MS 74.9 20048 23.54 58.21 53.01 55.54 32360 77 52.51 42.1 5.96 28.1 22.87 9690.04 36.9 10.34 44.24
Coahoma MS 71.3 24620 27.88 75.01 53.83 32 25948 66.89 55.11 49.3 6.28 33.1 22.39 10269.98 34.9 10.76 86.62
Copiah MS 73.9 28773 23.73 50.92 51.65 65.58 34723 79.09 53.6 39.1 5.68 23.6 23.29 9935.09 35.8 11.71 53.33
;
RUN;

TITLE 'Correlation Matrix';
PROC SGSCATTER;
MATRIX LIFE_EXPECTANCY MEDIAN_HOUSEHOLD_INCOME;
RUN;

TITLE 'Correlation Table';
PROC CORR;
VAR LIFE_EXPECTANCY MEDIAN_HOUSEHOLD_INCOME;
RUN;

/* CORRELATION TABLE OF All VARIABLES  */
PROC CORR DATA = regression;
VAR Life_Expectancy Population Population_Under_18 Population_African_American
  Population_Female Population_Rural Median_Household_Income Graduation_Rate
  Some_College_Rate Child_Poverty_Rate Income_Ratio_80pt20pt Food_Insecure_Rate
  Uninsured_Adults_Prev	Average_Healthcare_Costs Physically_Inactive_Rate
  Excessive_Drinking_Rate Teen_Birth_Rate;
RUN;

/* MULTIPLE REGRESSION  */
PROC REG Data=regression;
  MODEL Life_Expectancy Median_Household_Income = Population_Under_18
  Population_African_American Child_Poverty_Rate Food_Insecure_Rate
  Uninsured_Adults_Prev Physically_Inactive_Rate Excessive_Drinking_Rate
  Teen_Birth_Rate;
  OVERALL:  MTEST /PRINT CANPRINT;
  Partial1: MTEST Population_Under_18/PRINT  MSTAT=EXACT;
  Partial2: MTEST Population_African_American/PRINT  MSTAT=EXACT;
  Partial3: MTEST Child_Poverty_Rate/PRINT  MSTAT=EXACT;
  Partial4: MTEST Food_Insecure_Rate/PRINT  MSTAT=EXACT;
  Partial5: MTEST Uninsured_Adults_Prev/PRINT  MSTAT=EXACT;
  Partial6: MTEST Physically_Inactive_Rate/PRINT  MSTAT=EXACT;
  Partial7: MTEST Excessive_Drinking_Rate/PRINT  MSTAT=EXACT;
  Partial8: MTEST Teen_Birth_Rate/PRINT  MSTAT=EXACT;
  Partial12: MTEST Population_Under_18,Population_African_American/PRINT  MSTAT=EXACT;
  TITLE ' Multiple Regression ';
RUN;
