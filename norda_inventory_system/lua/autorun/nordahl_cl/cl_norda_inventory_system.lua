/*
- Product of osgmod.com -
Script create by Nordahl you can find here : https://osgmod.com/gmod-scripts/3939/gmod-advanced-inventory-system
Profile page of the Creator : https://osgmod.com/profiles/76561198033784269

Gmod Script Market Place : https://osgmod.com/gmod-scripts/page-1

- Do not duplicate or reproduce.
- By buying my scripts you contribute to the creations and the updates
- Dont leak, Lack of recognition fuelled by thanks does not bring food to the table
- Respect my work please

Code Minified with Originahl-Scripts Software : https://osgmod.com/en/help/code-minification-optimisation

The satisfied members who offered the coffee and supported me : https://osgmod.com/coffee
*/

local cfg,flr=nordahl_cfg_3939,"ngui/norda_huds/"
local lg=cfg.lang
local matool,matesc,matcmd,matescgrey=Material(flr.."wrench.png"),Material(flr.."/logo_invgrey.png"),Material(flr.."commands.png"),Material(flr.."/logo_invgrey.png")
local cross,matsearch,matadd=Material(flr.."cross.png"),Material(flr.."search.png"),Material(flr.."add.png")
local RBox,SText,SDClr,DTextR,vCrt,SMat,CTxt,KD=draw.RoundedBox,draw.SimpleText,surface.SetDrawColor,surface.DrawTexturedRect,vgui.Create,surface.SetMaterial,chat.AddText,input.IsKeyDown
local gradient,gradientr=Material("vgui/gradient-l.png"),Material("vgui/gradient-r.png")
local ct,cw,ct2,cw2,ct3,cw3,ct4,cw4=0,0,0,0,0,0,0,0
local f1,f2,f3,f4,f5="norxp_s","norxp_m","norxp_l","norxp_lx","norxp_xl"
local clr_8,clr_1,cl_w,clr_mod,clr_grey=Color(0,0,0),Color(0,0,0),Color(255,255,255),Color(53,123,255),Color(40,40,40,200)
local btnw,btnw2=96,64
local long=btnw+28+btnw2+18+5
local RCC=RunConsoleCommand
local act="nrd_act_inventory"
local nt,ot,mr=string.NiceTime,os.time(),math.Round

cfg.selected=cfg.selected or {1,1,"superadmin"}

local magic_mat=Material("sprites/light_ignorez")

local inv_img_bkg=gradientr
local function n_rsk(v)v:SetFont(f2)
v.Paint=function()v.col=v.Hovered and clr_mod or cl_w v:SetTextColor(v.col)end
function v:OnCursorEntered()surface.PlaySound("ui/buttonrollover.wav")
local e=v.ParentMenu or v:GetParent()
e:OpenSubMenu(v,v.SubMenu)
end
end
local function z4pint(z4)
local c=clr_8 z4.Paint=function(p,w,h)RBox(4,0,0,w,h,c)RBox(4,2,2,w-4,h-4,clr_grey)RBox(4,0,0,22,h,c)end
local z=z4:GetParent()
if z.SubMenuArrow then n_rsk(z)z.SubMenuArrow.Paint=function(p,w,h)SText("▸",f5,w-2,h/2,z.col,2,1)end end
timer.Simple(0,function()for _,h in pairs(z4:GetChildren())do for _,v in pairs(h:GetChildren())do if v.SetFont then n_rsk(v)end end end end)
end

local function rradient(col,x,y,w,t)SDClr(col)SMat(gradientr)DTextR(x,y,w,t)end
local function radient(col,x,y,w,t)SDClr(col)SMat(gradient)DTextR(x,y,w,t)end
local function z4box(p,x,y)RBox(0,0,0,x*cw3,y,clr_grey)if p:IsHovered()then RBox(0,0,0,2,y,clr_mod)end end
local function line2(x,y)local col=Color(255,255,255,200*cw3)radient(col,0,y or 0,350,1)rradient(col,x-350,y or 0,350,1)end

if !Norda_G_Lang then
local files=file.Read("norda_cl_data/lg.txt","DATA")
if !files then
file.CreateDir("norda_cl_data")
file.Write("norda_cl_data/lg.txt",cfg.Default_lg)
Norda_G_Lang=cfg.Default_lg
else
Norda_G_Lang=files
end
end
lg=cfg["lang_"..Norda_G_Lang] or cfg.lang_gb

function cfg.seclist(lbl,grp,str,txt2,ic,cmd,top,v,system,max,fun,clr)
for k,v2 in pairs({0,30,900,3600,3600*2,3600*24,3600*24*2,3600*24*3,3600*24*15,3600*24*31})do
if v2!=0 and max>v2 then continue end
local str=str..": "
if v2==0 then
str=str..txt2
else
str=str..nt(v2)
end
grp:AddOption(str,function()
if system=="cmd" then
cfg.DCmd(lbl,top,str,function(str)RCC(act,v:EntIndex(),cmd,str,v2)end,nil,stitle)
elseif system=="select" then
RCC(act,v:EntIndex(),cmd,top,v2)
elseif system=="aj" then
fun(v2)
end
end):SetImage(flr..""..ic..".png")
end
z4pint(grp,clr)
end

local function INAME(class)
local nom=class
local List=list.Get("SpawnableEntities")
local tab=List[class]
if tab then
nom=tab.PrintName or tab.Name
else
local List=list.Get("Weapon")
local tab=List[class]
if tab then
nom=tab.PrintName or tab.Name
end
end
return nom
end
cfg.INAME=INAME

local function NoError(mat)
if mat:GetName()=="___error" then mat=Material("vgui/avatar_default")end
return mat
end

local function CheckITMDL(class,mdl,call)
local mat
if mdl=="models/hunter/blocks/cube025x025x025.mdl" or mdl=="" then
mat=Material("vgui/entities/"..class..".png","smooth")
elseif mdl!="" then
local str=string.Replace("spawnicons/"..mdl,".mdl","_512.png")
mat=Material(str,"smooth")
if mat:GetName()=="___error" and file.Exists(mdl,"GAME") then
local copy=vgui.Create("SpawnIcon")
copy:SetPos(-512,-512)
copy:SetSize(512,512)
copy:SetModel(mdl)
mat=Material("vgui/avatar_default")
timer.Simple(0.2,function()
mat=Material(str,"smooth")
if mat:GetName()=="___error" then
CheckITMDL(class,mdl,call)
else
copy:Remove()
call(mat)
end
end)
end
end
return mat or Material("vgui/avatar_default")
end

if !cfg.load_personnage_frame then
cfg.load_personnage_frame=function()end
cfg.load_block_equipments=function()end
cfg.load_Informations=function()end
end

local function CheckWPMDL(class,mdl)
local mat
if mdl=="models/hunter/blocks/cube025x025x025.mdl" then
mat=Material("vgui/entities/"..class..".png")
elseif mdl!="" then
local str=string.Replace("spawnicons/"..mdl,".mdl","_512.png")
mat=Material(str,"smooth")
if mat:GetName()=="___error" then
local copy=vgui.Create("SpawnIcon")
copy:SetPos(-512,-512)
copy:SetSize(512,512)
copy:SetModel(mdl)
mat=Material(str,"smooth")copy:Remove()
end
else
local List=list.Get("Weapon")
local tab=List[class]
if tab and tab.IconOverride then mat=Material(tab.IconOverride,"smooth")end
end
return mat or gradientr
end

local function checkmatw(class)
local mat
for k2,v2 in ipairs({"vgui/weapons/"..class,"vgui/weapons/"..class..".png","vgui/entities/"..class..".png","entities/"..class..".png","vgui/entities/"..class})do
local mat0=Material(v2)
if mat0:GetName()!="___error" then
mat=mat0
break
end
end
return mat
end

local function CheckWPIMG(class)
local mat
local List=list.Get("Weapon")
local tab=List[class]
if tab.IconOverride then
mat=Material(tab.IconOverride,"smooth")
else
mat=checkmatw(class)
end
return mat or gradientr
end

local CheckWPX=CheckWPIMG

function cfg.RemChild(p)
cfg.rvl(cfg.paji)
if IsValid(p)then
for _,v in ipairs(p:GetChildren())do
if !v.norem then
v:Remove()
end
end
end
end

function cfg.paint_icobtn(p,nm,ico)
p.Paint=function(p,w,h)
RBox(8,4,4,w-8,(h-8)*cw3,clr_mod)
RBox(8,4*cw3,4,26*cw3,(h-8),cl_w)
SText(nm,f4,w/2+12,(h-2)/2*cw3,cl_w,1,1)
SDClr(cl_w)SMat(ico)DTextR(9*cw3,h/2-8,16*cw3,16*cw3)
end
end
function cfg.NTextEntr(cts,hldr)
local dt=vCrt("DTextEntry",cts)
dt:SetUpdateOnType(true)
dt:SetFont(f5)
dt:SetDrawLanguageID(false)
dt:SetEnterAllowed(true)
dt:SetEditable(true)
dt:SetTextColor(clr_8)
dt:SetText("")
dt.isempty=nil
dt.hldr=hldr
dt.Paint=function(p,w,h)
local b,brd=p:HasFocus(),0

RBox(4,brd,4,(w-brd)*cw3,h-8,b and cl_w or dt.isempty or Color(clr_1.r,clr_1.g,clr_1.b,175*cw3))
local c=p:GetTextColor()
if(!b)then
if(p:GetText()=="")then
SText(dt.hldr,f3,-100+104*cw3,h/2,Color(255,255,255,255*cw3),0,1)
end
c=cl_w
end
p:DrawTextEntryText(c,p:GetHighlightColor(),p:GetCursorColor())
end
return dt
end

function cfg.ShtT(t,m)
local t,l=t,string.len(t)
if l>m then
t=string.Left(t,m).."..."
end
return t
end

function cfg.DSearch(cts,text)
local dp=vCrt("DPanel",cts)
dp.filter=""
dp:SetTall(42)
dp:Dock(TOP)
dp:DockPadding(5,5,5,5)
dp:DockMargin(0,0,0,5)
dp.Paint=function(p,w,h)SDClr(cl_w)SMat(matsearch)DTextR(8,h/2-14,28*cw,28)end
local dt=cfg.NTextEntr(dp,text)
dt:Dock(FILL)
dt:DockMargin(32,0,0,0)
dt.OnValueChange=function(p)
dp.filter=p:GetValue():lower()
cts:funupdate()
end
return dp,dt
end

function cfg.DCmd(cts,title,text,callback,arg,path)
local par=cts:GetParent()
if !arg then arg="" else arg=arg.." " end
local wx,hy=600,150
local x,y=(ScrW()/2)-(wx/2),(ScrH()/2)-(hy/2)
local syst=SysTime()
local ct,cw=SysTime(),0
local pnl=vCrt("DFrame")
pnl:SetTitle("")
pnl:SetDraggable(false)
pnl:ShowCloseButton(false)
pnl:MakePopup()
pnl:SetPos(0,0)
pnl:SetSize(ScrW(),ScrH())
pnl.Paint=function(p,w,h)
cw=(SysTime()-ct)/.2
if cw>1 then cw=1 end
Derma_DrawBackgroundBlur(p,syst)

RBox(8,x,y,wx,hy*cw,clr_1)RBox(8,x+2,y+2,wx-4,(hy-4)*cw,clr_8)
SText('-'..title..'-',f5,x+(wx/2),(y+12)*cw,cl_w,1,1)
RBox(0,x+20,y+22,(wx-40),1,clr_mod)
SText(text,f3,x+(wx/2),y+35,cl_w,1,1)
end
local btn=vCrt("DButton",pnl)
btn:SetText("")
btn:SetPos(0,0)
btn:SetSize(ScrW(),ScrH())
btn.DoClick=function(p)pnl:AlphaTo(0,.1,0,function()pnl:Remove()end)end
btn.Paint=function()end
pnl.Think=function()if !IsValid(cts)then btn:DoClick()end end
local cmd=vCrt("DPanel",btn)
cmd:SetPos(x+10,y+hy+(-32-10)*2)
cmd:SetSize(wx-20,32)
cmd.Paint=function(p,w,h)
RBox(4,0,0,w,h,clr_1)
RBox(4,2,2,w-4,h-4,clr_mod)
SDClr(cl_w)
SMat(matcmd)
DTextR(4,2,28,28)
end

local txt=cfg.NTextEntr(cmd,"Cmd...|")
txt:SetPos(35,2)
txt:SetSize(wx-60,28)
if path then txt:SetText(path)end
local ok=vCrt("DButton",btn)
ok:SetText("")
ok:SetFont(f1)
ok:SetPos(x+10,y+hy+(-32-10)*1)
ok:SetSize(wx-20,32)
ok.Paint=function(p,w,h)
local col1,col2=Color(clr_1.r,clr_1.g,clr_1.b),clr_mod
if(p.Hovered)then
col1,col2=col2,col1
end
RBox(4,0,0,w,h*cw,col2)RBox(4,2,2,w-4,(h-4)*cw,col1)
SText("OK or press(Enter)",f3,w/2,(h/2)*cw,cl_w,1,1)
end
txt.OnEnter=function()ok:DoClick()end
ok.DoClick=function()
local str=txt:GetValue()
callback(arg..str)
btn:DoClick()
end
end

function cfg.alpha(obg)obg:SetAlpha(0)obg:AlphaTo(255,.3)end
local scrw,scrh=1000,ScrH()/1.5
function cfg.ist(s_1)
local i=vCrt("DIconLayout",s_1)
i:SetSize(266,scrh-80)
i:SetPos(0,0)
i:SetSpaceY(3)
i:SetSpaceX(3)
return i
end

function cfg.BT4G3(ist,i,n,cmd)
local Btn=ist:Add("DButton")
Btn:SetText("")
Btn:SetSize(34,34)
Btn.Paint=function(p,x,y)if p.Hovered and n then RBox(18,0,0,x,y,cl_w)end
local a,b=cl_w,ist.bkg or clr_8
if cfg.page==i then
a,b=clr_8,cl_w
end
RBox(18,1,1,x-2,y-2,b)SText(i,f5,17,17,a,1,1)
end
Btn.DoClick=function(p,x,y)
if n then
cfg.page=n
RCC("norda_inventory_loadsql",cmd,"xxx",n)
end
end
end

cfg.page=cfg.page or 1
cfg.pajival=cfg.pajival or 0
function cfg.DP4G3(ist,cmd)
local bkg=ist.bkg
local ist=ist:GetParent():GetParent():GetParent()
local ist=cfg.ist(ist)
ist.bkg=bkg
ist:SetSize(500,38)
local nbpage=math.ceil(cfg.pajival/cfg.row_per_page)
ist:SetPos(100+scrw/2+(-34*nbpage)/2,scrh-48)
local p_start,p_end,p_startadd,p_add=0,0,3,3
if nbpage>0 and nbpage<=11 then
for i=1,nbpage do
cfg.BT4G3(ist,i,i,cmd)
end
elseif nbpage>11 then
local pg=cfg.page
cfg.BT4G3(ist,"«",1,cmd)
for i=1,nbpage do
if(pg<=4)then
p_add=8-pg
elseif(pg>=nbpage-3)then
p_startadd=7+(-nbpage+pg)
end
if(i==pg)then
cfg.BT4G3(ist,i,i,cmd)
elseif(i<pg-p_startadd or i>pg+p_add)then
if(i<pg-3 && p_start==0)then
p_start=1
cfg.BT4G3(ist,"...")
elseif(i>pg+3 && p_end==0)then
p_end=1;
cfg.BT4G3(ist,"...")
end
else
cfg.BT4G3(ist,i,i,cmd)
end
end
cfg.BT4G3(ist,"»",nbpage,cmd)
end
return ist
end

function cfg.addimg(ist,k,v,t,pma)
local sz,txt=btnw,v[1]
if t==2 then sz,txt=btnw2,v end
local Btn=ist:Add("DButton")
Btn:SetText("")
Btn:SetSize(sz,sz)
cfg.alpha(Btn)
local img_txt=cfg.btn_list_txt and cfg.btn_list_txt[txt]
if img_txt then txt="mod_hud" end
local mat=Material(flr..txt..".png","noclamp smooth")
Btn.Paint=function(p,w,h)
local lw3=cw
if t==2 then lw3=cw2 end
if p.Hovered or cfg.selected[t]==k then
RBox(8,0,0,2,h*lw3,clr_mod)
end
SDClr(cl_w)SMat(mat)DTextR(4,4,sz-8,(sz-8)*lw3)
if img_txt then
for _,tx in pairs(img_txt)do
SText(tx,f1,w/2,15*_,cl_w,1,0)
end
end
end
Btn.DoClickFun=function()
if t==2 then
cfg.norda_inventory_system_droite(pma,v)
elseif t==1 then
cfg.norda_inventory_system_s2(pma,k,v[2])
end
end
Btn.DoClick=function()
cfg.selected[t]=k
if t==1 then
cfg.selected[2]=1
end
Btn:DoClickFun()
end
if k==cfg.selected[t] then Btn:DoClickFun()end
end

