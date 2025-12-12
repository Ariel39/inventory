/* 
- Product of osgmod.com -
Script create by Nordahl you can find here : https://osgmod.com/gmod-scripts/3946/gmod-items-banks-individual-storage-system
Profile page of the Creator : https://osgmod.com/profiles/76561198033784269

Gmod Script Market Place : https://osgmod.com/gmod-scripts/page-1

- Do not duplicate or reproduce.
- By buying my scripts you contribute to the creations and the updates
- Dont leak, Lack of recognition fuelled by thanks does not bring food to the table
- Respect my work please

Code Minified with Originahl-Scripts Software : https://osgmod.com/en/help/code-minification-optimisation

The satisfied members who offered the coffee and supported me : https://osgmod.com/coffee
*/

local cfg=nordahl_cfg_3946
local lg=cfg.lang
local matool,matesc,matpnt,matUser,matcross=Material("ngui/norda_huds/wrench.png"),Material("ngui/items_storage16.png"),Material("ngui/norda_huds/paint.png"),Material("ngui/norda_huds/user.png"),Material("ngui/norda_huds/cross.png")
local RBox,SText,SDClr,DTextR,vCrt,SMat=draw.RoundedBox,draw.SimpleText,surface.SetDrawColor,surface.DrawTexturedRect,vgui.Create,surface.SetMaterial
local gradient,gradientr=Material("vgui/gradient-l.png"),Material("vgui/gradient-r.png")
local default_mat_ammo=Material("ngui/norda_huds/no_ammo.png","Smooth")
local f1,f2,f3,f4,f5="norxp_s","norxp_m","norxp_l","norxp_lx","norxp_xl"
local function rradient(r,g,b,a,x,y,w,t)SDClr(r,g,b,a)SMat(gradientr)DTextR(x,y,w,t)end
local function radient(r,g,b,a,x,y,w,t)SDClr(r,g,b,a)SMat(gradient)DTextR(x,y,w,t)end
local ct,cw=0,0
local clr_8,clr_1,cl_w,clr_mod,clr_grey=Color(0,0,0),color_black,color_white,Color(53,123,255),Color(40,40,40,200)

function cfg.z4pint(z4,c_clr)local c=c_clr or clr_8 z4.Paint=function(p,w,h)RBox(4,0,0,w,h,c)RBox(4,2,2,w-4,h-4,cl_w)RBox(4,0,0,16+8,h,c)end end
----------Items Banks / Inventory Style settings----------
cfg.Custom_Fonts="Trebuchet24"--Custom Fonts
cfg.background_color=Color(0,0,0,150)--Background Color of the trading Panel
cfg.buttons_color=Color(255,169,81)--Buttons Color of the trading Panel
cfg.title_color=Color(255,255,255)--Title Color of the trading Panel
cfg.txt_color=Color(255,255,255,200)--Texte Color of the trading Panel
cfg.style_rounded=4--Rounding the corners

cfg.selected=cfg.selected or 1
cfg.mode_admin=cfg.mode_admin or 0
local curtime_base,curt_final=CurTime(),0
local RCC=RunConsoleCommand

local function eRight(ply)
return ply:IsSuperAdmin()or cfg.Admin_GROUP_ACCESS[ply:GetUserGroup()] or cfg.OwnersSteamID64[ply:SteamID64()]
end

local function setcopy(parent,class,name)
local z4=DermaMenu()
z4:SetParent(parent)
z4:AddOption("Name: "..name):SetImage("ngui/norda_huds/info.png")
z4:AddOption("Copy Class Name: "..class,function()SetClipboardText(class)end)
z4:Open()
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

local function drawsmallframe(w,h,col)RBox(0,0,h-1,w,1,col)RBox(0,0,0,1,h,col)RBox(0,0,0,w,1,col)RBox(0,w-1,0,1,h,col)end

local function CheckITMDL(class,mdl,call)
local mat
local size=512 
if mdl=="models/hunter/blocks/cube025x025x025.mdl" or mdl=="" then
mat=Material("vgui/entities/"..class..".png")
elseif mdl!="" then
local str=string.Replace("spawnicons/"..mdl,".mdl","_"..size..".png")
mat=Material(str,"smooth")
if mat:GetName()=="___error" then
local copy=vgui.Create("SpawnIcon")
copy:SetPos(-size,-size)
copy:SetSize(size,size)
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

function cfg.TradForm(cts,icon,title,text,callback,id,max,unique,direction)
local wx,hy=600,150
local wx2=200
local x,y=(ScrW()/2)-(wx/2),(ScrH()/2)-(hy/2)
local syst=SysTime()
local ct,cw=CurTime(),0
local ct2,cw2,ct3,cw3=0,1,0,0
local qt=max
local client=LocalPlayer()
local pnl=vCrt("DFrame")
pnl:SetTitle("")
pnl:SetDraggable(false)
pnl:ShowCloseButton(false)
pnl:MakePopup()
pnl:SetPos(0,0)
pnl:SetSize(ScrW(),ScrH())
pnl.Playmysound=function()
if direction=="left" then
if cfg.Sound_Take!="" then client:EmitSound(cfg.Sound_Take,40,150)end
elseif direction=="right" then
if cfg.Sound_Store!="" then client:EmitSound(cfg.Sound_Store,40,150)end
end
end
surface.PlaySound(cfg.sound.press)
local MouseX,MouseY=gui.MouseX()-64,gui.MouseY()
local mat_dir=Material("ngui/norda_huds/go_"..direction..".png","smooth")
local magic_mat=Material("sprites/light_ignorez")
local movx,movy,sizx,sizy

local ucount,Ccount=cfg.Capacity_Check()
pnl.Paint=function(p,w,h)
cw=(CurTime()-ct)/.2
if cw>1 then cw=1 end
if pnl.Go==true then
cw2=(CurTime()-ct2)/.1
elseif pnl.Go==false then
cw3=(CurTime()-ct3)/.1
if cw3>1 then cw3=1 end
end
Derma_DrawBackgroundBlur(p,syst)
local h2=h/2*cw
local h4=h2/2
if direction=="left" then
movx,movy,sizx,sizy=MouseX-(MouseX*(cw-1*cw3))+(h4)+h4-(h4*cw2),MouseY-(MouseY*cw)+h4,h2-(h2*cw3),h2-(h2*cw3)
elseif direction=="right" then
movx,movy,sizx,sizy=MouseX-(MouseX*cw)+(h4)*cw2,MouseY-(MouseY*cw)+h4,h2-(h2*cw3),h2-(h2*cw3)
end
SDClr(clr_8)SMat(magic_mat)DTextR(movx-sizx*1.5,movy-sizy*1.5,sizx*4,sizy*4)DTextR(movx,movy,sizx,sizy)
SDClr(cl_w)SMat(icon)DTextR(movx,movy,sizx,sizy)
RBox(cfg.style_rounded,x,y,wx,hy*cw,cfg.background_color)
SDClr(cl_w)SMat(icon)DTextR(x+2,y+2,(hy-4)*cw,(hy-4))
RBox(cfg.style_rounded,x+2,y+2,(wx-4)*cw,(hy-4),cfg.background_color)
SText('-'..title..'-',f5,x+(wx/2)*cw,(y+12),title_clr,1,1)
RBox(0,x+20,y+22,(wx-40),1,cfg.background_color)
SText(text,f3,x+(wx/2),y+35,txt_clr,1,1)
if direction=="right" and ucount>=Ccount then
RBox(cfg.style_rounded,w/2-200,h/2-14,400*cw,28,Color(225,0,0))
SText(lg.capmax,f4,w/2,h/2,txt_clr,1,1)
return end
SDClr(cl_w)SMat(mat_dir)DTextR(x+(wx/2)-32,y+35+30,64,64)
end
local btn=vCrt("DButton",pnl)
btn:SetText("")
btn:SetPos(0,0)
btn:SetSize(ScrW(),ScrH())
btn.DoClick=function(p)
if !pnl.Go then
pnl.Go=false
ct3=CurTime()
pnl:AlphaTo(0,.2,0,function()pnl:Remove()end)
pnl:Playmysound()
end
end
btn.Paint=function()end
pnl.Think=function()if !IsValid(cts)then btn:DoClick()end end

if direction=="right" and ucount>=Ccount then return end
local posx=x+10+wx-wx2
if unique==false then
local txt=vgui.Create("DNumSlider",btn)
txt:SetPos(posx,y+hy+(-32-10)*2)
txt:SetSize(wx2-20,32)
txt:SetText("")
txt:SetMin(1)
txt:SetMax(max)
txt:SetValue(max+0)
txt:SetDecimals(0)
txt:SetDark(false)
txt.Paint=function(p,w,h)
RBox(cfg.style_rounded,0,0,w*cw,h,cfg.buttons_color)
SDClr(cl_w)SMat(icon)DTextR(2,2,h-4,h-4)
end

