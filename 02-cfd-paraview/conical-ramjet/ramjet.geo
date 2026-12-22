// Mesh element sizes
lc_far = 0.05;
lc_wall = 0.01;

// --- 1. KEY COORDINATES (x, y, z, mesh_size) ---
// ram
Point(1) = {0.0,  0.0,  0, lc_wall}; // spike tip
Point(2) = {0.4,  0.12, 0, lc_wall}; // top cone shoulder
Point(3) = {0.8,  0.08, 0, lc_wall}; // top centerbody tail
Point(4) = {0.8, -0.08, 0, lc_wall}; // bottom centerbody tail
Point(5) = {0.4, -0.12, 0, lc_wall}; // bottom cone shoulder

// top cowl & nozzle wall
Point(6)  = {0.35, 0.18, 0, lc_wall}; // top cowl point
Point(7)  = {0.8,  0.18, 0, lc_wall}; // top diffuser end
Point(8)  = {1.3,  0.18, 0, lc_wall}; // top combustor end
Point(9)  = {1.5,  0.14, 0, lc_wall}; // top nozzle throat
Point(10) = {1.8,  0.20, 0, lc_wall}; // top nozzle exit
Point(11) = {1.8,  0.25, 0, lc_wall}; // top outer trailing edge
Point(12) = {0.55, 0.23, 0, lc_wall}; // top sloped outer cowl lip

// bottom cowl & nozzle wall
Point(13) = {0.35, -0.18, 0, lc_wall}; // bottom cowl point
Point(14) = {0.8,  -0.18, 0, lc_wall}; // bottom diffuser end
Point(15) = {1.3,  -0.18, 0, lc_wall}; // bottom combustor end
Point(16) = {1.5,  -0.14, 0, lc_wall}; // bottom nozzle throat
Point(17) = {1.8,  -0.20, 0, lc_wall}; // bottom nozzle exit
Point(18) = {1.8,  -0.25, 0, lc_wall}; // bottom outer trailing edge
Point(19) = {0.55, -0.23, 0, lc_wall}; // bottom sloped outer cowl lip

// outer free stream box
Point(20) = {-0.5, -0.60, 0, lc_far}; // bottom-left
Point(21) = { 2.2, -0.60, 0, lc_far}; // bottom-right
Point(22) = { 2.2,  0.60, 0, lc_far}; // top-right
Point(23) = {-0.5,  0.60, 0, lc_far}; // top-left

// 2. CONNECT POINTS WITH LINES
// Outer Farfield
Line(1) = {20, 21}; // bottom free stream
Line(2) = {21, 22}; // outlet
Line(3) = {22, 23}; // top free stream
Line(4) = {23, 20}; // inlet

// ram
Line(5) = {1, 2};
Line(6) = {2, 3};
Line(7) = {3, 4};
Line(8) = {4, 5};
Line(9) = {5, 1};

// top Cowl
Line(10) = {6, 7};
Line(11) = {7, 8};
Line(12) = {8, 9};
Line(13) = {9, 10};
Line(14) = {10, 11};
Line(15) = {11, 12};
Line(16) = {12, 6};

// bottom Cowl
Line(17) = {13, 14};
Line(18) = {14, 15};
Line(19) = {15, 16};
Line(20) = {16, 17};
Line(21) = {17, 18};
Line(22) = {18, 19};
Line(23) = {19, 13};

// --- 3. CREATE 2D SURFACE WITH 3 SOLID CUTOUTS ---
Curve Loop(1) = {1, 2, 3, 4};                 // Outer box
Curve Loop(2) = {5, 6, 7, 8, 9};              // Centerbody hole
Curve Loop(3) = {10, 11, 12, 13, 14, 15, 16}; // Top cowl hole
Curve Loop(4) = {17, 18, 19, 20, 21, 22, 23}; // Bottom cowl hole

Plane Surface(1) = {1, 2, 3, 4};

// 4. EXTRUDE IN Z DIRECTION
out[] = Extrude {0, 0, 0.05} {
  Surface{1}; Layers{1}; Recombine;
};

// 5. NAME BOUNDARIES
Physical Surface("frontAndBack") = {1, out[0]};
Physical Surface("freestream")     = {out[2], out[4]};
Physical Surface("outlet")       = {out[3]};
Physical Surface("inlet")        = {out[5]};
Physical Surface("walls")        = {
  out[6], out[7], out[8], out[9], out[10],
  out[11], out[12], out[13], out[14], out[15], out[16], out[17],
  out[18], out[19], out[20], out[21], out[22], out[23], out[24]
};
Physical Volume("fluid")         = {out[1]};

