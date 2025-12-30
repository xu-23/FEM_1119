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

Point(6) = {length_x * 0.5 + r, length_y * 0.5, 0, elem_size * 0.2};
Point(7) = {length_x * 0.5, length_y * 0.5 + r, 0, elem_size * 0.2};
Point(8) = {length_x * 0.5 - r, length_y * 0.5, 0, elem_size * 0.2};
Point(9) = {length_x * 0.5, length_y * 0.5 - r, 0, elem_size * 0.2};//+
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
