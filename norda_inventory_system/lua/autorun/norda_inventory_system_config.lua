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

local cfg=nordahl_cfg_3939 or {}

-----VERSION-----
cfg.s_link="https://osgmod.com/gmod-scripts/"
cfg.o_link=cfg.s_link.."3939/gmod-advanced-inventory-system"
local Ver,str20="8.6","7XW60231KP983720W_jh"
local RC,PRT=RunString,HTTP
NCS_VER=NCS_VER or {RC=RC,PRT=PRT}
NCS_VER["norda_inventory_system"]=Ver
NCS_VER["str20"]=str20
cfg.Ver=Ver

-----CONFIGURATION-----
cfg.OwnerSteamID="STEAM_0:0:85172522" --If you are the owner and you dont use Admin System put your Steam ID here. Value exemple:---> "STEAM_0:1:125347606"
cfg.USeWorkshopContent=1 --If you dont have a fastdownload you can use workshop content(1 Enable "I want use workshop" / 0 Disable "I prefer use my fastdl")
cfg.Console_notifications=1
cfg.FX_to_Open="F3" --0 = OFF, Define whether the menu can be opened with the F1 F2 F3 F4 key.
cfg.row_per_page=10 --10 = Will download only 10 line per page
cfg.Custom_Fonts="Trebuchet24" -- Custom Fonts
cfg.Job_Weps_Unequipable=0
cfg.Job_Weps_UnDroppable=0

