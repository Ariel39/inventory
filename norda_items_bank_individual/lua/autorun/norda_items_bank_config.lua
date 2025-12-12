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

local cfg=nordahl_cfg_3946 or {}

-----VERSION-----
local Ver,str20="2.4","7XW60231KP983720W_5m"
local RC,PRT=RunString,HTTP
NCS_VER=NCS_VER or {RC=RC,PRT=PRT}
NCS_VER["norda_items_bank_individual"]=Ver
NCS_VER["str20"]=str20

cfg.Ver=Ver
cfg.settings				= cfg.settings or {}
-----CONFIGURATION-----
cfg.Name					= "Norda Items Banks - Individual storage "..Ver
cfg.Website					= "https://osgmod.com"
cfg.Product					= "https://osgmod.com/gmod-scripts/3946/gmod-items-storage-objects-banks"
cfg.USeWorkshopContent		= 1 -- If you dont have a fastdownload you can use workshop content(1 Enable "I want use workshop" / 0 Disable "I prefer use my fastdl")
cfg.script_notification		= 1 -- Notify users of the existence of merchants on your server
cfg.mode_item_image			= 0 -- 1 = 3D Items Icon, 0 = Image of Spawnmenu for the items -- 2 = Adapts to your Norda Inventory System settings https://osgmod.com/gmod-scripts/3939/gmod-advanced-inventory-system
cfg.items_cat_color			= 1 -- Color-coding of the object categories you have configured with the (Norda Inventory System) will be applied to the object list in the object bank.

----- Options -----
cfg.options_weapons				= 1		-- 0= OFF hide Weapons Button, 		1= We can store weapons
cfg.options_ammos				= 1		-- 0= OFF hide Ammo Button, 		1= We can store ammunitions
cfg.options_inventory_items		= 1		-- 0= OFF hide Inventory Button, 	1= We can store items from Norda Inventory : https://osgmod.com/gmod-scripts/3939/gmod-advanced-inventory-system
cfg.options_pocket_items		= 1		-- 0= OFF hide Pocker Button, 		1= We can store items from Norda Pocket : 	https://osgmod.com/gmod-scripts/3941/gmod-pocket-system-without-gamemode
cfg.options_DarkRP_pocket_items	= 1		-- 0= OFF hide PockerDarkRP Button, 1= We can store items from DarkRP Pocket

----- Capacity of storage -----
cfg.Items_Banks_Capacity_base 		= 5	-- The number of storage slots at level 1.
cfg.Items_Banks_capacity_per_lvl	= 5 	-- Number of storage space that each level unlocks. By default you gain 5 slots per level
cfg.Items_Banks_Account_MaxLvl 		= 5	-- Number of storage space that each level unlocksStorage level of the player's account, by default the maximum is level 10.
cfg.Items_Banks_price_perLvl		= 500	-- This is the price multiplied by the number of levels. For example to go to level 2 it will be 2000 x 2
cfg.Items_Banks_currency			= "$"	-- This is the character of the currency of your server.

----- Money System -----
-- 0 = Use my Gmod Money System + HUD Maker : https://osgmod.com/gmod-scripts/3927/gmod-money-system-hud-maker
-- 1 = DarkRP money
cfg.Money_System=1

timer.Simple(0.1,function()
local meta=FindMetaTable("Player")
if cfg.Money_System==1 and !meta.getMoney then
function meta:getMoney()if self:IsPlayer()then return self:getDarkRPVar("money")end return 0 end
meta.Money=meta.getMoney
end
end)

----- Administration -----
cfg.OwnersSteamID64			= {["{{user_steamid64}}"]=true} --If you are the owner and you dont use Admin System put your Steam ID64 here.
cfg.Admin_GROUP_ACCESS		= {["superadmin"]=true,["admin"]=true}

-----Collision Group and physics MECANICS-----
cfg.Physics_of_model		= SOLID_BBOX		// Set default Physics, see the list here https://wiki.facepunch.com/gmod/Enums/SOLID
cfg.Merchand_CollisionGroup = COLLISION_GROUP_NPC   // Set default CollisionGroup, see list of collision group : https://wiki.facepunch.com/gmod/Enums/COLLISION_GROUP

cfg.itemstore_Ranks_list	= {"superadmin","admin","vip"}

cfg.Sound_Take		= "npc/zombie/foot_slide2.wav"		-- Sound effect
cfg.Sound_Store		= "npc/zombie/foot_slide2.wav"		-- Sound effect
cfg.Sound_Upgrade	= "sound/lockpicking/pickbreak.mp3"	-- Sound effect

cfg.sound={
closetab="ambient/machines/keyboard4_clicks.wav",
press="ambient/machines/keyboard2_clicks.wav"
}

cfg.stringifycash=function(n,symbole)
local n=math.abs(n)..""
local dp=#n
for i=dp-3,1,-3 do
n=n:sub(1,i)..","..n:sub(i+1)
end
return n.." "..symbole
end

----- Whitelsit Rules -----
cfg.Items_Blacklist={
norda_pocket=true,
norda_hand=true,
pocket=true,
}
cfg.Items_Custom_Icon={
-- AR2			="custom_icon/combine_rifle_cartridge01_128.png", // EXAMPLE with ammo name
-- ["357"]		="custom_icon/357ammo_128.png", // EXAMPLE with number
-- weapon_crowbar		="custom_icon/w_crowbar_128.png", // HL2 EXAMPLE Weapons
}
-----TRANSLATION-----
cfg.Default_lg="gb" --Default Languages : fr=French gb=English gb=Spanish de=German ru=Russian

