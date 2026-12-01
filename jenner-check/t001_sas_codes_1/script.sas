/* Stand-in for the PROC IMPORT of test.xlsx (the workbook is not in the repo):
   40 rows of 1-7 ratings with the same column names the script reads. */
data test;
  input choice price energy_loss maintenance warranty spare_parts ease_of_install prob_solver quality;
  datalines;
0 3 5 3 5 3 1 6 2
1 5 4 2 5 7 7 3 7
0 5 1 6 1 2 3 4 3
0 6 3 4 1 7 6 4 3
0 4 1 3 4 2 3 5 1
1 1 1 1 5 6 1 7 6
1 1 6 6 2 3 6 1 5
0 2 1 1 7 6 5 3 3
0 5 1 4 5 3 2 4 1
1 1 2 7 7 5 3 2 5
1 4 6 6 6 4 7 2 7
0 5 7 6 1 2 1 4 5
0 2 1 2 4 5 2 1 1
0 6 6 6 5 5 2 5 5
1 3 6 7 5 4 7 1 2
1 2 4 7 6 3 7 6 7
1 5 6 4 5 2 2 7 4
1 2 4 5 5 5 3 4 2
1 4 1 2 4 5 7 3 4
0 6 3 5 3 2 5 4 5
1 1 1 1 2 4 6 6 6
0 6 2 6 2 3 2 5 1
0 4 4 5 2 4 1 2 7
0 6 6 1 3 4 1 4 6
1 2 2 4 7 3 1 3 7
1 5 7 2 7 4 7 1 6
1 3 6 3 7 7 3 6 6
1 5 5 2 6 1 7 3 5
0 2 1 7 6 7 4 1 3
0 5 7 6 6 4 4 1 3
0 2 6 1 5 2 3 2 5
1 4 4 6 7 2 7 2 4
1 2 1 4 6 7 3 3 6
0 5 7 2 3 6 6 4 1
1 4 2 4 3 5 6 6 6
1 2 5 3 6 2 2 7 7
0 1 4 5 7 5 5 1 3
1 2 4 2 6 4 7 1 7
1 7 7 5 6 3 5 6 5
0 5 6 5 1 3 2 3 4
;
run;

/* Find contents of the file */
proc contents data = test;
run;

/* Print the 1st 20 cases */
Proc print data = test (obs = 20); 
run; 

/* Print the 1st 50 cases */

/* create a subset of the original data */ 
data forprice;  /*Will create a temporary file called forprice */
  set test; /*Defines file to be read */
  if price = 6 ;  /*Condtion to be included in the file */
run;
/* Do the same for maintenance equal to 5 or 6, call the new data set formain */

data formain;  /*Will create a temporary file called formain */
  set test; /*Defines file to be read */
  if maintenance = 5 or maintenance = 6 ;  /*Condtion to be included in the file */
run;
/*Combine the 2 files */
data pfile; 
  set forprice formain; 
run;


/* Creat two datasets: first quality eqaul to 6 or 7 (name it d1), and the second ease of install smaller than 5 (name it d2). 
Next merge the two datasets  (name it d12)*/




  Proc sort data = pfile; 
  by quality; 
run;
Proc print data = pfile; 
  var quality; 
  run;

/* Sort the data based on price and print out the results */


Proc print data = pfile (obs = 20); 
run;
/*Basic math */
data pfilet1;
  set pfile; 
  if quality < 5 then lowqual = 1; else lowqual = 0; /*creates a dummy variable blue)*/
  lqual = log(quality);  /* log transforms */
  qualperdollar = quality/price; /*division*/
  qualnew = quality + 2; /* addition, elevating quality */
  pricenew = price*5 ; /* Multiplication */
  warranty = warranty - 2; /* Subtraction */ 
run;

/* multiply quality to prob_solver, add 5 to the outcome. Then devide it by price. Name the final var "starnge number"! */


/*average */
proc means data = test; 
  var quality price warranty; 
run;

/* Find the average for the ease of install variable */


/*correlation */
Proc corr data = test; 
  var price quality warranty; 
run;

/* What is the correlation between ease of install and price, explain */


/* Regression */ 
Proc reg data = test; 
  model choice = price energy_loss maintenance warranty spare_parts ease_of_install prob_solver quality ; 
run;

/* run a regression with price being the dep var and quality, maintenance, and warranty being the indep ones. Explain */


/* Logistic Regression */ 
proc logistic data = test ;
  model Choice = price energy_loss maintenance warranty spare_parts ease_of_install  ;
  run;

  /* Use choice as the dep var, and add prob_solver and quality to your indep var list. How does that mpact the result?*/ 