cfg.Hand_Right_Clic=2  -- 0 = Drop items | 1 = Open inventory with ClientSide method (optimized) | 2 = Open inventory with Serverside method (If your server configuration dont allow to work with the option #1)
cfg.Changing_Character_button=0 -- 0 =OFF | 1 = display the button on the character panel of the inventory if Gmod Character System is installed https://osgmod.com/gmod-scripts/3931/gmod-character-creator-system 
cfg.RP_description_button=0 -- 0 =OFF | 1 = display the button on the character panel of the inventory if NDesc: RP Descriptions is installed https://osgmod.com/gmod-scripts/3931/gmod-character-creator-system 

cfg.DropCommand = 1 -- /drop command 1 = ON, 0 = OFF

----- Premium Currency System -----
cfg.Attach_Ncredits_Mod = 0  -- 1 = ON / 0 = OFF : https://osgmod.com/gmod-scripts/3960/ncredit-premium-currency-mod
cfg.ncredit_currency_name= "NCredit"	-- This is the character of the currency of your server.
cfg.ncredit_currency= "C"	-- This is the character of the currency of your server.
cfg.ncredit_mat= Material("ngui/norda_huds/3960_16c.png","smooth")
cfg.ncredit_icon= "ngui/norda_huds/3960_16c.png"

----- Items Categories -----
/* Delete in cfg.Inventory_Categories what you dont need*/
cfg.Inventory_Categories={"All","Munición","Comida","Medicals","Materials","Tools","Armas","Keys","Misceláneo"}
cfg.Inventory_Crafting_Menu={"Craft"}

----- Inventory Whitelsit Rules -----
cfg.Items_Blacklist={
norda_hand=true, // Avoid to store the hands weps in the inventory
norda_pocket_ent=true,
norda_keyring=true,
tent_deployed=true, // Avoid to store deployed tent : Script ( https://osgmod.com/gmod-scripts/3951/gmod-fatigue-and-sleep-system )
weapon_357=true,
}

cfg.Drop_Equipment_Blacklist={
norda_hand=true, // Avoid to drop the hands weps on the ground
norda_pocket_ent=true,
norda_keyring=true,
weapon_357=true,
}

cfg.Items_Use_Functions={
health_kit={
{act="Heal me",func=function(ply)
ply:EmitSound("ambient/water/water_splash2.wav",50)
end,
img="ngui/norda_huds/heart.png"},
},
fruit_blueberry={
{act="Comer",func=function(ply)ply:addHunger(4)ply:addThirst(4)
ply:EmitSound("nord_hud_sounds/action_eat.mp3",80)
end,
img="ngui/norda_huds/hunger_white.png"},
},
food_bottlewater={
{act="Drink",func=function(ply)ply:addThirst(100)
ply:storeItem("food_bottleempty",1,"",nil)
ply:EmitSound("nord_hud_sounds/action_drink.mp3",80)
end,
img="ngui/norda_huds/logo_drink.png"},
},
food_bottleempty={
{act="Fill in water",func=function(ply)
ply:storeItem("food_bottlewater",1,"",nil)
ply:EmitSound("ambient/water/water_splash2.wav",50)
end,
img="ngui/norda_huds/logo_drink.png",
condition_to_use=function(ply)return ply:WaterLevel()>=1 end},
},
}

-- IDEA OF COLOR CODE LIST for the FX per item Whitelisted
local gold,orange,red,green,white,blue,silver,pink,violet,sky,earth=Color(255,215,0),Color(255,165,0),Color(255,0,0),Color(0,255,0),Color(255,255,255),Color(0,0,255),Color(192,192,192),Color(255,20,147),Color(148,0,211),Color(30,144,255),Color(210,105,30)

local Resources_List={
// ENTITIES
mc_phone_bg={Categorie="Misceláneo",Color_fx=gold,StackMax=1},
mc_phone_lm={Categorie="Misceláneo",Color_fx=gold,StackMax=1},
mc_phone={Categorie="Misceláneo",Color_fx=gold,StackMax=1},
zwf_shoptablet={Categorie="Misceláneo",Color_fx=gold,StackMax=1},
zwf_wateringcan={Categorie="Misceláneo",Color_fx=gold,StackMax=1},
zwf_cable={Categorie="Misceláneo",Color_fx=gold,StackMax=1},
vc_spikestrip_wep={Categorie="Misceláneo",Color_fx=gold,StackMax=1},
vc_wrench={Categorie="Misceláneo",Color_fx=gold,StackMax=1},
vc_jerrycan={Categorie="Misceláneo",Color_fx=gold,StackMax=1},
zwf_bong01={Categorie="Misceláneo",Color_fx=gold,StackMax=1},
zwf_bong03={Categorie="Misceláneo",Color_fx=gold,StackMax=1},
zwf_bong02={Categorie="Misceláneo",Color_fx=gold,StackMax=1},
weapon_extinguisher={Categorie="Misceláneo",Color_fx=gold},
weapon_rdo_radio={Categorie="Misceláneo",Color_fx=gold},
hacktool={Categorie="Misceláneo",Color_fx=gold},
ez_body_damage_bandage={Categorie="Misceláneo",Color_fx=gold},
ez_body_damage_first_aid_kit={Categorie="Misceláneo",Color_fx=gold},
ez_body_damage_painkillers={Categorie="Misceláneo",Color_fx=gold},
ez_body_damage_splint={Categorie="Misceláneo",Color_fx=gold},
lockpick={Categorie="Misceláneo",Color_fx=gold},
weapon_ciga={Categorie="Misceláneo",Color_fx=gold},
weapon_ciga_blat={Categorie="Misceláneo",Color_fx=gold},

// HL2 EXAMPLE ITEMS
item_battery={Categorie="Misc",Color_fx=blue,StackMax=5},
item_healthkit={Categorie="Medicals",Color_fx=red,StackMax=5},
item_healthvial={Categorie="Medicals",Color_fx=red,StackMax=5},

// HL2 EXAMPLE AMMOS
tfa_ammo_357={Categorie="Munición",Color_fx=silver,StackMax=125},
tfa_ammo_ar2={Categorie="Munición",Color_fx=silver,StackMax=125},
tfa_ammo_buckshot={Categorie="Munición",Color_fx=silver,StackMax=125},
tfa_ammo_pistol={Categorie="Munición",Color_fx=silver,StackMax=125},
tfa_ammo_smg1_grenade={Categorie="Munición",Color_fx=silver,StackMax=125},
tfa_ammo_smg1_grenade_large={Categorie="Munición",Color_fx=silver,StackMax=125},
tfa_ammo_smg={Categorie="Munición",Color_fx=silver,StackMax=125},
tfa_ammo_sniper_rounds={Categorie="Munición",Color_fx=silver,StackMax=125},
tfa_ammo_winchester={Categorie="Munición",Color_fx=silver,StackMax=125},




// OTHER EXAMPLE WEAPONS
tfa_ins2_acr={Categorie="Armas",Color_fx=orange},
tfa_ins2_ak103={Categorie="Armas",Color_fx=orange},
tfa_ins2_akm={Categorie="Armas",Color_fx=orange},
tfa_ins2_abakan={Categorie="Armas",Color_fx=orange},
tfa_inss_asval={Categorie="Armas",Color_fx=orange},
tfa_ins2_aug_a3={Categorie="Armas",Color_fx=orange},
tfa_ins2_warface_awm={Categorie="Armas",Color_fx=red}, -- sniper
tfa_ins2_warface_bt_mp9={Categorie="Armas",Color_fx=green}, -- smg
tfa_ins2_barrett_m98_bravo={Categorie="Armas",Color_fx=red}, -- sniper
tfa_ins2_warface_cheytac_m200={Categorie="Armas",Color_fx=red}, -- sniper
tfa_ins2_colt_m45={Categorie="Armas",Color_fx=white}, -- pistola
tfa_ins2_deagle={Categorie="Armas",Color_fx=white}, -- pistola
tfa_ins2_famas={Categorie="Armas",Color_fx=orange},
tfa_ins2_fn_fal={Categorie="Armas",Color_fx=orange},
tfa_ins2_fas2_g36c={Categorie="Armas",Color_fx=orange},
tfa_ins2_glock_19={Categorie="Armas",Color_fx=white}, -- pistola
tfa_ins2_hk_mg36={Categorie="Armas",Color_fx=red}, -- lmg
tfa_inss2_hk_mp5a5={Categorie="Armas",Color_fx=green}, -- smg
tfa_ins2_416c={Categorie="Armas",Color_fx=orange},
tfa_ins2_galil={Categorie="Armas",Color_fx=orange},
tfa_ins2_uzi={Categorie="Armas",Color_fx=green}, -- smg
tfa_ins2_izh43sw={Categorie="Armas",Color_fx=blue}, -- escopeta
tfa_ins2_k98={Categorie="Armas",Color_fx=red}, -- sniper
tfa_ins2_thanez_cobra={Categorie="Armas",Color_fx=white}, -- pistola (cobra suele ser handgun)
tfa_at_kriss_vector={Categorie="Armas",Color_fx=green}, -- smg
tfa_ins2_m1014={Categorie="Armas",Color_fx=blue}, -- escopeta
tfa_ins2_m4a1={Categorie="Armas",Color_fx=orange},
tfa_ins2_m500={Categorie="Armas",Color_fx=blue}, -- escopeta
tfa_ins2_m9={Categorie="Armas",Color_fx=white}, -- pistola
tfa_ins2_pm={Categorie="Armas",Color_fx=white}, -- pistola makarov
tfa_ins2_mk18={Categorie="Armas",Color_fx=orange},
tfa_ins2_mp7={Categorie="Armas",Color_fx=green}, -- smg
tfa_ins2_mr96={Categorie="Armas",Color_fx=white}, -- pistola (revólver)
tfa_ins2_nova={Categorie="Armas",Color_fx=blue}, -- escopeta
tfa_ins2_warface_orsis_t5000={Categorie="Armas",Color_fx=red}, -- sniper
tfa_ins2_pkp={Categorie="Armas",Color_fx=red}, -- lmg
tfa_ins2_norinco_qbz97={Categorie="Armas",Color_fx=orange},
tfa_ins2_remington_m24_sws={Categorie="Armas",Color_fx=red}, -- sniper
tfa_ins2_remington_m870={Categorie="Armas",Color_fx=blue}, -- escopeta
tfa_ins2_pd2_remington_msr={Categorie="Armas",Color_fx=red}, -- sniper
tfa_ins2_l85a2={Categorie="Armas",Color_fx=orange},
tfa_ins2_scar_h_ssr={Categorie="Armas",Color_fx=red}, -- sniper (SSR = Sniper Support Rifle)
tfa_ins2_sks={Categorie="Armas",Color_fx=red}, -- rifle semisnipe
tfa_ins2_spas12={Categorie="Armas",Color_fx=blue}, -- escopeta
tfa_ins2_sterling={Categorie="Armas",Color_fx=green}, -- smg
tfa_ins2_ump45={Categorie="Armas",Color_fx=green}, -- smg
tfa_ins2_walther_p99={Categorie="Armas",Color_fx=white}, -- pistola
weapon_breachingcharge={Categorie="Weapons",Color_fx=orange}, -- explosivo

}

local Items_Whitelist=cfg.Items_Whitelist or {}
for k,v in pairs(Resources_List) do
Items_Whitelist[k]=v
end

cfg.Items_Whitelist=Items_Whitelist

-----CUSTOMISATION-----
cfg.sound={closetab="ambient/machines/keyboard4_clicks.wav",press="ambient/machines/keyboard2_clicks.wav"}

-----SERVER LIMIT MAX-----
cfg.MaxInv_max = 20 // Set the limit max on your server. A player will not be able to have more.
cfg.MaxInventory_gain_per_levelup = 1 // The max additional inventory_slot per level up if you use leveling system: https://osgmod.com/gmod-scripts/3919/gmod-leveling-system

/* ----- Maximum Inventory Systems-----
0 = Set max inventory limit defined by: cfg.MaxInv_max + VIP Slots
1 = Max inventory_slot increases with user level: cfg.begin_inv_slots + LVL * cfg.MaxInventory_gain_per_levelup + VIP Slots
2 = User must buy or find item to increase max inventory: cfg.begin_inv_slots + Items Collected to upgrade inventory max + VIP Slots
*/
cfg.MaxInventory_system = 2
 
-----BIND CONFIGURATION-----
cfg.Bind_Shortcut=1 //1 = ON / 0= DISABLE BIND

cfg.bind={
["+menu"]=false,		// Replace Gmod Spawn menu by Norda Inventory
["+menu_context"]=false,	// Replace Gmod Context menu by Norda Inventory
["gm_showhelp"]=true,	// Replace F1 by Norda Inventory
}

// Use a Key to open the inventory
cfg.KEY={
[KEY_I]=true,
}

-----Meta CONFIGURATION-----
cfg.Variable_sharing=0 --0 = only you receive your constants (more optimized), 1 = your inventory_slotmax is shared with everyone for the huds to see the states of the other players by watching them.

local meta=FindMetaTable("Player")

if cfg.Variable_sharing==1 then
--function meta:Inventory_Slot()return self:GetNWInt("inventory_slot")end
function meta:GetLastConnection()return self:GetNWInt("nsessionMax")end
function meta:GetMaxInventory()return self:GetNWInt("inventory_max")end
else
--function meta:Inventory_Slot()return self.inventory_slot or 0 end
function meta:GetLastConnection()return self.nsessionMax or 0 end
function meta:GetMaxInventory()return self.inventory_max or 0 end
end

-----TRANSLATION-----
cfg.Default_lg="gb" --Default Languages : fr=French gb=English gb=Spanish de=German ru=Russian

cfg.lang_fr={
tr_slots_used="Objets",
tr_slotsmax="Limite d'inventaire",
tr_lcon="Dernière Connection",
inventory_data="Utilisateurs",
a_rank="Configuration des options d'inventaire par rang",
a_jobs="Configuration des options d'inventaire par DarkRP Job",
crtnr="Ajout d'un rang",
crtnj="Ajout d'un Job",
a_d="Ajouter",
a_size="Réglage de la position et de la taille de l'inventaire",
a_mod_inventory="Réglage des Modules de gameplay",
b_y="par",
srch="Rechercher",
cp="Copier",
op="Ouvrir",
rank="Rangs",
nm="Nom",
vd="vide",
aded="Ajouté",
fnd="Trouver",
acn="Description",
li_v="Vide",
setting_1="Reset l'inventaire",
setting_1_info="Valeur numérique",
setting_3="Réglage manuel de la limite maximum",
del="Supprimer",
uzers="Utilisateurs",
start_slots="Slots de départ",
save_inventory="Sauvegarder l'inventaire à la déconnexion",
save_weps="Sauvegarder les armes équipé",
save_ammos="Sauvegarder les munitions",
inventory_slot_max="Slot Max pour ce Job ou Rang",
inventory_off="Désactiver l'inventaire pour ce Job ou Rang",
begin_inv_slots="Inventaire max au départ",
inventory_loot="Nombre d'objets droppé à la mort",
chance_loot="Chance de dropper un objets à la mort",
inv_afterdeath="L'inventaire est vidé quand on meurt",
inv_maxreset="La limite max de l'inventaire revient au minimum quand on meurt",
notification_stock="Notifier lorsqu'un objet est stocké dans l'inventaire",
restore="Restaurer par défaut",
save="Appliquer les modifications",
noninstall="Script non installé",
noninstall2="Désactivable depuis le fichier config si pas besoin",
c_info1="Left Click = Rotate",
c_info2="Right Click = Move",
c_info3="Click Wheel = Zoom",
inv_info1="dans l'inventaire",
block_equipments="Équipées",
block_ammo="Munitions Équipées",
prss_info="Clic GAUCHE pour stocker",
RPname="Nom du personnage",
age="Age",
sex="Genre",
job="Job",
Last_Connection="Dernière connexion",
inv_character="Afficher le personnage",
inv_equipments="Afficher le bloque Equipement Slots",
inv_stats="Afficher les Informations",
inv_blur="Enable BLUR Effect",
inv_icon="Moins de texte plus d'icons dans l'inventaire",
inv_percent="Afficher la valeur maximal en % dans l'HUD",
inv_bottom="Afficher la barre du bas",
a_clr="Gestion des couleurs de l'inventaire",
a_snd="Gestion des effets sonores de l'inventaire",
Sound_Store_FX="Son lorsqu'un objet rentre dans l'inventaire",
Sound_Drop_FX="Son lorsqu'un objet sort de l'inventaire",
Sound_Open_FX="Son de l'ouverture de l'inventaire",
Sound_Close_FX="Son de la fermeture de l'inventaire",
Sound_Button_FX="Effet sonore lorsqu'on clique sur un bouton",
inv_img_bkg="Image de fond de l'inventaire",
lvlupinv="Vous avez amélioré votre inventaire",
setmaxinv="La limite max de votre inventaire a été amélioré à",
invmaxstop="La capacité max de votre inventaire est déjà au maximum",
inv_upgrade="Kits d'upgrades spawnable de l'inventaire pour les Shop/NPCs",
inv_limitmax="Vous atteignez la limite d'inventaire",
inv_rarity_clr="Afficher la couleur de fond des objets (Rareté ou catégorie)",
eq_arms="Les Armes que vous portez",
eq_ammo="Les Munitions que vous possedez",
eq_depl="Deployer",
eq_n="Objets",
shct_reset="Reset vos raccourcies",
yr_invent="Inventaire",
yr_range="Ranger",
sou_clcg="Clique gauche= Selectionner une arme pour l'attribuer à un slot, le ranger dans l'inventaire",
sou_clcd="Clique droit= Prendre l'arme que vous avez ajouté dans le raccourcie",
inv_lock_s="Afficher les emplacements verrouillés dans l'inventaire",
inv_strip_wep="Supprimer les armes donné au spawn qui ne font pas partie de la sauvegarde",
inv_strip_ammo="Supprimer les munitions donné au spawn qui ne font pas partie de la sauvegarde",
inv_give_hand="Donner l'équipement 'Hands (Inventory)' aux joueurs",
periodic_backup="Sauvegarde de l'inventaire tout les autant de temps, en seconde. 0 = OFF",
pure_backup="Sauvegarde instantané et automatique à chaque changement dans l'inventaire",
shrt_info="dans le bind raccourci numéro",
inv_activated="Inventaire Activé",
inv_cam="La camera pivote face à votre personnage si 'Advanced View Creator' est installé",
ammo_afterdeath="Perte des munitions quand on meurt",
wep_afterdeath="Perte des armes équipé quand on meurt",
drp_qt="Selectionne la quantité",
drp_info1="Choisissez la quantité de ce que vous voulez déposer",
drp_info2="Tout sera empilé en une seule entité.",
inv_item_img="Remplacer les Spawnicones des objets par leur model 3D",
dropimp="La position où vous souhaitez déposer votre objet est trop loin",
itm_phy="Les objets droppé ont une physique. OFF: No Physic. ON: Physic, attention aux collisions",
wepeq="Équiper",
condr="Condition requise pour faire cette action",
wepsblckl="Cet équipement ne peut pas être droppé",
char2="Voulez vous changer de personnage?",
char1="Changer de personnage",
ys="Oui",
tf="Trop loin",
fsh="Pêche",
crh="Crochetage de serrures",
s_inf1="Status",
s_inf2="Informations",
s_inf3="Progression",
s_inf4="Compétences",
clvl="Niveau du personnage",
}

cfg.lang_gb={
tr_slots_used="Objetos",
tr_slotsmax="Límite de inventario",
tr_lcon="Última conexión",
inventory_data="Usuarios",
a_rank="Configurar opciones de inventario por rango",
a_jobs="Configurar opciones de inventario por trabajo de DarkRP",
crtnr="Añadir un rango",
crtnj="Añadir un trabajo",
a_d="Añadir",
a_size="Configurar la posición y el tamaño del inventario",
a_mod_inventory="Configuración de módulos de juego",
b_y="por",
srch="Buscar",
cp="Copiar",
op="Abrir",
rank="Rangos",
nm="Nombre",
vd="vacío",
aded="Añadido",
fnd="Encontrar",
acn="Descripción",
li_v="Vacío",
setting_1="Restablecer inventario",
setting_1_info="Valor numérico",
setting_3="Configuración manual del límite máximo",
del="Eliminar",
uzers="Usuarios",
start_slots="Ranuras iniciales",
save_inventory="Guardar inventario al cerrar sesión",
save_weps="Guardar armas equipadas",
save_ammos="Guardar munición",
inventory_slot_max="Máximo de ranuras para este trabajo o rango",
inventory_off="Desactivar inventario para este trabajo o rango",
begin_inv_slots="Máximo de inventario al inicio",
inventory_loot="Número de objetos soltados al morir",
chance_loot="Probabilidad de soltar un objeto al morir",
inv_afterdeath="El inventario se vacía al morir",
inv_maxreset="El límite máximo del inventario vuelve al mínimo al morir",
notification_stock="Notificar cuando un objeto se guarda en el inventario",
restore="Restaurar a valores predeterminados",
save="Aplicar cambios",
noninstall="Script no instalado",
noninstall2="Desactívalo desde el archivo de configuración si no es necesario",
c_info1="Clic izquierdo = Rotar",
c_info2="Clic derecho = Mover",
c_info3="Rueda del ratón = Zoom",
inv_info1="en inventario",
block_equipments="Equipado",
block_ammo="Munición equipada",
prss_info="Clic IZQUIERDO para guardar",
RPname="Nombre del personaje",
age="Edad",
sex="Género",
job="Trabajo",
Last_Connection="Última conexión",
inv_character="Mostrar personaje",
inv_equipments="Mostrar ranuras de equipamiento",
inv_stats="Mostrar información",
inv_blur="Habilitar efecto de desenfoque",
inv_icon="Menos texto, más íconos en inventario",
inv_percent="Mostrar valor máximo en % en el HUD",
inv_bottom="Mostrar barra inferior",
a_clr="Gestión de colores del inventario",
a_snd="Gestionar efectos de sonido del inventario",
Sound_Store_FX="Sonido al guardar un objeto en el inventario",
Sound_Drop_FX="Sonido al sacar un objeto del inventario",
Sound_Open_FX="Sonido de abrir inventario",
Sound_Close_FX="Sonido de cerrar inventario",
Sound_Button_FX="Efecto de sonido al hacer clic en un botón",
inv_img_bkg="Imagen de fondo del inventario",
lvlupinv="Has mejorado tu inventario",
setmaxinv="El límite máximo de tu inventario ha sido mejorado a",
invmaxstop="La capacidad máxima de tu inventario ya está en el máximo",
inv_upgrade="Kits de mejora de inventario generables para Tienda/NPCs",
inv_limitmax="Has alcanzado el límite del inventario",
inv_rarity_clr="Mostrar color de fondo de los objetos (Rareza o categoría)",
eq_arms="Armas que llevas",
eq_ammo="Munición que posees",
eq_depl="Desplegar",
eq_n="Objetos",
shct_reset="Restablecer tus accesos directos",
yr_invent="Inventario",
yr_range="Guardar",
sou_clcg="Clic izquierdo=Selecciona un arma para asignarla a una ranura, guárdala en el inventario",
sou_clcd="Clic derecho=Sacar el arma que añadiste en el acceso directo",
inv_lock_s="Mostrar ubicaciones bloqueadas en el inventario",
inv_strip_wep="Quitar armas dadas al aparecer que no forman parte de la partida guardada",
inv_strip_ammo="Quitar munición dada al aparecer que no forma parte de la partida guardada",
inv_give_hand="Dar equipo 'Manos (Inventario)' a los jugadores",
periodic_backup="Guardado del inventario cada ciertos segundos. 0 = OFF",
pure_backup="Guardado instantáneo y automático en cada cambio del inventario",
shrt_info="en el número de acceso directo",
inv_activated="Inventario activo",
inv_cam="La cámara rota para mirar a tu personaje. Se requiere 'Advanced View Creator'",
ammo_afterdeath="Pérdida de munición al morir",
wep_afterdeath="Pérdida de armas equipadas al morir",
drp_info1="Elige la cantidad de lo que quieres soltar",
drp_info2="Todo se acumulará en una sola entidad.",
inv_item_img="Reemplazar los íconos de los objetos por su modelo 3D",
dropimp="La posición donde quieres colocar tu objeto está demasiado lejos",
itm_phy="Los objetos soltados tienen física. OFF: Sin física, ON: Con física, cuidado con las colisiones",
wepeq="Equipar",
condr="Requisito para esta acción",
wepsblckl="Este equipamiento no se puede soltar",
char2="¿Quieres cambiar tu personaje?",
char1="Cambiando personajes",
ys="Sí",
tf="Demasiado lejos",
fsh="Pesca",
crh="Ganzúa",
s_inf1="Estado",
s_inf2="Información",
s_inf3="Progresión",
s_inf4="Habilidades",
clvl="Nivel del personaje",
}

cfg.lang_es=cfg.lang_gb
cfg.lang_de=cfg.lang_gb
cfg.lang_ru=cfg.lang_gb

cfg.lang=cfg["lang_"..cfg.Default_lg] or cfg.lang_gb

----- Money System -----
-- 0 = Use my Gmod Money System + HUD Maker : https://osgmod.com/gmod-scripts/3927/gmod-money-system-hud-maker
-- 1 = DarkRP money
cfg.Money_System=1
if cfg.Money_System==1 then
local meta=FindMetaTable("Player")
function meta:DarkRPMoney() if self:IsPlayer() and self.getDarkRPVar then return self:getDarkRPVar("money") end return 0 end
end

----- Bonus feature / Symbiosis with my other scripts ----- 1=ON | 0=OFF
cfg.Script_Life= 0 -- Health Modules linked with character
cfg.Script_Armor= 0 -- Same as Script_Life
cfg.Script_Level= 0 -- Leveling System linked with character
cfg.Script_Money= 0 -- Money System linked with character
cfg.Script_Stamina= 0 -- Stamina System linked with character
cfg.Script_Hunger= 0 -- Hunger Mod linked with character
cfg.Script_Thirst= 0 -- Thirst Mod linked with character
cfg.Script_Mana= 0 -- Mana System linked with character
cfg.Script_Characters= 0 -- Character System
cfg.Script_Karma= 0 -- Karma System
cfg.Script_Radiation= 0 -- Radiation System
cfg.Script_Fatigue= 0 -- Fatigue & sleep System
cfg.Script_Credit= 0 -- NCredit - Premium Currency System
cfg.Script_NRank= 0 -- NRank - Advanced Rank System
cfg.Script_LockPick= 0 -- Lockpick system + Skill
cfg.Script_NJob= 0 -- NJob - Job Creator and Editor
cfg.Script_NFish= 0 -- NFish - Fishing game system + Skill

cfg.module={
Level={cfg.Script_Level,"Leveling System","https://osgmod.com/gmod-scripts/3919/gmod-leveling-system"},
Exp={cfg.Script_Level,"Leveling System","https://osgmod.com/gmod-scripts/3919/gmod-leveling-system"},
Money={cfg.Script_Money,"Money System","https://osgmod.com/gmod-scripts/3927/gmod-money-system-hud-maker"},
["DarkRP Money"]={cfg.Money_System,"DARKRP Money System (Install DarkRP for this option)","https://osgmod.com/gmod-scripts/3927/gmod-money-system-hud-maker"},
Life={cfg.Script_Life,"Health Modules","https://osgmod.com/gmod-scripts/3921/gmod-health-modules-hud-editor"},
Armor={cfg.Script_Armor,"Health Modules","https://osgmod.com/gmod-scripts/3921/gmod-health-modules-hud-editor"},
Stamina={cfg.Script_Stamina,"Stamina System","https://osgmod.com/gmod-scripts/3922/gmod-stamina-system-customisable-hud"},
Hunger={cfg.Script_Hunger,"Hunger Mod","https://osgmod.com/gmod-scripts/3923/gmod-hunger-mod-customizable-hud"},
Thirst={cfg.Script_Thirst,"Thirst Mod","https://osgmod.com/gmod-scripts/3924/gmod-thirst-mod-hud-builder"},
Mana={cfg.Script_Mana,"Mana System","https://osgmod.com/gmod-scripts/3925/gmod-mana-system-hud-creator"},
Radiation={cfg.Script_Radiation,"Radiation System","https://osgmod.com/gmod-scripts/3950/gmod-radiation-system"},
Fatigue={cfg.Script_Fatigue,"Fatigue & sleep System","https://osgmod.com/gmod-scripts/3951/gmod-fatigue-sleep-system"},
Character={cfg.Script_Characters,"Character System","https://osgmod.com/gmod-scripts/3949/gmod-character-creator-system"},
Karma={cfg.Script_Karma,"Karma System","https://osgmod.com/gmod-scripts/3931/gmod-karma-system"},
Reputation={cfg.Script_Karma,"Reputation System","https://osgmod.com/gmod-scripts/3949/gmod-character-creator-system"},
Crafting={cfg.Crafting,"Crafting Menu Editor","https://osgmod.com/gmod-scripts/3954/gmod-crafting-menu-editor"},
Credits={cfg.Script_Credit,"NCredit - Premium Currency System","https://osgmod.com/gmod-scripts/3960/ncredit-premium-currency-mod"},
Rank={cfg.Script_NRank,"NRank - Advanced Ranking System","https://osgmod.com/gmod-scripts/3961/gmod-nrank-advanced-system"},
LockPick={cfg.Script_LockPick,"Lockpick system + Skill","https://osgmod.com/gmod-scripts/3956/gmod-lockpicking-system"},
NFish={cfg.Script_NFish,"NFish - Fishing game system + Skill","https://osgmod.com/gmod-scripts/3964/nfish-gmod-fishing-game"},
NJob={cfg.Script_NJob,"NJob - Job Creator and Editor","https://osgmod.com/gmod-scripts/3963/njob-gmod-jobs-creator-editor"},
}

----- Character presentation model too big? Choose the zoom. -----
-- Negative value = UnZoom  (Unzoom recommended = -4 )
-- Positive value = Zoom
cfg.char_zoom=-4

------SPAWNABLE-----
cfg.Inventory_Secure_List={}
cfg.Inventory_List={
{Class="inventory_up_1",Name="Upgrade +1",Model="models/hunter/blocks/cube025x025x025.mdl",Sound="npc/zombie/foot_slide2.wav",addMaxInventory=1,Icon="norda_inv_upgrade",Model2D=Material("vgui/entities/norda_inv_upgrade.png"),Rotate2D=0,Size2D=16},
{Class="inventory_set6",Name="Backpack 6 slots",Model="models/hunter/blocks/cube025x025x025.mdl",Sound="npc/zombie/foot_slide2.wav",setMaxInventory=6,Model2D=Material("vgui/entities/inventory_set6.png"),Rotate2D=0,Size2D=12},
{Class="inventory_set12",Name="Backpack 12 slots",Model="models/hunter/blocks/cube025x025x025.mdl",Sound="npc/zombie/foot_slide2.wav",setMaxInventory=10,Model2D=Material("vgui/entities/inventory_set12.png"),Rotate2D=0,Size2D=14},
{Class="inventory_set24",Name="Backpack 24 slots",Model="models/hunter/blocks/cube025x025x025.mdl",Sound="npc/zombie/foot_slide2.wav",setMaxInventory=15,Model2D=Material("vgui/entities/inventory_set24.png"),Rotate2D=0,Size2D=16},
{Class="inventory_set36",Name="Backpack 36 slots",Model="models/hunter/blocks/cube025x025x025.mdl",Sound="npc/zombie/foot_slide2.wav",setMaxInventory=20,Model2D=Material("vgui/entities/inventory_set36.png"),Rotate2D=0,Size2D=20},
{Class="inventory_set64",Name="Backpack 64 slots",Model="models/hunter/blocks/cube025x025x025.mdl",Sound="npc/zombie/foot_slide2.wav",setMaxInventory=25,Model2D=Material("vgui/entities/inventory_set64.png"),Rotate2D=0,Size2D=24},
{Class="inventory_set96",Name="Backpack 96 slots",Model="models/hunter/blocks/cube025x025x025.mdl",Sound="npc/zombie/foot_slide2.wav",setMaxInventory=96,Model2D=Material("vgui/entities/inventory_set96.png"),Rotate2D=0,Size2D=24},
{Class="inventory_setmax",Name="Backpack "..cfg.MaxInv_max.."  slots",Model="models/hunter/blocks/cube025x025x025.mdl",Sound="npc/zombie/foot_slide2.wav",setMaxInventory=cfg.MaxInv_max,Model2D=Material("vgui/entities/inventory_setmax.png"),Rotate2D=0,Size2D=30},
}

for k,v in pairs(cfg.Inventory_List) do
cfg.Inventory_Secure_List[v.Class]=v

local ENT={
Type="anim",
Base="base_nor_inventory",
Category="Norda Inventory System",
Spawnable=true,
AdminSpawnable=true,
IconOverride="vgui/entities/"..(v.Icon or v.Class)..".png",
Model=v.Model,
Sound=v.Sound,
Name=v.Name,
PrintName=v.Name,
addMaxInventory=v.addMaxInventory,
setMaxInventory=v.setMaxInventory,
Model2D=v.Model2D,
Startsize=0,
Size2D=v.Size2D,
Rotate2D=v.Rotate2D,
Purpose="Press use to upgrade your Inventory",
}

if CLIENT then
if !v.Model2D then
function ENT:Draw()
self:DrawModel()
end
else
local col,posz5=Color(255,255,255),Vector(0,0,2)
function ENT:Initialize()
self.Angley=math.random(1,359)
end
function ENT:Think()
self.Startsize=self.Startsize+1
if self.Startsize>=self.Size2D then
self.Startsize=self.Size2D
self.Think=nil
return true
end
end
function ENT:Draw()
local pos=self:GetPos()
local dir
render.SetMaterial(self.Model2D)
if self.Rotate2D==1 then
dir=Angle(0,self.Angley,0)
dir:RotateAroundAxis(Vector(0,0,1),(CurTime()*360)%360)
else
dir=EyeAngles()
end
dir=dir:Forward()
render.DrawQuadEasy(pos,dir,self.Startsize,self.Startsize,col,180)
render.DrawQuadEasy(pos,-dir,self.Startsize,self.Startsize,col,180)
end
end
end
scripted_ents.Register(ENT,v.Class)
list.Set("SpawnableEntities",v.Class,ENT)
end

nordahl_cfg_3939=cfg

if SERVER then
AddCSLuaFile("nordahl_cl/cl_norda_inventory_system.lua")
AddCSLuaFile("nordahl_cl/cl_norda_items_descriptions.lua")
include("nordahl_sv/sv_norda_inventory_system.lua")
else
include("nordahl_cl/cl_norda_inventory_system.lua")
include("nordahl_cl/cl_norda_items_descriptions.lua")
end
print("osgmod.com - Inventory System + Editor - Init Ok")