txt.OnValueChanged=function(p)
txt:SetValue(math.Round(p:GetValue()))
qt=txt:GetValue()
end
end

local ok=vCrt("DButton",btn)
ok:SetText("")
ok:SetFont(f1)
ok:SetPos(posx,y+hy+(-32-10)*1)
ok:SetSize(wx2-20,32)
ok.Paint=function(p,w,h)
local font
if(p.Hovered)then
RBox(4,0,0,w*cw,h,cfg.buttons_color)
font=f5
else
RBox(4,2,2,(w-4)*cw,(h-4),cfg.buttons_color)
font=f4
end

if unique==true then
SText("OK",font,w/2,(h/2)*cw,cl_w,1,1)
else
SText("OK(x"..qt..")",font,w/2,(h/2)*cw,cl_w,1,1)
end

end
ok.DoClick=function()
if !pnl.Go then
callback(qt)
pnl.Go=true
ct2=CurTime()-.1
pnl:AlphaTo(0,.4,0,function()pnl:Remove()end)
pnl:Playmysound()
end
end
end

cfg.NordahlMaterial_Tab=cfg.NordahlMaterial_Tab or {}
function cfg.norda_imgtostr(lien,chemin,id,mt_func)
local line=chemin..id
local tab=cfg.NordahlMaterial_Tab[line]
if tab then
return tab,nil
elseif !tab and file.Exists(line,"DATA")then
local mat=Material("data/"..line,"noclamp smooth")
cfg.NordahlMaterial_Tab[line]=mat
return mat,true
end

tab=Material("console/loading","noclamp smooth")
http.Fetch(lien..id,function(body)
file.Write(chemin..id,body)
cfg.NordahlMaterial_Tab[line]=Material("data/"..line,"noclamp smooth")
if mt_func!=nil then mt_func(line)end
end)
return tab,nil
end

function cfg.imgur_sort(lien)
local find=string.match(lien,"imgur.com")
if find then
lien=string.Replace(lien,'https://i.imgur.com/','')
end
return lien
end

function cfg.Dscroll(p)
local roul,b=vCrt("DScrollPanel",p)
local s=roul:GetVBar()
s.Paint=function()end
s.btnUp.Paint=function()end
s.btnDown.Paint=function()end
s.btnGrip.Paint=function(s,w,h)RBox(8,w-6,1,6,h-2,cl_w)end
return roul
end

local btnw=96
local chatTxt=chat.AddText
local function restriction_form(btn,tab,z4,cmd,idx)
z4:AddOption("Lvl Restriction: "..(tab.lvl_r or 0),function()cfg.DCmd(btn,"Level Access","Level Access",function(str)tab.lvl_r=str+0 RCC("itmsbank_options","lvl_r",str+0)end,matool,tab.lvl_r or 0)end):SetImage("ngui/norda_huds/mat_lvl.png")

z4:AddOption("Restriction Karma points: "..(tab.rep_r or-1),function()cfg.DCmd(btn,"Restriction Karma points","Restriction by Reputation",function(str)tab.rep_r=str+0 RCC("itmsbank_options","rep_r",str+0)end,matool,tab.rep_r or-1)end):SetImage("ngui/norda_huds/karma16.png")

local z0,zo0=z4:AddSubMenu("Ranks Access:")
zo0:SetIcon("ngui/norda_huds/valid.png")
for _,v in pairs(cfg.itemstore_Ranks_list)do
local rank_list=tab.rank_r or {}
if rank_list[v] then
z0:AddOption(v,function()RCC(cmd,"rank_r",v,0,idx)rank_list[v]=nil end):SetImage("ngui/norda_huds/valid.png")
else
z0:AddOption(v,function()RCC(cmd,"rank_r",v,1,idx)rank_list[v]=1 end):SetImage("ngui/norda_huds/cross.png")
end
end
cfg.z4pint(z0)

local z0,zo0=z4:AddSubMenu("Jobs Access:")
zo0:SetIcon("ngui/norda_huds/mat_job.png")
if RPExtraTeams then
local tabbbbb={}
for k,v in pairs(RPExtraTeams)do
tabbbbb[v.name]=1
end
for _,v in pairs(tabbbbb)do
local job_r=tab.job_r or {}
if job_r[_] then
z0:AddOption(_,function()RCC(cmd,"job_r",_,0,idx)job_r[_]=nil end):SetImage("ngui/norda_huds/valid.png")
else
z0:AddOption(_,function()RCC(cmd,"job_r",_,1,idx)job_r[_]=1 end):SetImage("ngui/norda_huds/cross.png")
end
end
else
z0:AddOption("The DarkRP base is not installed or the Norda job system is missing to use Jobs Restriction"):SetImage("ngui/norda_huds/info.png")
end
cfg.z4pint(z0)
local z0,zo0=z4:AddSubMenu("Job CATEGORIES Access:")
zo0:SetIcon("ngui/norda_huds/mat_job.png")
if RPExtraTeams then
local tabbbbb={}
for k,v in pairs(RPExtraTeams)do
tabbbbb[v.category]=1
end
for _,v in pairs(tabbbbb)do
local jobc_r=tab.jobc_r or {}
if jobc_r[_] then
z0:AddOption(_,function()RCC(cmd,"jobc_r",_,0,idx)jobc_r[_]=nil end):SetImage("ngui/norda_huds/valid.png")
else
z0:AddOption(_,function()RCC(cmd,"jobc_r",_,1,idx)jobc_r[_]=true end):SetImage("ngui/norda_huds/cross.png")
end
end
else
z0:AddOption("The DarkRP base is not installed or the Norda job system is missing to use Jobs Restriction"):SetImage("ngui/norda_huds/info.png")
end
cfg.z4pint(z0)
cfg.z4pint(z4)
end

function cfg.DCmd(cts,title,text,callback,icon,path)
local wx,hy,bx=600,150,5
local x,y=(ScrW()/2)-(wx/2),(ScrH()/2)-(hy/2)
local syst,ct,cw=SysTime(),CurTime(),0
local pnl=vCrt("DFrame")
pnl:SetDraggable(false)
pnl:ShowCloseButton(false)
pnl:SetPos(0,0)
pnl:SetSize(ScrW(),ScrH())
pnl:SetTitle("")
pnl:MakePopup()
pnl.Paint=function(p,w,h)
Derma_DrawBackgroundBlur(p,syst)
cw=(CurTime()-ct)/.3
if cw>1 then cw=1 end
RBox(8,x,y,wx,hy*cw,clr_grey)
SText('-'..title..'-',f5,x+(wx/2),(y+12)*cw,cl_w,1,1)
SText(text,f4,x+(wx/2),y+35,cl_w,1,1)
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
RBox(4,2,2,w-4,h-4,clr_8)
SDClr(cl_w)
SMat(icon)
DTextR(8,8,16,16)
end

local txt=vCrt("DTextEntry",cmd)
txt:SetUpdateOnType(true)
txt:SetFont(f5)
txt:SetDrawLanguageID(false)
txt:SetPos(bx+30,bx)
txt:SetSize(wx-20-bx*2-30,32-bx*2)
if path then
txt:SetText(path)
else
txt:SetText("")
end
txt:SetEnterAllowed(true)
txt:SetEditable(true)
txt:SetTextColor(Color(clr_1.r,clr_1.g,clr_1.b))
txt.Paint=function(p,w,h)
local b=p:HasFocus()
RBox(4,0,0,w,h*cw,cl_w)
p:DrawTextEntryText(p:GetTextColor(),p:GetHighlightColor(),p:GetCursorColor())
end

local ok=vCrt("DButton",btn)
ok:SetText("")
ok:SetFont(f1)
ok:SetPos(x+10,y+hy+(-32-10)*1)
ok:SetSize(wx-20,32)
ok.Paint=function(p,w,h)
local col1,col2=clr_1,clr_8
if(p.Hovered)then
col1,col2=col2,col1
end
RBox(4,0,0,w,h*cw,col2)RBox(4,2,2,w-4,(h-4)*cw,col1)
SText("OK or press(Enter)",f4,w/2,(h/2)*cw,cl_w,1,1)
end
txt.OnEnter=function()ok:DoClick()end
ok.DoClick=function()
callback(txt:GetValue())
btn:DoClick()
end
end

local scrw,scrh=1000,ScrH()/1.5

local function carre_draw(w,h,cw,clr,txt,s)
RBox(0,2,2,w-4,2*cw,clr)
RBox(0,2,h-4,s,2*cw,clr)
RBox(0,w-s-2,h-4,s,2*cw,clr)
RBox(0,2,4,2,h-6*cw,clr)
RBox(0,w-4,4,2,h-6*cw,clr)
SText(txt,f4,w/2,12,clr,1,1)
end