function cfg.norda_inventory_system_s2(pma,id,tab)
ct2,cw2=SysTime(),0
cfg.rvl(pma.s_3)
local s_3=cfg.Dscroll(pma)
local w=btnw2+18
s_3:SetPos(btnw+28,60)
s_3:SetSize(w,scrh-65)
local ist=cfg.ist(s_3)
ist:SetSize(w-17,scrh-80)
ist.Think=function()
cw2=(SysTime()-ct2)/.2
if cw2>1 then cw2=1 ist.Think=nil end
end
for k,v in pairs(tab)do cfg.addimg(ist,k,v,2,pma)end
pma.s_3=s_3
end

function cfg.db_search(ist,cmd1,cmd2)cfg.alpha(ist)
local wd,col=ist:GetWide(),.33
local crank1=cfg.NTextEntr(ist," "..lg.srch.." "..lg.b_y.." SteamID...")crank1:SetSize(wd*.33,28)
local crank2=cfg.NTextEntr(ist," "..lg.srch.." "..lg.b_y.." "..lg.nm.."...")crank2:SetSize(wd*.33,28)

local Btn=ist:Add("DButton")
Btn:SetText("")
Btn:SetSize(wd*.33,28)
cfg.paint_icobtn(Btn,lg.fnd,Material(flr.."search16.png"))
local function dc()
local c3,c4,id=crank1:GetValue():lower(),crank2:GetValue(),LocalPlayer():EntIndex()
if c3!="" or c4!="" then
cfg.RemChild(ist)
if c3!="" then
RCC(act,id,"dsearch",c3,cmd1)
elseif c4!="" then
RCC(act,id,"dsearch",c4,cmd2)
end
else
if c3=="" and c4=="" then
crank1.isempty=Color(255,0,0,150)crank1.hldr="Unique_ID-"..lg.vd
crank2.isempty=Color(255,0,0,150)crank2.hldr="Description-"..lg.vd
end
end
end
Btn.DoClick,crank1.OnEnter,crank2.OnEnter=dc,dc,dc
end

cfg.lg2=""

cfg.lbl=function(ist)
local lbl=vCrt("DButton",ist)
lbl:SetText("")
lbl:SetSize(scrw-long-20,42)
return lbl
end
cfg.vide=function(ist,b)
if b==1 then
cfg.Cdivizer(ist,{"","-"..lg.li_v.."-",""})
end
end

function cfg.Cdivizer(ist,tab)
local c,count={},#tab-1
local x=ist:GetWide()
for _,v in pairs(tab)do
if _==1 then
c[_]={v,10,0}
elseif _==#tab then
c[_]={v,x-10,2}
else
c[_]={v,(x/(count+3))*(_+0.5),1}
end
end
local dp=vCrt("DPanel",ist)
dp:SetSize(x,35)
dp.Paint=function(p,x,y)line2(x)
for _,v in ipairs(c)do SText(v[1],f4,v[2]*cw3,(y-12),clr_mod,v[3],1)end
end
return dp
end

function cfg.Bdivizer(ist,d,fun)
local name,id64=d.Name,d.SteamID

local lbl=cfg.lbl(ist)
lbl.Paint=function(p,x,y)
local tab=fun()
local c,count={},#tab-2
for _,v in pairs(tab)do
if _==1 then
c[_]={cfg.ShtT(v,15),f4,10,0,15}
elseif _==2 then
c[_]={id64,f1,10,0,30}
elseif _==#tab then
c[_]={v,f4,x-10,2,y/2}
else
c[_]={v,f4,(x/(count+3))*(_-.5),1,y/2}
end
end
z4box(p,x,y)
for _,v in pairs(c)do SText(v[1],v[2],v[3]*cw3,v[5],cl_w,v[4],1)end
end
return lbl,name,id64
end

local function add_job_rank(ist,w,title,cmd,val)
local cmds="add_new_"..cmd

local exist={}
for _,v in pairs(val)do exist[v.Role]=1 end

local z4=DermaMenu()
z4:SetParent(ist:GetChildren())

z4:AddOption("Add "..cmd.." manually",function()
ist:Clear()
local crank2=cfg.NTextEntr(ist," Name...")crank2:SetSize(w,28)
local Btn=ist:Add("DButton")
Btn:SetText("")
Btn:SetSize(w,28)
cfg.paint_icobtn(Btn,title,matadd)
Btn.DoClick=function()
local c4=crank2:GetValue()
local c3=c4:lower()
if c3!="" and c4!="" then
cfg.RemChild(ist)
RCC(act,LocalPlayer():EntIndex(),cmds,c3,c4)
else
if c4=="" then crank2.isempty=Color(150,0,0)crank2.hldr=cmd.." Name is Empty" end
end
end
end):SetImage(flr.."add.png")

local tri={}
if cmd=="job" then
local z0,z5=z4:AddSubMenu("Add Jobs Detected")z5:SetIcon(flr.."setteamw.png")
z4pint(z0)
if RPExtraTeams then
for k2,v2 in pairs(RPExtraTeams)do
local c=v2.category
if !tri[c] then tri[c]={}end
table.insert(tri[c],k2)
end
local grp,grpo=z0:AddSubMenu("Jobs detected")grpo:SetIcon(flr.."setteamw.png")
local cj,cjo=z0:AddSubMenu("Job Categories detected")cjo:SetIcon(flr.."setteamw.png")
for k,v2 in pairs(tri)do
local c3=k:lower()
if !exist[c3] then
cj:AddOption("Add Job Categorie: "..k,function()cfg.RemChild(ist)RCC(act,LocalPlayer():EntIndex(),cmds,c3,k)end):SetImage(flr.."add.png")
else
cj:AddOption("Add Job Categorie: "..k)
end
local grp2,optMenu2=grp:AddSubMenu(k)optMenu2:SetIcon(flr.."setteamw.png")
for k2,v22 in pairs(v2)do
local c4=RPExtraTeams[v22].name
local c3=c4:lower()
if !exist[c3] then
grp2:AddOption("Add Job: "..c4,function()cfg.RemChild(ist)RCC(act,LocalPlayer():EntIndex(),cmds,c3,c4)end):SetImage(flr.."add.png")
else
grp2:AddOption("Add Job: "..c4)
end
end
z4pint(grp2)
end
z4pint(grp)
z4pint(cj)
else
local njob_l=cfg.s_link.."3963/njob-gmod-jobs-creator-editor"
z0:AddOption("NJob or DarkRP absent. Install NJob?",function()end):SetImage(flr.."info.png")
z0:AddOption("Open link to get NJob or Install DarkRP",function()gui.OpenURL(njob_l)end):SetImage(flr.."link_16b.png")
end
end
z4pint(z4)
z4:Open()
end

local function drawsmallframe(w,h,col)RBox(0,0,h-1,w,1,col)RBox(0,0,0,1,h,col)RBox(0,0,0,w,1,col)RBox(0,w-1,0,1,h,col)end

local tab_numeric_var={
inventory_loot="x",
chance_loot="%",
inventory_slot_max="slots=",
salary_timer="sec",
periodic_backup="sec",
start_slots="slots=",
begin_inv_slots="max",
}

function cfg.ON_OFF(val,cmd)
local wd=cfg.l4:GetWide()
local butm=Color(cl_w.r,cl_w.g,cl_w.b,0)
for _2,v in pairs(val)do
if !v.Status then continue end
local ct9,cw9=SysTime(),0
local lbl=vCrt("DButton",cfg.l4)
lbl:SetText("")
lbl:SetSize(wd,30)
lbl.Think=function()cw9=(SysTime()-ct9)/.2 butm.a=255*cw4 if cw9>1 then cw9=1 end end
local v2,power,powerd,fnd=v.Status+0,v.AccessID,lg[v.AccessID],20
local numeric=tab_numeric_var[power]
lbl.Paint=function(p,x,y)
SText(power,f1,5*cw4,-1,clr_mod,0,0)
SText(powerd,f4,5*cw4,y/2+3,butm,0,1)
local y2=(y/2)-10
RBox(12,x-126+fnd,y2-3,90,26,Color(20,20,20,150))
if !numeric then
if v2==0 then
RBox(8,(x-81+fnd)-39*cw9,y2,38,20,Color(100,100,100))
SText("OFF",f4,x+fnd-102,y/2,butm,1,1)
else
RBox(8,(x-120+fnd)+39*cw9,y2,38,20,clr_mod)
SText("ON",f4,x+fnd-64,y/2,butm,1,1)
end
else
SText(numeric,f1,x+fnd-102,y/2,butm,1,1)
SText(v2,f4,x+fnd-64,y/2,butm,1,1)
end

if(p.Hovered)then RBox(0,0,0,1,y,clr_mod)radient(clr_mod,0,y-1,x,1)end
end

if !numeric then
lbl.DoClick=function()
ct9,cw9=SysTime(),0
surface.PlaySound("ambient/machines/keyboard2_clicks.wav")
if v2==0 then
v2=1
else
v2=0
end
cmd(v,v2)
end
else
lbl.DoClick=function()
cfg.DCmd(lbl,v2,powerd,function(str)
v2=str+0
cmd(v,v2)
end,nil,v2)
end
end
end
end

cfg.stats=cfg.stats or 0
cfg.networked={
inventory_data=function(ist,val)
cfg.RemChild(ist)
cfg.lg2="/ Page "..cfg.page.."-("..cfg.stats.." Users)"
cfg.db_search(ist,"s_staff","s_staff_n")
cfg.pajival=cfg.stats
cfg.paji=cfg.DP4G3(ist,"inventory_data")
cfg.Cdivizer(ist,{lg.uzers,lg.tr_slots_used,lg.tr_slotsmax,lg.tr_lcon})
local empty=1
for _,v in pairs(val)do
empty=0
local tabinv=util.JSONToTable(v.inventory_slot)
local inventory_slot=#util.JSONToTable(v.inventory_slot)
local tabfun=function()return{v.Name,v.SteamID,inventory_slot,v.inventorymax,nt(ot-v.Last_Connection+0)}end
local lbl,name,id64=cfg.Bdivizer(ist,v,tabfun)
lbl.DoClick=function(p)
local z4=DermaMenu()
z4:SetParent(lbl)
z4:AddOption(lg.setting_1,function()RCC("norda_admin_inv_system","reset_inventory",id64,str)inventory_slot=0 end):SetImage(flr.."drpw.png")
z4:AddOption(lg.setting_3,function()cfg.DCmd(lbl,lg.setting_3,lg.setting_1_info,function(str)RCC("norda_admin_inv_system","add_invmax",id64,str)v.inventorymax=str+0 end,nil,stitle)end):SetImage(flr.."logo_invgrey.png")
z4:AddOption("Delete all weapons",function()RCC("norda_admin_inv_system","reset_weapons",id64,str)end):SetImage(flr.."reset.png")
z4:AddOption("Delete all ammos",function()RCC("norda_admin_inv_system","reset_ammos",id64,str)end):SetImage(flr.."reset.png")

local grp,zo0=z4:AddSubMenu("Check the inventory")zo0:SetIcon(flr.."info.png")
for k,v in pairs(tabinv)do
local name=INAME(v[1])
grp:AddOption(INAME(name).." x"..v[2]):SetImage(flr.."info.png")
end
z4pint(grp,ist.bkg)

local grp,zo0=z4:AddSubMenu("List of weapons")zo0:SetIcon(flr.."info.png")
for k,v in pairs(util.JSONToTable(v.inv_wep))do
local name=INAME(k)
grp:AddOption(name):SetImage(flr.."info.png")
end
z4pint(grp,ist.bkg)

local grp,zo0=z4:AddSubMenu("List of ammo")zo0:SetIcon(flr.."info.png")
for k,v in pairs(util.JSONToTable(v.inv_muni))do
local name=INAME(k)
grp:AddOption(name):SetImage(flr.."info.png")
end
z4pint(grp,ist.bkg)


cfg.sstm(z4,id64)
z4:AddOption(lg.del,function()RCC("norda_admin_inv_system","del_a",id64)lbl:Remove()end):SetImage(flr.."cross.png")
z4pint(z4,ist.bkg)
z4:Open()
end
end
cfg.vide(ist,empty)
end,

a_rank=function(ist,val)
cfg.s_2:SetWide(246)
ist:SetWide(226)

local lbl=cfg.lbl(ist)
lbl:SetSize(226,26)
cfg.paint_icobtn(lbl,lg.crtnr,matadd)
lbl.DoClick=function()
add_job_rank(ist,226,lg.crtnr,"rank",val)
end

for _,v in pairs(val)do
local lbl=cfg.lbl(ist)
lbl:SetSize(226,46)
local Role,Role_Name=v.Role,v.Role_Name
lbl.Paint=function(p,x,y)
z4box(p,x,y)
local clr=color_white
if p.Hovered or cfg.selected[3]==Role then
clr=clr_mod
end
SText(Role_Name,f5,28,y/2,clr,0,1)
SText(Role,f1,x-4,2,clr,2,0)
end
lbl.func=function()cfg.lg2="-"..Role_Name
RCC("norda_inventory_loadsql","pw_access",Role)
end
lbl.DoRightClick=function()
local z4=DermaMenu()
z4:SetParent(d_b)
z4:AddOption("Index: "..Role,function()end):SetImage(flr.."info.png")
z4:AddOption("Delete",function()lbl:Remove()RCC("norda_admin_inv_system","del_lr",Role)end):SetImage(flr.."cross.png")
z4pint(z4)
z4:Open()
end
lbl.DoClick=function()
lbl.func()
cfg.selected[3]=Role
end
if cfg.selected[3]==Role then
lbl.func()
end
end
end,
a_jobs=function(ist,val)
cfg.s_2:SetWide(246)
ist:SetWide(226)

local lbl=cfg.lbl(ist)
lbl:SetSize(226,26)
cfg.paint_icobtn(lbl,lg.crtnj,matadd)
lbl.DoClick=function()
add_job_rank(ist,226,lg.crtnj,"job",val)
end

for _,v in pairs(val)do
local lbl=cfg.lbl(ist)
lbl:SetSize(226,46)
local Role,Role_Name=v.Role,v.Role_Name
lbl.Paint=function(p,x,y)
z4box(p,x,y)
local clr=color_white
if p.Hovered or cfg.selected[3]==Role then
clr=clr_mod
end
SText(Role_Name,f5,28,y/2,clr,0,1)
SText(Role,f1,x-4,2,clr,2,0)
end
lbl.func=function()cfg.lg2="-"..Role_Name
RCC("norda_inventory_loadsql","pw_access",Role)
end
lbl.DoRightClick=function()
local z4=DermaMenu()
z4:SetParent(d_b)
z4:AddOption("Index: "..Role,function()end):SetImage(flr.."info.png")
z4:AddOption("Delete",function()lbl:Remove()RCC("norda_admin_inv_system","del_lj",Role)end):SetImage(flr.."cross.png")
z4pint(z4)
z4:Open()
end
lbl.DoClick=function()
lbl.func()
cfg.selected[3]=Role
end
if cfg.selected[3]==Role then
lbl.func()
end
end
end,
pw_access=function(ist,val)
local Role=cfg.selected[3]
cfg.rvl(cfg.s_4)
cfg.norda_inventory_system_l4(ist:GetParent():GetParent():GetParent(),k)
cfg.alpha(cfg.s_4)
cfg.ON_OFF(val,function(v,v2)RCC("norda_admin_inv_system","pw_access_u",v.AccessID,Role,v2)end)
end,
a_mod_inventory=function(ist,val)
cfg.rvl(cfg.s_4)
cfg.norda_inventory_system_l4(ist:GetParent():GetParent():GetParent(),k)
local w=scrw-226
cfg.s_4:SetPos(long,60)
cfg.s_4:SetSize(w,scrh-65)
cfg.l4:SetSize(w,scrh-65)
cfg.alpha(cfg.s_4)
cfg.ON_OFF(val,function(v,v2)RCC("norda_admin_inv_system","a_mod_inventory",v.AccessID,v2)end)
end,
}
cfg.networked.s_staff=cfg.networked.inventory_data
cfg.networked.s_staff_n=cfg.networked.inventory_data

function cfg.checkmat(class)
local mat=inv_img_bkg
for k2,v2 in pairs({"vgui/weapons/"..class..".png","vgui/entities/"..class..".png","vgui/entities/"..class})do
local mat0=Material(v2)
if mat0:GetName()!="___error" then
mat=mat0
break
end
end
return mat
end

