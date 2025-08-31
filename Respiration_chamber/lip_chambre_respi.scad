include <BOSL2/std.scad>
include <BOSL2/rounding.scad>
height = 10;
points = [[146/2, 0], [146/2, 0],[146/2+3.5, 0],[146/2+3.5+0.5, -1],[146/2+3.5+3-0.5, -1],[146/2+3.5+3, 0], [166/2, 0], [166/2, -5.8], [146/2+2.7, -8],[146/2+2.7, -height], [146/2, -height]];
radii = [0, 0,0.2,0.9,0.9,0.2, 0.4, 0.4, 1, 0,0];
path = round_corners(points, radius=radii,$fn=100);
rotate_extrude(angle = 90,$fn=300)
polygon(path);