local function PHovered(p,w,h,col1,col2,ft,str)
if(p.Hovered)then
col1,col2,ft=col2,col1,f28
end
if str then RBox(8,1,1,w-2,h-2,col2)SText(str,ft,w/2,h/2-1,col1,1,1)end
return col1,col2,ft
end

function cfg.alpha(obg)obg:SetAlpha(0)obg:AlphaTo(255,.3)end
function cfg.Capacity_Check()return table.Count(cfg.itm_list),cfg.Items_Banks_Capacity_base+(LocalPlayer().itmbank_lvl*cfg.Items_Banks_capacity_per_lvl)end
local casepx=62
local flr="ngui/norda_huds/"

cfg.load_panels_gauche=function(pma)
local client=LocalPlayer()
local wide,tall=ScrW()/2-100,scrh
local posx,posy=50,ScrH()/2-tall/2
local ct2,cw2=CurTime(),0
local ct3,cw3=ct2,0
local dw,dt=160,26
local bgsx,bgsy=wide-20-dw-10,tall-35-10
cfg.title2=""
local title=""
local block=vCrt("DButton",pma)
cfg.alpha(block,.5)
block:SetText("")
block:SetPos(posx,posy)
block:SetSize(wide,tall)
block:MakePopup("")
block.Paint=function(p,w,h)
RBox(cfg.style_rounded,0,0,w,h,cfg.background_color)
SText(title,f5,(wide/2-dw/2)*cw2,16,cfg.title_color,1,1)
end

block.Think=function()
cw2=(CurTime()-ct2)/.2
cw3=(CurTime()-ct3)/.2
if cw2>1 then cw2=1 end
if cw3>1 then cw3=1 end

calw,calx=casepx/2-(casepx/2*cw2),casepx*cw2
calw2,calx2=casepx/2-(casepx/2*cw3),casepx*cw3
end

local s_3=cfg.Dscroll(block)
s_3:SetPos(10,35)
s_3:SetSize(bgsx,bgsy)
local iist3=cfg.ist(s_3)
iist3:SetPos(20,5)
iist3:SetSize(bgsx-40,bgsy)

local cfg2=nordahl_cfg_3939
local inv_tab={}
if cfg2 then
inv_tab=cfg2.Norda_Inventory
end

local cfg3=nordahl_cfg_3941
local pok_tab={}
if cfg3 then
pok_tab=cfg3.Norda_Pocket
end

local stat2,stat3

function cfg.load_user_panels()
iist3:Clear()
cfg.alpha(iist3,.5)
ct3,cw3=CurTime(),0
stat3(stat2,stat3)
for i=1,78 do
local itm=vCrt("DButton",iist3)
itm:SetText("")
itm:SetSize(casepx,casepx)
itm.Paint=function(p,w,h)
RBox(cfg.style_rounded,calw2+1,calw2+1,calx2-2,calx2-2,p:IsHovered()and cfg.buttons_color or cfg.background_color)
end
end
end

function cfg.ligne__equiments()
title=lg.trfr_wep
ct3,cw3=CurTime(),0
local wep_tab=client:GetWeapons()

for k,v in pairs(wep_tab)do
local class=v:GetClass()

if cfg.Items_Blacklist[class] then continue end

local itm=vCrt("DButton",iist3)
itm:SetText("")
itm:SetSize(casepx,casepx)
local name,clip1,clip2=INAME(class),v:Clip1(),v:Clip2()

local wi1,wi2=0,0
if clip1>-1 then
surface.SetFont(f1)
wi1=surface.GetTextSize(clip1)
end
if clip2>-1 then
surface.SetFont(f1)
wi2=surface.GetTextSize(clip2)
end

local mat_wep
if cfg.Items_Custom_Icon[class] then
local mat0=Material(cfg.Items_Custom_Icon[class],"Smooth")
if mat0:GetName()!="___error" then
mat_wep=mat0
end
end

if !mat_wep then
if cfg.mode_item_image==0 then
mat_wep=Material("vgui/entities/"..class..".png","smooth")
if mat_wep:GetName()=="___error" then mat_wep=Material("entities/"..class..".png","smooth")end
mat_wep=NoError(mat_wep)
else
mat_wep=CheckITMDL(class,v:GetModel(),function(png)mat_wep=png end)
end
end

itm.Paint=function(p,w,h)
RBox(cfg.style_rounded,calw2+1,calw2+1,calx2-2,calx2-2,cfg.background_color)
if IsValid(v)then
SDClr(cl_w)SMat(mat_wep)DTextR(0,0,calx2,calx2)
end
RBox(4,1,0,w-2,15,cfg.background_color)
if p:IsHovered()then drawsmallframe(w,h*cw3,cfg.buttons_color)title=name end
SText(name,f1,w/2,0,cfg.inv_bt_txt,1,0)
if clip1>-1 then
RBox(4,1,h-14,wi1+3,13,cfg.background_color)
SText(clip1,f1,2,(h-8)*cw3,cfg.inv_bt_txt,0,1)
end
if clip2>-1 then
RBox(4,w-wi2-3,h-14,wi2+3,13,cfg.background_color)
SText(clip2,f1,w-1,(h-8)*cw3,cfg.inv_bt_txt,2,1)
end
end

itm.DoClick=function()
cfg.TradForm(pma,mat_wep,name,lg.tr_wep.." "..lg.tk_chst,function(str)RCC("norda_bank_add_itm","equipment",class,str+0)end,class,clip1,true,"right")
end
itm.DoRightClick=function()
setcopy(itm,class,name)
end
end
end

function cfg.ligne__munitions()
title=lg.trfr_mun
ct3,cw3=CurTime(),0
local amo_tab=client:GetAmmo()

for k,qt in pairs(amo_tab)do
local name=game.GetAmmoName(k)
local mat_ammo=default_mat_ammo
local qt=qt

if cfg.Items_Custom_Icon[name] then
local mat0=Material(cfg.Items_Custom_Icon[name],"Smooth")
if mat0:GetName()!="___error" then
mat_ammo=mat0
end
end

local itm=vCrt("DButton",iist3)
itm:SetText("")
itm:SetSize(casepx,casepx)

local wi1=0
if qt>-1 then
surface.SetFont(f2)
wi1=surface.GetTextSize("x"..qt)
end

itm.Paint=function(p,w,h)
RBox(cfg.style_rounded,calw2,calw2,calx2,calx2,cfg.background_color)
SDClr(cl_w)SMat(mat_ammo)DTextR(calw2+1,calw2+1,calx2-2,calx2-2)
RBox(4,1,0,w-2,15,cfg.background_color)
if p:IsHovered()then drawsmallframe(w,h*cw3,cfg.buttons_color)title=name end
SText(name,f1,w/2,0,cfg.inv_bt_txt,1,0)
RBox(4,w-wi1-4,h-17,wi1+3,16,cfg.background_color)
SText("x"..qt,f2,w-2,(h-10)*cw3,cfg.inv_bt_txt,2,1)
end

itm.DoClick=function()
if qt<=0 then return end
cfg.TradForm(pma,mat_ammo,"Ammunitions: "..name,lg.tr_amo.." "..lg.tk_chst,function(str)RCC("norda_bank_add_itm","ammo",name,str+0)end,class,qt,false,"right")
end

itm.DoRightClick=function()
setcopy(itm,name,name)
end

end
end

function cfg.ligne__inventaire()
local inv_limit="-"..#client:GetItems().." / "..client:GetMaxInventory()
title=lg.trfr_inv..inv_limit
ct3,cw3=CurTime(),0

local Wlist
if cfg2 then
Wlist=cfg2.Items_Whitelist
end

for k,v in pairs(inv_tab)do
local cls,qt=v[1],v[2]
local name=INAME(cls)
local mat
if cfg.mode_item_image==0 then
mat=Material("vgui/entities/"..cls..".png","smooth")
if mat:GetName()=="___error" then mat=Material("entities/"..cls..".png","smooth")end
mat=NoError(mat)
else
mat=CheckITMDL(cls,v[3],function(png)mat=png end)
end

local itm=vCrt("DButton",iist3)
itm:SetText("")
itm:SetSize(casepx,casepx)

local rcol,ctab=Color(0,0,0,255),Wlist[cls]
if ctab then
rcol=ctab.Color_fx
rcol=Color(rcol.r,rcol.g,rcol.b,100)
end

local wi1=0
if qt>-1 then
surface.SetFont(f4)
wi1=surface.GetTextSize("x"..qt)
end