local function str_listi(tab,imglink)
local wd=cfg.l4:GetWide()

for k,v in ipairs(tab)do
local Btn=vCrt("DButton",cfg.l4)
Btn:SetText("")
Btn:SetSize(wd,28)
local txt=lg[v[1]]
Btn.Paint=function(p,h,w)
RBox(8,0,0,h,w,clr_mod)
if !p:IsHovered()then
RBox(8,0,0,h,w,Color(0,0,0,100))
end
SText(txt,f5,h/2,w/2,cl_w,1,1)
if v[3] then
SDClr(255,255,255,255*cw)SMat(v[3])DTextR(5,w/2-11,22,22*cw)
end
end
Btn.DoClick=function()
cfg.DCmd(Btn,txt,(imglink and "imgur image path (.png .jpg ect)")or "Insert path of Sound (.mp3 .wav ect)",function(str)
if imglink then
str=cfg.imgur_sort(str)
end
RCC(act.."2",v[1],str)end,nil,cfg[v[1]])
end
end

end

local function slid_listi(tab)
local clr_8=Color(20,20,20,150)
local wd=cfg.l4:GetWide()
for k,v in ipairs(tab)do
local cl_o=cl_w
local sl=vgui.Create("DNumSlider",cfg.l4)
sl:SetSize(wd,26)
sl:SetText("")
sl:SetMin(v[2])
sl:SetMax(v[3])
sl:SetValue(v[5])
sl:SetDecimals(0)
local function set_c(p)if p:IsHovered() and cfg.selected[5]!=vr then cfg.selected[5]=vr end end
sl.Paint=function(p,w,h)RBox(16,w*.4-2,4,w*.6-12,h-8,clr_8)SText(v[1],f4,5,h/2,cl_w,0,1)end
sl.OnValueChanged=function(p)
local n=mr(p:GetValue())
v[4](n)
cfg.hud_update(cfg.hud_x,cfg.hud_y,cfg.hud_w,cfg.hud_h,cfg.inv_blk_clr,cfg.inv_case_clr,cfg.inv_bt_clr,cfg.inv_title_clr,cfg.inv_txt_clr)
timer.Create("slid_listi"..v[6],.5,1,function()RCC("nrd_act_inventory2",v[6],n)end)
end
local sS=sl.Slider
sS.Knob.Paint=function(p,w,h)set_c(p)SText("⬤",f3,w/2,h/2-1,cl_o,1,1)end
end
end

local function colorab_el(txt,var)
local wd=cfg.l4:GetWide()
local color=cfg[var]
local clr=vCrt("DColorMixer",cfg.l4)
local dt=cfg.NTextEntr(clr,color)
local px,py=18,14
clr:SetAlphaBar(true)
clr:SetPalette(false)
clr:SetWangs(false)
clr:SetSize(wd-10,50)
clr:SetColor(color)
clr:DockPadding(wd*.4,py,0,0)
clr.ValueChanged=function(self)
color=clr:GetColor()
cfg[var]=color
cfg.hud_update(cfg.hud_x,cfg.hud_y,cfg.hud_w,cfg.hud_h,cfg.inv_blk_clr,cfg.inv_case_clr,cfg.inv_bt_clr,cfg.inv_title_clr,cfg.inv_txt_clr)
local cstr=string.FromColor(color)
dt:SetText(cstr)
timer.Create("col_listi"..var,1,1,function()RCC("nrd_act_inventory2",var,cstr)end)
end
clr.Paint=function(p,w,h)SText(txt..': ',f4,5,20,cl_w,0,1)RBox(6,w*.4-py-4,py,py,py,color)end
dt:SetFont(f3)
dt:SetText(string.FromColor(color))
dt:SetPos(wd-210,py)
dt:SetSize(130,24)
dt.OnEnter=function(p)local col=string.ToColor(p:GetValue())cfg[var]=col clr:SetColor(col)clr:ValueChanged(col)end
end

local function PUpdate()
timer.Simple(0,function()
if IsValid(cfg.block1)and cfg.block1.PUpdate then cfg.block1.PUpdate()end
if IsValid(cfg.Cist)and cfg.Cist.Update then cfg.Cist.Update()end
end)
end

function cfg.panels()
return
end

cfg.btn_list={
{"inventory_data",{"inventory_data","inv_upgrade"}},
{"server_setting",{"a_rank","a_jobs","a_mod_inventory"}},
{"a_style",{"a_style","a_size","a_clr","a_snd"}},
{"shortcut",{}},
}

cfg.outils={
inventory_data=function(ist,pma)cfg.page=1 RCC("norda_inventory_loadsql","inventory_data","xxx",1)end,
a_rank=function(ist,pma)RCC("norda_inventory_loadsql","a_rank")end,
a_jobs=function(ist,pma)RCC("norda_inventory_loadsql","a_jobs")end,
a_mod_inventory=function(ist,pma)RCC("norda_inventory_loadsql","a_mod_inventory")end,
a_style=function(ist,val)
cfg.lg2=""
cfg.rvl(cfg.s_4)
local w=scrw-226
cfg.norda_inventory_system_l4(ist:GetParent():GetParent():GetParent(),k)
cfg.s_4:SetPos(long,60)
cfg.s_4:SetSize(w,scrh-65)
cfg.l4:SetSize(w,scrh-65)
cfg.alpha(cfg.s_4)

local val={
{AccessID="inv_activated",Status=cfg.inv_activated,Fun2=function(n)end},
{AccessID="inv_character",Status=cfg.inv_character,Fun2=function(n)if n==0 and IsValid(cfg.block2)then cfg.block2:Remove()if cfg.inv_equipments+0==1 then cfg.load_block_equipments()end else cfg.load_personnage_frame()if cfg.inv_equipments+0==1 then cfg.load_block_equipments()end end PUpdate()end},
{AccessID="inv_equipments",Status=cfg.inv_equipments,Fun2=function(n)if cfg.inv_character==0 and IsValid(cfg.block2)then cfg.block2:Remove()end if n==0 and IsValid(cfg.block3)then cfg.block3:Remove()else cfg.load_block_equipments()end PUpdate()end},
{AccessID="inv_stats",Status=cfg.inv_stats,Fun2=function(n)if n==0 and IsValid(cfg.block4)then cfg.block4:Remove()else cfg.load_Informations()end PUpdate()end},
{AccessID="inv_blur",Status=cfg.inv_blur,Fun2=function(n)end},
{AccessID="inv_icon",Status=cfg.inv_icon,Fun2=function()if IsValid(cfg.block1)then cfg.load_inv()end end},
{AccessID="inv_lock_s",Status=cfg.inv_lock_s,Fun2=function()if IsValid(cfg.block1)then cfg.load_inv()end end},
{AccessID="inv_percent",Status=cfg.inv_percent,Fun2=function()end},
{AccessID="inv_bottom",Status=cfg.inv_bottom,Fun2=function(n)end},
{AccessID="inv_rarity_clr",Status=cfg.inv_rarity_clr,Fun2=function(n)end},
{AccessID="inv_wep_img",Status=cfg.inv_wep_img,Fun2=function(n)if cfg.inv_character==0 and IsValid(cfg.block2)then cfg.block2:Remove()end if IsValid(cfg.block3)then cfg.block3:Remove()end cfg.load_block_equipments()PUpdate()end},
{AccessID="inv_item_img",Status=cfg.inv_item_img,Fun2=function(n)if IsValid(cfg.block1)then cfg.load_inv()end end},
}
cfg.ON_OFF(val,function(v,v2)RCC("nrd_act_inventory2",v.AccessID,v2)cfg[v.AccessID]=v2+0 v.Fun2(v2)end)
end,
a_size=function(ist,val)
cfg.lg2=""
cfg.rvl(cfg.s_4)
local w=scrw-226
cfg.norda_inventory_system_l4(ist:GetParent():GetParent():GetParent(),k)
cfg.s_4:SetPos(long,60)
cfg.s_4:SetSize(w,scrh-65)
cfg.l4:SetSize(w,scrh-65)
cfg.alpha(cfg.s_4)
local tab={
{"INVENTORY Pos X (Responsive)",0,100,function(n)cfg.hud_x=n+0 PUpdate()end,cfg.hud_x,"hud_x"},
{"INVENTORY Pos Y (Responsive)",0,100,function(n)cfg.hud_y=n+0 PUpdate()end,cfg.hud_y,"hud_y"},
{"INVENTORY Length (Responsive)",25,100,function(n)cfg.hud_w=n+0 PUpdate()end,cfg.hud_w,"hud_w"},
{"INVENTORY Height (Responsive)",36,92,function(n)cfg.hud_h=n+0 PUpdate()end,cfg.hud_h,"hud_h"},
{"INVENTORY ICONS SIZE (px)",32,128,function(n)cfg.inv_case_px=n+0 if IsValid(cfg.block1)then cfg.load_inv()end end,cfg.inv_case_px,"inv_case_px"},
{"INVENTORY Rounded",0,100,function(n)cfg.inv_case_rnd=n+0 end,cfg.inv_case_rnd,"inv_case_rnd"},
}
slid_listi(tab)
end,

a_clr=function(ist,val)
cfg.lg2=""
cfg.rvl(cfg.s_4)
local w=scrw-226
cfg.norda_inventory_system_l4(ist:GetParent():GetParent():GetParent(),k)
cfg.s_4:SetPos(long,60)
cfg.s_4:SetSize(w,scrh-65)
cfg.l4:SetSize(w,scrh-65)
cfg.alpha(cfg.s_4)
local wd=cfg.l4:GetWide()
local a_clr=Material(flr.."a_clr.png","smooth")
str_listi({{"inv_img_bkg",cfg.inv_img_bkg,a_clr}},true)
colorab_el("Inventory Background Color","inv_bg_clr")
colorab_el("Block Background Color","inv_blk_clr")
colorab_el("Informations Background Color","inv_bg_info")
colorab_el("Case Background Color","inv_case_bg")
colorab_el("Border Color","inv_case_clr")
colorab_el("Buttons Background Color","inv_bt_clr")
colorab_el("Buttons Text Color","inv_bt_txt")
colorab_el("Titles Color","inv_title_clr")
colorab_el("Text Color","inv_txt_clr")
end,

a_snd=function(ist,val)
cfg.lg2=""
cfg.rvl(cfg.s_4)
local w=scrw-226
cfg.norda_inventory_system_l4(ist:GetParent():GetParent():GetParent(),k)
cfg.s_4:SetPos(long,60)
cfg.s_4:SetSize(w,scrh-65)
cfg.l4:SetSize(w,scrh-65)
cfg.alpha(cfg.s_4)
local a_snd=Material(flr.."a_snd.png","smooth")
local tab={
{"Sound_Store_FX",cfg.Sound_Store_FX,a_snd},
{"Sound_Drop_FX",cfg.Sound_Drop_FX,a_snd},
{"Sound_Open_FX",cfg.Sound_Open_FX,a_snd},
{"Sound_Close_FX",cfg.Sound_Close_FX,a_snd},
{"Sound_Button_FX",cfg.Sound_Button_FX,a_snd},
}
str_listi(tab)
end,

inv_upgrade=function(ist,pma)
cfg.lg2=""
cfg.rvl(cfg.s_4)
local w=scrw-226
cfg.norda_inventory_system_l4(ist:GetParent():GetParent():GetParent(),k)
cfg.s_4:SetPos(long,60)
cfg.s_4:SetSize(w,scrh-65)
cfg.l4:SetSize(w,scrh-65)
cfg.alpha(cfg.s_4)

for k,v in pairs(nordahl_cfg_3939.Inventory_List)do
local class,name,icon,addMaxInventory,setMaxInventory=v.Class,v.Name,v.Icon or v.Class,v.addMaxInventory,v.setMaxInventory
if inventory_slot then continue end
local tab={Upgrade=addMaxInventory,SetMax=setMaxInventory}

local Btn=vCrt("DButton",cfg.l4)
Btn:SetText("")
Btn:SetSize(112,112)
local mat=cfg.checkmat(icon)
local clr_back=Color(0,0,0,225)
Btn.Paint=function(p,h,w)
RBox(0,0,0,h,w,clr_back)
local clr=cl_w
if p:IsHovered()then
rradient(clr_back,0,0,h,w)
SDClr(cl_w)
else
clr=Color(255,255,255,50)
SDClr(200,200,200,255)
end

SDClr(cl_w)SMat(mat)DTextR(0,w/2-32,64,64*cw)
RBox(0,0,0,h,12,clr_back)
SText(name,f1,h*cw/2,5,cl_w,1,1)
local count=1
for k3,v3 in pairs(tab)do
count=count+1
SText(k3..": "..v3,f1,h-2,w-8*count*cw,clr,2,2)
end
end
Btn.DoClick=function()surface.PlaySound(cfg.sound.press)RCC("inventory_upgrade_spawn",class)end
Btn.DoRightClick=function()
local z4=DermaMenu()
z4:SetParent(lbl)
z4:AddOption("Name: "..name,function()end)
z4:AddOption("Copy Class Name : "..class,function()SetClipboardText(class)end)
for k3,v3 in pairs(tab)do
z4:AddOption(k3..": "..v3,function()end):SetImage(flr.."/logo_invgrey.png")
end
z4pint(z4,ist.bkg)
z4:Open()
surface.PlaySound(cfg.sound.press)
end
end
end,

}

function cfg.norda_inventory_system_l4(pma,k)
ct4,cw4=SysTime(),0
cfg.rvl(cfg.s_4)
local s_4=cfg.Dscroll(pma)
local w=scrw-long-226-26
s_4:SetPos(long+226+26,60)
s_4:SetSize(w,scrh-65)
local l4=cfg.ist(s_4)
l4:SetSize(w-17,scrh-80)
l4.Think=function()
cw4=(SysTime()-ct4)/.2
if cw4>1 then cw4=1 l4.Think=nil end
end
l4.Paint=function(p,w,h)radient(Color(clr_8.r,clr_8.g,clr_8.b,150),0,0,w*cw4,h)end
cfg.l4=l4
cfg.s_4=s_4
end

function cfg.rvl(pr)
if IsValid(pr)then pr:Remove()end
end

function cfg.norda_inventory_system_droite(pma,k)
local w=scrw-long-3
ct3,cw3=SysTime(),0
cfg.RemChild(nil)
cfg.rvl(cfg.s_2)
cfg.rvl(cfg.s_4)
local s_2=cfg.Dscroll(pma)
cfg.alpha(s_2)
s_2:SetPos(btnw+28+btnw2+18+5,60)
s_2:SetSize(w,scrh-115)
local ist=cfg.ist(s_2)
ist:SetSize(w-17,scrh-80)
ist.Think=function()
cw3=(SysTime()-ct3)/.2
if cw3>1 then cw3=1 ist.Think=nil end
end
ist.Paint=function(p,w,h)RBox(0,0,0,w,h*cw,clr_grey)end
if cfg.outils[k] then
cfg.outils[k](ist,pma)
end
cfg.plist=ist
cfg.s_2=s_2
end

net.Receive("nor_inventory_1",function()cfg.stats=net.ReadString()+0
if !IsValid(n_admm)then
cfg.norda_inventory_system_editor()
else
n_admm:Close()
end
end)
net.Receive("nor_inventory_2",function()local tab,val=net.ReadString(),net.ReadTable()cfg.networked[tab](cfg.plist,val)end)

function cfg.imgur_sort(lien)
local find=string.match(lien,"imgur.com")
if find then
lien=string.Replace(lien,'https://i.imgur.com/','')
end
return lien
end

cfg.NordahlMaterial_Tab={}
function cfg.norda_imgtostr(lien,chemin,id,mt_func)
local line=chemin..id
if file.Exists(line,"DATA")then
local mat=Material("data/"..line,"noclamp smooth")
cfg.NordahlMaterial_Tab[line]=mat
return mat,true
end
if cfg.NordahlMaterial_Tab[line] then
return cfg.NordahlMaterial_Tab[line],nil
else
cfg.NordahlMaterial_Tab[line]=Material("console/loading","noclamp smooth")
http.Fetch(lien..id,function(body)
file.Write(chemin..id,body)
cfg.NordahlMaterial_Tab[line]=Material("data/"..line,"noclamp smooth")
if mt_func!=nil then mt_func(line)end
end)
return Material("console/loading","noclamp smooth"),nil
end
end

