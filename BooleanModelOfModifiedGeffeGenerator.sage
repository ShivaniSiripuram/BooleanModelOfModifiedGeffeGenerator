from sage.all import vector, Matrix, GF, PolynomialRing
F = GF(2)


R = PolynomialRing(F, 'x1, x2, x3, y1, y2, y3, y4, z1, z2, z3, z4, z5')

# The variables are now accessible as elements of the Ring R
x1, x2, x3, y1, y2, y3, y4, z1, z2, z3, z4, z5 = R.gens()


Ax = Matrix(F,[
[0,1,0],
[0,0,1],
[1,1,0]
])  

Ay=Matrix(F,[
[0,1,0,0],
[0,0,1,0],
[0,0,0,1],
[1,1,0,0]
])

Az=Matrix(F,[
[0,1,0,0,0],
[0,0,1,0,0],
[0,0,0,1,0],
[0,0,0,0,1],
[1,0,1,0,0]
])
# Vectors are defined within the Polynomial Ring R
x0=vector(R,[x1,x2,x3]) 
y0=vector(R,[y1,y2,y3,y4]) 
z0=vector(R,[z1,z2,z3,z4,z5]) 


def get_x1_val(k):     
    return ((Ax^k)*x0)[0]      

def get_y1_val(k):     
    return ((Ay^k)*y0)[0]      

def get_z1_val(k):     
    return ((Az^k)*z0)[0]      

def w(k):     
    X = get_x1_val(k)     
    Y = get_y1_val(k)     
    Z = get_z1_val(k)     
    return X*Y + Y*Z + Z*X      

for i in range(6):
    print(f"W({i}) : {w(i)}")


