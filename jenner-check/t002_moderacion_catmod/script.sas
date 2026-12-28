*Cargado de los datos (muestra de datos/diamantes.csv)*;
data diamantes;
 length cut $9;
 input carat cut $ table price;
 datalines;
0.22 Fair 61 337
1 Fair 61 2875
1.03 Fair 56 3052
0.9 Fair 60 3205
1.01 Fair 58 3461
0.9 Fair 58 3697
1.21 Fair 55 3862
1.01 Fair 56 4102
1.16 Fair 60 4307
1.18 Fair 66 4553
1.29 Fair 57 4824
1.11 Fair 61 5178
1.02 Fair 58 5681
2.01 Fair 57 6315
1.16 Fair 67 7094
1.51 Fair 56 8010
2.02 Fair 55 9853
2.1 Fair 66 11946
2.03 Fair 58 14646
0.42 Fair 61 675
0.3 Fair 67 945
0.4 Fair 60 1069
0.73 Fair 58 1175
0.5 Fair 56 1367
0.96 Fair 60 1705
0.52 Fair 55 1849
1.04 Fair 56 2037
0.7 Fair 60 2167
0.7 Fair 55 2339
0.9 Fair 61 2438
0.23 Good 65 327
0.71 Good 55 3045
0.9 Good 60 3371
1.2 Good 57 3696
0.9 Good 59 3992
1.02 Good 64 4246
0.8 Good 54 4495
1.01 Good 59 4766
1.2 Good 54 5141
1.19 Good 61 5595
1.01 Good 60 6159
1.2 Good 56 6793
0.35 Good 56 620
1.51 Good 59 8794
1.4 Good 62 10351
1.71 Good 60 12493
2.04 Good 56 15618
0.3 Good 55 660
0.31 Good 58 707
0.34 Good 58 775
0.41 Good 61 863
0.51 Good 61 964
0.35 Good 57 491
0.52 Good 58 1261
0.54 Good 60 1426
0.51 Good 57 1662
0.23 Good 59 530
0.72 Good 61 2093
0.87 Good 57 2300
0.32 Good 55 550
0.23 Premium 55 326
0.9 Premium 61 3084
1.01 Premium 60 3507
1.17 Premium 58 3984
0.74 Premium 55 4383
0.31 Premium 55 593
1.24 Premium 60 5208
1.21 Premium 58 5739
0.3 Premium 57 608
1.27 Premium 60 7219
1.21 Premium 60 8294
1.53 Premium 59 9555
1.18 Premium 58 11184
1.71 Premium 58 13376
0.32 Premium 55 645
0.35 Premium 55 669
0.45 Premium 57 720
0.42 Premium 58 773
0.41 Premium 55 827
0.3 Premium 58 878
0.43 Premium 57 941
0.41 Premium 56 1007
0.41 Premium 56 1076
0.55 Premium 55 1183
0.41 Premium 55 1356
0.36 Premium 55 523
0.58 Premium 56 1758
0.51 Premium 55 1926
0.7 Premium 61 2184
0.32 Premium 54 547
;
run;

*Creación de los productos cruzados para las categorías cut="Fair" y cut"Premium";
data diamantes;
set diamantes;
d1=(cut="Fair");
d2=(cut="Premium");
crossp1=carat*d1;
crossp2=carat*d2;
run;

*Moderación categórica con cut="Good" como categoría base";
proc reg data=diamantes;
model price=d1 d2 carat crossp1 crossp2;
test crossp1=0,crossp2=0;
run;