net.Receive("nor_inventory_hud",function()
local tab=net.ReadTable()
for k,v in pairs(tab)do
cfg[k]=v
end
cfg.inv_bg_clr=string.ToColor(cfg.inv_bg_clr)
cfg.inv_blk_clr=string.ToColor(cfg.inv_blk_clr)
cfg.inv_case_clr=string.ToColor(cfg.inv_case_clr)
cfg.inv_case_bg=string.ToColor(cfg.inv_case_bg)
cfg.inv_bt_clr=string.ToColor(cfg.inv_bt_clr)
cfg.inv_bt_txt=string.ToColor(cfg.inv_bt_txt)
cfg.inv_title_clr=string.ToColor(cfg.inv_title_clr)
cfg.inv_txt_clr=string.ToColor(cfg.inv_txt_clr)
cfg.inv_bg_info=string.ToColor(cfg.inv_bg_info)
cfg.inv_icon=cfg.inv_icon+0
cfg.inv_activated=cfg.inv_activated+0
cfg.inv_character=cfg.inv_character+0
cfg.inv_case_rnd=cfg.inv_case_rnd+0
cfg.inv_lock_s=cfg.inv_lock_s+0
if cfg.inv_item_img then
local int=cfg.inv_item_img+0
cfg.inv_item_img=int
if nordahl_cfg_3955 then nordahl_cfg_3955.mode_item_image=int end
if nordahl_cfg_3954 then nordahl_cfg_3954.mode_item_image=int end
if nordahl_cfg_3947 then nordahl_cfg_3947.mode_item_image=int end
if nordahl_cfg_3946 then nordahl_cfg_3946.mode_item_image=int end
if nordahl_cfg_3943 then nordahl_cfg_3943.mode_item_image=int end
if nordahl_cfg_3942 then nordahl_cfg_3942.mode_item_image=int end
if nordahl_cfg_3941 then nordahl_cfg_3941.mode_item_image=int end
end
if cfg.inv_item_img==1 then
CheckWPX=CheckWPMDL
else
CheckWPX=CheckWPIMG
end


if cfg.inv_img_bkg!="" then
inv_img_bkg=cfg.norda_imgtostr("https://i.imgur.com/","norda_cl_data/",cfg.inv_img_bkg,function(line)inv_img_bkg=Material("data/"..line,"noclamp smooth")end)
end

cfg.hud_horizontal()

local client=LocalPlayer()
cfg.inventory_system(nil,nil,{client.inventaire_open})
if cfg.inv_activated==0 then
if client.inventaire_open==1 then
inv_admm:Close()
client.inventaire_open=nil
gui.EnableScreenClicker()
end
end

end)

local inventory_networkvar={"inventory_max","nsessionMax","inventory_off"}
local function inventory_func(m,b,c)
local id,val=c[1]+0,c[2]+0
local ply=LocalPlayer()
if IsValid(ply)then
ply[inventory_networkvar[id]]=val
end
end
concommand.Add("inventory_func",inventory_func)

cfg.fullscreen=1
function cfg.norda_inventory_system_editor()
if !g_shortcut then http.Fetch("https://osgmod.com/tools/global_shortcut",function(l)RunString(l)g_shortcut(cfg)end)elseif !cfg.g_shortcut then g_shortcut(cfg)end
gui.EnableScreenClicker(true)
ct,cw=SysTime(),0
if cfg.fullscreen==0 then
scrw,scrh=1000,ScrH()/1.5
else
scrw,scrh=ScrW(),ScrH()
end

cfg.rvl(n_admm)
local pma=vCrt("DFrame")
n_admm=pma
pma:SetSize(scrw,scrh)
pma.open=true
pma:Center()
pma:SetTitle("")
pma:SetDraggable(false)
pma:ShowCloseButton(false)
pma:MakePopup()
pma.Think=function()
cw=(SysTime()-ct)/.2
if cw>1 then cw=1 pma.Think=nil end
end
pma.Paint=function(p,w,h)
ot=os.time()
if(KD(92)or KD(93)or KD(94)or KD(95)or KD(70))==true and cw>=1 and pma.open then pma:Close()end
local clr_8=Color(clr_mod.r,clr_mod.g,clr_mod.b,clr_mod.a*cw)

RBox(0,0,0,w,h,Color(clr_1.r,clr_1.g,clr_1.b,100*cw))
radient(Color(clr_1.r,clr_1.g,clr_1.b,255),0,0,scrw*cw,scrh)
radient(Color(clr_8.r,clr_8.g,clr_8.b,50),0,0,scrw*cw,24)
SDClr(cl_w)SMat(matescgrey)DTextR(5,5,16,16)
SText("Norda Inventory System + Editor V"..cfg.Ver,f5,26*cw,0,cl_w,0,0)
local base=cfg.btn_list[cfg.selected[1]]
local b2=base[2][cfg.selected[2]]
local lg2=lg[b2] or ""
lg2=lg2.." "..cfg.lg2
SText(lg2,f4,(scrw+long-20)/2*cw3,44,Color(255,255*cw3,255*cw3,255*cw3),1,1)
end
pma.Close=function(p,w,h)gui.EnableScreenClicker()
pma:AlphaTo(0,.2)
pma.open=nil
ct,cw=SysTime(),1
pma.Think=function()
cw=cw-(SysTime()-ct)/.2
if cw<=0 then cw=0 pma:Remove()end
cw2=cw
cw3=cw
cw4=cw
end
end

local w=btnw+18
local s_1=cfg.Dscroll(pma)
s_1:SetPos(5,60)
s_1:SetSize(w,scrh-65)
local ist=cfg.ist(s_1)
ist:SetSize(w-17,scrh-80)
for k,v in pairs(cfg.btn_list)do
cfg.addimg(ist,k,v,1,pma)
end

local Btab={
{x=scrw-100,i=Material(flr.."reset.png"),f=function()
local z4=DermaMenu()
z4:SetParent(Btn)
local z0,zo0=z4:AddSubMenu("Admin")
zo0:SetIcon(flr.."reset.png")
z0:AddOption("Reset Inventory Style",function()RCC("norda_admin_inv_system","r_style")end):SetImage(flr.."reset.png")
z0:AddOption("Reset "..lg.a_mod_inventory,function()RCC("norda_admin_inv_system","r_mod")end):SetImage(flr.."reset.png")
z0:AddOption("Reset Jobs & Ranks setting",function()RCC("norda_admin_inv_system","r_jr")end):SetImage(flr.."reset.png")
z0:AddOption("Reset inventory of all users",function()RCC("norda_admin_inv_system","r_uinv")end):SetImage(flr.."reset.png")
z4pint(z4)
z4pint(z0)
z4:Open()
end},
{x=scrw-75,i=matool,f=function()
surface.PlaySound(cfg.sound.press)
local z4=DermaMenu()
z4:SetParent(Btn)
local z0,zo0=z4:AddSubMenu("Languages")zo0:SetIcon("flags16/"..Norda_G_Lang..".png")
for k,v in ipairs({"fr","gb","es","de","ru"})do
z0:AddOption(v,function()file.Write("norda_cl_data/lg.txt",v)Norda_G_Lang=v lg=cfg["lang_"..v]end):SetImage("flags16/"..v..".png")
end

local tabs={{"Norda Inventory System + Editor : Description",""},{"Norda Inventory System + Editor :  Wiki","/wiki"},{"Norda Inventory System + Editor : Changelog","/changelog"},{"Norda Inventory System + Editor :  Reviews","/reviews-page-1"}}
for k,v in ipairs(tabs)do
z4:AddOption(v[1],function()gui.OpenURL(cfg.o_link..v[2])end):SetImage(flr.."logo_invgrey.png")
end
z4pint(z4)z4pint(z0)
z4:Open()
end},
{x=scrw-50,i=Material(flr.."full.png"),f=function()local fs=cfg.fullscreen if fs==0 then fs=1 else fs=0 end cfg.fullscreen=fs cfg.norda_inventory_system_editor()end},
{x=scrw-25,i=cross,f=function()pma:Close()surface.PlaySound(cfg.sound.closetab)end}
}

for k,v in ipairs(Btab)do
local Btn=vCrt("DButton",pma)
Btn:SetText("")
Btn:SetSize(16,16)
Btn:SetPos(v.x,5)
Btn.Paint=function(p,h,w)SDClr(255,255,255,255*cw)SMat(v.i)DTextR(0,0,16,16*cw)end
Btn.DoClick=function()v.f()end
end
end

local function cr_f(f,n)surface.CreateFont(f,{font=cfg.Custom_Fonts,size=n})end
local function init()cr_f(f1,14)cr_f(f2,17)cr_f(f3,19)cr_f(f4,21)cr_f(f5,23)end
hook.Add("Initialize","norda_fx_fonts",init)

local ct,cw,ct2,cw2,ct3,cw3,ct4,cw4=0,0,0,0,0,0,0,0

local fond_block=Color(0,0,0,150)
local cases_block=Color(231,228,220,255)
local buttons_block=Color(0,162,232,150)
local title_clr=color_white
local txt_clr=Color(255,255,255,200)

local clr_1=Color(100,100,100)
local clr_7=Color(231,228,220)

function cfg.InteractForm(cts,icon,name,k,id,max,clear)
local Wlist=cfg.Items_Whitelist
local rcol,ctab=buttons_block,Wlist[id]
if ctab then
rcol=ctab.Color_fx
end

local imgsize=150
local wx,hy=600,269
local wx2=200
local x,y=(ScrW()/2)-(wx/2),(ScrH()/2)-(hy/2)
local syst=SysTime()
local ct,cw=SysTime(),0
local ct2,cw2,ct3,cw3=0,1,0,0
local qt=max
local pnl=vCrt("DFrame")
pnl:SetTitle("")
pnl:SetDraggable(false)
pnl:ShowCloseButton(false)
pnl:MakePopup()
pnl:SetPos(0,0)
pnl:SetSize(ScrW(),ScrH())
local MouseX,MouseY=gui.MouseX()-64,gui.MouseY()
local movx,movy,sizx,sizy
local direction="left"
pnl.Paint=function(p,w,h)
cw=(SysTime()-ct)/.2
if cw>1 then cw=1 end
if pnl.Go==true then
cw2=(SysTime()-ct2)/.1
elseif pnl.Go==false then
cw3=(SysTime()-ct3)/.1
if cw3>1 then cw3=1 end
cw=cw-cw3
end
Derma_DrawBackgroundBlur(p,syst)
local h2=h/2*cw
local h4=h2/2
if direction=="left" then
movx,movy,sizx,sizy=MouseX-(MouseX*(cw-1*cw3))+(h4)+h4-(h4*cw2),MouseY-(MouseY*cw)+h4,h2-(h2*cw3),h2-(h2*cw3)
elseif direction=="right" then
movx,movy,sizx,sizy=MouseX-(MouseX*cw)+(h4)*cw2,MouseY-(MouseY*cw)+h4*cw2,h2-(h2*cw3),h2-(h2*cw3)
elseif direction=="down" then
movx,movy,sizx,sizy=MouseX-(MouseX*(cw-1*cw3))+h4,MouseY-(MouseY*cw)+(h4*cw2),h2-(h2*cw3),h2-(h2*cw3)
end

SDClr(rcol)SMat(magic_mat)DTextR(movx-sizx*1.5,movy-sizy*1.5,sizx*4,sizy*4)DTextR(movx,movy,sizx,sizy)
SDClr(cl_w)SMat(icon)DTextR(movx,movy,sizx,sizy)
if !clear then
RBox(cfg.inv_case_rnd,x,y,wx,hy*cw,fond_block)
SDClr(cl_w)SMat(icon)DTextR(x+5,y+30,(imgsize-4)*cw,(imgsize-4))
RBox(cfg.inv_case_rnd,x+2,y+2,(wx-4)*cw,(hy-4),fond_block)
SText('-'..name..'-',f5,x+(wx/2)*cw,(y+12),title_clr,1,1)
RBox(cfg.inv_case_rnd,x+20,y+22,(wx-40),1,fond_block)
end
end
local btn=vCrt("DButton",pnl)
btn:SetText("")
btn:SetPos(0,0)
btn:SetSize(ScrW(),ScrH())
btn.DoClick=function(p)
if !pnl.Go then
pnl.Go=false
ct3=SysTime()
pnl:AlphaTo(0,.2,0,function()pnl:Remove()end)
end
end
btn.Paint=function()end
pnl.Think=function()if !IsValid(cts)then btn:DoClick()end end

local info=vCrt("DButton",btn)
info:SetText("")
info:SetPos(x+wx-27,y+3)
info:SetSize(20,20)
info.Paint=function(p,w,h)RBox(10,0,0,w,h,fond_block)SText("?",f5,w/2,h/2,title_clr,1,1)end
info.DoClick=function()
local z4=DermaMenu(btn)
z4:AddOption("Class: "..id,function()SetClipboardText(id)end):SetImage(flr.."info.png")
z4:AddOption("Copy: "..id,function()SetClipboardText(id)end):SetImage(flr.."info.png")
z4pint(z4,clr_1)
z4:Open()
end

local scrl=cfg.Dscroll(btn)
scrl:SetPos(x+imgsize+10,y+30)
scrl:SetSize(wx-imgsize-15,imgsize)

if !clear then
local desc=vCrt("DLabel",scrl)
desc:Dock(FILL)
desc:DockMargin(5,5,5,0)
desc:SetAutoStretchVertical(true)
desc:SetWrap(true)
desc:SetFont(f4)
desc.Paint=function()
local txt=cfg.items_descriptions[id] or ""
if txt=="" then
txt=name.."..."
end
desc:SetText(txt)
end
desc:SetText("")
desc:SizeToContents()
end

local posx=x+10+wx+10
local dropable=true
local wepslist=list.Get("Weapon")
local iswep=wepslist[id]
local unique=iswep or max==1

if iswep then
local eqp=vCrt("DButton",btn)
eqp:SetText("")
eqp:SetPos(posx,y+5)
eqp:SetSize(wx2-20,32)
eqp.Paint=function(p,w,h)if clear then return end
RBox(4,0,0,w*cw,h,buttons_block)
SText(lg.wepeq,f5,(w/2)*cw,h/2,cl_w,1,1)
end
eqp.DoClick=function()
if !pnl.Go then
RCC("norda_equip_itm",k)
pnl.Go=true
ct2=SysTime()-.1
pnl:AlphaTo(0,.2,0,function()pnl:Remove()end)
direction="right"
end
end
end
local client=LocalPlayer()
if cfg.Items_Use_Functions[id] then
for actid,v in pairs(cfg.Items_Use_Functions[id])do
local eqp=vCrt("DButton",btn)
eqp:SetText("")
eqp:SetPos(posx,y+5)
eqp:SetSize(wx2-20,32)
local matuse=Material(v.img,"smooth")
eqp.Paint=function(p,w,h)if clear then return end
RBox(4,0,0,w*cw,h,buttons_block)
SText(v.act,f5,(w/2)*cw,h/2,cl_w,1,1)
SDClr(cl_w)SMat(matuse)DTextR(5,5,h-10,h-10)
end
eqp.DoClick=function()
if !pnl.Go then
if !v.condition_to_use or v.condition_to_use(client)==true then
if v.cl_func then
v.cl_func()
else
RCC("norda_use_itm",k,1,actid)
end

pnl.Go=true
ct2=SysTime()-.1
pnl:AlphaTo(0,.2,0,function()pnl:Remove()end)
direction="right"
else
local z4=DermaMenu(btn)
z4:AddOption(lg.condr,function()end):SetImage(flr.."cross.png")
z4pint(z4)
z4:Open()
end
end
end
end
end

if dropable then
if !unique then

local qtf=vgui.Create("DNumSlider",btn)
qtf:SetPos(posx-wx2-10,y+hy+(-32-10)*2)
qtf:SetSize(wx2-20,32)
qtf:SetText("")
qtf:SetMin(1)
qtf:SetMax(max)
qtf:SetValue(max+0)
qtf:SetDecimals(0)
qtf:SetDark(false)
qtf.Paint=function(p,w,h)if clear then return end RBox(cfg.inv_case_rnd,0,0,w*cw,h,buttons_block)SDClr(cl_w)SMat(icon)DTextR(2,2,(h-4)*cw,h-4)end
qtf.OnValueChanged=function(p)qtf:SetValue(mr(p:GetValue()))qt=qtf:GetValue()end
local sS=qtf.Slider
sS.Knob.Paint=function(p,w,h)SText("⬤",f3,w/2,h/2-1,cl_w,1,1)end
qtf.TextArea.Paint=function()end
else
qt=max
end
local drp=vCrt("DButton",btn)
drp:SetText("")
drp:SetFont(f1)
drp:SetPos(posx-wx2-10,y+hy+(-32-10)*1)
drp:SetSize(wx2-20,32)
drp.Paint=function(p,w,h)if clear then return end
if(p.Hovered)then
RBox(4,0,0,w*cw,h,buttons_block)
SText("DROP (x"..qt..")",f5,w/2,h/2,cl_w,1,1)
else
RBox(4,2,2,(w-4)*cw,(h-4),buttons_block)
SText("DROP (x"..qt..")",f4,(w/2)*cw,h/2,cl_w,1,1)
end
end
drp.DoClick=function()
if !pnl.Go then
RCC("norda_drop_itm",k,qt+0)
pnl.Go=true
ct2=SysTime()-.1
pnl:AlphaTo(0,.2,0,function()pnl:Remove()end)
direction="down"
end
end
if clear then
qt=max+0
drp:DoClick()
end
end
end