itm.Paint=function(p,w,h)
if cfg2.inv_rarity_clr+0==1 then RBox(cfg2.inv_case_rnd,calw+1,calw+1,calx-2,calx-2,rcol)else RBox(cfg2.inv_case_rnd,calw+1,calw+1,calx-2,calx-2,cfg2.inv_case_bg)end
RBox(cfg.style_rounded,calw2+1,calw2+1,calx2-2,calx2-2,cfg.background_color)
if p:IsHovered()then drawsmallframe(w,h*cw3,cfg.buttons_color)title=name.."-"..#client:GetItems().." / "..client:GetMaxInventory()end
SDClr(cl_w)SMat(mat)DTextR(calw,calw,calx,calx)
RBox(4,w-wi1-4,h-17,wi1+3,16,cfg.background_color)
SText("x"..qt,f4,(w-2)*cw3,(h-10)*cw3,cfg.inv_bt_txt,2,1)
end
itm.DoClick=function()
cfg.TradForm(pma,mat,lg.trfr_inv..": "..name,lg.tr_inv.." "..lg.tk_chst,function(str)RCC("norda_bank_add_itm","inventory",cls,str+0,k)end,cls,qt,false,"right")
end

itm.DoRightClick=function()
setcopy(itm,cls,name)
end

end
end

function cfg.ligne__pocket()
local inv_limit=" "..#client:GetPocketItems().." / "..client:GetMaxPocket()
title=lg.trfr_pok..inv_limit
ct3,cw3=CurTime(),0

for k,v in pairs(pok_tab)do
local cls,qt,mdl=v[1],v[2],v[3]
local name=INAME(cls)
local mat

if cfg.mode_item_image==0 then
mat=Material("vgui/entities/"..cls..".png","smooth")
if mat:GetName()=="___error" then mat=Material("entities/"..cls..".png","smooth")end
mat=NoError(mat)
else
mat=CheckITMDL(cls,v[3],function(png)mat=png end)
end

local itm=vCrt("DButton",iist3)
itm:SetText("")
itm:SetSize(casepx,casepx)

local wi1=0
if qt>-1 then
surface.SetFont(f4)
wi1=surface.GetTextSize("x"..qt)
end

itm.Paint=function(p,w,h)
RBox(cfg2.inv_case_rnd,calw+1,calw+1,calx-2,calx-2,cfg2.inv_case_bg)
RBox(cfg.style_rounded,calw2+1,calw2+1,calx2-2,calx2-2,cfg.background_color)
if p:IsHovered()then drawsmallframe(w,h*cw3,cfg.buttons_color)title=name.."-"..#client:GetPocketItems().." / "..client:GetMaxPocket()end
SDClr(cl_w)SMat(mat)DTextR(calw,calw,calx,calx)
RBox(4,w-wi1-4,h-17,wi1+3,16,cfg.background_color)
SText("x"..qt,f4,w-2,(h-10)*cw3,cfg.inv_bt_txt,2,1)
end
itm.DoClick=function()
if qt<=0 then return end
cfg.TradForm(pma,mat,lg.trfr_pok..": "..name,lg.tr_pok.." "..lg.tk_chst,function(str)RCC("norda_bank_add_itm","pocket",cls,str+0,k)end,cls,qt,true,"right")
end
itm.DoRightClick=function()
setcopy(itm,cls,name)
end
end
end

function cfg.ligne__darkrppocket()
title=lg.trfr_darkrpok
ct3,cw3=CurTime(),0

local darkrpok_tab={}
if LocalPlayer().getPocketItems then
darkrpok_tab=table.Copy(LocalPlayer():getPocketItems())
end

for k,v in pairs(darkrpok_tab)do
local cls=v.class
local name=INAME(cls)
local mat

local itm=vCrt("SpawnIcon",iist3)
itm:SetSize(casepx,casepx)
    itm:SetModel(v.model)

itm.DoClick=function()
cfg.TradForm(pma,mat,lg.trfr_pok.." DarkRP: "..name,lg.tr_pok.." "..lg.tk_chst,function(str)RCC("norda_bank_add_itm","darkrpok",cls,1,k)end,cls,qt,true,"right")
end
itm.DoRightClick=function()
setcopy(itm,cls,name)
end
end
end

local tab={
{lg.c_eqp,1,true,Material(flr.."logo_pok16.png","smooth"),"wep",cfg.ligne__equiments,"options_weapons"},
{lg.c_amo,1,true,Material(flr.."logo_pok16.png","smooth"),"mun",cfg.ligne__munitions,"options_ammos"},
{""},
{lg.c_inv,nordahl_cfg_3939,true,Material(flr.."logo_invgrey.png","smooth"),"inv",cfg.ligne__inventaire,"options_inventory_items"},
{lg.c_pok,nordahl_cfg_3941,true,Material(flr.."logo_pok16.png","smooth"),"pok",cfg.ligne__pocket,"options_pocket_items"},
{""},
{lg.c_dpk,RPExtraTeams,true,Material(flr.."logo_pok16.png","smooth"),"darkrpok",cfg.ligne__darkrppocket,"options_DarkRP_pocket_items"},
}
local avat=vgui.Create("AvatarImage",block)
avat:SetSize(dw-40,dw-40)
avat:SetPos(wide-dw-10+20,35+20)
avat:SetPlayer(LocalPlayer(),dw)
for k,v in pairs(tab)do
if cfg[v[7]]==0 then continue end
local Btn=vCrt("DButton",block)
Btn:SetText("")
Btn:SetSize(dw,dt)
Btn:SetPos(wide-dw-10,dw+35+(dt+5)*(k-1))
Btn.Paint=function(p,w,h)
if #v>1 then
RBox(4,0,0,dw,dt,cfg.selected==k and cfg.buttons_color or cfg.background_color)
if p:IsHovered()then RBox(6,w-4,0,4,dt,cfg.buttons_color)end
end
SText(v[1],f4,dw/2,dt/2,cl_w,1,1)
end
Btn.DoClick=function()
if #v>1 then
if v[2]!=nil then
surface.PlaySound(cfg.sound.press)
cfg.selected=k
stat2,stat3=v[5],v[6]
cfg.load_user_panels()
else
local z4=DermaMenu()
z4:SetParent(Btn)
if v[7]=="options_inventory_items" then
z4:AddOption("Script Absent: Gmod Advanced Inventory System,Disable this button with cfg."..v[7].."=0",function()gui.OpenURL(cfg.Website.."/gmod-scripts/3939/gmod-advanced-inventory-system")end):SetImage("ngui/norda_huds/info.png")
elseif v[7]=="options_pocket_items" then
z4:AddOption("Script Absent: Gmod Pocket System without DarkRP,Disable this button with cfg."..v[7].."=0",function()gui.OpenURL(cfg.Website.."/gmod-scripts/3941/gmod-pocket-system-without-gamemode")end):SetImage("ngui/norda_huds/info.png")
elseif v[7]=="options_DarkRP_pocket_items" then
z4:AddOption("Script Absent: DarkRP is not installed or not launched,Disable this button with cfg."..v[7].."=0",function()gui.OpenURL(cfg.Website.."/gmod-scripts/3941/gmod-pocket-system-without-gamemode")end):SetImage("ngui/norda_huds/info.png")
end
cfg.z4pint(z4)
z4:Open()
end
end
end
timer.Simple(.2,function()if cfg.selected==k and IsValid(Btn)then Btn:DoClick()end end)
end
end

cfg.itm_list=cfg.itm_list or {}
function cfg.bank_inventaire(pma)
local cfg2=nordahl_cfg_3939
pma.ist:Clear()
local client=LocalPlayer()
local ct3,cw3=CurTime(),0
local calw2,calx2=0,0
pma.ist.Think=function(p,w,h)
cw3=(CurTime()-ct3)/.2
if cw3>1 then cw3=1 end
calw2,calx2=casepx/2-(casepx/2*cw3),casepx*cw3
end
local itmbklvl=LocalPlayer().itmbank_lvl
local ucount=table.Count(cfg.itm_list)
local count=cfg.Items_Banks_Capacity_base+(itmbklvl*cfg.Items_Banks_capacity_per_lvl)-ucount
local getweaps=list.Get("Weapon")

local Wlist
if cfg2 then
Wlist=cfg2.Items_Whitelist
end

for k,v in pairs(cfg.itm_list)do
local cat,cls,qt,mdl=v[1],v[2],v[3]+0,v[4] or ""
local name=INAME(cls)
local mat

if cat=="ammo" then mat=default_mat_ammo end

local Custom_Icon=cfg.Items_Custom_Icon[cls] or cfg.Items_Custom_Icon[name]
if Custom_Icon then
local mat0=Material(Custom_Icon,"Smooth")
if mat0:GetName()!="___error" then
mat=mat0
end
end

