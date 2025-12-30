// Gmsh project created on Wed Oct 29 19:16:07 2025

length_x = 4;
length_y = 2;
length_z = 0.3;
elem_size = 0.3;
r = 0.5;


Point(1) = {0, 0, 0, elem_size};
Point(2) = {length_x, 0, 0, elem_size};
Point(3) = {length_x, length_y, 0, elem_size};
Point(4) = {0, length_y, 0, elem_size};

Line(1) = {1, 2};
Line(2) = {2, 3};
Line(3) = {3, 4};
Line(4) = {4, 1};

Point(5) = {length_x * 0.5, length_y * 0.5, 0, elem_size};

Point(6) = {length_x * 0.5 + r, length_y * 0.5, 0, elem_size};
Point(7) = {length_x * 0.5, length_y * 0.5 + r, 0, elem_size};
Point(8) = {length_x * 0.5 - r, length_y * 0.5, 0, elem_size};
Point(9) = {length_x * 0.5, length_y * 0.5 - r, 0, elem_size};//+
Circle(5) = {6, 5, 7};
//+
Circle(6) = {7, 5, 8};
//+
Circle(7) = {8, 5, 9};
//+
Circle(8) = {9, 5, 6};
//+
Curve Loop(1) = {3, 4, 1, 2};
//+
Curve Loop(2) = {7, 8, 5, 6};
//+
Plane Surface(1) = {1, 2};
//+
Extrude {0, 0, length_z} {
  Surface{1}; 
}
//+
Point(39) = {5, 0, 0, 1};
//+
Point(40) = {6, 0, 0, 1};
//+
Point(41) = {6, 1, 0, 1};
//+
Point(42) = {5, 1, 0, 1};
//+
Line(45) = {39, 40};
//+
Line(46) = {40, 41};
//+
Line(47) = {41, 42};
//+
Line(48) = {42, 39};
//+
Curve Loop(3) = {47, 48, 45, 46};
//+
Plane Surface(51) = {3};
//+
Extrude {0, 0, 1} {
  Surface{51};
}

//+
Transfinite Curve {46, 47, 48, 45, 53, 54, 55, 56, 58, 59, 63, 67} = 3 Using Progression 1;
//+
Transfinite Surface {60};
//+
Transfinite Surface {72};
//+
Transfinite Surface {64};
//+
Transfinite Surface {51};
//+
Transfinite Surface {73};
//+
Transfinite Surface {68};
//+
Transfinite Volume{2} = {42, 44, 43, 41, 39, 48, 52, 40};
