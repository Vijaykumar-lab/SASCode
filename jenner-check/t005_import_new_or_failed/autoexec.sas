/* cap input rows for the captured run */
options obs=100;
/* sample files for the directory the script reads */
filename dirsetup "%sysfunc(pathname(work))/sample_files";
data _null_;
  rc = dcreate('sample_files', "%sysfunc(pathname(work))");
run;
filename f1 "%sysfunc(pathname(work))/sample_files/mileage.csv";
filename f2 "%sysfunc(pathname(work))/sample_files/Sample.txt";
data _null_;
  file f1;
  put 'make,model,mpg';
  put 'Toyota,Corolla,32';
  put 'Honda,Civic,34';
  put 'Ford,Focus,30';
  put 'Mazda,3,33';
run;
data _null_;
  file f2;
  put 'id name score';
  put '1 Anna 88';
  put '2 Ben 75';
  put '3 Cara 91';
run;
/* history table left by a previous run: Sample.txt failed, mileage.csv imported OK */
data File_Details;
  format file_name $25. Status $10.;
  file_name='Sample.txt'; Status='Fail'; output;
  file_name='mileage.csv'; Status='Successful'; output;
run;
