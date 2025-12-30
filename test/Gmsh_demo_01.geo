// Gmsh project created on Wed Oct 29 19:16:07 2025

length_x = 4;
length_y = 2;
length_z = 0.3;
elem_size = 0.3;


Point(1) = {0, 0, 0, elem_size};
Point(2) = {length_x, 0, 0, elem_size};
Point(3) = {length_x, length_y, 0, elem_size};
Point(4) = {0, length_y, 0, elem_size};

Line(1) = {1, 2};
Line(2) = {2, 3};
Line(3) = {3, 4};
Line(4) = {4, 1};

Point(5) = {length_x * 0.2, length_y * 0.2, 0, elem_size};
Point(6) = {length_x * 0.8, length_y * 0.2, 0, elem_size};
Point(7) = {length_x * 0.8, length_y * 0.8, 0, elem_size};
Point(8) = {length_x * 0.2, length_y * 0.8, 0, elem_size};

Line(5) = {5, 6};
Line(6) = {6, 7};
Line(7) = {7, 8};
Line(8) = {8, 5};


Curve Loop(1) = {4, 1, 2, 3};
Curve Loop(2) = {8, 5, 6, 7};
Plane Surface(1) = {1, 2};

Extrude {0, 0, length_z} {
  Surface{1}; 
}
