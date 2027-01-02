function user_job_setup()

    -- Options: Override default values	
	state.IdleMode:options('Def','Refresh','Magic') 
	state.Weapons:options('Epeo','DDEpeo','Aettir','Lycurgos')
	state.UnlockWeapons = M(true, 'Unlock Weapons')
	state.HybridMode:options('Parry','Meva','Normal','DD')
    state.WeaponskillMode:options('Normal','DD')

    gear.parry_jse_back ={ name="Ogma's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Enmity+10','Parrying rate+5%',}}
    gear.enmity_jse_back={ name="Ogma's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Enmity+10','Phys. dmg. taken-10%',}}
    gear.fc_jse_back={ name="Ogma's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','HP+20','"Fast Cast"+10',}}
	gear.idle_jse_back={ name="Ogma's Cape", augments={'VIT+20','Eva.+20 /Mag. Eva.+20','VIT+10','Enmity+10','DEF+50',}}
    gear.dimi_jse_back= {name="Ogma's Cape", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}
    select_blu_spells()
	-- Additional local binds
	
    select_default_macro_book()

   
end

function init_gear_sets()

	--------------------------------------
	-- Precast sets
	--------------------------------------
	
  sets.Enmity = {ammo={name="Sapience Orb",priority=3},
        head={name="Halitus Helm",priority=88},neck={name="Moonlight Necklace",priority=2},ear1={name="Alabaster Earring",priority=100},ear2={name="Cryptic Earring",priority=40},
        body={name="Emet Harness +1",priority=61},hands={name="Kurys Gloves",priority=25},ring1={name="Eihwaz Ring",priority=70},ring2={name="Supershear Ring",priority=30},
        back=gear.enmity_jse_back,{priority=60},waist={name="Plat. Mog. Belt",priority=250},legs={name="Erilaz Leg Guards +3",priority=100},feet={name="Erilaz Greaves +3",priority=48}}
    
    sets.Enmity.SIRD={ammo={name="Staunch Tathlum +1",priority=3}, 
        head={name="Erilaz Galea +3",priority=111},neck={name="Moonlight Necklace",priority=2},ear1={name="Alabaster Earring",priority=100},ear2={name="Magnetic Earring",priority=5},
       body={name="Adamantite Armor",priority=182},hands={name="Rawhide Gloves",priority=75},ring1=gear.left_moonlight,{priority=109},ring2=gear.right_moonlight,{priority=110},
       back=gear.enmity_jse_back,{priority=60},waist={name="Audumbla Sash",priority=8},legs={name="Carmine Cuisses +1",priority=130},feet={name="Erilaz Greaves +3",priority=48}}

    -- Precast sets to enhance JAs
   
   --RUN stuff 
   	sets.precast.JA['Vallation'] = set_combine(sets.Enmity,{body={name="Runeist Coat +4",priority=228}})
	sets.precast.JA['Valiance'] = sets.precast.JA['Vallation']
	sets.precast.JA['Pflug'] = set_combine(sets.Enmity,{})
	sets.precast.JA['Battuta'] = set_combine(sets.Enmity,{head={name="Fu. Bandeau +4",priority=66}})
	sets.precast.JA['Liement'] = set_combine(sets.Enmity,{body={name="Futhark Coat +2",priority=109}})
	sets.precast.JA['Gambit'] = set_combine(sets.Enmity,{hands={name="Runeist Mitons +4",priority=95}})
	sets.precast.JA['Rayke'] = set_combine(sets.Enmity,{feet={name="Futhark Boots +2",priority=23}})
	sets.precast.JA['Elemental Sforzo'] = set_combine(sets.Enmity,{body={name="Futhark Coat +2",priority=109}})
	sets.precast.JA['Swordplay'] = set_combine(sets.Enmity,{})
	sets.precast.JA['Embolden'] = set_combine(sets.Enmity,{})
	sets.precast.JA['One for All'] ={ammo={name="Sapience Orb",priority=3},
        head={name="Sworn Crown",priority=141},neck={name="Unmoving Collar +1",priority=200},ear1={name="Alabaster Earring",priority=99},ear2={name="Tuisto Earring",priority=150},
        body={name="Runeist Coat +4",priority=228},hands={name="Sworn Gauntlets",priority=96},ring1=gear.left_moonlight,{priority=109},ring2=gear.right_moonlight,{priority=110},
        back={name="Moonbeam Cape",priority=250},waist={name="Plat. Mog. Belt",priority=300},legs={name="Sworn Brais",priority=164},feet={name="Sworn Sabatons",priority=119}}
    
	
	-- Pulse sets, different stats for different rune modes, stat aligned.
	sets.precast.JA['Vivacious Pulse']={ammo={name="Crepuscular Pebble",priority=3},
        head={name="Erilaz Galea +3",priority=111},neck={name="Hoxne Torque",priority=5},ear1={name="Alabaster Earring",priority=100},ear2={name="Erilaz Earring +2",priority=1},
        body={name="Nyame Mail",priority=136},hands={name="Nyame Gauntlets",priority=91},ring1=gear.left_stinky,{priority=6},ring2=gear.right_stinky,{priority=8},
        back=gear.enmity_jse_back,{priority=60},waist={name="Plat. Mog. Belt",priority=250},legs={name="Rune. Trousers +4",priority=90},feet={name="Sworn Sabatons",priority=116}}

	sets.precast.JA['Vivacious Pulse']['Ignis'] = set_combine(sets.precast.JA['Vivacious Pulse'], {})
	sets.precast.JA['Vivacious Pulse']['Gelus'] = set_combine(sets.precast.JA['Vivacious Pulse'], {})
	sets.precast.JA['Vivacious Pulse']['Flabra'] = set_combine(sets.precast.JA['Vivacious Pulse'], {})
	sets.precast.JA['Vivacious Pulse']['Tellus'] = set_combine(sets.precast.JA['Vivacious Pulse'], {})
	sets.precast.JA['Vivacious Pulse']['Sulpor'] = set_combine(sets.precast.JA['Vivacious Pulse'], {})
	sets.precast.JA['Vivacious Pulse']['Unda'] = set_combine(sets.precast.JA['Vivacious Pulse'], {})
	sets.precast.JA['Vivacious Pulse']['Lux'] = set_combine(sets.precast.JA['Vivacious Pulse'], {})
	sets.precast.JA['Vivacious Pulse']['Tenebrae'] = set_combine(sets.precast.JA['Vivacious Pulse'], {})

    -- Fast cast sets for spells
    
   sets.precast.FC ={ ammo={name="Sapience Orb",priority=3},
        head={name="Runeist Bandeau +4",priority=119},neck={name="Orunmila's Torque",priority=1},ear1={name="Enchntr. Earring +1",priority=4},ear2={name="Loquac. Earring",priority=8},
        body={name="Erilaz Surcoat +3",priority=143},hands={name="Leyline Gloves",priority=25},ring1={name="Prolix Ring",priority=5},ring2={name="Kishar Ring",priority=7},
        back=gear.fc_jse_back,{priority=60},waist={name="Plat. Mog. Belt",priority=250},legs={name="Sworn Brais",priority=164},feet={name="Carmine Greaves +1",priority=95}}

    sets.precast.FC['Enhancing Magic'] = set_combine(sets.precast.FC, {legs={name="Futhark Trousers +4",priority=117}})
    sets.precast.FC.DT=set_combine(sets.precast.FC,{})
	
    -- Weaponskill sets
    -- Default set for any weaponskill that isn't any more specifically defined
    sets.precast.WS = {ammo={name="Knobkierrie",priority=3},
        head={name="Nyame Helm",priority=91},neck={name="Unmoving Collar +1",priority=200},ear1={name="Moonshade Earring",priority=4},ear2={name="Sherida Earring",priority=1},
        body={name="Nyame Mail",priority=136},hands={name="Nyame Gauntlets",priority=91},ring1={name="Cornelia's Ring",priority=6},ring2={name="Epaminondas's Ring",priority=11},
        back=gear.dimi_jse_back,{priority=8},waist={name="Plat. Mog. Belt",priority=300},legs={name="Nyame Flanchard",priority=114},feet={name="Nyame Sollerets",priority=68}}

	 sets.precast.WS.DD = {ammo={name="Knobkierrie",priority=3},
        head={name="Nyame Helm",priority=91},neck={name="Rep. Plat. Medal",priority=7},ear1={name="Moonshade Earring",priority=4},ear2={name="Sherida Earring",priority=1},
        body={name="Nyame Mail",priority=136},hands={name="Nyame Gauntlets",priority=91},ring1={name="Cornelia's Ring",priority=6},ring2={name="Epaminondas's Ring",priority=11},
        back=gear.dimi_jse_back,{priority=8},waist={name="Sailfi Belt +1",priority=3},legs={name="Nyame Flanchard",priority=114},feet={name="Nyame Sollerets",priority=68}}

    sets.precast.WS["Armor Break"]={ammo={name="Pemphredo Tathlum",priority=3},
        head={name="Runeist Bandeau +4",priority=119},neck={name="Null Loop",priority=50},ear1={name="Alabaster Earring",priority=100},ear2={name="Erilaz Earring +2",priority=1},
        body={name="Runeist Coat +4",priority=228},hands={name="Runeist Mitons +4",priority=95},ring1={name="Murky Ring",priority=6},ring2={name="Metamor. Ring +1",priority=11},
        back={name="Null Shawl",priority=8},waist={name="Null Belt",priority=3},legs={name="Rune. Trousers +4",priority=90},feet={name="Runeist Boots +4",priority=84}}


    sets.precast.WS["Shockwave"]=set_combine(sets.precast.WS["Armor Break"],{})

     sets.precast.WS["Shockwave"].DD={ammo={name="Coiste Bodhar",priority=3},
        head={name="Nyame Helm",priority=91},neck={name="Fotia Gorget",priority=7},ear1={name="Hoxne Earring",priority=4},ear2={name="Erilaz Earring +2",priority=1},
        body={name="Nyame Mail",priority=136},hands={name="Nyame Gauntlets",priority=91},ring1={name="Niqmaddu Ring",priority=6},ring2={name="Cornelia's Ring",priority=11},
        back=gear.dimi_jse_back,{priority=8},waist={name="Fotia Belt",priority=3},legs={name="Nyame Flanchard",priority=114},feet={name="Nyame Sollerets",priority=68}}



    sets.precast.WS["Dimidiation"]= {ammo={name="Knobkierrie",priority=3},
        head={name="Nyame Helm",priority=91},neck={name="Rep. Plat. Medal",priority=7},ear1={name="Moonshade Earring",priority=4},ear2={name="Odr Earring",priority=1},
        body={name="Nyame Mail",priority=136},hands={name="Nyame Gauntlets",priority=91},ring1={name="Niqmaddu Ring",priority=6},ring2={name="Cornelia's Ring",priority=11},
        back=gear.dimi_jse_back,{priority=8},waist={name="Plat. Mog. Belt",priority=300},legs={name="Nyame Flanchard",priority=114},feet={name="Nyame Sollerets",priority=68}}

        sets.precast.WS["Dimidiation"].DD={ammo={name="Knobkierrie",priority=3},
        head={name="Nyame Helm",priority=91},neck={name="Rep. Plat. Medal",priority=7},ear1={name="Moonshade Earring",priority=4},ear2={name="Odr Earring",priority=1},
        body={name="Nyame Mail",priority=136},hands={name="Nyame Gauntlets",priority=91},ring1={name="Niqmaddu Ring",priority=6},ring2={name="Cornelia's Ring",priority=11},
        back=gear.dimi_jse_back,{priority=8},waist={name="Sailfi Belt +1",priority=3},legs={name="Nyame Flanchard",priority=114},feet={name="Nyame Sollerets",priority=68}}

        sets.precast.WS.DT=set_combine(sets.precast.WS,{})

    -- Specific weaponskill sets.  Uses the base set if an appropriate WSMod version isn't found.
   
		

	-- Swap to these on Moonshade using WS if at 3000 TP
	sets.MaxTP = {ear1="Cessance Earring",ear2="Brutal Earring",}


	--------------------------------------
	-- Midcast sets
	--------------------------------------
		

    
    sets.midcast.Flash = set_combine(sets.Enmity,{})
	sets.midcast.Foil= set_combine(sets.Enmity,{})
	sets.midcast.Flash.SIRD = set_combine(sets.midcast.Flash,{})
	sets.midcast['Blue Magic'] = set_combine(sets.Enmity.SIRD,{})
	sets.midcast['Blue Magic']['Blank Gaze'] = set_combine(sets.Enmity, {})
	sets.midcast['Blue Magic']['Jettatura'] = set_combine(sets.Enmity,{})
    
	sets.midcast['Blue Magic']['Healing Breeze']={ammo={name="Staunch Tathlum +1",priority=3},
        head={name="Sworn Crown",priority=141},neck={name="Futhark Torque +1",priority=45},ear1={name="Alabaster Earring",priority=99},ear2={name="Mendi. Earring",priority=5},
        body={name="Adamantite Armor",priority=182},hands={name="Nyame Gauntlets",priority=91},ring1={name="Murky Ring",priority=7},ring2=gear.right_moonlight,{priority=110},
        back=gear.enmity_jse_back,{priority=60},waist={name="Sroda Belt",priority=5},legs={name="Erilaz Leg Guards +3",priority=100},feet={name="Sworn Sabatons",priority=116}}

    sets.midcast['Blue Magic']['Wild Carrot']=set_combine(sets.midcast['Blue Magic']['Healing Breeze'],{})

    sets.midcast['Enhancing Magic']={ammo={name="Staunch Tathlum +1",priority=3},
        head={name="Erilaz Galea +3",priority=111},neck={name="Loricate Torque +1",priority=2},ear1={name="Ran Earring",priority=100},ear2={name="Erilaz Earring +2",priority=6},
        body={name="Adamantite Armor",priority=182},hands={name="Nyame Gauntlets",priority=91},ring1={name="Murky Ring",priority=7},ring2={name="Sheltered Ring"},{priority=8},
        back=gear.enmity_jse_back,{priority=60},waist={name="Plat. Mog. Belt",priority=250},legs={name="Futhark Trousers +4",priority=117},feet={name="Sworn Sabatons",priority=116}}

    sets.midcast.Temper={ammo={name="Staunch Tathlum +1",priority=3},
        head={name="Carmine Mask +1",priority=38},neck={name="Hoxne Torque",priority=2},ear1={name="Andoaa Earring",priority=10},ear2={name="Mimir Earring",priority=5},
        body={name="Adamantite Armor",priority=182},hands={name="Runeist Mitons +4",priority=95},ring1=gear.left_stinky,{priority=5},ring2=gear.right_stinky,{priority=8},
        back=gear.enmity_jse_back,{priority=60},waist={name="Plat. Mog. Belt",priority=250},legs={name="Carmine Cuisses +1",priority=130},feet={name="Sworn Sabatons",priority=116}}

   sets.midcast.BarElement={ammo={name="Staunch Tathlum +1",priority=3},
        head={name="Erilaz Galea +3",priority=111},neck={name="Hoxne Torque",priority=2},ear1={name="Eabani Earring",priority=45},ear2={name="Erilaz Earring +2",priority=5},
        body={name="Adamantite Armor",priority=182},hands={name="Runeist Mitons +4",priority=95},ring1={name="Murky Ring",priority=7},ring2={name="Defending Ring",priority=8},
        back=gear.enmity_jse_back,{priority=60},waist={name="Plat. Mog. Belt",priority=250},legs={name="Futhark Trousers +4",priority=117},feet={name="Sworn Sabatons",priority=116}}

    sets.midcast.Refresh={ammo={name="Staunch Tathlum +1",priority=3},
        head={name="Erilaz Galea +3",priority=111},neck={name="Null Loop",priority=50},ear1={name="Alabaster Earring",priority=100},ear2={name="Erilaz Earring +2",priority=6},
        body={name="Adamantite Armor",priority=182},hands={name="Nyame Gauntlets",priority=91},ring1={name="Murky Ring",priority=7},ring2=gear.right_moonlight,{priority=110},
        back=gear.enmity_jse_back,{priority=60},waist={name="Gishdubar Sash",priority=5},legs={name="Futhark Trousers +4",priority=117},feet={name="Sworn Sabatons",priority=116}}
        
    sets.midcast.Regen={ammo={name="Staunch Tathlum +1",priority=3},
        head={name="Runeist Bandeau +4",priority=119},neck={name="Loricate Torque +1",priority=5},ear1={name="Alabaster Earring",priority=100},ear2={name="Erilaz Earring +2",priority=6},
        body={name="Runeist Coat +4",priority=228},hands={name="Nyame Gauntlets",priority=91},ring1={name="Murky Ring",priority=7},ring2=gear.right_moonlight,{priority=110},
        back=gear.enmity_jse_back,{priority=60},waist={name="Sroda Belt",priority=5},legs={name="Futhark Trousers +4",priority=117},feet={name="Sworn Sabatons",priority=116}}

    sets.midcast.Aquaveil={ammo={name="Staunch Tathlum +1",priority=3},
       head={name="Erilaz Galea +3",priority=111},neck={name="Hoxne Torque",priority=2},ear1={name="Alabaster Earring",priority=100},ear2={name="Magnetic Earring",priority=10},
       body={name="Adamantite Armor",priority=182},hands={name="Rawhide Gloves",priority=75},ring1={name="Murky Ring",priority=7},ring2=gear.right_moonlight,{priority=110},
       back={name="Moonbeam Cape",priority=250},waist={name="Audumbla Sash",priority=8},legs={name="Carmine Cuisses +1",priority=130},feet={name="Taeon Boots",priority=13}}
	
	sets.midcast.Phalanx = {ammo={name="Staunch Tathlum +1",priority=3},
        head={name="Fu. Bandeau +4",priority=66},neck={name="Hoxne Torque",priority=4},ear1={name="Alabaster Earring",priority=100},ear2={name="Erilaz Earring +2",priority=5},
        body={name="Herculean Vest",priority=61},hands={name="Herculean Gloves",priority=20},ring1={name="Murky Ring",priority=7},ring2=gear.right_moonlight,{priority=110},
        back={name="Moonbeam Cape",priority=250},waist={name="Plat. Mog. Belt",priority=300},legs={name="Taeon Tights",priority=47},feet={name="Herculean Boots",priority=9}}

    sets.midcast.Phalanx.DT=set_combine(sets.midcast.Phalanx,{})

    sets.midcast.Stoneskin={ammo={name="Sapience Orb",priority=3},
    head={name="Runeist Bandeau +4",priority=119},neck={name="Stone Gorget",priority=45},ear1={name="Alabaster Earring",priority=100},ear2={name="Earthcry Earring",priority=6},
    body={name="Adamantite Armor",priority=182},hands={name="Nyame Gauntlets",priority=91},ring1={name="Murky Ring",priority=3},ring2=gear.right_moonlight,{priority=110},
    back=gear.enmity_jse_back,{priority=60},waist={name="Siegel Sash",priority=8},legs={name="Sworn Brais",priority=164},feet={name="Sworn Sabatons",priority=116}}


	

	--------------------------------------
	-- Idle/resting/defense/etc sets
	--------------------------------------

    -- Idle sets
    sets.idle.Refresh = {ammo={name="Homiliary",priority=3},
    head={name="Null Masque",priority=100},neck={name="Futhark Torque +1",priority=45},ear1={name="Alabaster Earring",priority=100},ear2={name="Erilaz Earring +2",priority=6},
    body={name="Runeist Coat +4",priority=228},hands={name="Sworn Gauntlets",priority=96},ring1={name="Murky Ring",priority=3},ring2=gear.right_moonlight,{priority=110},
    back=gear.idle_jse_back,{priority=5},waist={name="Null Belt",priority=2},legs={name="Sworn Brais",priority=164},feet={name="Sworn Sabatons",priority=119}}

    sets.idle.Magic={ammo={name="Staunch Tathlum +1",priority=3},
    head={name="Sworn Crown",priority=141},neck={name="Futhark Torque +1",priority=45},ear1={name="Alabaster Earring",priority=100},ear2={name="Erilaz Earring +2",priority=4},
    body={name="Runeist Coat +4",priority=228},hands={name="Nyame Gauntlets",priority=91},ring1=gear.left_moonlight,{priority=109},ring2={name="Shadow Ring",priority=7},
    back=gear.enmity_jse_back,{priority=60},waist={name="Null Belt",priority=20},legs={name="Sworn Brais",priority=164},feet={name="Erilaz Greaves +3",priority=48}}

	sets.idle.ResistCharm={ammo={name="Staunch Tathlum +1",priority=3},
    head={name="Sworn Crown",priority=141},neck={name="Unmoving Collar +1",priority=200},ear1={name="Eabani Earring",priority=45},ear2={name="Erilaz Earring +2",priority=6},
    body={name="Runeist Coat +4",priority=228},hands={name="Nyame Gauntlets",priority=91},ring1={name="Murky Ring",priority=3},ring2=gear.right_moonlight,{priority=110},
    back={name="Solemnity Cape",priority=5},{priority=60},waist={name="Null Belt",priority=20},legs={name="Sworn Brais",priority=164},feet={name="Erilaz Greaves +3",priority=48}}

    sets.idle.Def={ammo={name="Staunch Tathlum +1",priority=3},
    head={name="Sworn Crown",priority=141},neck={name="Loricate Torque +1",priority=20},ear1={name="Alabaster Earring",priority=99},ear2={name="Tuisto Earring",priority=150},
    body={name="Adamantite Armor",priority=182},hands={name="Sworn Gauntlets",priority=96},ring1={name="Murky Ring",priority=3},ring2={name="Fortified Ring",priority=4},
    back=gear.idle_jse_back,{priority=5},waist={name="Engraved Belt",priority=9},legs={name="Sworn Brais",priority=164},feet={name="Sworn Sabatons",priority=119}}

    sets.idle.Evasion={ammo={name="Staunch Tathlum +1",priority=3},
    head={name="Null Masque",priority=100},neck={name="Futhark Torque +1",priority=45},ear1={name="Alabaster Earring",priority=99},ear2={name="Erilaz Earring +2",priority=10},
    body={name="Runeist Coat +4",priority=228},hands={name="Nyame Gauntlets",priority=91},ring1={name="Murky Ring",priority=3},ring2=gear.right_moonlight,{priority=110},
    back={name="Null Shawl",priority=7},waist={name="Null Belt",priority=5},legs={name="Nyame Flanchard",priority=114},feet={name="Runeist Boots +4",priority=84}}



sets.Kiting={ring1={name="Shneddick Ring",priority=4},}
	--------------------------------------
    -- Defense sets
    --------------------------------------
    
    -- Extra defense sets.  Apply these on top of melee or defense sets.
 
	sets.TreasureHunter = set_combine(sets.TreasureHunter, {})

    sets.defense.PDT=set_combine(sets.idle.Def,{})
    sets.defense.MDT=set_combine(sets.idle.Magic,{})
    sets.defense.Resist=set_combine(sets.idle.Def,{})
    
	-- Weapons sets
    sets.weapons.Aettir={main="Aettir",sub="Refined Grip +1"}
	sets.weapons.Agwu={main="Agwu's Claymore",sub="Utu Grip"}
	sets.weapons.Lycurgos={main="Lycurgos",sub="Utu Grip"}
    sets.weapons.Epeo={main="Epeolatry",sub="Refined Grip +1"}
    sets.weapons.DDEpeo={main="Epeolatry",sub="Utu Grip"}
	--------------------------------------
	-- Engaged sets
	--------------------------------------
    
	 sets.engaged = {ammo={name="Coiste Bodhar",priority=3},
        head={name="Nyame Helm",priority=91},neck={name="Unmoving Collar +1",priority=200},ear1={name="Dedition Earring",priority=5},ear2={name="Sherida Earring",priority=6},
        body={name="Ashera Harness",priority=182},hands={name="Nyame Gauntlets",priority=91},ring1=gear.left_moonlight,{priority=109},ring2=gear.right_moonlight,{priority=110},
        back={name="Null Shawl",priority=7},waist={name="Sailfi Belt +1",priority=7},legs={name="Nyame Flanchard",priority=114},feet={name="Nyame sollerets",priority=68}}

    sets.engaged.Meva={ammo={name="Staunch Tathlum +1",priority=3},
        head={name="Sworn Crown",priority=141},neck={name="Futhark Torque +1",priority=45},ear1={name="Eabani Earring",priority=45},ear2={name="Erilaz Earring +2",priority=6},
        body={name="Runeist Coat +4",priority=228},hands={name="Turms Mittens +1",priority=74},ring1=gear.left_moonlight,{priority=109},ring2=gear.right_moonlight,{priority=110},
        back=gear.parry_jse_back,{priority=60},waist={name="Null Belt",priority=5},legs={name="Erilaz Leg Guards +3",priority=100},feet={name="Erilaz Greaves +3",priority=48}}

    sets.engaged.Parry={ammo={name="Staunch Tathlum +1",priority=3},
        head={name="Sworn Crown",priority=141},neck={name="Futhark Torque +1",priority=45},ear1={name="Alabaster Earring",priority=100},ear2={name="Tuisto Earring",priority=150},
        body={name="Nyame Mail",priority=136},hands={name="Turms Mittens +1",priority=74},ring1={name="Murky Ring",priority=3},ring2=gear.right_moonlight,{priority=110},
        back=gear.parry_jse_back,{priority=60},waist={name="Engraved Belt",priority=5},legs={name="Erilaz Leg Guards +3",priority=99},feet={name="Turms Leggings +1",priority=76}}

    sets.engaged.Evasion={ammo={name="Staunch Tathlum +1",priority=3},
        head={name="Null Masque",priority=100},neck={name="Futhark Torque +1",priority=45},ear1={name="Eabani Earring",priority=45},ear2={name="Tuisto Earring",priority=150},
        body={name="Runeist Coat +4",priority=228},hands={name="Turms Mittens +1",priority=74},ring1={name="Murky Ring",priority=3},ring2={name="Defending Ring"},{priority=8},
        back=gear.parry_jse_back,{priority=60},waist={name="Null Belt",priority=5},legs={name="Erilaz Leg Guards +3",priority=100},feet={name="Turms Leggings +1",priority=76}}

	sets.engaged.DD={ammo={name="Coiste Bodhar",priority=3},
        head={name="Nyame Helm",priority=91},neck={name="Ainia Collar",priority=10},ear1={name="Dedition Earring",priority=5},ear2={name="Sherida Earring",priority=6},
        body={name="Ashera Harness",priority=182},hands={name="Nyame Gauntlets",priority=91},ring1={name="Niqmaddu Ring",priority=16},ring2=gear.right_moonlight,{priority=110},
        back={name="Null Shawl",priority=7},waist={name="Ioskeha Belt +1",priority=7},legs={name="Nyame Flanchard",priority=114},feet={name="Carmine Greaves +1",priority=15}}





   


	--------------------------------------
	-- Custom buff sets
	--------------------------------------
    sets.buff.Battuta = {hands="Turms Mittens +1"}
	sets.buff.Embolden = {back="Evasionist's Cape"}
end

-- Select default macro book on initial load or subjob change.
function select_default_macro_book()
    -- Default macro set/book
   
    if player.sub_job == 'BLU' then
        set_macro_page(1, 7)
    elseif player.sub_job == 'DRK' then
        set_macro_page(1, 7)
    elseif player.sub_job =='SCH' then
        set_macro_page(5, 7)
    else
        set_macro_page(1,7)
    end
end


function select_blu_spells() 
    if player.sub_job =='BLU' then
    send_command('azuresets spellset runsub') else
    end
end
function user_job_lockstyle()
	windower.chat.input('/lockstyleset 012')
end