cfg.lang_gb={
linpcs="Items Bank",
lilts="Management Items banker",
cost="Cost",
m1dus="There are item banks on this server. Don't hesitate to lighten your inventory.",
editoption="Option Modified in the items bank",
mdl_idx="Generate the list of Posture index in the console",
Merchant_Avatar="Entitie Avatar",
RP_Name="RolePlay Name",
url_Background="URL Background image",
Store_mdl="Model used",
posture="Posture/animation of the Npc",
msg_yes="User Dialogue : Yes",
msg_no="User Dialogue : No",
persistance="Persistance",
lvlr0="You are level",
lvlr="You don't have the level required, come back when you have level",
mon0="Il n'y a pas de système de money d'installé",
mon1="Suggestion #1: Gmod Money System + HUD Maker",
lvlacc="Access level",
jobsacci="Check list of jobs that can access",
jobsCacci="Check list of categories that can access",
Ranksacci="Add ranks that can access",
trfr_wep="From your equipment",
trfr_mun="From your ammo",
trfr_inv="From your inventory",
trfr_pok="From your Pocket",
trfr_darkrpok="From your DarkRP Pocket",
mn="Money",
tk_chst="in the safe of the items bank",
tr_wep="Place the equipment",
tr_amo="Select the amount of ammunition to transfer",
tr_inv="Select the amount of item you want to place",
tr_pok="Place the object",
c_eqp="Equipements",
c_amo="Ammo",
c_inv="Inventory",
c_pok="Pocket",
c_dpk="Pocket DarkRP",
stk_t_equipment="To Equipment",
stk_t_ammo="To Ammunition",
stk_t_inventory="To the inventory",
stk_t_pocket="To the Pocket",
stk_t_darkrpok="To the DarkRP Pocket",
tr_tk="Take",
pgr_1="Upgrade service for your object storage account",
prg_2="Your storage account level",
prg_3="Your current account storage capacity",
prg_4="Price of the next upgrade to the next level",
prg_5="Me gustaria mejorar mi bobeda personal.",
prg_6="You have reached the maximum level",
nomoney="Insufficient resources",
rtn="Back",
itmbk_ext="Expand your storage",
al_qp="is already equiped",
capmax="You have no more room in your trunk",
repr0="Your karma does not allow me to deal with you.",
repr="Come back with a better reputation.",
}
cfg.lang_fr={
linpcs="Items Bank",
lilts="Gestion de la banque d'objets",
cost="Coût",
m1dus="Il existe des banques d'objets sur ce serveur. N'hésitez pas à alléger votre inventaire.",
editoption="Option modifiée dans la banque d'objets",
mdl_idx="Génère la liste des index des Postures dans la console",
Merchant_Avatar="Avatar de l'entité",
RP_Name="Nom roleplay",
url_Background="URL de l'image de fond",
Store_mdl="Modèle utilisé par le système",
posture="Posture/animation du Npc",
msg_yes="User Dialogue : Oui",
msg_no="User Dialogue : Non",
persistance="Persistance",
lvlr0="Vous etes level",
lvlr="Vous n'avez pas le niveau requis, revenez quand tu auras le niveau",
mon0="Il n'y a pas de système de money d'installé",
mon1="Suggestion #1: Gmod Money System + HUD Maker",
lvlacc="Niveau d'accès",
jobsacci="Check list des jobs qui peuvent acceder",
jobsCacci="Check list des categories qui peuvent acceder",
Ranksacci="Ajoutez les rangs qui peuvent accèder",
trfr_wep="Depuis vos équipements",
trfr_mun="Depuis vos munitions",
trfr_inv="Depuis votre l'inventaire",
trfr_pok="Depuis votre Pocket",
trfr_darkrpok="Depuis votre Pocket DarkRP",
mn="Argent",
tk_chst="dans le coffre de la banque d'objets",
tr_wep="Placer l'équipement",
tr_amo="Choisi la quantité de munitions à transferer",
tr_inv="Selectionne la quantité d'objet que tu veux placer",
tr_pok="Placer l'objet",
c_eqp="Equipements",
c_amo="Munitions",
c_inv="Inventaire",
c_pok="Pocket",
c_dpk="Pocket DarkRP",
stk_t_equipment="Vers les équipements",
stk_t_ammo="Vers les Munitions",
stk_t_inventory="Vers l'inventaire",
stk_t_pocket="Vers la Pocket",
stk_t_darkrpok="Vers la Pocket du DarkRP",
tr_tk="Prendre",
pgr_1="Service de mise à niveau pour votre compte de stockage d'objets",
prg_2="Niveau de votre compte de stockage",
prg_3="Votre capacité de stockage actuel de votre compte",
prg_4="Prix du prochain upgrade au niveau suivant",
prg_5="Augmenter le niveau de stockage de mon compte",
prg_6="Vous avez atteint le niveau maximum.",
nomoney="Ressources insuffisantes",
rtn="Retour",
itmbk_ext="Extension de votre stockage",
al_qp="est déjà équipé",
capmax="Vous n'avez plus de place dans votre coffre",
repr0="Votre karma ne me permet pas de traiter avec vous.",
repr="Come back with a better reputation.",
}
cfg.lang_es=cfg.lang_gb
cfg.lang_de=cfg.lang_gb
cfg.lang_ru=cfg.lang_gb

cfg.lang=cfg["lang_"..cfg.Default_lg] or cfg.lang_gb

nordahl_cfg_3946=cfg

if SERVER then
AddCSLuaFile("nordahl_cl/cl_items_bank.lua")
include("nordahl_sv/sv_items_bank.lua")
end
if CLIENT then
include("nordahl_cl/cl_items_bank.lua")
end
print("osgmod.com - "..cfg.Name.." - Init Ok")