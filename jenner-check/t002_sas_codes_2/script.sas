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


/* Print the 1st 75 cases */
Proc print data = test (obs = 75); 
run; 


/* Creat a sub-dataset where spare parts is equal to 5 or 6, call the new data set sparedata */
data sparedata;  
  set test; 
  if spare_parts= 5 or spare_parts=6;
run;

/* Creat a sub-dataset where Prob solver is greater than 4, call the new data set probdata */
data probdata;  
  set test; 
  if prob_solver>4;
run;


/* Merge sparedata and probdata. Name the new dataset weirddataset */
data weirddataset; 
  set probdata sparedata; 
run;

/* Sort weirddataset by price*/
 



/* Print result of sorting from the previous step */


/* In the weirddataset, take the log of price. Then devide it by quality. Name the new variable "meaningless var"! */



/* Find the average for "meaningless var" */


/* What is the correlation between meaningless var and ease of install. Explain */



/* Run a linear regression; use choice as the dep var and all other vars except for meaningless as the indep ones. Explain */



/* Run a logistic regression; use choice as the dep var and all other vars except for meaningless as the indep ones. Explain */








