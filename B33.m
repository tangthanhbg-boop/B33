function dfx = daoham2D_x(f, x, y, h)
dfx = (f(x+h, y) - f(x-h, y)) / (2*h);
end
function dfy = daoham2D_y(f, x, y, h)
dfy = (f(x, y+h) - f(x, y-h)) / (2*h);
end
function d2fx = daoham2D_xx(f, x, y, h)
d2fx = (f(x+h,y) - 2*f(x,y) + f(x-h,y)) / (h^2);
end
function d2fy = daoham2D_yy(f, x, y, h)
d2fy = (f(x,y+h) - 2*f(x,y) + f(x,y-h)) / (h^2);
end
function dxy = daoham2D_xy(f, x, y, h)
dxy = (f(x+h,y+h) - f(x+h,y-h) - f(x-h,y+h) + f(x-h,y-h)) / (4*h^2);
end
f = @(x,y) sin(x)*cos(2*y)*exp(-(x^2 + y^2)/4);
x=input('nhap x:');
y=input('nhap y:');
h=input('nhap h:');
dfx = daoham2D_x(f, x, y, h)
dfy = daoham2D_y(f, x, y, h)
d2fx = daoham2D_xx(f, x, y, h)
d2fy = daoham2D_yy(f, x, y, h)
dxy = daoham2D_xy(f, x, y, h)