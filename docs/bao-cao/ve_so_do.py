from pathlib import Path
import json,os,math
from PIL import Image,ImageDraw,ImageFont
BASE=Path(__file__).resolve().parent
ASSET=BASE/"hinh"
ASSET.mkdir(exist_ok=True)
FONT=Path(os.environ.get("WINDIR", "C:/Windows"))/"Fonts"/"times.ttf"
BOLD=FONT.with_name("timesbd.ttf")
blocks=json.loads((BASE/"so-do.json").read_text(encoding="utf-8"))
def font(s=40,bold=False):return ImageFont.truetype(str(BOLD if bold else FONT),s)
def wrap(draw,text,maxwidth,f):
 out=[]
 for original in text.split('\n'):
  cur=''
  for word in original.split():
   nxt=(cur+' '+word).strip()
   if draw.textlength(nxt,font=f)>maxwidth and cur:out.append(cur);cur=word
   else:cur=nxt
  out.append(cur)
 return '\n'.join(out)
def label(d,box,text,size=40,bold=False):
 f=font(size,bold); x1,y1,x2,y2=box; txt=wrap(d,text,x2-x1-20,f)
 b=d.multiline_textbbox((0,0),txt,font=f,spacing=8)
 d.multiline_text(((x1+x2-b[2])/2,(y1+y2-(b[3]-b[1]))/2-b[1]),txt,font=f,fill='black',spacing=8,align='center')
def arrow(d,a,b,dashed=False,width=3):
 if dashed:
  length=math.dist(a,b)
  for j in range(0,int(length),20):
   t=j/length;t2=min(j+10,length)/length
   d.line((a[0]+(b[0]-a[0])*t,a[1]+(b[1]-a[1])*t,a[0]+(b[0]-a[0])*t2,a[1]+(b[1]-a[1])*t2),fill='black',width=width)
 else:d.line((a,b),fill='black',width=width)
 ang=math.atan2(b[1]-a[1],b[0]-a[0]);ln=17
 for delta in [-.45,.45]:d.line((b[0]-ln*math.cos(ang+delta),b[1]-ln*math.sin(ang+delta),b[0],b[1]),fill='black',width=width)
def actor(d,x,y,name):
 d.ellipse((x-20,y-80,x+20,y-40),outline='black',width=3)
 d.line((x,y-40,x,y+30),fill='black',width=3)
 d.line((x-40,y-8,x+40,y-8),fill='black',width=3)
 d.line((x,y+30,x-35,y+80),fill='black',width=3);d.line((x,y+30,x+35,y+80),fill='black',width=3)
 label(d,(x-145,y+88,x+145,y+180),name,37)
def usecase(b):
 m=b['module'];im=Image.new('RGB',(1800,900),'white');d=ImageDraw.Draw(im)
 d.rectangle((370,40,1430,860),outline='black',width=3);label(d,(390,45,1410,135),m['title'],43,True)
 cases=m['cases'];key=m['key']
 ys=[230,405,580,755]
 for y,c in zip(ys,cases):d.ellipse((560,y-58,1240,y+58),outline='black',width=3);label(d,(590,y-55,1210,y+55),c,41)
 mappings={
 'datphong':[('Khách hàng',160,[0,1,2]),('Quản trị viên',1640,[3])],
 'hopdong':[('Quản trị viên',160,[0,3]),('Người thuê',1640,[0,1,2])],
 'thanhtoan':[('Người thuê',160,[0,1]),('Quản trị viên',1640,[2,3])],
 'suco':[('Người thuê',160,[0,1]),('Quản trị viên',1640,[2,3])],
 'thongbao':[('Quản trị viên',160,[0,1,2,3]),('Người thuê',1640,[1])],
 'taikhoan':[('Khách truy cập',160,[0,1]),('Người dùng',1640,[1,2,3])]
 }
 for name,x,indices in mappings.get(key,[(m['actor'],160,list(range(4)))]):
  actor(d,x,420,name)
  for i in indices:d.line((x+40 if x<900 else x-40,420,560 if x<900 else 1240,ys[i]),fill='black',width=2)
 return im