if !mat then
if cfg.mode_item_image==0 then
mat=Material("vgui/entities/"..cls..".png","smooth")
if mat:GetName()=="___error" then mat=Material("entities/"..cls..".png","smooth")end
mat=NoError(mat)
else
mat=CheckITMDL(cls,mdl,function(png)mat=png end)
end
end

local rcol=Color(0,0,0,255)
if Wlist and Wlist[cls] then
rcol=Wlist[cls].Color_fx
rcol=Color(rcol.r,rcol.g,rcol.b,100)
end

local itm=vCrt("DButton",pma.ist)
itm:SetText("")
itm:SetSize(casepx,casepx)
itm.Paint=function(p,w,h)
if cfg.items_cat_color==1 and cfg2 then
if cfg2.inv_rarity_clr+0==1 then RBox(cfg2.inv_case_rnd,calw+1,calw+1,calx-2,calx-2,rcol)else RBox(cfg2.inv_case_rnd,calw+1,calw+1,calx-2,calx-2,cfg2.inv_case_bg)end
else
RBox(cfg.style_rounded,calw+1,calw+1,calx-2,calx-2,cfg.background_color)
end
SDClr(cl_w)SMat(mat)DTextR(calw,calw,calx,calx)
if qt>=0 then
surface.SetFont(f4)
local wi=surface.GetTextSize(qt)
RBox(4,w-wi-6,h-17,wi+4,15,cfg.background_color)
SText(qt,f4,w-3,h-10,cfg.txt_color,2,1)
end
if p:IsHovered()then drawsmallframe(w,h,cfg.buttons_color)cfg.title2=name end
RBox(4,1,0,w-2,15,cfg.background_color)
SText(name,f1,w/2,0,cfg.inv_bt_txt,1,0)
end
itm.DoFunc=function(categorie,unik)cfg.TradForm(pma,mat,lg.tr_tk..": "..lg["stk_t_"..categorie],lg.tr_pok,function(str)RCC("norda_bank_rem_itm",categorie,k,cls,str+0)end,cls,qt,unik,"left")
end
itm.DoClick=function()
--if count<=0 then return end
local weap=getweaps[cls]
local AmmoID=game.GetAmmoID(cls)
if weap then
if client:HasWeapon(cls)==true then
local z4=DermaMenu()
z4:AddOption(name.." "..lg.al_qp):SetImage("ngui/norda_huds/cross.png")
cfg.z4pint(z4,Color(255,0,0))
z4:Open()
return end
itm.DoFunc("equipment",true)
elseif AmmoID!=-1 then
itm.DoFunc("ammo")
elseif !weap then
local z4=DermaMenu()

