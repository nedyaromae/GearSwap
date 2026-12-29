-- Setup vars that are user-dependent.  Can override this function in a sidecar file.
function user_job_setup()
    state.OffenseMode:options('Normal','Acc')
    state.RangedMode:options('Acc','Normal')
    state.WeaponskillMode:options('Normal', 'PDL','Acc')
    state.IdleMode:options('Normal','Aminon')
	state.HybridMode:options('Normal','DT','Nyame')
    state.CastingMode:options('Normal','Aminon')
	state.Weapons:options('DualSavage','DualShooting','DualAeolian','DualEvis')
        state.WeaponSets:options('Default','Dual')
        weapon_sets = {
		['Default'] = {'Savage','HotShot'},
		['Dual'] = {'DualSavage','DualHotShot','DualAeolian','W3HotShot','DualShooting'}}
	    default_weapons = 'Savage'
	    default_dual_weapons = 'DualSavage'
	state.CompensatorMode:options('Always','300','1000','Never')

    gear.RAbullet = "Chrono Bullet"
    gear.WSbullet = "Chrono Bullet"
    gear.MAbullet = "Orichalc. Bullet" --For MAB WS, do not put single-use bullets here.
    gear.QDbullet = "Hauksbok Bullet"
    options.ammo_warning_limit = 15
    ammostock=100
    Ikenga_vest_bonus = 190  -- It is 190 at R20. Uncomment if you need to manually adjust because you are using below R20

	gear.tp_ranger_jse_back = { name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','AGI+10','"Store TP"+10','Phys. dmg. taken-10%',}}
	gear.snapshot_jse_back = {name="Camulus's Mantle",augments={'"Snapshot"+10',}}
	gear.magic_wsd_jse_back = {name="Camulus's Mantle",augments={'AGI+20','Mag. Acc+20 /Mag. Dmg.+20','AGI+10','Weapon skill damage +10%','Damage taken-5%',}}
	gear.str_wsd_jse_back = {name="Camulus's Mantle",augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}}
    gear.tp_jse_back=   {name="Camulus's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
    gear.agi_wsd_jse_back= {name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','AGI+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}
    gear.macc_fc_jse_back= {name="Camulus's Mantle", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Damage taken-5%',}}
    gear.dw_tp_jse_back={ name="Camulus's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dual Wield"+10','Phys. dmg. taken-10%',}}
    gear.aeolian_jse_back={name="Camulus's Mantle", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}
    
    gear.LanunPathA={name="Lanun Knife", augments={'Path: A',}}
    gear.RostamPathB={name="Rostam", augments={'Path: B',}}
    gear.RostamPathC={name="Rostam", augments={'Path: C',}}
    user_job_lockstyle()

    -- Additional local binds

    select_default_macro_book()

end

-- Define sets and vars used by this job file.
function init_gear_sets()
    --------------------------------------
    -- Start defining the sets
    --------------------------------------

    -- Precast Sets

    -- Precast sets to enhance JAs

	sets.precast.JA['Triple Shot'] = {body="Chasseur's Frac +3"}
    sets.precast.JA['Snake Eye'] = {legs="Lanun Trews +4"}
    sets.precast.FoldDoubleBust = {hands="Lanun Gants +4"}

    sets.precast.JA['Wild Card'] = {head="Null Masque",neck="Loricate Torque +1",ear1="Ran Earring",ear2="Chas. Earring +1",
        body="Malignance Tabard",hands="Malignance Gloves",ring1="Defending Ring",ring2="Murky Ring",
        back="Null Shawl",waist="Null Belt",legs="Nyame Flanchard",feet="Lanun Bottes +4"}

    sets.precast.JA['Random Deal'] = {head="Null Masque",neck="Loricate Torque +1",ear1="Ran Earring",ear2="Chas. Earring +1",
        body="Lanun Frac +4",hands="Malignance Gloves",ring1="Defending Ring",ring2="Murky Ring",
        back="Null Shawl",waist="Null Belt",legs="Nyame Flanchard",feet="Malignance Boots"}

    sets.precast.CorsairRoll = {main=gear.RostamPathC,range="Compensator",
        head="Lanun Tricorne +4",neck="Loricate Torque +1",ear1="Beyla Earring",ear2="Chas. Earring +1",
        body="Adamantite Armor",hands="Chasseur's Gants +3",ring1="Defending Ring",ring2="Murky Ring",
        back=gear.tp_jse_back,waist="Reiki Yotai",legs="Desultor Tassets",feet="Nyame Sollerets"}

    sets.precast.LuzafRing = {ring1="Luzaf's Ring"}
    sets.precast.CorsairRoll["Caster's Roll"] = set_combine(sets.precast.CorsairRoll, {legs="Chas. Culottes +3"})
    sets.precast.CorsairRoll["Courser's Roll"] = set_combine(sets.precast.CorsairRoll, {feet="Chasseur's Bottes +3"})
    sets.precast.CorsairRoll["Blitzer's Roll"] = set_combine(sets.precast.CorsairRoll, {head="Chass. Tricorne +3"})
    sets.precast.CorsairRoll["Tactician's Roll"] = set_combine(sets.precast.CorsairRoll, {body="Chasseur's Frac +3"})
    sets.precast.CorsairRoll["Allies' Roll"] = set_combine(sets.precast.CorsairRoll, {hands="Chasseur's Gants +3"})
    sets.precast.CorsairRoll["Bolter's Roll"] = {main=gear.RostamPathC,
        head="Null Masque",neck="Loricate Torque +1",ear1="Alabaster Earring",ear2="Chas. Earring +1",
        body="Malignance Tabard",hands="Malignance Gloves",ring1="Luzaf's Ring",ring2="Murky Ring",
        back="Gunslinger's Cape",waist="Flume Belt +1",legs="Desultor Tassets",feet="Malignance Boots"}

    
    sets.precast.CorsairShot = {ammo=gear.QDbullet,
        head="Malignance Chapeau",neck="Ainia Collar",ear1="Dedition Earring",ear2="Crep. Earring",
        body="Mirke Wardecors",hands="Malignance Gloves",ring1="Crepuscular Ring",ring2="Chirich Ring +1",
        back=gear.tp_ranger_jse_back,waist="Sweordfaetels +1",legs="Chas. Culottes +3",feet="Chasseur's Bottes +3"}
		
    sets.precast.CorsairShot.Aminon={ammo=gear.QDbullet,
        head="Malignance Chapeau",neck="Ainia Collar",ear1="Dedition Earring",ear2="Crep. Earring",
        body="Mirke Wardecors",hands="Malignance Gloves",ring1="Crepuscular Ring",ring2="Chirich Ring +1",
        back=gear.tp_ranger_jse_back,waist="Sweordfaetels +1",legs="Chas. Culottes +3",feet="Malignance Boots"}


    sets.precast.CorsairShot['Light Shot']={ammo="Animikii Bullet",
        head="Laksa. Tricorne +4",neck="Null Loop",ear1="Alabaster Earring",ear2="Chas. Earring +1",
        body="Laksa. Frac +4",hands="Laksamana's gants +4",ring1="Metamor. Ring +1",ring2="Murky Ring",
        back="Null Shawl",waist="Null Belt",legs="Laksa. Trews +4",feet="Laksamana bottes +4"}

    sets.precast.CorsairShot['Dark Shot'] = set_combine(sets.precast.CorsairShot['Light Shot'])

    -- Fast cast sets for spells
    
    sets.precast.FC = {
        head="Carmine Mask +1",neck="Orunmila's Torque",ear1="Enchntr. Earring +1",ear2="Loquac. Earring",
        body=gear.TaeonFCBody,hands="Leyline Gloves",ring1="Kishar Ring",ring2="Prolix Ring",
        back=gear.macc_fc_jse_back,waist="Null Belt",legs=gear.FCHercPants,feet="Carmine Greaves +1"}

    sets.precast.RA = {ammo=gear.RAbullet,  
        head="Chass. Tricorne +3",neck="Comm. Charm +2",ear1="",ear2="",
        body="Oshosi Vest",hands="Carmine Fin. Ga. +1",ring1="Crepuscular Ring",ring2="",
        back=gear.snapshot_jse_back,waist="Impulse Belt",legs="Adhemar Kecks +1",feet="Meg. Jam. +2"}
		
	sets.precast.RA.Flurry = set_combine(sets.precast.RA, {body="Laksa. Frac +4",waist="Yemaya Belt"})
	sets.precast.RA.Flurry2 = set_combine(sets.precast.RA, {body="Laksa. Frac +4",waist="Yemaya Belt",feet="Pursuer's Gaiters"})
       
    -- Weaponskill sets
    -- Default set for any weaponskill that isn't any more specifically defined
    sets.precast.WS = {ammo=gear.WSbullet,
        head="Nyame Helm",neck="Rep. Plat. Medal",ear1="Moonshade Earring",ear2="Hoxne Earring",
        body="Nyame Mail",hands="Chasseur's Gants +3",ring1="Epaminondas's Ring",ring2="Cornelia's Ring",
        back=gear.str_wsd_jse_back,waist="Sailfi Belt +1",legs="Nyame Flanchard",feet="Nyame Sollerets"}
				
    -- Specific weaponskill sets.  Uses the base set if an appropriate WSMod version isn't found.

    sets.precast.WS['Requiescat'] = set_combine(sets.precast.WS,{})

    sets.precast.WS['Wasp Sting']= {ammo=gear.WSbullet,
        head="Nyame Helm",neck="Fotia Gorget",ear1="Odr Earring",ear2="Mache Earring +1",
        body="Nyame mail",hands="Chasseur's Gants +3",ring1="Epona's Ring",ring2="Cornelia's Ring",
        back=gear.str_wsd_jse_back,waist="Fotia Belt",legs="Nyame Flanchard",feet="Nyame Sollerets"}

	sets.precast.WS['Evisceration'] = {ammo=gear.WSbullet,
        head="Nyame Helm",neck="Fotia Gorget",ear1="Odr Earring",ear2="Moonshade Earring",
        body="Nyame mail",hands="Chasseur's Gants +3",ring1="Epona's Ring",ring2="Cornelia's Ring",
        back=gear.tp_jse_back,waist="Fotia Belt",legs="Nyame Flanchard",feet="Nyame Sollerets"}
		
	sets.precast.WS['Savage Blade'] = {ammo=gear.WSbullet,
        head="Nyame Helm",neck="Rep. Plat. Medal",ear1="Moonshade Earring",ear2="Hoxne Earring",
        body="Nyame Mail",hands="Chasseur's Gants +3",ring1="Epaminondas's Ring",ring2="Cornelia's Ring",
        back=gear.str_wsd_jse_back,waist="Sailfi Belt +1",legs="Nyame Flanchard",feet="Nyame Sollerets"}

    sets.precast.WS['Savage Blade'].PDL = {ammo=gear.WSbullet,
        head="Nyame Helm",neck="Rep. Plat. Medal",ear1="Moonshade Earring",ear2="Hoxne Earring",
        body="Nyame Mail",hands="Chasseur's Gants +3",ring1="Sroda Ring",ring2="Cornelia's Ring",
        back=gear.str_wsd_jse_back,waist="Sailfi Belt +1",legs="Nyame Flanchard",feet="Lanun Bottes +4"}

    sets.precast.WS['Savage Blade'].Mboze = {ammo=gear.WSbullet,
        head="Nyame Helm",neck="Rep. Plat. Medal",ear1="Moonshade Earring",ear2="Digni. Earring",
        body="Nyame Mail",hands="Chasseur's Gants +3",ring1="Chirich Ring +1",ring2="Cornelia's Ring",
        back=gear.str_wsd_jse_back,waist="Sailfi Belt +1",legs="Nyame Flanchard",feet="Nyame Sollerets"}

        sets.precast.WS['Savage Blade'].Acc={ammo=gear.WSbullet,
        head="Nyame Helm",neck="Null Loop",ear1="Moonshade Earring",ear2="Hoxne Earring",
        body="Nyame Mail",hands="Chasseur's Gants +3",ring1="Chirich Ring +1",ring2="Cornelia's Ring",
        back=gear.str_wsd_jse_back,waist="Null Belt",legs="Nyame Flanchard",feet="Lanun Bottes +4"}

    sets.precast.WS['Last Stand'] = {ammo=gear.WSbullet,
        head="Lanun Tricorne +4",neck="Fotia Gorget",ear1="Moonshade Earring",ear2="Hoxne Earring",
        body="Ikenga's Vest",hands="Chasseur's Gants +3",ring1="Dingir Ring",ring2="Cornelia's Ring",
        back=gear.agi_wsd_jse_back,waist="Fotia Belt",legs="Nyame Flanchard",feet="Lanun Bottes +4"}

    sets.precast.WS['Last Stand'].PDL = {ammo=gear.WSbullet,
        head="Nyame Helm",neck="Fotia Gorget",ear1="Moonshade Earring",ear2="Hoxne Earring",
        body="Ikenga's Vest",hands="Chasseur's Gants +3",ring1="Sroda Ring",ring2="Cornelia's Ring",
        back=gear.agi_wsd_jse_back,waist="Fotia Belt",legs="Ikenga's Trousers",feet="Lanun Bottes +4"}

    sets.precast.WS['Last Stand'].Acc ={ammo=gear.RAbullet,
        head="Laksa. Tricorne +4",neck="Null Loop",ear1="Beyla Earring",ear2="Crep. Earring",
        body="Laksa. Frac +4",hands="Laksamana's gants +4",ring1="Crepuscular Ring",ring2="Murky Ring",
        back="Null Shawl",waist="Null Belt",legs="Laksa. Trews +4",feet="Laksa. Bottes +4"}
		
    sets.precast.WS['Detonator'] =sets.precast.WS['Last Stand']
    sets.precast.WS['Detonator'].PDL =sets.precast.WS['Last Stand'].PDL
    sets.precast.WS['Detonator'].Acc = sets.precast.WS['Last Stand'].Acc
    sets.precast.WS['Slug Shot'] = sets.precast.WS['Last Stand']
    sets.precast.WS['Slug Shot'].PDL = sets.precast.WS['Last Stand'].PDL
    sets.precast.WS['Slug Shot'].Acc = sets.precast.WS['Last Stand'].Acc
    sets.precast.WS['Numbing Shot'] = sets.precast.WS['Last Stand']
    sets.precast.WS['Numbing Shot'].PDL = sets.precast.WS['Last Stand'].PDL
    sets.precast.WS['Numbing Shot'].Acc = sets.precast.WS['Last Stand'].Acc
    sets.precast.WS['Sniper Shot'] = sets.precast.WS['Evisceration']
    sets.precast.WS['Sniper Shot'].PDL = sets.precast.WS['Last Stand'].PDL
    sets.precast.WS['Sniper Shot'].Acc = sets.precast.WS['Last Stand'].Acc
    sets.precast.WS['Split Shot'] = sets.precast.WS['Last Stand']
    sets.precast.WS['Split Shot'].PDL = sets.precast.WS['Last Stand'].PDL
    sets.precast.WS['Split Shot'].Acc = sets.precast.WS['Last Stand'].Acc

    sets.precast.WS['Exenterator']={ammo=gear.WSbullet,
        head="Nyame Helm",neck="Fotia Gorget",ear1="Brutal Earring",ear2="Hoxne Earring",
        body="Nyame Mail",hands="Chasseur's Gants +3",ring1="Dingir Ring",ring2="Cornelia's Ring",
        back=gear.agi_wsd_jse_back,waist="Fotia Belt",legs="Nyame Flanchard",feet="Nyame Sollerets"}

    sets.precast.WS['Exenterator'].Acc={ammo=gear.RAbullet,
        head="Malignance Chapeau",neck="Null Loop",ear1="Mache Earring +1",ear2="Chas. Earring +1",
        body="Malignance Tabard",hands="Gazu Bracelets +1",ring1="Cornelia's Ring",ring2="Murky Ring",
        back="Null Shawl",waist="Null Belt",legs="Chasseur's Culottes +3",feet="Malignance Boots"}

    sets.precast.WS['Exenterator'].PDL={ammo=gear.WSbullet,
        head="Nyame Helm",neck="Fotia Gorget",ear1="Brutal Earring",ear2="Hoxne Earring",
        body="Nyame Mail",hands="Chasseur's Gants +3",ring1="Sroda Ring",ring2="Cornelia's Ring",
        back=gear.agi_wsd_jse_back,waist="Fotia Belt",legs="Nyame Flanchard",feet="Nyame Sollerets"}
		
    sets.precast.WS['Leaden Salute'] = {ammo=gear.MAbullet,
        head="Pixie Hairpin +1",neck="Comm. Charm +2",ear1="Moonshade Earring",ear2="Friomisi Earring",
        body="Lanun Frac +4",hands="Nyame Gauntlets",ring1="Cornelia's Ring",ring2="Dingir Ring",
        back=gear.magic_wsd_jse_back,waist="Eschan Stone",legs="Nyame Flanchard",feet="Lanun Bottes +4"}
		
    sets.precast.WS['Aeolian Edge'] = {ammo="Hauksbok Bullet",
        head="Nyame Helm",neck="Sibyl Scarf",ear1="Moonshade Earring",ear2="Friomisi Earring",
        body="Lanun Frac +4",hands="Nyame Gauntlets",ring1="Epaminondas's Ring",ring2="Cornelia's Ring",
        back=gear.aeolian_jse_back,waist="Eschan Stone",legs="Nyame Flanchard",feet="Lanun Bottes +4"}

    sets.precast.WS['Wildfire']  = {ammo=gear.MAbullet,
        head="Nyame Helm",neck="Comm. Charm +2",ear1="Moonshade Earring",ear2="Friomisi Earring",
        body="Lanun Frac +4",hands="Nyame Gauntlets",ring1="Cornelia's Ring",ring2="Dingir Ring",
        back=gear.magic_wsd_jse_back,waist="Eschan Stone",legs="Nyame Flanchard",feet="Lanun Bottes +4"}
	
    sets.precast.WS['Hot Shot'] = {ammo=gear.WSbullet,
        head="Nyame Helm",neck="Fotia Gorget",ear1="Moonshade Earring",ear2="Friomisi Earring",
        body="Nyame Mail",hands="Nyame Gauntlets",ring1="Epaminondas's Ring",ring2="Cornelia's Ring",
        back=gear.agi_wsd_jse_back,waist="Fotia Belt",legs="Nyame Flanchard",feet="Lanun Bottes +4"}
        
    sets.precast.WS['Hot Shot'].PDL=set_combine(sets.precast.WS['Hot Shot'],{})
    sets.precast.WS['Hot Shot'].Acc=set_combine(sets.precast.WS['Hot Shot'],{feet="Nyame Sollerets",hands="Chasseur's Gants +3"})

    

	-- Swap to these on Moonshade using WS if at 3000 TP
	sets.MaxTP = {}
	sets.AccMaxTP = {}
        
    -- Midcast Sets
    sets.midcast.FastRecast = {
        head="Carmine Mask +1",neck="Orunmila's Torque",ear1="Alabaster Earring",ear2="Loquac. Earring",
        body=gear.TaeonFCBody,hands="Leyline Gloves",ring1="Kishar Ring",ring2="Murky Ring",
        back=gear.macc_fc_jse_back,waist="Flume Belt +1",legs="Nyame Flanchard",feet="Carmine Greaves +1"}
        
    -- Specific spells

    sets.midcast.Utsusemi = set_combine(sets.midcast.FastRecast,{})

    sets.midcast['Absorb-TP']= {ammo="Animikii Bullet",
        head="Carmine Mask +1",neck="Null Loop",ear1="Enchntr. Earring +1",ear2="Alabaster Earring",
        body="Laksa. Frac +4",hands="Leyline Gloves",ring1="Kishar Ring",ring2="Metamor. Ring +1",
        back=gear.macc_fc_jse_back,waist="Null Belt",legs="Laksa. Trews +4",feet="Laksamana bottes +4"}

    sets.midcast['Stun']=set_combine(sets.midcast['Absorb-TP'])
    -- Ranged gear
    sets.midcast.RA = {ammo=gear.RAbullet,
        head="Ikenga's Hat",neck="Ainia Collar",ear1="Dedition Earring",ear2="Crep. Earring",
        body="Ikenga's Vest",hands="Malignance Gloves",ring1="Crepuscular Ring",ring2="Chirich Ring +1",
        back=gear.tp_ranger_jse_back,waist="Yemaya Belt",legs="Chas. Culottes +3",feet="Malignance Boots"}

    sets.midcast.RA.Acc = {ammo=gear.RAbullet,
        head="Laksa. Tricorne +4",neck="Null Loop",ear1="Beyla Earring",ear2="Crep. Earring",
        body="Laksa. Frac +4",hands="Laksamana's gants +4",ring1="Crepuscular Ring",ring2="Murky Ring",
        back="Null Shawl",waist="Null Belt",legs="Laksa. Trews +4",feet="Laksa. Bottes +4"}
		
	sets.buff['Triple Shot'] = {head="Oshosi Mask",body="Chasseur's Frac +3",hands="Lanun Gants +4",legs="Oshosi Trousers",feet="Oshosi Leggings"}
    
    -- Sets to return to when not performing an action.
	sets.buff.Doom = set_combine(sets.buff.Doom, {})
    
    -- Resting sets
	sets.BulletPouch = {waist="Chr. Bul. Pouch"}
    -- Idle sets
    sets.idle = {ammo=gear.RAbullet,
        head="Null Masque",neck="Warder's Charm +1",ear1="Night Earring",ear2="Eabani Earring",
        body="Adamantite Armor",hands="Nyame Gauntlets",ring1="Shadow Ring",ring2="Chirich Ring +1",
        back="Null Shawl",waist="Null Belt",legs="Nyame Flanchard",feet="Nyame Sollerets"}

        sets.idle.Aminon= {ammo=gear.RAbullet,
        head="Null Masque",neck="Rep. Plat. Medal",ear1="Dedition Earring",ear2="Crep. Earring",
        body="Malignance Tabard",hands="Malignance Gloves",ring1="Crepuscular Ring",ring2="Chirich Ring +1",
        back=gear.tp_ranger_jse_back,waist="Sweordfaetels +1",legs="Chas. Culottes +3",feet="Malignance Boots"}
    sets.Kiting = {ring1="Shneddick Ring"}
    -- Defense sets
    sets.defense.PDT = {ammo=gear.RAbullet,
        head="Null Masque",neck="Warder's Charm +1",ear1="Night Earring",ear2="Eabani Earring",
        body="Adamantite Armor",hands="Nyame Gauntlets",ring1="Shadow Ring",ring2="Murky Ring",
        back="Shadow Mantle",waist="Null Belt",legs="Nyame Flanchard",feet="Nyame Sollerets"}

	sets.TreasureHunter = {head="Volte Cap",waist="Chaac Belt",hands="Volte Bracers"}
    sets.Phalanx_Received={
		head="Taeon Chapeau",neck="Loricate Torque +1",ear1="Alabaster Earring",ear2="Eabani Earring",
        body="Herculean Vest",hands="Herculean Gloves",ring1="Defending Ring",ring2="Murky Ring",
        back=gear.tp_ranger_jse_back,waist="Plat. Mog. Belt",legs="Taeon Tights",feet="Herculean Boots"}

    sets.STP={head="Malignance Chapeau",neck="Ainia Collar",ear1="Dedition Earring",ear2="Crep. Earring",
        body="Malignance Tabard",hands="Malignance Gloves",ring1="Crepuscular Ring",ring2="Chirich Ring +1",
        back=gear.tp_ranger_jse_back,waist="Sweordfaetels +1",legs="Chas. Culottes +3",feet="Malignance Boots"}

sets.precast.Item['Icarus Wing']=set_combine(sets.STP, {})
sets.precast.Item["Volte Harness"]=set_combine{sets.STP,{body="Volte Harness"}}
sets.Harness=set_combine(sets.STP, {body="Volte Harness"})
	-- Weapons sets
	sets.weapons.DualShooting = {main=gear.LanunPathA,sub="Kustawi +1",range="Fomalhaut"}
	sets.weapons.DualSavage = {main="Naegling",sub="Gleti's Knife",range="Anarchy +2"}
	sets.weapons.DualEvis = {main="Tauret",sub="Gleti's Knife",range="Anarchy +2"}
	sets.weapons.DualAeolian = {main=gear.RostamPathB,sub="Tauret",range="Anarchy +2"}
	sets.weapons.DualMageSortie={main=gear.RostamPathC,sub="Kustawi +1",range="Fomalhaut"}
    sets.weapons.DualHotShot={main=gear.RostamPathB,sub="Gleti's Knife",range="Fomalhaut"}
    sets.weapons.PP={main=gear.RostamPathB,sub="Gleti's Knife",range="Anarchy +2"}
    sets.weapons.W3HotShot={main=gear.RostamPathB,sub="Kustawi +1",range="Fomalhaut"}
    sets.weapons.Savage = {main="Naegling",sub="Nusku Shield",range="Anarchy +2"}
    sets.weapons.Shooting ={main=gear.LanunPathA,sub="Nusku Shield",range="Fomalhaut"}
    sets.weapons.Evis={main="Tauret",sub="Nusku Shield",range="Anarchy +2"}
    sets.weapons.HotShot={main=gear.RostamPathB,sub="Nusku Shield",range="Fomalhaut"}
   
    
    
    -- Engaged sets
    
    sets.engaged = {
	    head="Malignance Chapeau",neck="Ainia Collar",ear1="Brutal Earring",ear2="Cessance Earring",
		body="Malignance Tabard",hands="Malignance Gloves",ring1="Epona's Ring",ring2="Chirich Ring +1",
		back=gear.tp_jse_back,waist="Sailfi Belt +1",legs="Chas. Culottes +3",feet="Malignance Boots"}

    sets.engaged.DT={
	    head="Malignance Chapeau",neck="Ainia Collar",ear1="Brutal Earring",ear2="Cessance Earring",
		body="Malignance Tabard",hands="Malignance Gloves",ring1="Epona's Ring",ring2="Murky Ring",
		back=gear.tp_jse_back,waist="Sailfi Belt +1",legs="Chas. Culottes +3",feet="Malignance Boots"}

    sets.engaged.Acc = {
		head="Malignance Chapeau",neck="Null Loop",ear1="Brutal Earring",ear2="Cessance Earring",
		body="Malignance Tabard",hands="Malignance Gloves",ring1="Epona's Ring",ring2="Murky Ring",
		back="Null Shawl",waist="Sailfi Belt +1",legs="Chas. Culottes +3",feet="Malignance Boots"}

    sets.engaged.Nyame= {
        head="Nyame Helm",neck="Ainia Collar",ear1="Brutal Earring",ear2="Cessance Earring",
        body="Nyame Mail",hands="Nyame Gauntlets",ring1="Epona's Ring",ring2="Chirich Ring +1",
        back=gear.tp_jse_back,waist="Sailfi Belt +1",legs="Chas. Culottes +3",feet="Nyame Sollerets"}

    sets.engaged.DW = {
		head="Malignance Chapeau",neck="Ainia Collar",ear1="Brutal Earring",ear2="Cessance Earring",
		body="Malignance Tabard",hands="Malignance Gloves",ring1="Epona's Ring",ring2="Chirich Ring +1",
		back=gear.dw_tp_jse_back,waist="Sailfi Belt +1",legs="Chas. Culottes +3",feet="Malignance Boots"}

    sets.engaged.DW.DT = {
		head="Malignance Chapeau",neck="Ainia Collar",ear1="Brutal Earring",ear2="Cessance Earring",
		body="Malignance Tabard",hands="Malignance Gloves",ring1="Epona's Ring",ring2="Murky Ring",
		back=gear.dw_tp_jse_back,waist="Sailfi Belt +1",legs="Chas. Culottes +3",feet="Malignance Boots"} 
    
    sets.engaged.DW.Acc = {
		head="Malignance Chapeau",neck="Null Loop",ear1="Brutal Earring",ear2="Cessance Earring",
		body="Malignance Tabard",hands="Malignance Gloves",ring1="Epona's Ring",ring2="Murky Ring",
		back=gear.dw_tp_jse_back,waist="Sailfi Belt +1",legs="Chas. Culottes +3",feet="Malignance Boots"} 

    sets.engaged.DW.Nyame= {
        head="Nyame Helm",neck="Ainia Collar",ear1="Brutal Earring",ear2="Cessance Earring",
        body="Nyame Mail",hands="Nyame Gauntlets",ring1="Epona's Ring",ring2="Chirich Ring +1",
        back=gear.dw_tp_jse_back,waist="Sailfi Belt +1",legs="Chas. Culottes +3",feet="Nyame Sollerets"}




end

-- Select default macro book on initial load or subjob change.
function select_default_macro_book()
    if player.sub_job == 'NIN' then
        set_macro_page(1, 6)
    elseif player.sub_job == 'DRK' then
		set_macro_page(4, 6)
    else
        set_macro_page(1, 6)
    end
end

function user_job_lockstyle()

	windower.chat.input('/lockstyleset 009')
end