def sequence(b):
 m=b['module'];im=Image.new('RGB',(1800,1040),'white');d=ImageDraw.Draw(im)
 names=['Người thao tác','Màn hình sử dụng','Xử lý yêu cầu','Cơ sở dữ liệu'];xs=[160,650,1135,1620]
 for x,n in zip(xs,names):
  d.rectangle((x-145,35,x+145,130),outline='black',width=3);label(d,(x-140,40,x+140,125),n,38,True)
  for y in range(140,1000,30):d.line((x,y,x,y+14),fill='#777777',width=2)
 # Three calls, an internal check, and a response chain. Labels are source-specific.
 messages=[(0,1,240,m['flow'][0],False),(1,2,385,m['flow'][1],False),(2,2,510,m['flow'][2],False),(2,3,690,m['flow'][3],False),(3,2,820,'Trả dữ liệu hoặc xác nhận',True),(2,1,925,m['flow'][4],True)]
 # Webhook is server-originated, not a browser click.
 if m['key']=='thanhtoan':
  names=['PayOS','Nhận kết quả','Ghi nhận tiền','Cơ sở dữ liệu']
  for x,n in zip(xs,names):d.rectangle((x-145,35,x+145,130),fill='white',outline='black',width=3);label(d,(x-140,40,x+140,125),n,38,True)
 if m['key']=='thongbao':
  names=['Lịch tự động','Gửi nhắc hạn','Kiểm tra nội dung','Cơ sở dữ liệu']
  for x,n in zip(xs,names):d.rectangle((x-145,35,x+145,130),fill='white',outline='black',width=3);label(d,(x-140,40,x+140,125),n,38,True)
 for a,z,y,t,ds in messages:
  if a==z:
   d.line((xs[a],y,xs[a]+110,y,xs[a]+110,y+65,xs[a],y+65),fill='black',width=3);arrow(d,(xs[a]+100,y+65),(xs[a],y+65))
   label(d,(xs[a]+135,y-25,1760,y+90),t,34)
  else:
   arrow(d,(xs[a],y),(xs[z],y),ds)
   label(d,(min(xs[a],xs[z])+15,y-96,max(xs[a],xs[z])-15,y-9),t,36)
 return im
def global_case():
 im=Image.new('RGB',(1800,1390),'white');d=ImageDraw.Draw(im)
 d.rectangle((370,35,1430,1350),outline='black',width=3);label(d,(390,40,1410,125),'HỆ THỐNG QUẢN LÝ PHÒNG TRỌ',43,True)
 cases=['Tìm và xem phòng','Đăng ký và đăng nhập','Gửi yêu cầu thuê','Giấy tờ và ký hợp đồng','Thanh toán và xem hóa đơn','Gửi và theo dõi sự cố','Quản lý chi nhánh và phòng','Duyệt thuê và hợp đồng','Quyết toán và đối soát','Báo cáo và cấu hình']
 ys=[190+i*119 for i in range(10)]
 for c,y in zip(cases,ys):d.ellipse((570,y-43,1230,y+43),outline='black',width=2);label(d,(590,y-40,1210,y+40),c,36)
 for name,x,y,ids in [('Khách truy cập',160,200,[0,1]),('Khách hàng',160,535,[1,2]),('Người thuê',160,1010,[3,4,5]),('Quản trị viên',1640,450,[6,7,8,9]),('PayOS',1640,1020,[4])]:
  actor(d,x,y,name)
  for j in ids:d.line((x+40 if x<900 else x-40,y,570 if x<900 else 1230,ys[j]),fill='black',width=2)
 return im