if cfg.options_inventory_items==1 then
if !nordahl_cfg_3939 then
z4:AddOption("Norda Inventory system is not installed. Disable this line with cfg.options_inventory_items=0 in config file"):SetImage("ngui/norda_huds/info.png")
elseif cfg.options_pocket_items+cfg.options_DarkRP_pocket_items==0 then
itm.DoFunc("inventory")
else
z4:AddOption(lg.stk_t_inventory.."("..#client:GetItems().." / "..client:GetMaxInventory()..")",function()itm.DoFunc("inventory")end):SetImage("ngui/norda_huds/info.png")
end
end
if cfg.options_pocket_items==1 then
if !nordahl_cfg_3941 then
z4:AddOption("Norda pocket system is not installed. Disable this line with cfg.options_pocket_items=0 in config file"):SetImage("ngui/norda_huds/info.png")
elseif cfg.options_inventory_items+cfg.options_DarkRP_pocket_items==0 then
itm.DoFunc("pocket")
else
z4:AddOption(lg.stk_t_pocket.."("..#client:GetPocketItems().." / "..client:GetMaxPocket()..")",function()itm.DoFunc("pocket")end):SetImage("ngui/norda_huds/info.png")
end
end
if cfg.options_DarkRP_pocket_items==1 then
if cfg.options_inventory_items+cfg.options_pocket_items==0 then
itm.DoFunc("darkrpok")
else
z4:AddOption(lg.stk_t_darkrpok,function()itm.DoFunc("darkrpok")end):SetImage("ngui/norda_huds/info.png")
end
end
cfg.z4pint(z4)
z4:Open()
end
end
end

for i=1,count do
local itm=vCrt("DButton",pma.ist)
itm:SetText("")
itm:SetSize(casepx,casepx)
itm.Paint=function(p,w,h)
if p:IsHovered()then cfg.title2="Slot "..(i+ucount)end
RBox(cfg.style_rounded,calw2+1,calw2+1,calx2-2,calx2-2,p:IsHovered()and cfg.buttons_color or cfg.background_color)
end
end
local lock64=Material("ngui/norda_huds/lock64.png")
local count2=cfg.Items_Banks_Capacity_base+(cfg.Items_Banks_capacity_per_lvl*cfg.Items_Banks_Account_MaxLvl)-count
local col_red=Color(255,0,0,50)
for i=1,count2 do
local itm=vCrt("DButton",pma.ist)
itm:SetText("")
itm:SetSize(casepx,casepx)
itm.Paint=function(p,w,h)
if p:IsHovered()then cfg.title2="Locked Slot "..(i+count+ucount)end
RBox(cfg.style_rounded,calw2+1,calw2+1,calx2-2,calx2-2,p:IsHovered()and cfg.buttons_color or cfg.background_color)
SDClr(255,255,255,255)SMat(lock64)DTextR(0,0,w,h)
end
itm.DoClick=function()
surface.PlaySound(cfg.sound.press)
local z4=DermaMenu()
z4:SetParent(itm)
z4:AddOption("Unlock?",function()cfg.skins_question()end):SetImage("ngui/norda_huds/info.png")
cfg.z4pint(z4)
z4:Open()
end
end
end

function cfg.npcs_store_loot_droite(pma)
scrh=790
pma:PMA_Update()
pma:SetX(ScrW()/2+50)
cfg.load_panels_gauche(pma)
end

function cfg.itmbanks_lvl_upgrade(pma)
scrh=500
pma:PMA_Update()
local ist=pma.ist
ist:Clear()

local client=LocalPlayer()
local wide,tall=ScrW()/2-100,scrh
local posx,posy=50,ScrH()/2-tall/2
local ct2,cw2=CurTime(),0
local block=vCrt("DButton",ist)
cfg.alpha(block,.5)
block:SetText("")
block:SetPos(posx,posy)
block:SetSize(wide-45,165)
local itmbklvl=LocalPlayer().itmbank_lvl
local nextlvl=itmbklvl+1
local nextstr=nextlvl.."("..lg.cost.." "..cfg.Items_Banks_price_perLvl*nextlvl..cfg.Items_Banks_currency..")"
block.Paint=function(p,w,h)
RBox(8,0,0,w,h,cfg.background_color)
SText("-"..lg.pgr_1.."-",f5,w/2,20*cw2,cfg.title_color,1,1)
SText(lg.prg_2,f4,50,(20+50)*cw2,cfg.title_color,0,1)SText("LVL "..itmbklvl.." / "..cfg.Items_Banks_Account_MaxLvl,f4,w-50,(20+50)*cw2,cfg.title_color,2,1)
SText(lg.prg_3,f4,50,(20+80)*cw2,cfg.title_color,0,1)SText(cfg.Items_Banks_Capacity_base+cfg.Items_Banks_capacity_per_lvl*itmbklvl,f4,w-50,(20+80)*cw2,cfg.title_color,2,1)
if itmbklvl>=cfg.Items_Banks_Account_MaxLvl then
RBox(8,100,20+100,w-200,24,cfg.buttons_color)
SText(lg.prg_6,f4,w/2,(20+110)*cw2,cfg.title_color,1,1)
else
SText(lg.prg_4,f4,50,(20+110)*cw2,cfg.title_color,0,1)SText(cfg.Items_Banks_price_perLvl*nextlvl..cfg.Items_Banks_currency,f4,w-50,(20+110)*cw2,cfg.title_color,2,1)
end
end
block.Think=function()
cw2=(CurTime()-ct2)/.2
if cw2>1 then cw2=1 end
end
local buttons={
{lg.prg_5..": LVL "..itmbklvl.." > "..nextstr,function()
if !LocalPlayer().getMoney and cfg.Money_System==0 then
local z4=DermaMenu()
z4:AddOption(lg.mon0,function()gui.OpenURL("https://osgmod.com/gmod-scripts/3927/gmod-money-system-hud-maker")end):SetImage("ngui/norda_huds/info.png")
z4:AddOption(lg.mon1,function()gui.OpenURL("https://osgmod.com/gmod-scripts/3927/gmod-money-system-hud-maker")end):SetImage("ngui/norda_huds/logo_cashgrey.png")
cfg.z4pint(z4)
z4:Open()
else
if LocalPlayer():getMoney()>=cfg.Items_Banks_price_perLvl*nextlvl then
pma:Close()RCC("norda_bank_upgrade")
else
local z4=DermaMenu()
z4:AddOption(lg.nomoney..": "..lg.cost.." "..cfg.Items_Banks_price_perLvl*nextlvl..cfg.Items_Banks_currency):SetImage("ngui/norda_huds/cross.png")
cfg.z4pint(z4)
z4:Open()
end
end
end},
{lg.rtn,function()cfg.skins_question()end}
}
if itmbklvl>=cfg.Items_Banks_Account_MaxLvl then
buttons={{"Ok",function()pma:Close()end},}
end

for k,v in pairs(buttons)do
local Btn=vgui.Create("DButton",ist)
Btn:SetText("")
Btn:SetSize(wide-10-45,28)
Btn.Paint=function(p,w,h)
local mi=w/2
rradient(0,0,0,255,mi,0,mi,h)
if p.Hovered then
rradient(255,255,255,255,0,h-1,w,1)
SText("► "..v[1],f5,w-15,(h/2)*cw2,Color(255,255,255,255*cw2),2,1)
else
SText(v[1],f4,w-15,(h/2)*cw2,Color(255,255,255,255*cw2),2,1)
end
end
Btn.DoClick=v[2]
end
end

function cfg.ist(scrl)
local i=vCrt("DIconLayout",scrl)
i:SetSize(scrw-50,scrh-80)
i:SetPos(0,0)
i:SetSpaceX(4)
i:SetSpaceY(4)
i:SetBGColor(255,255,0,255)
i:SetPaintBackgroundEnabled(true)
return i
end

function cfg.Label(parent,text)
local lbl=vCrt("DLabel",parent)
lbl:SetText("")
lbl:SetSize(scrw-30,20)
lbl.Paint=function(p,w,h)
SText(text,f4,w,h*.4,cl_w,2,1)
end
end
function cfg.Button(parent,text,icon)
local btn=vCrt("DButton",parent)
btn:SetText("")
btn:SetSize(scrw-30,20)
local mat=Material(icon,"smooth")
btn.Paint=function(p,w,h)
RBox(4,0,0,w,h,clr_grey)
RBox(4,0,0,h,h,cl_w)
SText(text,f4,w/2+10,h/2,cl_w,1,1)
SDClr(cl_w)SMat(mat)DTextR(2,(h/2)-8,16,16)
end
return btn
end

function cfg.TextEntry(parent,cmd,text,multiline,update)
local c3=cfg.settings
local text=c3[cmd]
local txt=vCrt("DTextEntry",parent)
txt:SetUpdateOnType(true)
txt:SetFont(f3)
txt:SetDrawLanguageID(false)
txt:DockMargin(0,10,0,0)
txt:SetText(text)
txt:SetTall(22)
txt:SetWide(scrw-30)
txt:SetEnterAllowed(true)
txt:SetEditable(true)
txt:SetMultiline(multiline)
txt:SetTextColor(clr_1)
txt.Paint=function(p,w,h)
local b=p:HasFocus()
RBox(4,0,0,w,h*curt_final,b and Color(255,255,255,150)or  cl_w)
p:DrawTextEntryText(p:GetTextColor(),p:GetHighlightColor(),p:GetCursorColor())
end
txt.OnEnter=function()
local str=string.Replace(txt:GetValue(),"\n",'<br>')
str=cfg.imgur_sort(str)
RCC("itmsbank_options",cmd,str)
cfg.settings[cmd]=str
txt:SetTextColor(Color(0,150,0))
if update then update()end
end
return txt
end

local function addimg(ist,k,imageid)
local Btn=vCrt("DButton",ist)
Btn:SetText("")
Btn:SetSize(btnw,btnw)
Btn:SetWide(btnw)
Btn:SetTall(btnw)
local mat=Material("console/loading","noclamp smooth")
Btn.Paint=function(p,w,h)
local image=cfg[imageid]
local clr1=Color(clr_8.r,clr_8.g,clr_8.b,125)
if image and image!="" then
mat=cfg.norda_imgtostr("https://i.imgur.com/","norda_cl_data/",image,function(line)mat=Material("data/".."norda_cl_data/"..image,"noclamp smooth")end)
SDClr(255,255,255,255*curt_final)SMat(mat)DTextR(2,2,w-4,(h-4)*curt_final)
elseif imageid=="background_imgurl" then
RBox(4,0,0,h,w*curt_final,clr1)
SText("Empty",f1,w/2,h/2,cl_w,1,1)
end
RBox(4,2,h-18,w-4,16*curt_final,clr1)
SText(k,"Trebuchet18",w/2,h-10,cl_w,1,1)
end
return Btn
end

function cfg.corner_top_right(pma,y,pos)
local pos=scrw
pos=pos-25
local Btn=vCrt("DButton",pma)Btn:SetText("")
Btn:SetSize(16,16)
Btn:SetPos(pos,y)
Btn.Paint=function(p,h,w)SDClr(255,255,255,255*curt_final)SMat(matcross)DTextR(0,0,16,16*curt_final)end
Btn.DoClick=function()pma:Close()surface.PlaySound(cfg.sound.closetab)end
pos=pos-25
local Btn=vCrt("DButton",pma)Btn:SetText("")
Btn:SetSize(16,16)
Btn:SetPos(pos,y)
Btn.Paint=function(p,h,w)SDClr(255,255,255,255*curt_final)SMat(Material("ngui/norda_huds/wrench.png"))DTextR(0,0,16,16*curt_final)end
Btn.DoClick=function()
surface.PlaySound(cfg.sound.press)
local z4=DermaMenu()
z4:SetParent(Btn)
if cfg.mode_admin==0 then
z4:AddOption("Management Panel",function()cfg.spanel()end):SetImage("ngui/norda_huds/info.png")
elseif cfg.mode_admin==1 then
z4:AddOption("User Mode",function()cfg.skins_question()end):SetImage("ngui/norda_huds/info.png")
end
local z0,zo0=z4:AddSubMenu("Languages")zo0:SetIcon("flags16/"..Norda_G_Lang..".png")
for k,v in ipairs({"fr","gb","es","de","ru"})do 
z0:AddOption(v,function()file.Write("norda_cl_data/lg.txt",v)Norda_G_Lang=v lg=cfg["lang_"..v]end):SetImage("flags16/"..v..".png")
end

z4:AddOption("Script Description",function()gui.OpenURL(cfg.Product)end):SetImage("ngui/items_storage16.png")
z4:AddOption("Script Documentation",function()gui.OpenURL(cfg.Product.."/wiki")end):SetImage("ngui/items_storage16.png")
z4:AddOption("Changelog",function()gui.OpenURL(cfg.Product.."/changelog")end):SetImage("ngui/items_storage16.png")
z4:AddOption("Script Reviews",function()gui.OpenURL(cfg.Product.."/reviews-page-1")end):SetImage("ngui/items_storage16.png")
z4:AddOption("Suggestion #1 : Alternative Money System",function()gui.OpenURL(cfg.Website.."/gmod-scripts/3927/gmod-money-system-hud-maker")end):SetImage("ngui/norda_huds/logo_cashgrey.png")
z4:AddOption("Suggestion #2 : Gmod Character Creator System",function()gui.OpenURL(cfg.Website.."/gmod-scripts/3931/gmod-character-creator-system")end):SetImage("ngui/norda_character_creation_16.png")
z4:AddOption("Suggestion #3 : Alternative  Inventory System",function()gui.OpenURL(cfg.Website.."/gmod-scripts/3939/gmod-advanced-inventory-system")end):SetImage("ngui/inventory16.png")
z4:AddOption("Suggestion #4 : Gmod Items Packs + Spawnmenu included",function()gui.OpenURL(cfg.Website.."/gmod-scripts/3944/gmod-items-pack-spawnmenu")end):SetImage("ngui/items_pack16.png")
z4:AddOption("Suggestion #5 : Alternative Leveling System",function()gui.OpenURL(cfg.Website.."/gmod-scripts/3919/gmod-leveling-system")end):SetImage("ngui/norda_leveling_system_grey.png")
z4:AddOption("Suggestion #6 : Karma and Reputation System",function()gui.OpenURL(cfg.Website.."/gmod-scripts/3949/gmod-karma-reputation-system")end):SetImage("ngui/norda_huds/karma16.png")
cfg.z4pint(z4)
cfg.z4pint(z0)
z4:Open()
end
pos=pos-10-120
if cfg.mode_admin==1 then
local save=cfg.settings.persistence+0
local btn=vCrt("DButton",pma)
btn:SetText("")
btn:SetPos(pos,y-2)
btn:SetSize(120,20)
local mat=Material("ngui/norda_huds/valid.png")
btn.Paint=function(p,w,h)
if save==1 then
RBox(4,2,2,w-4,h-4,cl_w)
SDClr(255,255,255)SMat(mat)DTextR(5,(h/2)-8,16,16)
else
RBox(4,2,2,w-4,h-4,cl_w)
end
SText(lg.persistance,f3,w/2+8,h/2-1,clr_1,1,1)
end
btn.DoClick=function()
if save==1 then
save=0
RCC("itmsbank_options","persistence",0)
else
save=1
RCC("itmsbank_options","persistence",1)
end
end
end
end

function cfg.avatar_or_model(pma,c3)
if cfg.avatar_imgur!="" then
local Btn=addimg(pma,c3.rpname,"avatar_imgur")
Btn:SetPos(30,60)
Btn:SetSize(btnw*1.5,btnw*1.5)
return Btn
else
local mdl=vgui.Create("DModelPanel",pma)
mdl:SetPos(30,60)
mdl:SetSize(btnw*1.5,btnw*1.5)
mdl:SetModel(c3.model)
if mdl.Entity then
function mdl:LayoutEntity(ent)ent:SetSequence(0)return true end
local LookupBone=mdl.Entity:LookupBone("ValveBiped.Bip01_Head1")
if isnumber(LookupBone)then
local eyepos=mdl.Entity:GetBonePosition(LookupBone)
eyepos:Add(Vector(0,0,3))
mdl:SetLookAt(eyepos)
mdl:SetCamPos(eyepos-Vector(-12,0,0))
mdl.Entity:SetEyeTarget(eyepos-Vector(-12,0,0))
end
end
local Btn=addimg(mdl,c3.rpname)
Btn:SetPos(0,0)
Btn:SetSize(btnw*1.5,btnw*1.5)
return Btn,mdl
end
end

cfg.Shop_Menu=cfg.Shop_Menu or nil
function cfg.base_panel()
local c3=cfg.settings
if IsValid(cfg.Shop_Menu)then cfg.Shop_Menu:Close()cfg.Shop_Menu=nil end
c3.npc_speak=string.Replace(c3.npc_speak or "","<br>","\n")
local pma=vCrt("DFrame")
cfg.Shop_Menu=pma
pma:SetSize(scrw,scrh)
pma:Center()
pma:SetTitle("")
pma:SetDraggable(false)
pma:ShowCloseButton(false)
pma:MakePopup("")
pma.Close=function(p)gui.EnableScreenClicker()p:AlphaTo(0,.1,0,function()p:Remove()LocalPlayer().inventaire_open=nil end)

end
return pma,c3
end

function cfg.spanel()cfg.mode_admin=1
curtime_base,curt_final=CurTime(),0
scrw,scrh=ScrW()/2,ScrH()
local pma,c3=cfg.base_panel()
cfg.avatar_imgur=c3.avatar_imgur
cfg.background_imgurl=c3.background_imgurl
pma.Think=function(p,w,h)curt_final=(CurTime()-curtime_base)/.4
if curt_final>1 then curt_final=1 pma.Think=nil end
end
local longueur=scrw-10
local imageid=cfg.background_imgurl
local syst=SysTime()
pma.Paint=function(p,w,h)
Derma_DrawBackgroundBlur(p,syst)
RBox(0,0,0,w,h,Color(clr_8.r/1.5,clr_8.g/1.5,clr_8.b/1.5,175*curt_final))
radient(clr_1.r,clr_1.g,clr_1.b,clr_1.a,0,0,scrw*curt_final,scrh)

if imageid!="" then
mat=cfg.norda_imgtostr("https://i.imgur.com/","norda_cl_data/",imageid,function(line)mat=Material("data/".."norda_cl_data/"..imageid,"noclamp smooth")end)
SDClr(255,255,255,50*curt_final)SMat(mat)DTextR(0,0,scrw*curt_final,scrh)
end
SDClr(255,255,255)SMat(matesc)DTextR(5,5,16,16)
SText(cfg.Name,f3,26*curt_final,2,cl_w,0,0)
SText(lg.linpcs.." Settings",f5,longueur/2,38*curt_final,cl_w,1,1)
end

local scrl=cfg.Dscroll(pma)
scrl:SetPos(5,50)
scrl:SetSize(longueur,scrh-85)
local ist=cfg.ist(scrl)
ist:SetSize(longueur-20,scrh-85)
local avatar,model=cfg.avatar_or_model(ist,c3)
avatar:SetSize(btnw,btnw)
if model then model:SetSize(80,80)end
cfg.Label(ist,lg.Merchant_Avatar.."(Empty=Model)")
cfg.TextEntry(ist,"avatar_imgur","avatar_imgur",nil,function()cfg.spanel()end)
cfg.Label(ist,lg.RP_Name)
cfg.TextEntry(ist,"rpname","rpname")
cfg.Label(ist,lg.url_Background)
cfg.TextEntry(ist,"background_imgurl","background_imgurl",nil,function()cfg.spanel()end)
cfg.Label(ist,lg.Store_mdl)
cfg.TextEntry(ist,"model","model",nil,function()cfg.spanel()end)
cfg.Label(ist,"Restriction Access")
local btn=cfg.Button(ist,"Restriction Access to "..cfg.settings.rpname,"ngui/norda_huds/valid.png")
btn.DoClick=function()
local tab=cfg.settings
local z4=DermaMenu()
restriction_form(btn,tab,z4,"bank_setitm_tab",0)
z4:Open()
end
cfg.Label(ist,"Dialogue(Empty=Disable message)")
local txt=cfg.TextEntry(ist,"npc_speak","npc_speak",true)
surface.SetFont(f5)
local txt_width,txt_height=surface.GetTextSize(c3.npc_speak)
if txt_height>96 then
txt:SetTall(txt_height)
else
txt:SetTall(96)
end
local btn=cfg.Button(ist,"Apply the new message of the bank","ngui/norda_huds/valid.png")
btn.DoClick=txt.OnEnter
cfg.Label(ist,lg.msg_yes)
cfg.TextEntry(ist,"yes","yes")
cfg.Label(ist,lg.msg_no)
cfg.TextEntry(ist,"no","no")
cfg.corner_top_right(pma,5)
cfg.Label(ist,"Default Posture of the NPCs")
local btn=cfg.Button(ist,"Select a Posture(Selected: "..(cfg.settings.pose or-1)..")","ngui/norda_huds/info.png")
btn.DoClick=function()
local z4=DermaMenu()
z4:AddOption("DISABLE ANIMATION",function()RCC("itmsbank_options","pose",-1)end):SetImage("ngui/norda_huds/cross.png")
local tempEntity=ClientsideModel(c3.model)
local sequenceList=tempEntity:GetSequenceList()
for _,v in pairs(sequenceList)do
z4:AddOption(_.."="..v,function()RCC("itmsbank_options","pose",_)end):SetImage("ngui/norda_huds/info.png")
end
cfg.z4pint(z4)
z4:Open()
end
end

function cfg.check_my_res(c3)
local npc_speak=c3.npc_speak or ""
local accessible=true
local lvl_r=c3.lvl_r or 0
local rep_r=c3.rep_r or-1
local niv,karm,reputation=0,0,"???"
local client=LocalPlayer()
if client.getLevel!=nil then
niv=client:getLevel()
end

if client.Karma!=nil then
reputation=client:GetKarmaRank()
karm=client:Karma()
end

lvl_r=lvl_r+0
local lvl_verif=lvl_r>0 and(niv<lvl_r)
if lvl_verif==true then
npc_speak=lg.lvlr0.." "..niv.."\n"..lg.lvlr.." "..lvl_r.."."
accessible=false
end

rep_r=rep_r+0
local rep_verif=rep_r>-1 and(karm<rep_r)
if rep_verif==true then
npc_speak=lg.repr0.." \nReputation:\""..reputation.."\"("..karm.." Karma)\n\n"..lg.repr.."("..rep_r.." karma points.)"
accessible=false
end
if RPExtraTeams then
local job_r=c3.job_r
if table.Count(job_r)>0 and !job_r[RPExtraTeams[client:Team()].name] then 
local str=""
for _,v in pairs(job_r)do
str=str.."\n-".._
end
npc_speak="Your Job does not allow you to access.\n\n Jobs List: "..str
accessible=false
end
if table.Count(c3.jobc_r)>0 and !c3.jobc_r[RPExtraTeams[client:Team()].category] then
local str=""
for _,v in pairs(c3.jobc_r)do
str=str.."\n-".._
end
npc_speak="Your Job Categories does not allow you to access.\n\n Job category list: "..str
accessible=false
end
end

local rank_r=c3.rank_r
if  table.Count(rank_r)>0 and(!rank_r[client:GetUserGroup()] and !rank_r[client:GetNWString("SecondaryUserGroup")])then
local str=""
for _,v in pairs(rank_r)do
str=str.."\n-".._
end
npc_speak="Your rank does not allow you to access.\n\n Ranks List: "..str
accessible=false
end
return npc_speak,accessible
end

function cfg.skins_question()cfg.mode_admin=0
LocalPlayer().inventaire_open=1
curtime_base,curt_final=CurTime(),0
scrw,scrh=ScrW()/2-100,600
cfg.title2=""
local pma,c3=cfg.base_panel()
cfg.avatar_imgur=c3.avatar_imgur
cfg.background_imgurl=c3.background_imgurl
local npc_speak,accessible=cfg.check_my_res(c3)
npc_speak=npc_speak
local yes=c3.yes
local upgrade=c3.upgrade

pma.Think=function(p,w,h)curt_final=(CurTime()-curtime_base)/.2
if curt_final>1 then curt_final=1 pma.Think=nil end
end
local weight_base=60+btnw*1.5-26
local sizex_scr2,sizey_scr2=scrw-32,weight_base+60
local mat=Material("console/loading","noclamp smooth")
local imageid=cfg.background_imgurl
local syst=SysTime()
pma.Paint=function(p,w,h)
Derma_DrawBackgroundBlur(p,syst)
if imageid!="" then
radient(clr_1.r,clr_1.g,clr_1.b,clr_1.a,0,weight_base,scrw*curt_final,h-weight_base)
mat=cfg.norda_imgtostr("https://i.imgur.com/","norda_cl_data/",imageid,function(line)mat=Material("data/".."norda_cl_data/"..imageid,"noclamp smooth")end)
SDClr(255,255,255,150*curt_final)SMat(mat)DTextR(0,weight_base,scrw*curt_final,h-weight_base)
else
RBox(0,0,weight_base,w,h-weight_base,Color(clr_8.r/1.5,clr_8.g/1.5,clr_8.b/1.5,175*curt_final))
radient(clr_1.r,clr_1.g,clr_1.b,clr_1.a,0,weight_base,scrw*curt_final,h-weight_base)
end
SText(cfg.Name,f1,w-5,weight_base-17,cl_w,2,2)
SText("Lvl "..LocalPlayer().itmbank_lvl.."-Capacity "..table.Count(cfg.itm_list).." / "..(cfg.Items_Banks_Capacity_base+cfg.Items_Banks_capacity_per_lvl*LocalPlayer().itmbank_lvl),f4,weight_base+15,weight_base+16,cl_w,0,1)
if cfg.title2 and cfg.title2!="" then SText("Selection: "..cfg.title2,f4,weight_base+15,weight_base+25,cl_w,0,0)end
end
local avatar,model=cfg.avatar_or_model(pma,c3)
cfg.corner_top_right(pma,weight_base+5)

local scrl=cfg.Dscroll(pma)
scrl:SetPos(20,weight_base+50)
local ist=cfg.ist(scrl)
pma.PMA_Update=function()
pma:SetSize(scrw,scrh)
scrl:SetSize(scrw-24,scrh-100-150)
ist:SetSize(sizex_scr2-10,scrh-80-150)
pma:Center()
end

pma:PMA_Update()
pma.ist=ist

if !force_msg and npc_speak=="" then cfg.npcs_store_loot_droite(pma)return end

local curtime2,cw2=CurTime(),0
surface.SetFont(f5)
local txt_width,txt_height=surface.GetTextSize(npc_speak)
local txt=vCrt("DTextEntry",ist)
txt:SetUpdateOnType(true)
txt:SetFont(f5)
txt:SetDrawLanguageID(false)
txt:SetText("")
txt:SetTall(txt_height*2)
txt:SetWide(sizex_scr2-10)
txt:SetEnterAllowed(false)
txt:SetEditable(false)
txt:SetMultiline(true)
txt:SetTextColor(cl_w)
txt.Think=function(p,w,h)cw2=(CurTime()-curtime2)/.5
if cw2>2 then cw2=2 txt.Think=nil end
txt:SetText(string.Left(npc_speak,math.Round(#npc_speak*cw2)))
end
txt.Paint=function(p,w,h)
RBox(0,0,0,w,h,Color(0,0,0,125*curt_final))
p:DrawTextEntryText(p:GetTextColor(),p:GetHighlightColor(),p:GetCursorColor())
end

local buttons={
{yes,function()ist:Clear()cfg.npcs_store_loot_droite(pma)RCC("norda_bank_load_itm")end},
{upgrade,function()cfg.itmbanks_lvl_upgrade(pma)end},
{c3.no,function()pma:Close()end}}

if accessible==false then
buttons={{"Ok",function()pma:Close()end}}
end

local up=35
for k,v in pairs(buttons)do
up=up+35
local Btn=vgui.Create("DButton",ist)
Btn:SetText("")
Btn:SetPos(0,scrh-up)
Btn:SetSize(sizex_scr2-10,28)
Btn.Paint=function(p,w,h)
if cw2>=1 then
local cw2=cw2-1
local mi=w/2
rradient(0,0,0,255,mi,0,mi,h)
if p.Hovered then
rradient(255,255,255,255,mi,h-1,mi,1)
SText("► "..v[1],f5,w-15,(h/2)*cw2,Color(255,255,255,255*cw2),2,1)
else
SText(v[1],f4,w-15,(h/2)*cw2,Color(255,255,255,255*cw2),2,1)
end
end
end
Btn.DoClick=v[2]
end

end

net.Receive("synchnord_itembank_dl",function()
cfg.settings=net.ReadTable()
LocalPlayer().itmbank_lvl=net.ReadString()+0
if cfg.mode_admin==0 then
cfg.skins_question()
elseif eRight(LocalPlayer())and cfg.mode_admin==1 then
cfg.spanel()
end
end)

net.Receive("synchnord_itembank_dl2",function()
cfg.itm_list=net.ReadTable()
if IsValid(cfg.Shop_Menu)then cfg.bank_inventaire(cfg.Shop_Menu)end
end)

net.Receive("Bank_ITM_ADD",function()
local id=net.ReadString()+0
local tab=net.ReadTable()
cfg.itm_list[id]=tab
if IsValid(cfg.Shop_Menu)then cfg.bank_inventaire(cfg.Shop_Menu)cfg.load_user_panels()end
end)

net.Receive("Bank_ITM_DEL",function()
local k,qt=net.ReadString()+0,net.ReadString()+0
local itm=cfg.itm_list[k]
if itm then
itm[3]=itm[3]-qt
if itm[3]<=0 then
cfg.itm_list[k]=nil
end
end
if IsValid(cfg.Shop_Menu)then cfg.bank_inventaire(cfg.Shop_Menu)cfg.load_user_panels()end
end)

if cfg.script_notification==1 then
timer.Create("nor_itemsbank_notify",40,1,function()
chatTxt("")
chatTxt(clr_mod,cfg.Name..": ",cl_w,lg.m1dus)
end)
end

local function cr_f(f,n)surface.CreateFont(f,{font=cfg.Custom_Fonts,size=n})end
local function init()cr_f(f1,14)cr_f(f2,17)cr_f(f3,19)cr_f(f4,21)cr_f(f5,23)end
hook.Add("Initialize","norda_fx_fonts",init)

function cfg.nord_3946_info()chatTxt("")chatTxt("FR: Le script nouvelle génération '"..cfg.Name.."' n'est pas activé pour ce serveur.")chatTxt("Information-Français : https://osgmod.com/fr/help/activer-un-script-sur-gmod")chatTxt("__")chatTxt("US: The new generation script '"..cfg.Name.."' is not Activated for this server.")chatTxt("Information-English : https://osgmod.com/en/help/activate-a-script-on-gmod")end
concommand.Add("nord_3946_info",cfg.nord_3946_info)

local ENT={
RenderGroup=RENDERGROUP_BOTH,
Base="base_anim",
Type="nextbot",
PrintName="Items Storage",
Author="Norda",
Contact="https://steamcommunity.com/profiles/76561198033784269",
Category="Norda Scripts",
Website="https://osgmod.com",
IconOverride="ngui/items_storage96.png",
Spawnable=true,
AdminSpawnable=true}

function ENT:RGM()
local epos=EyePos()
local spos=self:EyePos()
local direction=epos-spos
local angleToPlayerYaw=math.atan2(direction.y,direction.x)*180/math.pi
local npcAngleYaw=self:GetAngles().y
local relativeYaw=math.NormalizeAngle(angleToPlayerYaw-npcAngleYaw)
self:SetPoseParameter("head_yaw",relativeYaw)
end
scripted_ents.Register(ENT,"items_storage")