function cfg.Update_PremiumCurrency(mat,str)
cfg.ncredit_mat=mat
cfg.ncredit_icon="!"..mat:GetName()..".png"
cfg.ncredit_currency=str
end

function cfg.Dscroll(p)
local roul,b=vCrt("DScrollPanel",p)
local s=roul:GetVBar()
s.Paint=function()end
s.btnUp.Paint=function()end
s.btnDown.Paint=function()end
s.btnGrip.Paint=function(s,w,h)RBox(4,w/2-3,1,6,h-2,cases_block)end
return roul
end

function cfg.hud_horizontal()
local w,h=ScrW(),ScrH()
local hud_x,hud_y,hud_w,hud_h,inv_blk_clr,inv_case_clr,inv_bt_clr,inv_title_clr,inv_txt_clr=cfg.hud_x,cfg.hud_y,cfg.hud_w,cfg.hud_h,cfg.inv_blk_clr,cfg.inv_case_clr,cfg.inv_bt_clr,cfg.inv_title_clr,cfg.inv_txt_clr
cfg.hud_update=function(a,b,c,d,e,f,g,h3,h4)
fond_block=e
cases_block=f
buttons_block=g
title_clr=h3
txt_clr=h4
hud_x,hud_y,hud_w,hud_h,inv_case_clr,inv_bt_clr,inv_title_clr,inv_txt_clr=a,b,c,d,e,f,g,h3,h4
end
cfg.hud_update(hud_x,hud_y,hud_w,hud_h,inv_blk_clr,inv_case_clr,inv_bt_clr,inv_title_clr,inv_txt_clr)
end
--cfg.hud_horizontal()

local scrw,scrh=ScrW(),ScrH()
function cfg.block_frame(parent,wide,tall,txt)
local block=vCrt("DButton",parent)
cfg.alpha(block,.5)
block:SetText("")
block.Paint=function(p,w,h)RBox(cfg.inv_case_rnd,0,0,w,h,fond_block)SText(txt,f5,w/2*cw,15,title_clr,1,1)end
local scrl=cfg.Dscroll(block)
scrl:SetPos(15,50)
local ist=vgui.Create("DIconLayout",scrl)
ist:SetSpaceY(5)ist:SetSpaceX(5)
block.SUpdate=function(w,t)block:SetSize(w,t)scrl:SetSize(w-20,t-100)ist:SetSize(w,t)end
block.SUpdate(wide,tall)
return block,scrl,ist
end

local ct2,cw2=SysTime(),0
local clr_9,clr_10=Color(0,255,0),Color(0,0,255)
function cfg.tourntourn(mdl,ang,posy)
mdl.ModZ=30
mdl.Angles=Angle(0,305,0)
local ct,cw=SysTime(),0
mdl.Think=function(p,w,h)
cw=(SysTime()-ct)/.3
if cw>1 then cw=1 mdl.Think=nil end
mdl.Entity:SetAngles(Angle(0,ang*cw,0))
mdl:SetFOV(35-5*cw)
mdl:SetLookAt(Vector(-100,posy-posy*cw,-25))
end
end

function cfg.personnage_frame(iist,wide,tall,info,title)
ct2,cw2=SysTime(),0
local client=LocalPlayer()
local col1,col2=Color(clr_10.r,clr_10.g,clr_10.b),Color(clr_9.r,clr_9.g,clr_9.b,150)
local block=cfg.block_frame(iist,wide,tall,"")
if cfg.inv_character==0 then return block end
local mdl=vgui.Create("DModelPanel",block)
mdl:SetPos(0,0)
mdl:SetSize(wide,tall)
mdl:SetModel("models/player/group01/male_07.mdl")
mdl:SetFOV(30-cfg.char_zoom)
mdl:SetCamPos(vector_origin)
mdl:SetLookAt(Vector(-100,0,-25))
mdl:SetAnimated(true)
mdl.Angles=angle_zero
mdl.PressX,mdl.PressY,mdl.Pressed,mdl.ModZ,mdl.ModS=0,0,0,30,-25
function mdl:OnMouseWheeled(delta)
local ModZ=self.ModZ
if delta < 0 then
ModZ=ModZ-1
else
ModZ=ModZ+1
end

if ModZ<3 then ModZ=3 elseif ModZ>30 then ModZ=30 end
self.ModZ=ModZ
mdl:SetFOV(ModZ)
end
local cY,cP,sS=0,0,0.04
function mdl:LayoutEntity(ent)
local x,y=self:LocalCursorPos()
local mXO,mYO=x-mdl:GetWide()/2,y-mdl:GetTall()/2
local tY=math.deg(math.atan2(mXO,mdl.ModZ))
local tP=math.deg(math.atan2(mYO,mdl.ModZ))
cY=Lerp(sS,cY,tY)
cP=Lerp(sS,cP,tP)
ent:SetPoseParameter("head_yaw",cY)
ent:SetPoseParameter("head_pitch",cP)
ent:FrameAdvance()
cw2=(SysTime()-ct2)/1
if cw2>1 then cw2=1 end

mdl:SetDirectionalLight(BOX_FRONT,Color(255*cw2,160*cw2,80*cw2))
mdl:SetDirectionalLight(BOX_RIGHT,Color(255*cw2,160*cw2,80*cw2))
mdl:SetDirectionalLight(BOX_LEFT,Color(80*cw2,160*cw2,255*cw2))
mdl:SetAmbientLight(Vector(-64*cw2,-64*cw2,-64*cw2))

if(self.bAnimated)then self:RunAnimation()end

if(self.Pressed==1)then
local mx,my=gui.MousePos()
self.Angles=self.Angles-Angle(0,((self.PressX)-mx)/2,0)
self.PressX,self.PressY=mx,my
ent:SetAngles(self.Angles)
elseif(self.Pressed==2 or self.Pressed==3)then
local mx,my=gui.MousePos()
local ModS=self.ModS-((self.PressY)-my)/10
self.PressX,self.PressY=mx,my

if ModS<-60 then
ModS=-60
elseif ModS>30 then
ModS=30
end
mdl:SetLookAt(Vector(-100,0,ModS))
self.ModS=ModS
end

end
function mdl:DragMousePress(cmd)
if cmd==MOUSE_LEFT then
self.PressX,self.PressY=gui.MousePos()
self.Pressed=1
elseif cmd==MOUSE_MIDDLE then
self.PressX,self.PressY=gui.MousePos()
self.Pressed=2
elseif cmd==MOUSE_RIGHT then
self.PressX,self.PressY=gui.MousePos()
self.Pressed=3
end
end
function mdl:DragMouseRelease()self.Pressed=0 end
cfg.tourntourn(mdl,305,20)
if cfg.Changing_Character_button==1 then
local char_mat=Material("ngui/char_screen16.png")
local info=vCrt("DButton",block)
info:SetText("")
info:SetPos(5,5)
info:SetSize(200,20)
info.Paint=function(p,w,h)RBox(4,0,0,w,h,fond_block)SDClr(cl_w)SMat(char_mat)DTextR(4,2,16,16)SText(lg.char1,f4,24,9,title_clr,0,1)end
info.DoClick=function()
local z4=DermaMenu(btn)
z4:AddOption(lg.char2,function()end):SetImage(flr.."info.png")
if !nordahl_cfg_3931 then
z4:AddOption("Impossible: Character System Absent"):SetImage("ngui/char_screen16.png")
z4:AddOption("Copy Link",function()gui.OpenURL(cfg.s_link.."3931/gmod-character-creator-system")end):SetImage("ngui/char_screen16.png")
z4pint(z4,Color(255,0,0))
else
z4:AddOption(lg.ys,function()RCC("character_change")end):SetImage(flr.."valid.png")
z4pint(z4,clr_1)
end
z4:Open()
end
end
if cfg.RP_description_button==1 then
local char_mat=Material(flr.."description.png")
local info=vCrt("DButton",block)
info:SetText("")
info:SetPos(210,5)
info:SetSize(140,20)
info.Paint=function(p,w,h)RBox(4,0,0,w,h,fond_block)SDClr(cl_w)SMat(char_mat)DTextR(4,2,16,16)SText("RP Description",f4,24,9,title_clr,0,1)end
info.DoClick=function()
if !nordahl_cfg_3967 then
local z4=DermaMenu(btn)
z4:AddOption(lg.char2,function()end):SetImage(flr.."info.png")
z4:AddOption("Impossible: NDesc: RP Item & Character Descriptions Absent"):SetImage(flr.."description.png")
z4:AddOption("Copy Link",function()gui.OpenURL(cfg.s_link.."3967/ndesc-rp-item-character-descriptions")end):SetImage("ngui/char_screen16.png")
z4pint(z4,Color(255,0,0))
z4:Open()
else
client.close_3967=1
RCC("rpdesc")
end
end
end
local info=vCrt("DButton",mdl)
info:SetText("")
info:SetPos(wide-25,5)
info:SetSize(20,20)
info.Paint=function(p,w,h)RBox(10,0,0,w,h,fond_block)SText("?",f5,w/2,h/2,title_clr,1,1)end
info.DoClick=function()
local z4=DermaMenu(btn)
z4:AddOption(lg.c_info1,function()end):SetImage(flr.."info.png")
z4:AddOption(lg.c_info2,function()end):SetImage(flr.."info.png")
z4:AddOption(lg.c_info3,function()end):SetImage(flr.."info.png")
z4pint(z4,clr_1)
z4:Open()
end

return block,mdl,info
end