def architecture():
 im=Image.new('RGB',(1800,930),'white');d=ImageDraw.Draw(im)
 boxes=[(50,90,520,240,'Trình duyệt\nCác nhóm người dùng'),(650,90,1150,240,'Tiếp nhận yêu cầu\nKiểm tra quyền truy cập'),(650,360,1150,510,'Điều phối xử lý\nKiểm tra thông tin'),(650,650,1150,800,'Xử lý nghiệp vụ\nTính tiền và lưu dữ liệu'),(1290,650,1760,800,'Cơ sở dữ liệu\nLưu thông tin liên quan'),(40,650,500,800,'PayOS\nXác nhận thanh toán')]
 for x,y,x2,y2,t in boxes:d.rectangle((x,y,x2,y2),outline='black',width=3);label(d,(x+8,y+8,x2-8,y2-8),t,39)
 for a,b in [((520,165),(650,165)),((900,240),(900,360)),((900,510),(900,650)),((1150,725),(1290,725)),((500,725),(650,725)),((650,440),(285,240))]:arrow(d,a,b)
 label(d,(20,300,550,410),'Trả kết quả lên màn hình',35)
 return im
def erd():
 im=Image.new('RGB',(1800,1140),'white');d=ImageDraw.Draw(im)
 nodes={'houses':(60,70),'rooms':(625,70),'contracts':(1190,70),'users':(60,420),'tenants':(625,420),'invoices':(1190,420),'booking_requests':(60,800),'contract_settlements':(625,800),'payments':(1190,800)}
 lines=[('houses','rooms','1 → N'),('rooms','contracts','1 → N'),('users','tenants','1 → N'),('tenants','contracts','1 → N'),('contracts','invoices','1 → N'),('invoices','payments','1 → N'),('users','booking_requests','1 → N'),('contracts','contract_settlements','1 → 0..1')]
 for a,b,t in lines:
  x,y=nodes[a];x2,y2=nodes[b]
  if a=='contracts' and b=='contract_settlements':
   d.line((1190,160,1145,160,1145,710,865,710,865,800),fill='black',width=3)
   label(d,(975,640,1140,700),t,28);continue
  if a=='tenants' and b=='contracts':aa=(865,420);bb=(1430,250)
  elif y==y2:aa=(x+480,y+90);bb=(x2,y2+90)
  elif x==x2:aa=(x+240,y+180);bb=(x2+240,y2)
  else:aa=(x+480,y+90);bb=(x2+240,y2+180 if y2<y else y2)
  d.line((aa,bb),fill='black',width=3)
  mx=(aa[0]+bb[0])/2;my=(aa[1]+bb[1])/2
  d.rectangle((mx-95,my-30,mx+95,my+30),fill='white');label(d,(mx-140,my-45,mx+140,my+35),t,28)
 fields={'houses':'PK id','rooms':'PK id   FK house_id','contracts':'PK id   FK room_id tenant_id','users':'PK id','tenants':'PK id   FK user_id','invoices':'PK id   FK contract_id','booking_requests':'FK user_id room_id\nFK tenant_id contract_id','contract_settlements':'PK id   UQ FK contract_id','payments':'PK id   FK invoice_id'}
 for n,(x,y) in nodes.items():
  d.rectangle((x,y,x+480,y+180),fill='white',outline='black',width=3);d.line((x,y+70,x+480,y+70),fill='black',width=2)
  label(d,(x+5,y+5,x+475,y+65),n,36,True);label(d,(x+5,y+75,x+475,y+175),fields[n],31)
 label(d,(40,1050,1760,1120),'Quan hệ chính giữa các bảng; xem chi tiết trong phần thiết kế dữ liệu.',32)
 return im

for b in blocks:
 if b['type']!='figure':continue
 kind=b['kind'];im={'global':global_case,'erd':erd,'architecture':architecture}.get(kind,lambda:None)() if kind in ['global','erd','architecture'] else (usecase(b) if kind=='usecase' else sequence(b))
 im.save(ASSET/(b['name']+'.png'))
