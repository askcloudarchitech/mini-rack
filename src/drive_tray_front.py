# Drive tray front plate and pull handle. Needs numpy, manifold3d, trimesh and shapely. Writes two STLs, laid face down to print.
import numpy as np, manifold3d as m3, trimesh
from shapely.geometry import box, Point, Polygon
from shapely.geometry.polygon import orient
from shapely.ops import unary_union
W=105.;YB,YF=7.5,-7.5;FX=[-36.72,41.06];HX=30.;PW=8.;HZ=6.;GAP=14.;BT=8.;YC=2.5;TIP=YC-30;YBF=YF-GAP-BT
def cs(p):
    L=[]
    for q in ([p] if p.geom_type=='Polygon' else p.geoms):
        q=orient(q,1.);L.append(np.array(q.exterior.coords)[:-1]);L+=[np.array(i.coords)[:-1] for i in q.interiors]
    return m3.CrossSection(L)
z=lambda p,a,b:m3.Manifold.extrude(cs(p),b-a).translate((0,0,a))
y=lambda p,a,b:m3.Manifold.extrude(cs(p),b-a).rotate((90,0,0)).translate((0,b,0))
rnd=lambda p,r:p.buffer(-r,join_style=1,quad_segs=16).buffer(r,join_style=1,quad_segs=16)
body=z(rnd(box(-W/2,YF,W/2,YB),1.5),-13,13)
AF=4.4;w=1.5;s=AF/3**.5;cx=1.5*s+w*3**.5/2;cz=AF+w
keep=unary_union([Point(x,0).buffer(5.2) for x in FX]+[box(q-PW/2-1.5,-HZ-1.5,q+PW/2+1.5,HZ+1.5) for q in(-HX,HX)]);reg=box(-W/2+4,-9.8,W/2-4,9.8).difference(keep);H=[]
for i in range(-25,26):
    for k in range(-8,9):
        X=i*cx;Z=k*cz+(cz/2 if i%2 else 0);h=Polygon([(X+s*np.cos(a),Z+s*np.sin(a)) for a in np.radians(np.arange(0,360,60))])
        if reg.contains(h):H.append(h)
body-=y(unary_union(H),YF-1,YB+1)
for x in FX: body-=y(Point(x,0).buffer(1.35,quad_segs=24),YB-11,YB+1)
for x in(-HX,HX): body-=y(Point(x,0).buffer(3.1,quad_segs=32),YC,YB+1);body-=y(Point(x,0).buffer(1.7,quad_segs=24),YF-1,YC+.01)
xo=HX+PW/2;xi=HX-PW/2;yg=YF-GAP;C=4.
cav=Polygon([(-xi,YF+5),(-xi,yg+C),(-xi+C,yg),(xi-C,yg),(xi,yg+C),(xi,YF+5)]).buffer(-1,join_style=1).buffer(1,join_style=1)
hd=z(rnd(box(-xo,YBF,xo,YF),2.).difference(cav),-HZ,HZ)
for x in(-HX,HX): hd-=y(Point(x,0).buffer(1.35,quad_segs=24),TIP-1,YF+1)
m=(body+hd).to_mesh();t=trimesh.Trimesh(np.array(m.vert_properties)[:,:3],np.array(m.tri_verts));print(t.bounds.round(1).tolist(),t.is_watertight,len(H),'vents')

# print orientation: both parts face down
R=trimesh.transformations.rotation_matrix(np.pi/2,[1,0,0])
for M,n in((body,'sled_front_plate'),(hd,'sled_pull_handle')):
    q=M.to_mesh(); p=trimesh.Trimesh(np.array(q.vert_properties)[:,:3],np.array(q.tri_verts)); p.apply_transform(R); p.apply_translation([0,0,-p.bounds[0][2]]); p.export(f'{n}.stl'); print(n,p.bounds.round(2).tolist(),p.is_watertight,round(p.volume/1000,1))