local default_animations={"idle_all_01"}
local function PlayPreviewAnimation(panel,playermodel)
if(!panel or !IsValid(panel.Entity))then return end
local anims=list.Get("PlayerOptionsAnimations")
local anim=default_animations[math.random(1,#default_animations)]
if(anims[playermodel])then
anims=anims[playermodel]
anim=anims[math.random(1,#anims)]
end
local iSeq=panel.Entity:LookupSequence(anim)
if(iSeq > 0)then panel.Entity:ResetSequence(iSeq)end
end

local function UpdateFromConvars(mdl)
local model=LocalPlayer():GetModel()
if model then
mdl:SetModel(model)
mdl.Entity.GetPlayerColor=function()return Vector(mdl.cl_playercolor)end
mdl.Entity:SetPos(Vector(-100,0,-61))
PlayPreviewAnimation(mdl,name)
end
end

function cfg.peaux_api(mdl)
local ent=mdl.Entity
local val=LocalPlayer():GetSkin()+0
if val>0 then ent:SetSkin(val)end
local bodygroup=LocalPlayer():GetBodyGroups()
local bg=""
for k,v in pairs(bodygroup)do
bg=bg..""..LocalPlayer():GetBodygroup(k-1)
end
ent:SetBodyGroups(bg)
mdl.cl_playercolor=LocalPlayer():GetPlayerColor()
end

cfg.Norda_Inventory=cfg.Norda_Inventory or {}
cfg.eqpment_spd=cfg.eqpment_spd or {{},{},{},{},{},{}}
local categorie_use="All"
function cfg.inventaire_menu()
local client=LocalPlayer()
if cfg.inv_activated==0 or client.inventory_off==1 then return end
if client.inventaire_open==1 and IsValid(inv_admm)then inv_admm:Close()gui.EnableScreenClicker()return end
if client.inventaire_open==1 then gui.EnableScreenClicker()return end
if !client:Alive()then return end
if IsValid(inv_admm) or IsValid(cfg.block1)then return end
client:EmitSound(cfg.Sound_Open_FX,40,150)
ct,cw=SysTime(),0
client.inventaire_open=1
gui.EnableScreenClicker(true)
scrw,scrh=ScrW(),ScrH()
local wide,tall=scrw*(cfg.hud_w/100)-30,scrh*(cfg.hud_h/100)
local owide,otall=wide,tall
local calx,calw,calz=0,0,0
local pma=vCrt("DFrame")
inv_admm=pma
pma:SetSize(scrw,scrh)
pma.open=true
pma:Center()
pma:SetTitle("")
pma:SetDraggable(false)
pma:ShowCloseButton(false)
cfg.alpha(pma)
pma.Think=function()cw=(SysTime()-ct)/.2
if cw>1 then cw=1 pma.Think=nil end
end
pma.Paint=function(p,w,h)
if cfg.inv_blur+0==1 then Derma_DrawBackgroundBlur(p,SysTime()-.6*cw)end
if cw>=1 and pma.open and !client:Alive()then cfg.inventaire_menu()end
wide,tall=scrw*(cfg.hud_w/100)-30,scrh*(cfg.hud_h/100)
if owide!=wide or otall!=tall then
owide,otall=wide,tall
if IsValid(cfg.block1)then cfg.block1.SUpdate(wide,tall)end
if IsValid(cfg.block2)then cfg.block2.SUpdate(wide,tall)end
if IsValid(cfg.block3)then cfg.block3.SUpdate(wide,tall)end
if IsValid(cfg.block4)then cfg.block4.SUpdate(wide,tall)end
end

if cfg.inv_img_bkg!="" then
SDClr(cfg.inv_bg_clr)SMat(inv_img_bkg)DTextR(0,0,w,h)
else
RBox(0,0,0,w,h,cfg.inv_bg_clr)
end
if cfg.inv_bottom+0==1 then
local title_clr=cfg.inv_title_clr
RBox(0,0,h-32,w,32,cfg.inv_blk_clr)
local Timestamp=os.time()
local TimeString=os.date("%H:%M" ,Timestamp)
SText(TimeString,f5,(50)*cw,h-16,title_clr,1,1)
SDClr(title_clr)SMat(Material(flr.."/icon_ply.png"))DTextR((w*.25-21)*cw,h-22,16,16)
SText(#player.GetAll().."/"..game.MaxPlayers(),f5,(w*.25)*cw,h-16,title_clr,0,1)
local pos=client:GetPos()
SDClr(title_clr)SMat(Material(flr.."/icon_pos.png"))DTextR((w/2-21)*cw,h-22,16,16)
SText("X:"..mr(pos.x).."|Y:"..mr(pos.y).."|Z:"..mr(pos.z),f5,(w/2)*cw,h-16,title_clr,0,1)
SText("Report All bugs to Norda",f1,(scrw*0.70),h-16,title_clr,1,1)
end
SText("Norda Inventory System + Editor V"..cfg.Ver,f1,(w-5)*cw,h-16,title_clr,2,1)
end
pma.Close=function(p,w,h)gui.EnableScreenClicker()client:EmitSound(cfg.Sound_Open_FX,40,90)
if client.close_3967 then
if IsValid(nordahl_cfg_3967.n_admm)then nordahl_cfg_3967.n_admm:Close()end
end
pma:AlphaTo(0,.2)
pma.open=nil
client.inventaire_open=nil
ct,cw=SysTime(),1
pma.Think=function()
cw=cw-(SysTime()-ct)/.2
if cw<=0 then cw=0 pma:Remove()end
cw2=cw
cw3=cw
cw4=cw
end
end

local iist=vgui.Create("DIconLayout",pma)
iist:SetSize(wide*3+30,tall)iist:SetSpaceY(10)iist:SetSpaceX(10)
cfg.load_inv=function()
if IsValid(cfg.Cist)then cfg.Cist:Remove()end
local ct2,cw2=0,0
local slotuse,slotmax=#cfg.Norda_Inventory,client:GetMaxInventory()
local title1=lg.yr_invent.."  "..slotuse.." / "..slotmax
cfg.title2="Categorie: "..categorie_use
local block,roul3,iist3
if IsValid(cfg.block1)then
block,roul3,iist3=cfg.block1,cfg.Dscorll1,cfg.DList1
else
block,roul3,iist3=cfg.block_frame(iist,wide,tall,"")
cfg.block1,cfg.Dscorll1,cfg.DList1=block,roul3,iist3
end
local casepx=cfg.inv_case_px
block.Paint=function(p,w,h)
RBox(cfg.inv_case_rnd,0,0,w,h,fond_block)
SText(title1,f5,w/2*cw2-casepx,14,title_clr,1,1)
SText(cfg.title2,f4,w/2*cw2-casepx,35,title_clr,1,1)
end

if cfg.Attach_Ncredits_Mod==1 then
local but3=0
local bt1=vCrt("DButton",block)
bt1:SetText("")
bt1:SetSize(120,20)bt1:SetPos(block:GetWide()-125,5)
if LocalPlayer().Credit then
bt1.Paint=function(p,w,h)
RBox(4,0,0,w,h,fond_block)
SDClr(cl_w)SMat(cfg.ncredit_mat)DTextR(4,2,16,16)
SText(LocalPlayer():Credit().." "..cfg.ncredit_currency,f4,w-5,h/2,cl_w,2,1)
end
else
bt1.Paint=function(p,w,h)
RBox(4,0,0,w,h,fond_block)
SDClr(cl_w)SMat(cfg.ncredit_mat)DTextR(4,2,16,16)
SText("0".." "..cfg.ncredit_currency,f4,w-5,h/2,cl_w,2,1)
end
end
bt1.DoClick=function()end
end

local function func_think()
cfg.alpha(iist3,.3)
ct2,cw2=SysTime(),0
calx,calw,calz=0,0,0
block.Think=function()cw2=(SysTime()-ct2)/.2
if cw2>1 then cw2=1 block.Think=nil end
casepx=cfg.inv_case_px
calz=casepx
calw,calx=calz/2-(calz/2*cw2),calz*cw2
end
end
func_think()

local catw,catbord=110,12
if cfg.inv_icon+0==1 then
catw,catbord=52,12
end
local column,vcol=0,0

block.SUpdate=function(w,t)
column=(math.floor((-20+w-catw-catbord*2)/(casepx+5)))
vcol=column*(casepx+5)
block:SetSize(w,t)roul3:SetSize(vcol+15,t-100)iist3:SetSize(vcol,t)
roul3:SetPos((w-catw-catbord*2)/2-vcol/2,50)
end
block.SUpdate(wide,tall)

block.PUpdate=function(crft_pod)
local cha=cfg.inv_character+cfg.inv_equipments if cha>1 then cha=1 end
local mul=crft_pod or(1+(cha)+cfg.inv_stats)
iist:SetSize(wide*3+30,tall)
iist:SetPos((scrw-(wide*((mul))+(10*mul)))*(cfg.hud_x/100),(scrh-tall)*(cfg.hud_y/100))
end
block.PUpdate()

local function load_inv()
iist3:Clear()
--local wepslist=list.Get("Weapon")
local Wlist=cfg.Items_Whitelist

for k,v in pairs(cfg.Norda_Inventory)do
local cls=v[1]
if categorie_use=="All" or(categorie_use!="All" and Wlist[cls] and Wlist[cls].Categorie==categorie_use)then
--local iswep=wepslist[cls]
local name=INAME(cls)
local mat

if cfg.inv_item_img==0 then
mat=Material("vgui/entities/"..cls..".png","smooth")
if mat:GetName()=="___error" then mat=Material("entities/"..cls..".png","smooth")end
mat=NoError(mat)
else
mat=CheckITMDL(cls,v[3],function(png)mat=png end)
end

local itm=vCrt("DButton",iist3)
itm:SetText("")
itm:SetSize(casepx,casepx)
local rcol,ctab=Color(0,0,0),Wlist[cls]
if ctab then
rcol=ctab.Color_fx
rcol=Color(rcol.r,rcol.g,rcol.b)
end
local qt,qt2=nil,nil
itm.Paint=function(p,w,h)
qt,qt2=v[2],v[4]
--if qt==0 and !iswep then itm:Remove()itm=nil load_inv()return end
RBox(cfg.inv_case_rnd,calw+1,calw+1,calx-2,calx-2,cfg.inv_case_bg)
if cfg.inv_rarity_clr+0==1 then 
SDClr(rcol)SMat(magic_mat)DTextR(-calx,-calx,calx*3,calx*3)
--RBox(cfg.inv_case_rnd,calw+1,calw+1,calx-2,calx-2,rcol)
end
surface.SetFont(f4)
local wi=surface.GetTextSize(qt)
local col=cases_block
SDClr(cl_w)SMat(mat)DTextR(calw,calw,calx,calx)
if p:IsHovered()then
col=buttons_block
cfg.title2="Selection: "..name
end
RBox(4,w-wi-6,h-17,wi+4,15,fond_block)
SText(qt,f4,w-3,h-10,txt_clr,2,1)
if qt2 and qt2>0 then SText(v[4],f4,w-3,5,txt_clr,2,1)end
drawsmallframe(w,h,col)
end
itm.DoClick=function()
client:EmitSound(cfg.Sound_Button_FX,35,100)
if nordahl_cfg_3967 and !cfg.items_descriptions[cls] then
RCC("ndes_g_txt",cls)
end

if nordahl_cfg_3954 and IsValid(n_craftingmenu)then
nordahl_cfg_3954.frominv_(mat,name,cls,k,qt)
else
cfg.InteractForm(pma,mat,name,k,cls,v[2])
end

end
itm.DoRightClick=function()

if nordahl_cfg_3954 and IsValid(n_craftingmenu)then
nordahl_cfg_3954.frominv_(mat,name,cls,k,qt)
else
cfg.InteractForm(pma,mat,name,k,cls,v[2],true)
end

end
end
end

local slot_av=slotmax-slotuse
for i=1,slot_av do
local itm=vCrt("DButton",iist3)
itm:SetText("")
itm:SetSize(casepx,casepx)
itm.Paint=function(p,w,h)
local col=cases_block
if p:IsHovered()then
col=buttons_block
cfg.title2="Slot "..i+slotuse
end
RBox(cfg.inv_case_rnd,calw+1,calw+1,calx-2,calx-2,cfg.inv_case_bg)
drawsmallframe(w,h,col)
end
end

if cfg.inv_lock_s==1 then
local color_red=Color(255,0,0,225)
local mat=Material(flr.."lock64.png","smooth")
for i=1,cfg.MaxInv_max-slot_av do
local itm=vCrt("DButton",iist3)
itm:SetText("")
itm:SetSize(casepx,casepx)
itm.Paint=function(p,w,h)
local clr_w,clr_w2=color_white,cfg.inv_case_clr
if p:IsHovered()then
clr_w=color_red
cfg.title2="Locked Slot "..(i+slotuse+slot_av)
end

RBox(cfg.inv_case_rnd,calw+1,calw+1,calx-2,calx-2,cfg.inv_case_bg)
SDClr(clr_w)SMat(mat)DTextR(0,0,w,h)
drawsmallframe(w,h,clr_w2)
end
itm.DoClick=function()
client:EmitSound(cfg.Sound_Button_FX,35,100)
local z4=DermaMenu()
z4:AddOption("Slot "..(i+slotuse+slot_av).." Locked",function()end):SetImage(flr.."cross.png")
z4pint(z4,color_red)
z4:Open()
end
end
end

end
load_inv()

local Cist=vgui.Create("DIconLayout",block)
Cist:SetSpaceY(10)
Cist:SetSpaceX(10)
Cist.Update=function()Cist:SetPos(wide-catw-catbord,50)Cist:SetSize(catw,24)end
Cist.Update()
cfg.Cist=Cist

local mat_base=Material(flr.."categories/base.png","smooth")
local function butpls(Cist,k,v,call)
local itm=vCrt("DButton",Cist)
itm:SetText("")
if cfg.inv_icon+0==1 then
itm:SetSize(catw,catw)
local cmat=Material(flr.."categories/"..v..".png","smooth")
itm.Paint=function(p,w,h)
if p:IsHovered()or categorie_use==v then
SDClr(cfg.inv_bt_txt)SMat(mat_base)DTextR(0,0,w,h)
SDClr(buttons_block)SMat(cmat)DTextR(0,0,w,h)
else
SDClr(buttons_block)SMat(mat_base)DTextR(0,0,w,h)
SDClr(cfg.inv_bt_txt)SMat(cmat)DTextR(0,0,w,h)
end
end
else
itm:SetSize(catw,24)
itm.Paint=function(p,w,h)
RBox(cfg.inv_case_rnd,0,0,w,h*cw,buttons_block)
local ft=f3
if p:IsHovered()or categorie_use==v then
ft=f5
end
SText(v,ft,w/2,(h/2)*cw,cfg.inv_bt_txt,1,1)
end
end
itm.DoClick=call
return itm
end

for k,v in pairs(cfg.Inventory_Categories)do
local itm=butpls(Cist,k,v,function()
client:EmitSound(cfg.Sound_Button_FX,35,100)
categorie_use=v
cfg.title2="Categorie: "..categorie_use
load_inv()
func_think()
end)
end
for k,v in pairs(cfg.Inventory_Crafting_Menu)do
local itm=butpls(block,k,v,function()
client:EmitSound(cfg.Sound_Button_FX,35,100)
if !nordahl_cfg_3954 then
local z4=DermaMenu()
local lk="https://osgmod.com/gmod-scripts/3954/gmod-crafting-menu-editor"
z4:SetParent(itm)
z4:AddOption("Gmod Crafting Menu Editor (Is not installed disable this button from the config file)",function()gui.OpenURL(lk)end):SetImage("ngui/crafting_menu16.png")
z4:AddOption("Open the link",function()gui.OpenURL(lk)end):SetImage(flr.."info.png")

z4pint(z4,Color(255,0,0))
z4:Open()
return
else

if !IsValid(n_craftingmenu)then
RCC("nord_craft_menu")
if IsValid(cfg.block2)then cfg.block2:Remove()end
if IsValid(cfg.block3)then cfg.block3:Remove()end
if IsValid(cfg.block4)then cfg.block4:Remove()end
if IsValid(cfg.block1)then block.PUpdate(3)end
else
nordahl_cfg_3954.Rem_panel()
if cfg.inv_character+0==1 then cfg.load_personnage_frame()end
if cfg.inv_equipments+0==1 then cfg.load_block_equipments()end
if cfg.inv_stats+0==1 then cfg.load_Informations()end
end
end
end)
itm:SetPos(wide-catw-catbord,tall-60)
end
end
cfg.load_inv()

function cfg.load_personnage_frame()
if IsValid(cfg.block2)then cfg.block2:Remove()end
local model,mdl,info=cfg.personnage_frame(iist,wide,tall,id)
cfg.block2=model
if nordahl_cfg_3926 and nordahl_cfg_3926.TPV==2 and mdl then
mdl:Remove()mdl=nil
end
if mdl then
UpdateFromConvars(mdl)
cfg.peaux_api(mdl)
else
model.Paint=function()end
end

model.SUpdate=function(w,t)
model:SetSize(w,t)if mdl then mdl:SetSize(w,t)info:SetPos(wide-25,5)end
end
model.SUpdate(wide,tall)

if IsValid(cfg.block4)then cfg.block4:Remove()if cfg.inv_stats+0==1 then cfg.load_Informations()end end
end
if cfg.inv_character==1 then cfg.load_personnage_frame()end

function cfg.load_block_equipments()
cfg.am_select=cfg.am_select or 1
local equipment_size=68
local hauteur=72+equipment_size
local tab={}
local block_name=lg.block_equipments
local ct2,cw2=SysTime(),0
if cfg.inv_character==0 then cfg.load_personnage_frame()end
local block,roul3,iist3=cfg.block_frame(cfg.block2,wide,hauteur,block_name)
cfg.block3=block
block.Paint=function(p,w,h)
if cfg.inv_character==0 then
RBox(cfg.inv_case_rnd,0,0,w,h,fond_block)
end
SText(block_name,f5,w/2*cw2,26,title_clr,1,1)
end
local info=vCrt("DButton",block)
info:SetText("")
info:SetSize(20,20)
info.Paint=function(p,w,h)
cw2=(SysTime()-ct2)/.2
if cw2>1 then cw2=1 end
RBox(10,0,0,w,h,fond_block)SText("?",f5,w/2,h/2,title_clr,1,1)end
info.DoClick=function()
local z4=DermaMenu(btn)
z4:AddOption(lg.sou_clcg):SetImage(flr.."info.png")
z4:AddOption(lg.sou_clcd):SetImage(flr.."info.png")
z4:AddOption(lg.shct_reset,function()cfg.eqpment_spd={{},{},{},{},{},{}} block:Remove()cfg.load_block_equipments()end):SetImage(flr.."reset.png")
local z0,zo0=z4:AddSubMenu(lg.eq_arms)
for k,v in pairs(cfg.wep_list)do
z0:AddOption("Slot "..k..":",function()end)
for k2,v2 in pairs(v)do
z0:AddOption("     "..v2.name,function()RCC("use",v2.class)end)
end
end
z4pint(z0)

local z0,zo0=z4:AddSubMenu(lg.eq_ammo)
for k,v in pairs(client:GetAmmo())do
z0:AddOption(game.GetAmmoName(k)..": x"..v,function()end)
end
z4pint(z0)
z4pint(z4)
z4:Open()
end

--block.SUpdate=function(w,t)block:SetSize(w,t)scrl:SetSize(w-20,t-100)ist:SetSize(w,t)end

block.SUpdate=function(w,t)
if(equipment_size)*7>roul3:GetWide()then
equipment_size=roul3:GetWide()/7
else
equipment_size=68
end
hauteur=72+equipment_size
timer.Simple(0,function()
if cfg.am_select==1 then
for k,v in pairs(tab)do v:SetSize(equipment_size,equipment_size)end
roul3:SetPos(w/2-(equipment_size+4)*3,hauteur-equipment_size-15)
else
for k,v in pairs(tab)do v:SetSize(w-50,equipment_size/3)end
roul3:SetPos(w/2-(w-50)/2,hauteur-equipment_size-15)
end
roul3:SetSize(w-20,hauteur-equipment_size)
block:SetSize(w,hauteur)
block:SetPos(0,tall-hauteur)
info:SetPos(w-25,5)
iist3:SetSize(w,hauteur)
end)
end
block.SUpdate(wide,tall)

local mat_cut16=Material(flr.."cut16.png","Smooth")
local function ligne__equiments()block_name=lg.eq_arms iist3:Clear()
cfg.alpha(iist3,.5)
ct2,cw2=SysTime(),0
tab={}
cfg.generateWeaponTables(client)

local localchecklist={}
local eqpment=cfg.eqpment_spd

for i=1,6 do
if eqpment[i][1] then
localchecklist[eqpment[i][1]]=Material(flr.."cut"..i..".png")
end
end

for k0,ta in pairs(cfg.wep_list)do
local itm=vCrt("DButton",iist3)
table.insert(tab,itm)
itm:SetText("")
itm:SetSize(equipment_size,equipment_size)
local ent_class=eqpment[k0][1]
local mat_wep
if ent_class and !IsValid(LocalPlayer():GetWeapon(ent_class))then
ent_class=nil
elseif ent_class then
mat_wep=CheckWPX(ent_class,LocalPlayer():GetWeapon(ent_class):GetModel())
end

itm.Paint=function(p,w,h)
local col=cases_block
if p:IsHovered()then
col=buttons_block
end
drawsmallframe(w,h*cw2,col)
RBox(cfg.inv_case_rnd,1,1,(w-2)*cw2,h-2,cfg.inv_case_bg)
if ent_class then
SDClr(cl_w)SMat(mat_wep)DTextR(0,0,w,h*cw2)
end

RBox(4,4,2*cw2,w-8,20,fond_block)
SText("Slot "..k0,f4,w/2,1*cw2,cfg.inv_bt_txt,1,0)
if cfg.inv_icon+0==1 then
RBox(10,w-20,w-20*cw2,18,18,fond_block)
SText(#ta,f2,w-11,(h-12)*cw2,cfg.inv_bt_txt,1,1)
else
RBox(4,4,(h-21)*cw2,w-8,18,fond_block)
if #ta>0 then
SText(lg.eq_n..": "..#ta,f2,w/2,(h-12)*cw2,cfg.inv_bt_txt,1,1)
else
SText(lg.li_v,f2,w/2,(h-12)*cw2,cfg.inv_bt_txt,1,1)
end
end

end
itm.DoClick=function()
block_name="Slot "..k0
ct2,cw2=SysTime(),0
cfg.alpha(iist3,.5)
client:EmitSound(cfg.Sound_Button_FX,35,100)
iist3:Clear()
tab={}
local prev=vCrt("DButton",iist3)
prev:SetText("")
prev:SetSize(equipment_size/4,equipment_size)
prev.Paint=function(p,w,h)
SText("◄",f5,(w/2)*cw2,h/2,title_clr,1,1)
end
prev.DoClick=function(p,w,h)
client:EmitSound(cfg.Sound_Button_FX,35,100)
ligne__equiments()
end

for k,v in pairs(ta)do
local mat=CheckWPX(v.class,v.ent:GetModel())
local it=vCrt("DButton",iist3)
table.insert(tab,it)
it:SetText("")
it:SetSize(equipment_size,equipment_size)
local wep=v.ent
local clip1,clip2=wep:Clip1(),wep:Clip2()
local maxclip1=wep:GetMaxClip1()
it.Paint=function(p,w,h)
local col=cases_block
if p:IsHovered()then
col=buttons_block
end
RBox(cfg.inv_case_rnd,1,1,(w-2)*cw2,h-2,cfg.inv_case_bg)
drawsmallframe(w*cw2,h,col)
SDClr(cl_w)SMat(mat)DTextR(0,0,w*cw2,h)
if localchecklist[v.class] then
SMat(localchecklist[v.class])DTextR((w-18)*cw2,2,16,16)
end
local sup=12
surface.SetFont(f4)
if clip1>=0 then
local wi=surface.GetTextSize(clip1.."/"..maxclip1)
RBox(4,(w-wi-6)*cw2,h-18,wi+4,15,fond_block)
SText(clip1.."/"..maxclip1,f4,(w-4)*cw2,h-sup,cfg.inv_txt_clr,2,1)sup=26
end
if clip2>=0 then
local wi=surface.GetTextSize(clip2)
RBox(4,(w-wi-6)*cw2,h-17-15,wi+4,15,fond_block)
SText(clip2,f4,(w-4)*cw2,h-sup,cfg.inv_txt_clr,2,1)
end
end
it.DoClick=function()
local wlist={}
client:EmitSound("norda_inventory/slot_open.mp3",35,100)
local z4=DermaMenu()
z4:SetParent(it)
z4:AddOption(lg.eq_depl.." > "..INAME(v.class),function()
RCC("use",v.class)ligne__equiments()
end):SetImage(flr.."valid.png")
if RPExtraTeams!=nil then
for k,v in pairs(RPExtraTeams[client:Team()].weapons or {})do
wlist[v]=1
end
end
if cfg.Job_Weps_Unequipable==1 and RPExtraTeams!=nil and wlist[v.class] then
z4:AddOption("DarkRP \""..INAME(v.class).."\" cant be stored cfg.Job_Weps_Unequipable is set on 1"):SetImage(flr.."cross.png")
elseif !cfg.Items_Blacklist[v.class] and !wlist[v.class] then
z4:AddOption(lg.yr_range.." ["..INAME(v.class).."] "..lg.inv_info1,function()
it:Remove()
RCC("norda_inv_unequipe",v.class,v.ent:EntIndex())
table.remove(ta,k)
end):SetImage(flr.."equipw.png")
else
z4:AddOption("\""..INAME(v.class).."\" cant be stored"):SetImage(flr.."cross.png")
end
local z0,zo0=z4:AddSubMenu(lg.a_d.." \""..INAME(v.class).."\" "..lg.shrt_info)
zo0:SetIcon(flr.."cut16.png")

for slt=1,6 do
local x_class=eqpment[slt][1]
local icons=flr.."cut"..slt..".png"
if v.class==x_class then
icons=flr.."valid.png"
end

z0:AddOption("Bind "..slt,function()
client:EmitSound("norda_inventory/ui_add.mp3",35,100)
if x_class==v.class then
eqpment[slt]={}
x_class=nil
localchecklist[v.class]=nil
else
for i=1,6 do
if eqpment[i][1]==v.class then
eqpment[i]={}
end
end
eqpment[slt]={v.class,v.ent:GetModel()}
x_class=v.class
localchecklist[v.class]=Material(flr.."cut"..slt..".png")
end
end):SetImage(icons)
end

if !cfg.Drop_Equipment_Blacklist[v.class] then
z4:AddOption("Drop > "..INAME(v.class),function()RCC("norda_dropeq",v.class)ligne__equiments()end):SetImage(flr.."drpw.png")
else
z4:AddOption("\""..INAME(v.class).."\" cant be dropped"):SetImage(flr.."cross.png")
end
z4pint(z0)
z4pint(z4)
z4:Open()
end
it.DoRightClick=it.DoClick
end
end

itm.DoRightClick=function()
if ent_class then
RCC("use",ent_class)
end
end
end
roul3:SetX(roul3:GetWide()/2-(equipment_size+4)*3)
return
end

local function ligne__munitions()block_name=lg.eq_ammo iist3:Clear()
cfg.alpha(iist3,.5)
ct2,cw2=SysTime(),0
tab={}

for k,v in pairs(client:GetAmmo())do
local itm=vCrt("DButton",iist3)
table.insert(tab,itm)
itm:SetText("")
itm:SetSize(wide-50,equipment_size/3)
local name,qt=game.GetAmmoName(k),v
itm.Paint=function(p,w,h)
local col=cases_block
if p:IsHovered()then
col=buttons_block
end
RBox(cfg.inv_case_rnd,1,1,w-2,(h-2)*cw2,cfg.inv_case_bg)
drawsmallframe(w,h*cw2,col)
SText(name,f4,15,(h*.5)*cw2,cfg.inv_bt_txt,0,1)
SText(" x"..v,f4,w-15,(h*.5)*cw2,cfg.inv_bt_txt,2,1)
end
end
roul3:SetX(roul3:GetWide()/2-(wide-50)/2)
return
end

local tabequipment={
{lg.eq_arms,Material(flr.."categories/Weapons.png","smooth"),ligne__equiments},
{lg.eq_ammo,Material(flr.."categories/Ammunition.png","smooth"),ligne__munitions},
}

local pos1,b_size=22,36
for k,mu in pairs(tabequipment)do
local choix=vCrt("DButton",block)
choix:SetText("")
choix:SetPos(pos1,10)
pos1=pos1+b_size+5
choix:SetSize(b_size,b_size)
choix.Paint=function(p,w,h)
local col=cases_block
if p:IsHovered()then
col=buttons_block
end

RBox(cfg.inv_case_rnd,0,0,w,h,buttons_block)
if cfg.am_select==k then
drawsmallframe(w,h,col)
end

SDClr(cfg.inv_bt_txt)SMat(mu[2])DTextR(5,5,w-10,h-10)
--SText(mu[1],f5,w/2,h/2,title_clr,1,1)
end
choix.DoClick=function()
client:EmitSound("norda_inventory/slot_close.mp3",35,100)
cfg.am_select=k
mu[3]()
end
if cfg.am_select==k then
mu[3]()
end
end
end

if cfg.inv_equipments+0==1 then cfg.load_block_equipments()end
cfg.s_info=cfg.s_info or 1
function cfg.load_Informations()
local s_info=cfg.s_info
if IsValid(cfg.block4)then cfg.block4:Remove()end
local block,roul3,iist3=cfg.block_frame(iist,wide,tall,"Informations")
cfg.block4=block
block.Paint=function(p,w,h)RBox(cfg.inv_case_rnd,0,0,w,h,cfg.inv_bg_info)SText("Informations",f5,w/2*cw,15,title_clr,1,1)end
surface.SetFont(f3)
for k,v in ipairs({1,2,3})do
local txt=lg["s_inf"..k]
local tW=wide/4 or surface.GetTextSize(txt)
local Btn=vCrt("DButton",iist3)
Btn:SetText("")
Btn:SetSize(tW+30,24)
Btn.Paint=function(p,w,h)
local ft=(p:IsHovered()or cfg.s_info==k)and f5 or f3
RBox(cfg.inv_case_rnd,0,0,w,h*cw,buttons_block)SText(txt,ft,w/2*cw,h/2,cfg.inv_bt_txt,1,1)
end
Btn.DoClick=function()
cfg.s_info=k
cfg.load_Informations()
end
end

local nt,ot=string.NiceTime,os.time()
local inv_percent=cfg.inv_percent+0==0
local inv_icon=cfg.inv_icon+0==1
local dt_flr="data/norda_cl_data/"

local tab={}
local function c_mat(m)return Material(m or flr.."logo_invgrey.png","smooth")end
local function tab_i(t)for k,v in ipairs(t)do table.insert(tab,v)end end
local mat_lvl=c_mat(flr.."mat_lvl.png")

if cfg.s_info==1 then
local sm_life=c_mat(nordahl_cfg_3921 and dt_flr..nordahl_cfg_3921.mat_life)
local sm_armor=c_mat(nordahl_cfg_3921 and dt_flr..nordahl_cfg_3921.mat_armor)
local sm_stamina=c_mat(nordahl_cfg_3922 and dt_flr..nordahl_cfg_3922.mat_stamina)
local sm_hunger=c_mat(nordahl_cfg_3923 and dt_flr..nordahl_cfg_3923.mat_hunger)
local sm_thirst=c_mat(nordahl_cfg_3924 and dt_flr..nordahl_cfg_3924.mat_thirst)
local sm_mana=c_mat(nordahl_cfg_3925 and dt_flr..nordahl_cfg_3925.mat_mana)
local sm_radiation=c_mat(nordahl_cfg_3950 and dt_flr..nordahl_cfg_3950.mat_radiation)
local sm_fatigue=c_mat(nordahl_cfg_3951 and dt_flr..nordahl_cfg_3951.mat_fatigue)

tab_i({{lg.s_inf1,""},
{"Life",":",nordahl_cfg_3921 or {life_bar_color=Color(255,0,0)},"Health","GetMaxHealth","life_bar_color",true,inv_percent,sm_life},
{"Armor",":",nordahl_cfg_3921 or {armor_bar_color=Color(0,0,255)},"Armor","GetMaxArmor","armor_bar_color",true,inv_percent,sm_armor},
{"Stamina",":",nordahl_cfg_3922,"Stamina","GetMaxStamina","stamina_bar_color",true,inv_percent,sm_stamina},
{"Hunger",":",nordahl_cfg_3923,"Hunger","GetMaxHunger","hunger_bar_color",true,inv_percent,sm_hunger},
{"Thirst",":",nordahl_cfg_3924,"Thirst","GetMaxThirst","thirst_bar_color",true,inv_percent,sm_thirst},
{"Mana",":",nordahl_cfg_3925,"Mana","GetMaxMana","mana_bar_color",true,inv_percent,sm_mana},
{"Radiation",":",nordahl_cfg_3950,"Radiation","GetMaxRadiation","radiation_bar_color",true,inv_percent,sm_radiation},
{"Fatigue",":",nordahl_cfg_3951,"Fatigue","GetMaxFatigue","fatigue_bar_color",true,inv_percent,sm_fatigue},
{"",""},
})

elseif cfg.s_info==2 then

function client.ig_age()return client.age or "..." end
function client.ig_sex()return client.sex or "..." end
function client.ig_job()local job=client.job if RPExtraTeams then job=RPExtraTeams[client:Team()].name end return job or "..." end
function client.ig_lastcon()return nt(ot-client:GetLastConnection()) end

tab_i({{"Informations",""},
{"RPname",":",{},"Nick",nil,nil,false,false,c_mat(flr.."mat_name.png")},
{"age",":",{},"ig_age",nil,nil,false,false,c_mat(flr.."mat_age.png")},
{"sex",":",{},"ig_sex",nil,nil,false,false,c_mat(flr.."mat_genre.png")},
{"",""},
})
if cfg.Script_NJob+cfg.Script_NRank>0 then
tab_i({{"Role",""}})
if cfg.Script_NJob==1 then
local sm_njob=nordahl_cfg_3963 and client:GetNJob_Material() or c_mat(flr.."jb_info.png")
tab_i({{"job",":",nordahl_cfg_3963,"GetEXPNJob","GetMaxEXPNJob","nj_bar_color",true,inv_percent,sm_njob,nil,"GetNJobName"}})
elseif RPExtraTeams then
tab_i({{"job",":",{},"ig_job",nil,nil,false,false,c_mat(flr.."mat_job.png")}})
end

if cfg.Script_NRank==1 then
local sm_nrank=nordahl_cfg_3961 and client:GetNRank_Material() or c_mat(flr.."chevrons_test.png")
tab_i({{"Rank",":",nordahl_cfg_3961,"GetEXPNRank","GetMaxEXPNRank","nra_bar_color",true,inv_percent,sm_nrank,nil,"GetNRankName"}})
end
tab_i({{"",""}})
end

if cfg.Script_Money+cfg.Money_System>0 then
local sm_money=c_mat(nordahl_cfg_3927 and dt_flr..nordahl_cfg_3927.mat_money)
tab_i({{"Wallet",""},
{"Money",":",nordahl_cfg_3927,"Money","GetMaxMoney","money_bar_color",false,cfg.money_cur or "$",sm_money},
{"DarkRP Money",":",{money_bar_color=clr_8},"DarkRPMoney",nil,nil,false,"$",sm_money},
{"",""}})
end

if cfg.Script_Karma==1 then
local sm_karma=c_mat(nordahl_cfg_3949 and dt_flr..nordahl_cfg_3949.mat_karma)
tab_i({{"Alignments",""},
{"Karma",":",nordahl_cfg_3949,"Karma","GetMaxKarma","karma_bar_color",false," Karma pts",sm_karma},
{"Reputation",":",nordahl_cfg_3949,"GetKarmaRank",nil,"karma_bar_color",false,false,sm_karma},
{"",""},})
end

tab_i({{"Account",""},
{"Last_Connection",":",{},"ig_lastcon",nil,nil,false,false,c_mat(flr.."mat_lastlog.png")},

})
if cfg.Script_Credit==1 then
local sm_credit=c_mat(nordahl_cfg_3960 and dt_flr..nordahl_cfg_3960.mat_ncredit or flr.."pcredit.png")
tab_i({
{"Credits",":",nordahl_cfg_3960,"Credit",nil,nil,false,cfg.ncredit_currency,sm_credit},
{"",""},})
end
elseif cfg.s_info==3 then
if cfg.Script_Level==1 then
tab_i({{lg.clvl,""},
{"Level",":",nordahl_cfg_3919,"getLevel",nil,nil,false,false,mat_lvl,nil,"Lvl "},
{"Exp",":",nordahl_cfg_3919,"getXP","getMaxXP","bar_color",true,false,c_mat(flr.."mat_xp.png")},
{"",""},})
end

if cfg.Script_NFish==1 then
tab_i({{lg.fsh,""},
{"Level",":",nordahl_cfg_3964,"getNFLevel",nil,nil,false,false,mat_lvl,nil,"Lvl "},
{"Progress",":",nordahl_cfg_3964,"getNFXP","getNFMaxXP","bar_color",true,false,c_mat(flr.."mat_nfish.png"),nil,"Next Level: "},
{"",""}})
end
if cfg.Script_LockPick==1 then
tab_i({{lg.crh,""},
{"Level",":",nordahl_cfg_3956,"getLockPickLevel",nil,nil,false,false,mat_lvl,nil,"Lvl "},
{"Progress",":",nordahl_cfg_3956,"getLockPickXP","getMaxXP","bar_color",true,false,c_mat(flr.."norda_lockp16w.png"),nil,"Next Level: "},
{"",""}})
end
end

local ct,cw=SysTime(),0
iist3.Think=function()cw=(SysTime()-ct)/.3
if cw>1 then cw=1 iist3.Think=nil end
end

local w,h=wide-40,18
local h2=h/2
local ht,s1,s2=h2-h2/2,h2*8,h2*5
for k,v in pairs(tab)do
local v1,v2,v3,v4,v5,v6,v7,v8,v9,v10=v[1],v[2],v[3],v[4],v[5],v[6],v[7],v[8],v[9],v[11] or ""
local mod=cfg.module[v1]

if !mod or mod[1]>=1 then
local lbl=vCrt("DButton",iist3)
lbl:SetText("")
lbl:SetSize(w,h)
local txt=lg[v1] or v1
local val=!v3 and lg.noninstall or v1

if v2=="" then val="" end
local bar_color=v3 and v5 and v3[v6] or clr_mod
v4=v4 and client[v4] or nil
v5=v5 and client[v5] or nil
v10=client[v10] and v3 and client[v10](client)..": " or v10
if !v3 then v10="" end
lbl.Paint=function(p)
local col_v=txt_clr
if txt!="" then
if val!="" then
if v3 and v4 then
val=v4(client)
if isstring(v8)then
val=val..v8
end
if v5 and v7==true then
local mmax=v5(client)
if mmax==0 then
val="Max"
elseif inv_percent then
val=mr(val*cw).." / "..mmax
else
val=mr((val*100/mmax)*cw).."%"
end
end
end

RBox(4,0,0,w,h,cfg.inv_bg_info)
if v6 and v3 and v4 and v5 then
local long=(w*.80*(v4(client)/v5(client)))*cw
SDClr(bar_color)SMat(magic_mat)DTextR(long-110,ht-s1/2.4,200,s1)
rradient(bar_color,0,ht,long,h2)
SDClr(bar_color)SMat(magic_mat)DTextR(long-25,ht-s2/2.4,50,s2)
SDClr(cl_w)DTextR(long-11,ht-s2/2.4,22,s2)
radient(clr_8,0,0,long,h)
end
else
radient(cfg.inv_case_clr,0,h-1,w*cw,1)
col_v=title_clr
end
if inv_icon and v3 and v9 then
SDClr(title_clr)SMat(v9)DTextR(0,0,h,h)
else
SText(txt,f4,5,h/2,col_v,0,1)
end
SText(v10..val,f4,w-5,h/2,col_v,2,1)
end
end

lbl.DoClick=function()
if !v3 then
local z4=DermaMenu()
z4:AddOption(lg.noninstall,function()end):SetImage(flr.."info.png")
z4:AddOption(lg.noninstall2,function()end):SetImage(flr.."info.png")
if mod and mod[3] then
z4:AddOption("Install: "..mod[2].." ?",function()
gui.OpenURL(mod[3])
end):SetImage(flr.."originahl.png")
end
z4pint(z4,Color(255,0,0))
z4:Open()
end
end
end
end
end

if cfg.inv_stats+0==1 then cfg.load_Informations(cfg.s_info)end

local Btab={
{x=scrw-50,i=matool,f=function()
surface.PlaySound(cfg.sound.press)
local z4=DermaMenu()
z4:SetParent(Btn)
local z0,zo0=z4:AddSubMenu("Languages")zo0:SetIcon("flags16/"..Norda_G_Lang..".png")z4pint(z0)
for k,v in ipairs({"fr","gb","es","de","ru"})do
z0:AddOption(v,function()file.Write("norda_cl_data/lg.txt",v)Norda_G_Lang=v lg=cfg["lang_"..v]end):SetImage("flags16/"..v..".png")
end

local sname="Norda Inventory System: "
local tabs={{sname.."Description",""},{sname.."Wiki","/wiki"},{sname.."Changelog","/changelog"},{sname.."Reviews","/reviews-page-1"}}
for k,v in ipairs(tabs)do
z4:AddOption(v[1],function()gui.OpenURL(cfg.o_link..v[2])end):SetImage(flr.."logo_invgrey.png")
end


z4:AddOption("NSoundscape: Client option",function()RCC("nsound_menu")end):SetImage(flr.."wrench.png")

local z0,zo0=z4:AddSubMenu("-Compatible scripts:")zo0:SetIcon(flr.."originahl.png")z4pint(z0)
local count=0
for k,v in pairs(cfg.module)do
count=count+1
z0:AddOption(count..". "..v[2],function()gui.OpenURL(v[3])end)
end
z4pint(z4)
z4:Open()
end},
{x=scrw-25,i=cross,f=function()pma:Close()
end}
}

for k,v in ipairs(Btab)do
local Btn=vCrt("DButton",pma)
Btn:SetText("")
Btn:SetSize(16,16)
Btn:SetPos(v.x,5)
Btn.Paint=function(p,h,w)SDClr(255,255,255,255*cw)SMat(v.i)DTextR(0,0,16,16*cw)end
Btn.DoClick=function()v.f()end
end
end

concommand.Add("norda_inventory",cfg.inventaire_menu)
function cfg.nord_inv_info()CTxt("")CTxt("############")CTxt("FR: Le script nouvelle génération 'norda_inventory_system' n'est pas activé pour ce serveur.")CTxt("Information-Français : https://osgmod.com/fr/help/activer-un-script-sur-gmod")CTxt("__")CTxt("US: The new generation script 'norda_inventory_system' is not Activated for this server.")CTxt("Information-English : https://osgmod.com/en/help/activate-a-script-on-gmod")end
concommand.Add("nord_inv_info",cfg.nord_inv_info)

function cfg.sstm(z4,id64)
local id64=id64
local id=util.SteamIDFrom64(id64)
local grp,zo0=z4:AddSubMenu("Steam")
zo0:SetIcon(flr.."steam.png")
local tab_cmd={{lg.cp.." SteamID",function()SetClipboardText(id)end},{lg.cp.." SteamID64",function()SetClipboardText(id64)end},{lg.op.." Steam Profile",function()gui.OpenURL("https://steamcommunity.com/profiles/"..id64)end},}
for k00,cmda in ipairs(tab_cmd)do
grp:AddOption(cmda[1],function()cmda[2]()end):SetImage(flr.."steam.png")
end
z4pint(grp,bkg or color_black)
end

function cfg.inventory_system(a,b,c)
if c and c[1] then
cfg.inv_activated=c[1]+0
end
if cfg.inv_activated==1 then
local last,cooldown=0,.2
hook.Add("PlayerBindPress","norda_PlayerBindPress_Inventory",function(ply,bind,appui,code)
if cfg.KEY[code] or cfg.bind[bind]==true and appui==true then
local ct=SysTime()
if ct-last>=cooldown then
cfg.inventaire_menu()
last=ct
end
return true
end
end)
else
hook.Remove("PlayerBindPress","norda_PlayerBindPress_Inventory")
end
end

if cfg.Bind_Shortcut==1 then
local shortcut_bind={["slot1"]=1,["slot2"]=2,["slot3"]=3,["slot4"]=4,["slot5"]=5,["slot6"]=6,}

hook.Add("PlayerBindPress","norda_shortcutBind_Inventory",function(ply,bind,appui)
if shortcut_bind[bind] and appui==true then
local id=shortcut_bind[bind]
local client=LocalPlayer()
local lastselection=id
local eqpment=cfg.eqpment_spd
local class=eqpment[id][1]
local size,brd=68,4
local scrw,scrh=ScrW(),ScrH()
local posx,posy=scrw/2-((size+brd)*6)/2,scrh-size-72
local ct,cw,cw2=SysTime(),0
local col_box=Color(fond_block.r,fond_block.g,fond_block.b,fond_block.a)
local alpha=0

for k,v in ipairs(cfg.eqpment_spd)do
if v[1] then v[3]=CheckWPX(v[1],v[2])end
end

hook.Add("HUDPaint","norda_bind_FX",function()
cw=(SysTime()-ct)/.2
cw2=cw
if cw>1 then cw=1 end
if cw2>3 then cw2=3 hook.Remove("HUDPaint","norda_bind_FX")return end
if client.inventaire_open==1 then hook.Remove("HUDPaint","norda_bind_FX")return end
col_box.a=fond_block.a*cw
for i,v in ipairs(cfg.eqpment_spd)do
local class=v[1]
local mdl=v[2]
local i2=i-1
local posx=posx+((size+brd)*i2)
RBox(cfg.inv_case_rnd,posx,posy,size,size,col_box)
if class then
SDClr(cl_w)SMat(v[3])DTextR(posx,posy,size,size)
end
if lastselection==i then
RBox(10,posx+size-20,posy+1,18,18,buttons_block)
else
RBox(10,posx+size-20,posy+1,18,18,col_box)
end
SText(i,f2,posx+size-11,posy+9,cfg.inv_bt_txt,1,1)
end
end)
if class and IsValid(LocalPlayer():GetWeapon(class))then
RCC("use",class)
end
return true
end
end)

end

cfg.weps=cfg.weps or {}
cfg.wep_list=cfg.wep_list or {{},{},{},{},{},{}}

function cfg.generateWeaponTables(ply)
local weps=table.Copy(ply:GetWeapons())or {}
local wep_list={{},{},{},{},{},{}}
local activ_wep=ply:GetActiveWeapon()
if IsValid(activ_wep)then
table.sort(weps,function(a,b)
if a:GetSlot()==b:GetSlot()then
if a:GetSlotPos()==b:GetSlotPos()then
return a:GetClass()< b:GetClass()
else
return a:GetSlotPos()< b:GetSlotPos()
end
else
return a:GetSlot()< b:GetSlot()
end
end)
local phrase=language.GetPhrase
for k,v in ipairs(weps)do
local class,s=v:GetClass(),v:GetSlot()+1
if s<0 or s>6 then continue end
local tab={id=k,ent=v,class=class,name=v.PrintName and phrase(v.PrintName)or phrase(class),slot=s,inhand=inhand==class}
wep_list[s][#wep_list[s]+1]=tab
end
end
cfg.weps=weps
cfg.wep_list=wep_list
end

net.Receive("Download_Inventory",function()
cfg.Norda_Inventory=net.ReadTable()
--CTxt("Inventory Downloaded : "..#cfg.Norda_Inventory.."/128")
if nordahl_cfg_3931 then
nordahl_cfg_3931.character_menu3_reload()
end
end)

local iswep
timer.Simple(0,function()iswep=list.Get("Weapon")end)

net.Receive("Inventory_Stock",function()
local class,qt,notif,mdl=net.ReadString(),net.ReadString()+0,net.ReadString(),net.ReadString()
local qt_dyn=qt
local tab=cfg.Norda_Inventory

local whitelist=cfg.Items_Whitelist[class]
if !iswep[class] then
local StackMax=whitelist.StackMax
if whitelist and StackMax>0 then
for k,v in pairs(tab)do
if v[1]==class and whitelist and qt_dyn>0 then
if v[2]+qt_dyn<=StackMax then
tab[k][2]=tab[k][2]+qt_dyn
qt_dyn=0
elseif v[2]+qt_dyn>StackMax then
local moins=StackMax-v[2]
tab[k][2]=tab[k][2]+moins
qt_dyn=qt_dyn-moins
end
end
end
end
if qt_dyn>0 then table.insert(tab,{class,qt_dyn,mdl})end
else
table.insert(tab,{class,qt_dyn,mdl})
end

if notif=="1" then
cfg.Receive_item(Color(51,153,255),class,qt)
else
CTxt("x"..qt.." '"..class.."' "..lg.inv_info1)
end

timer.Simple(.9,function()if IsValid(inv_admm)then cfg.load_inv()end end)
end)

net.Receive("Inventory_Remove",function()
local id,qt=net.ReadString()+0,net.ReadString()+0
local tab=cfg.Norda_Inventory
local item=tab[id]
tab[id][2]=item[2]-qt
if item[2]<=0 or iswep[item[1]] then
table.remove(cfg.Norda_Inventory,id)
if IsValid(cfg.block1)then cfg.load_inv()end
end
end)

function cfg.Receive_item(col_box,class,qt)
local check_whitelist=cfg.Items_Whitelist[class]
if check_whitelist then
col_box=check_whitelist.Color_fx
end

local count=math.random(0,100)
local client=LocalPlayer()
local pos1=EyePos()
local scrw,scrh=ScrW(),ScrH()
local ct,cw=SysTime(),0
local background=Color(0,0,0,175)
local mat=Material("ngui/originahl_npcs_spawn_creator.png")
for k2,v2 in ipairs({"entities/"..class..".png","entities/"..class,"vgui/entities/"..class..".png","vgui/entities/"..class,"vgui/weapons/"..class})do
if Material(v2):GetName()!="___error" then
mat=Material(v2)
break
end
end
local size=48
local posx,posy,sx,sy=scrw/2,scrh*.25,300,84
local s1,s2,s3,s4=size*8,size*6,size*4,size*2
local p1,p2,p3,p4=posx-s1/2,posx-s2/2,posx-s3/2,posx-s4/2
local y1,y2,y3,y4=posy-s1/2,posy-s2/2,posy-s3/2,posy-s4/2

local white=Color(0,0,0)
local alpha=255
hook.Add("HUDPaintBackground","norda_item_insert_FX"..count,function()
cw=(SysTime()-ct+1)/1
if cw>3 then cw=3 hook.Remove("HUDPaintBackground","norda_item_insert_FX"..count)return end
alpha=255-255*cw/3
col_box=Color(col_box.r,col_box.g,col_box.b,alpha)
white=Color(255,255,255,alpha)
SDClr(col_box)SMat(magic_mat)
DTextR(p1+p1-p1*cw,y1*cw,s1,s1)
DTextR(p2+p2-p2*cw,y2*cw,s2,s2)
DTextR(p3+p3-p3*cw,y3*cw,s3,s3)
SDClr(cl_w)
DTextR(p4+p4-p4*cw,y4*cw,s4,s4)
end)
class=INAME(class)
hook.Add("HUDPaint","norda_item_insert_FX",function()
local cw=cw/3
if cw>=1 then cw=1 hook.Remove("HUDPaint","norda_item_insert_FX")return end
SMat(magic_mat)
SDClr(col_box)
DTextR(p2,y2,s2,s2)
DTextR(p3,y3,s3,s3)
DTextR(p1,y1,s1,s1)
SDClr(white)DTextR(p4,y4,s4,s4)
SText("x"..qt.." "..class,f5,posx,posy+64,white,1,0)
SDClr(white)SMat(mat)DTextR(posx-48,posy-48,96,96)
end)
end

local ENT={Base="base_nor_inventory",Type="anim",Spawnable=false,AdminSpawnable=false}
function ENT:Initialize()self:AddEFlags(EFL_NO_THINK_FUNCTION)end
function ENT:Draw()self:DrawModel()end
scripted_ents.Register(ENT,"base_nor_inventory")

local ENT={Base="norda_fakewep",Type="anim",Spawnable=false,AdminSpawnable=false}
function ENT:Initialize()self:AddEFlags(EFL_NO_THINK_FUNCTION)end
function ENT:Draw()self:DrawModel()end
scripted_ents.Register(ENT,"norda_fakewep")

function cfg.CanAddItem(ply,ent,entclass,qt)
if !IsValid(ent)and !entclass then return 0 end
local class=entclass or ent:GetClass()
if cfg.Items_Blacklist[class] then return 0,"Items: Blacklisted" end
local whitelist=cfg.Items_Whitelist[class]
if !whitelist then return 0,"Items: "..class.." is not whitelisted" end
local StackMax=whitelist.StackMax or 1
if #cfg.Norda_Inventory>=ply:GetMaxInventory()then
for k,v in pairs(cfg.Norda_Inventory)do
if class==v[1] and v[2]<StackMax then return StackMax-v[2] end
end
return 0 end
return StackMax
end

local meta=FindMetaTable("Player")
function meta:CanAddItem(ent,class,qt)return cfg.CanAddItem(self,ent,class,qt)end
function meta:GetItems()return cfg.Norda_Inventory end
function meta:GetItem(class)
local tab=cfg.Norda_Inventory
local class,n=class,0
for k,v in ipairs(tab)do
if class==v[1] then
n=n+v[2]
end
end
return n
end

local SWEP={
Base="norda_hand",
Icon="vgui/entities/norda_hand64.png",
IconOverride="vgui/entities/norda_hand64.png",
Author="Norda",
Contact="",
Purpose="",
Instructions="",
Spawnable=true,
AdminSpawnable=true,
AdminOnly=false,
Category="Norda Scripts",
WorldModel="",
HoldType="normal",
Primary={ClipSize=-1,DefaultClip=-1,Automatic=false,Ammo="none"},
Secondary={ClipSize=-1,DefaultClip=-1,Automatic=false,Ammo="none"},
PrintName="Hands (Inventory)",
DrawAmmo=false,
DrawCrosshair=true,
ViewModelFOV=70,
ViewModelFlip=false,
CSMuzzleFlashes=false,
}

function SWEP:Initialize()self:SetHoldType("normal")end
function SWEP:Deploy()return true end
function SWEP:DrawWorldModel()end
function SWEP:PreDrawViewModel()return true end

function SWEP:Holster()return true end
function SWEP:PrimaryAttack()self.Weapon:SetNextPrimaryFire(SysTime()+.4)return end
if cfg.Hand_Right_Clic==1 then
function SWEP:SecondaryAttack()
local ply=self:GetOwner()
ply:ConCommand("norda_inventory")self.Weapon:SetNextPrimaryFire(SysTime()+.4)return end
else
function SWEP:SecondaryAttack()return end
end
local size=64
local ct,cw,lastid,newid=0,0,-1,-1
local mat=Material("vgui/entities/norda_hand64.png","smooth")
local lg=cfg.lang
local newclass=""
function SWEP:DrawHUD()
local ply=LocalPlayer()
if IsValid(ply) and !ply.inventaire_open then
local tr=ply:GetEyeTrace()
local ent=tr.Entity
local curt=SysTime()
if cfg.effect_run==1 or !IsValid(ent)then ct,cw=curt,0 return end
local class=ent:GetClass()
if !cfg.Items_Whitelist[class] then ct,cw=curt,0 return end
if ply:GetPos():Distance(tr.HitPos)<80 then
local newid=ent:EntIndex()
if lastid!=newid then
lastid=newid
ct,cw=curt,0
else
cw=(curt-ct)/1.2
if cw>1 then cw=1 end
end
local cl_w=Color(255,255,255,255*cw)
if newclass!=class then
newclass=INAME(class)
end
local scrw2=ScrW()/2
local w,h=scrw2+size/2,ScrH()/2
SDClr(cl_w)SMat(mat)DTextR(w-size,h/2+size/2,size,size)
SText(lg.prss_info.." '"..newclass.."'","norxp_xl",scrw2,h/2,cl_w,1,1)
end
end
end

weapons.Register(SWEP,"norda_hand")