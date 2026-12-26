extends RefCounted
class_name StratagemData
## 战备数据类

## 指令箭头方向的易读对应枚举
enum CodeArrow{
	UP = 0,
	DOWN = 1,
	LEFT = 2,
	RIGHT = 3,
}
## 战备类型
enum StratagemClass{
	SUPPORT = 1, # 支援
	ATTACK = 2, # 攻击
	DEFENCE = 3, # 防御
	COMMON = 0, # 通用
}

## 战备的图标
var icon: Texture2D
## 战备的翻译键名
var name_key: String
## 战备指令列表
var codes: Array[CodeArrow]
## 所属的战备类型
var stratagem_class: StratagemClass
## 记录本战备是否属于债券战备
var is_in_warbonds: bool

func _init(new_icon: Texture2D, new_name_key: String, new_codes: String, new_class: StratagemClass, new_in_warbonds: bool) -> void:
	icon = new_icon
	name_key = new_name_key
	set_codes_by_string(new_codes)
	stratagem_class = new_class
	is_in_warbonds = new_in_warbonds

## 以字符串的形式设定指令，可接受这四种字符：< ^ > v
func set_codes_by_string(string: String) -> void:
	codes = []
	for current_char in string:
		match (current_char):
			"<":
				codes.append(CodeArrow.LEFT)
			"^":
				codes.append(CodeArrow.UP)
			">":
				codes.append(CodeArrow.RIGHT)
			"v":
				codes.append(CodeArrow.DOWN)

## 获取一个随机的箭头方向
static func random_arrow() -> CodeArrow:
	match (randi_range(0, 3)):
		0:
			return CodeArrow.UP
		1:
			return CodeArrow.DOWN
		2:
			return CodeArrow.LEFT
		3:
			return CodeArrow.RIGHT
	return CodeArrow.UP

## 从种子创建一个随机的战备序列
static func create_random_sequence_from_seed(random_seed: int, length: int) -> Array[StratagemData]:
	var result: Array[StratagemData] = []
	var random: RandomNumberGenerator = RandomNumberGenerator.new()
	random.seed = random_seed
	var list_names: Array[StringName] = list.keys() as Array[StringName]
	for i in length:
		result.append(list[list_names[random.randi_range(0, list_names.size() - 1)]])
	return result

## 记录所有战备数据的列表
static var list: Dictionary[StringName, StratagemData]:
	get:
		return {
			&"airburst_rocket_launcher":
				StratagemData.new(
					preload("res://resources/images/airburst_rocket_launcher.svg"),
					"stratagem_name.airburst_rocket_launcher",
					"v^^<>",
					StratagemClass.SUPPORT,
					false
				),
			&"anti_materiel_rifle":
				StratagemData.new(
					preload("res://resources/images/anti_materiel_rifle.svg"),
					"stratagem_name.anti_materiel_rifle",
					"v<>^v",
					StratagemClass.SUPPORT,
					false
				),
			&"anti_personnel_minefield":
				StratagemData.new(
					preload("res://resources/images/anti_personnel_minefield.svg"),
					"stratagem_name.anti_personnel_minefield",
					"v<^>",
					StratagemClass.DEFENCE,
					false
				),
			&"anti_tank_emplacement":
				StratagemData.new(
					preload("res://resources/images/anti_tank_emplacement.svg"),
					"stratagem_name.anti_tank_emplacement",
					"v^<>>>",
					StratagemClass.DEFENCE,
					true
				),
			&"anti_tank_mines":
				StratagemData.new(
					preload("res://resources/images/anti_tank_mines.svg"),
					"stratagem_name.anti_tank_mines",
					"v<^^",
					StratagemClass.DEFENCE,
					false
				),
			&"apex":
				StratagemData.new(
					preload("res://resources/images/apex.svg"),
					"stratagem_name.apex",
					"v<<^v<",
					StratagemClass.SUPPORT,
					true
				),
			&"arc_thrower":
				StratagemData.new(
					preload("res://resources/images/arc_thrower.svg"),
					"stratagem_name.arc_thrower",
					"v>v^<<",
					StratagemClass.SUPPORT,
					false
				),
			&"autocannon":
				StratagemData.new(
					preload("res://resources/images/autocannon.svg"),
					"stratagem_name.autocannon",
					"v<v^^>",
					StratagemClass.SUPPORT,
					false
				),
			&"autocannon_sentry":
				StratagemData.new(
					preload("res://resources/images/autocannon_sentry.svg"),
					"stratagem_name.autocannon_sentry",
					"v^>^<^",
					StratagemClass.DEFENCE,
					false
				),
			&"ballistic_shield_backpack":
				StratagemData.new(
					preload("res://resources/images/ballistic_shield_backpack.svg"),
					"stratagem_name.ballistic_shield_backpack",
					"v<vv^<",
					StratagemClass.SUPPORT,
					false
				),
			&"bastion_mk_xvi":
				StratagemData.new(
					preload("res://resources/images/bastion_mk_xvi.svg"),
					"stratagem_name.bastion_mk_xvi",
					"<v>v<v^v^",
					StratagemClass.SUPPORT,
					false
				),
			&"breakthrough_exosuit":
				StratagemData.new(
					preload("res://resources/images/breakthrough_exosuit.svg"),
					"stratagem_name.breakthrough_exosuit",
					"<v><>v^",
					StratagemClass.SUPPORT,
					true
				),
			&"bullet_storm":
				StratagemData.new(
					preload("res://resources/images/bullet_storm.svg"),
					"stratagem_name.bullet_storm",
					"v<v>^<",
					StratagemClass.SUPPORT,
					true
				),
			&"buzzard_mini_nuke_strike":
				StratagemData.new(
					preload("res://resources/images/buzzard_mini_nuke_strike.svg"),
					"stratagem_name.buzzard_mini_nuke_strike",
					"^<vv^^",
					StratagemClass.ATTACK,
					false
				),
			&"buzzard_napalm_barrage":
				StratagemData.new(
					preload("res://resources/images/buzzard_napalm_barrage.svg"),
					"stratagem_name.buzzard_napalm_barrage",
					"^<<>vv",
					StratagemClass.ATTACK,
					false
				),
			&"c4_pack":
				StratagemData.new(
					preload("res://resources/images/c4_pack.svg"),
					"stratagem_name.c4_pack",
					"v>^^>^",
					StratagemClass.SUPPORT,
					true
				),
			&"call_in_super_destroyer":
				StratagemData.new(
					preload("res://resources/images/call_in_super_destroyer.svg"),
					"stratagem_name.call_in_super_destroyer",
					"^^vv<><>",
					StratagemClass.COMMON,
					false
				),
			&"cargo_container":
				StratagemData.new(
					preload("res://resources/images/cargo_container.svg"),
					"stratagem_name.cargo_container",
					"^^vv>v",
					StratagemClass.COMMON,
					false
				),
			&"commando":
				StratagemData.new(
					preload("res://resources/images/commando.svg"),
					"stratagem_name.commando",
					"v<^v>",
					StratagemClass.SUPPORT,
					false
				),
			&"cqc_20":
				StratagemData.new(
					preload("res://resources/images/cqc_20.svg"),
					"stratagem_name.cqc_20",
					"v<><^",
					StratagemClass.SUPPORT,
					true
				),
			&"cremator":
				StratagemData.new(
					preload("res://resources/images/cremator.svg"),
					"stratagem_name.cremator",
					"vv>v^^",
					StratagemClass.SUPPORT,
					true
				),
			&"dark_fluid_vessel":
				StratagemData.new(
					preload("res://resources/images/dark_fluid_vessel.svg"),
					"stratagem_name.dark_fluid_vessel",
					"^<>v^^",
					StratagemClass.COMMON,
					false
				),
			&"defoliation_tool":
				StratagemData.new(
					preload("res://resources/images/defoliation_tool.svg"),
					"stratagem_name.defoliation_tool",
					"v<>>v",
					StratagemClass.SUPPORT,
					true  # TX-41 Sterilizer
				),
			&"directional_shield":
				StratagemData.new(
					preload("res://resources/images/directional_shield.svg"),
					"stratagem_name.directional_shield",
					"v^<>^^",
					StratagemClass.SUPPORT,
					true  # SH-51 Directional Shield
				),
			&"eagle_110mm_rocket_pods":
				StratagemData.new(
					preload("res://resources/images/eagle_110mm_rocket_pods.svg"),
					"stratagem_name.eagle_110mm_rocket_pods",
					"^>^<",
					StratagemClass.ATTACK,
					false
				),
			&"eagle_500kg_bomb":
				StratagemData.new(
					preload("res://resources/images/eagle_500kg_bomb.svg"),
					"stratagem_name.eagle_500kg_bomb",
					"^>vvv",
					StratagemClass.ATTACK,
					false
				),
			&"eagle_airstrike":
				StratagemData.new(
					preload("res://resources/images/eagle_airstrike.svg"),
					"stratagem_name.eagle_airstrike",
					"^>v>",
					StratagemClass.ATTACK,
					false
				),
			&"eagle_cluster_bomb":
				StratagemData.new(
					preload("res://resources/images/eagle_cluster_bomb.svg"),
					"stratagem_name.eagle_cluster_bomb",
					"^>vv>",
					StratagemClass.ATTACK,
					false
				),
			&"eagle_gas_strike":
				StratagemData.new(
					preload("res://resources/images/eagle_cluster_bomb.svg"),
					"stratagem_name.eagle_cluster_bomb",
					"^>vv>",
					StratagemClass.ATTACK,
					false
				),
			&"eagle_napalm_airstrike":
				StratagemData.new(
					preload("res://resources/images/eagle_napalm_airstrike.svg"),
					"stratagem_name.eagle_napalm_airstrike",
					"^>v^",
					StratagemClass.ATTACK,
					false
				),
			&"eagle_rearm":
				StratagemData.new(
					preload("res://resources/images/eagle_rearm.svg"),
					"stratagem_name.eagle_rearm",
					"^^<^>",
					StratagemClass.COMMON,
					false
				),
			&"eagle_smoke_strike":
				StratagemData.new(
					preload("res://resources/images/eagle_smoke_strike.svg"),
					"stratagem_name.eagle_smoke_strike",
					"^>^v",
					StratagemClass.ATTACK,
					false
				),
			&"eagle_strafing_run":
				StratagemData.new(
					preload("res://resources/images/eagle_strafing_run.svg"),
					"stratagem_name.eagle_strafing_run",
					"^>>",
					StratagemClass.ATTACK,
					false
				),
			&"eat_411":
				StratagemData.new(
					preload("res://resources/images/eat_411.svg"),
					"stratagem_name.eat_411",
					"vv<^v",
					StratagemClass.SUPPORT,
					true
				),
			&"emancipator_exosuit":
				StratagemData.new(
					preload("res://resources/images/emancipator_exosuit.svg"),
					"stratagem_name.emancipator_exosuit",
					"<v>^<v^",
					StratagemClass.SUPPORT,
					false
				),
			&"ems_mortar_sentry":
				StratagemData.new(
					preload("res://resources/images/ems_mortar_sentry.svg"),
					"stratagem_name.ems_mortar_sentry",
					"v^>v>",
					StratagemClass.DEFENCE,
					false
				),
			&"epoch":
				StratagemData.new(
					preload("res://resources/images/epoch.svg"),
					"stratagem_name.epoch",
					"v<^<>",
					StratagemClass.SUPPORT,
					true  # PLAS-45 Epoch
				),
			&"expendable_anti_tank":
				StratagemData.new(
					preload("res://resources/images/expendable_anti_tank.svg"),
					"stratagem_name.expendable_anti_tank",
					"vv<^>",
					StratagemClass.SUPPORT,
					false
				),
			&"expendable_napalm":
				StratagemData.new(
					preload("res://resources/images/expendable_napalm.svg"),
					"stratagem_name.expendable_napalm",
					"vv<^<",
					StratagemClass.SUPPORT,
					true  # EAT-700 Expendable Napalm
				),
			&"fast_recon_vehicle":
				StratagemData.new(
					preload("res://resources/images/fast_recon_vehicle.svg"),
					"stratagem_name.fast_recon_vehicle",
					"<v>v>v^",
					StratagemClass.SUPPORT,
					false
				),
			&"flame_sentry":
				StratagemData.new(
					preload("res://resources/images/flame_sentry.svg"),
					"stratagem_name.flame_sentry",
					"v^>v^^",
					StratagemClass.DEFENCE,
					true  # A/FLM-40 Flame Sentry
				),
			&"flamethrower":
				StratagemData.new(
					preload("res://resources/images/flamethrower.svg"),
					"stratagem_name.flamethrower",
					"v<^v^",
					StratagemClass.SUPPORT,
					false
				),
			&"gas_mine":
				StratagemData.new(
					preload("res://resources/images/gas_mine.svg"),
					"stratagem_name.gas_mine",
					"v<<>",
					StratagemClass.DEFENCE,
					false
				),
			&"gas_mortar_sentry":
				StratagemData.new(
					preload("res://resources/images/gas_mortar_sentry.svg"),
					"stratagem_name.gas_mortar_sentry",
					"v^>v<",
					StratagemClass.DEFENCE,
					true
				),
			&"gatling_sentry":
				StratagemData.new(
					preload("res://resources/images/gatling_sentry.svg"),
					"stratagem_name.gatling_sentry",
					"v^><",
					StratagemClass.DEFENCE,
					false
				),
			&"gl_28":
				StratagemData.new(
					preload("res://resources/images/gl_28.svg"),
					"stratagem_name.gl_28",
					"v<^<^^",
					StratagemClass.SUPPORT,
					true
				),
			&"gl_52_de_escalator":
				StratagemData.new(
					preload("res://resources/images/gl_52_de_escalator.svg"),
					"stratagem_name.gl_52_de_escalator",
					"v>^<>",
					StratagemClass.SUPPORT,
					true  # GL-52 De-Escalator
				),
			&"grenade_launcher":
				StratagemData.new(
					preload("res://resources/images/grenade_launcher.svg"),
					"stratagem_name.grenade_launcher",
					"v<^<v",
					StratagemClass.SUPPORT,
					false
				),
			&"grenadier_battlement":
				StratagemData.new(
					preload("res://resources/images/grenadier_battlement.svg"),
					"stratagem_name.grenadier_battlement",
					"v>v<>",
					StratagemClass.DEFENCE,
					false
				),
			&"guard_dog":
				StratagemData.new(
					preload("res://resources/images/guard_dog.svg"),
					"stratagem_name.guard_dog",
					"v^<^>v",
					StratagemClass.SUPPORT,
					false
				),
			&"guard_dog_breath":
				StratagemData.new(
					preload("res://resources/images/guard_dog_breath.svg"),
					"stratagem_name.guard_dog_breath",
					"v^<^>^",
					StratagemClass.SUPPORT,
					true  # AX/TX-13 "Guard Dog" Dog Breath
				),
			&"guard_dog_hot_dog":
				StratagemData.new(
					preload("res://resources/images/guard_dog_hot_dog.svg"),
					"stratagem_name.guard_dog_hot_dog",
					"v^<^<<",
					StratagemClass.SUPPORT,
					true  # AX/FLAM-75 "Guard Dog" Hot Dog
				),
			&"guard_dog_k_9":
				StratagemData.new(
					preload("res://resources/images/guard_dog_k_9.svg"),
					"stratagem_name.guard_dog_k_9",
					"v^<^><",
					StratagemClass.SUPPORT,
					true  # AX/ARC-3 "Guard Dog" K-9
				),
			&"guard_dog_rover":
				StratagemData.new(
					preload("res://resources/images/guard_dog_rover.svg"),
					"stratagem_name.guard_dog_rover",
					"v^<^>>",
					StratagemClass.SUPPORT,
					false
				),
			&"heavy_machine_gun":
				StratagemData.new(
					preload("res://resources/images/heavy_machine_gun.svg"),
					"stratagem_name.heavy_machine_gun",
					"v<^vv",
					StratagemClass.SUPPORT,
					false
				),
			&"hellbomb":
				StratagemData.new(
					preload("res://resources/images/hellbomb.svg"),
					"stratagem_name.hellbomb",
					"v^<v^>v^",
					StratagemClass.COMMON,
					false
				),
			&"hellbomb_portable":
				StratagemData.new(
					preload("res://resources/images/hellbomb_portable.svg"),
					"stratagem_name.hellbomb_portable",
					"v>^^^",
					StratagemClass.SUPPORT,
					true  # B-100 Portable Hellbomb
				),
			&"hive_breaker_drill":
				StratagemData.new(
					preload("res://resources/images/hive_breaker_drill.svg"),
					"stratagem_name.hive_breaker_drill",
					"<^v>vv",
					StratagemClass.COMMON,
					false
				),
			&"hmg_emplacement":
				StratagemData.new(
					preload("res://resources/images/hmg_emplacement.svg"),
					"stratagem_name.hmg_emplacement",
					"v^<>><",
					StratagemClass.DEFENCE,
					false
				),
			&"hover_pack":
				StratagemData.new(
					preload("res://resources/images/hover_pack.svg"),
					"stratagem_name.hover_pack",
					"v^^v<>",
					StratagemClass.SUPPORT,
					true  # LIFT-860 Hover Pack
				),
			&"incendiary_mines":
				StratagemData.new(
					preload("res://resources/images/incendiary_mines.svg"),
					"stratagem_name.incendiary_mines",
					"v<<v",
					StratagemClass.DEFENCE,
					false
				),
			&"incinerator_frv":
				StratagemData.new(
					preload("res://resources/images/incinerator_frv.svg"),
					"stratagem_name.incinerator_frv",
					"<v><v^^",
					StratagemClass.SUPPORT,
					false
				),
			&"jump_pack":
				StratagemData.new(
					preload("res://resources/images/jump_pack.svg"),
					"stratagem_name.jump_pack",
					"v^^v^",
					StratagemClass.SUPPORT,
					false
				),
			&"laser_cannon":
				StratagemData.new(
					preload("res://resources/images/laser_cannon.svg"),
					"stratagem_name.laser_cannon",
					"v<v^<",
					StratagemClass.SUPPORT,
					false
				),
			&"laser_sentry":
				StratagemData.new(
					preload("res://resources/images/laser_sentry.svg"),
					"stratagem_name.laser_sentry",
					"v^>v^>",
					StratagemClass.DEFENCE,
					true  # AVLAS-98 Laser Sentry
				),
			&"lumberer_exosuit":
				StratagemData.new(
					preload("res://resources/images/lumberer_exosuit.svg"),
					"stratagem_name.lumberer_exosuit",
					"<v>^><^",
					StratagemClass.SUPPORT,
					true
				),
			&"machine_gun":
				StratagemData.new(
					preload("res://resources/images/machine_gun.svg"),
					"stratagem_name.machine_gun",
					"v<v^>",
					StratagemClass.SUPPORT,
					false
				),
			&"machine_gun_sentry":
				StratagemData.new(
					preload("res://resources/images/machine_gun_sentry.svg"),
					"stratagem_name.machine_gun_sentry",
					"v^>>^",
					StratagemClass.DEFENCE,
					false
				),
			&"maelstrom":
				StratagemData.new(
					preload("res://resources/images/maelstrom.svg"),
					"stratagem_name.maelstrom",
					"<v>v<v^<>",
					StratagemClass.SUPPORT,
					false
				),
			&"maxigun":
				StratagemData.new(
					preload("res://resources/images/maxigun.svg"),
					"stratagem_name.maxigun",
					"v<>v^^",
					StratagemClass.SUPPORT,
					true
				),
			&"meltagun":
				StratagemData.new(
					preload("res://resources/images/meltagun.svg"),
					"stratagem_name.meltagun",
					"v<^<<v",
					StratagemClass.SUPPORT,
					true
				),
			&"mortar_sentry":
				StratagemData.new(
					preload("res://resources/images/mortar_sentry.svg"),
					"stratagem_name.mortar_sentry",
					"v^>>v",
					StratagemClass.DEFENCE,
					false
				),
			&"nova":
				StratagemData.new(
					preload("res://resources/images/nova.svg"),
					"stratagem_name.nova",
					"v<>vv",
					StratagemClass.SUPPORT,
					true
				),
			&"one_true_flag":
				StratagemData.new(
					preload("res://resources/images/one_true_flag.svg"),
					"stratagem_name.one_true_flag",
					"v<>>^",
					StratagemClass.SUPPORT,
					true  # CQC-1 One True Flag
				),
			&"orbital_120mm_he_barrage":
				StratagemData.new(
					preload("res://resources/images/orbital_120mm_he_barrage.svg"),
					"stratagem_name.orbital_120mm_he_barrage",
					">>v<>v",
					StratagemClass.ATTACK,
					false
				),
			&"orbital_380mm_he_barrage":
				StratagemData.new(
					preload("res://resources/images/orbital_380mm_he_barrage.svg"),
					"stratagem_name.orbital_380mm_he_barrage",
					">v^^<vv",
					StratagemClass.ATTACK,
					false
				),
			&"orbital_airburst_strike":
				StratagemData.new(
					preload("res://resources/images/orbital_airburst_strike.svg"),
					"stratagem_name.orbital_airburst_strike",
					">>>",
					StratagemClass.ATTACK,
					false
				),
			&"orbital_ems_strike":
				StratagemData.new(
					preload("res://resources/images/orbital_ems_strike.svg"),
					"stratagem_name.orbital_ems_strike",
					">><v",
					StratagemClass.ATTACK,
					false
				),
			&"orbital_gas_strike":
				StratagemData.new(
					preload("res://resources/images/orbital_gas_strike.svg"),
					"stratagem_name.orbital_gas_strike",
					">>v>",
					StratagemClass.ATTACK,
					false
				),
			&"orbital_gatling_barrage":
				StratagemData.new(
					preload("res://resources/images/orbital_gatling_barrage.svg"),
					"stratagem_name.orbital_gatling_barrage",
					">v<^^",
					StratagemClass.ATTACK,
					false
				),
			&"orbital_laser":
				StratagemData.new(
					preload("res://resources/images/orbital_laser.svg"),
					"stratagem_name.orbital_laser",
					">v^>v",
					StratagemClass.ATTACK,
					false
				),
			&"orbital_napalm_barrage":
				StratagemData.new(
					preload("res://resources/images/orbital_napalm_barrage.svg"),
					"stratagem_name.orbital_napalm_barrage",
					">>v<>^",
					StratagemClass.ATTACK,
					false
				),
			&"orbital_precision_strike":
				StratagemData.new(
					preload("res://resources/images/orbital_precision_strike.svg"),
					"stratagem_name.orbital_precision_strike",
					">>^",
					StratagemClass.ATTACK,
					false
				),
			&"orbital_railcannon_strike":
				StratagemData.new(
					preload("res://resources/images/orbital_railcannon_strike.svg"),
					"stratagem_name.orbital_railcannon_strike",
					">^vv>",
					StratagemClass.ATTACK,
					false
				),
			&"orbital_smoke_strike":
				StratagemData.new(
					preload("res://resources/images/orbital_smoke_strike.svg"),
					"stratagem_name.orbital_smoke_strike",
					">>v^",
					StratagemClass.ATTACK,
					false
				),
			&"orbital_walking_barrage":
				StratagemData.new(
					preload("res://resources/images/orbital_walking_barrage.svg"),
					"stratagem_name.orbital_walking_barrage",
					">v>v>v",
					StratagemClass.ATTACK,
					false
				),
			&"patriot_exosuit":
				StratagemData.new(
					preload("res://resources/images/patriot_exosuit.svg"),
					"stratagem_name.patriot_exosuit",
					"<v>^<vv",
					StratagemClass.SUPPORT,
					false
				),
			&"prospecting_drill":
				StratagemData.new(
					preload("res://resources/images/prospecting_drill.svg"),
					"stratagem_name.prospecting_drill",
					"vv<>vv",
					StratagemClass.COMMON,
					false
				),
			&"quasar_cannon":
				StratagemData.new(
					preload("res://resources/images/quasar_cannon.svg"),
					"stratagem_name.quasar_cannon",
					"vv^<>",
					StratagemClass.SUPPORT,
					false
				),
			&"railgun":
				StratagemData.new(
					preload("res://resources/images/railgun.svg"),
					"stratagem_name.railgun",
					"v>v^<>",
					StratagemClass.SUPPORT,
					false
				),
			&"recoilless_rifle":
				StratagemData.new(
					preload("res://resources/images/recoilless_rifle.svg"),
					"stratagem_name.recoilless_rifle",
					"v<>><",
					StratagemClass.SUPPORT,
					false
				),
			&"reinforce":
				StratagemData.new(
					preload("res://resources/images/reinforce.svg"),
					"stratagem_name.reinforce",
					"^v><^",
					StratagemClass.COMMON,
					false
				),
			&"resupply":
				StratagemData.new(
					preload("res://resources/images/resupply.svg"),
					"stratagem_name.resupply",
					"vv^>",
					StratagemClass.COMMON,
					false
				),
			&"rocket_sentry":
				StratagemData.new(
					preload("res://resources/images/rocket_sentry.svg"),
					"stratagem_name.rocket_sentry",
					"v^>><",
					StratagemClass.DEFENCE,
					false
				),
			&"seaf_artillery":
				StratagemData.new(
					preload("res://resources/images/seaf_artillery.svg"),
					"stratagem_name.seaf_artillery",
					">^^v",
					StratagemClass.COMMON,
					false
				),
			&"seismic_probe":
				StratagemData.new(
					preload("res://resources/images/seismic_probe.svg"),
					"stratagem_name.seismic_probe",
					"^^<>vv",
					StratagemClass.COMMON,
					false
				),
			&"shield_piercer":
				StratagemData.new(
					preload("res://resources/images/shield_piercer.svg"),
					"stratagem_name.shield_piercer",
					"v^<>v^",
					StratagemClass.SUPPORT,
					false
				),
			&"shield_generator_pack":
				StratagemData.new(
					preload("res://resources/images/shield_generator_pack.svg"),
					"stratagem_name.shield_generator_pack",
					"v^<><>",
					StratagemClass.SUPPORT,
					false
				),
			&"shield_generator_relay":
				StratagemData.new(
					preload("res://resources/images/shield_generator_relay.svg"),
					"stratagem_name.shield_generator_relay",
					"vv<><>",
					StratagemClass.DEFENCE,
					false
				),
			&"solo_silo":
				StratagemData.new(
					preload("res://resources/images/solo_silo.svg"),
					"stratagem_name.solo_silo",
					"v^>vv",
					StratagemClass.SUPPORT,
					true  # MS-11 Solo Silo
				),
			&"sos_beacon":
				StratagemData.new(
					preload("res://resources/images/sos_beacon.svg"),
					"stratagem_name.sos_beacon",
					"^v>^",
					StratagemClass.COMMON,
					false
				),
			&"spear":
				StratagemData.new(
					preload("res://resources/images/spear.svg"),
					"stratagem_name.spear",
					"vv^vv",
					StratagemClass.SUPPORT,
					false
				),
			&"speargun":
				StratagemData.new(
					preload("res://resources/images/speargun.svg"),
					"stratagem_name.speargun",
					"v>v<^>",
					StratagemClass.SUPPORT,
					true  # S-11 Speargun
				),
			&"sta_x3_wasp_launcher":
				StratagemData.new(
					preload("res://resources/images/sta_x3_w.a.s.p._launcher.svg"),
					"stratagem_name.sta_x3_wasp_launcher",
					"vv^v>",
					StratagemClass.SUPPORT,
					false
				),
			&"stalwart":
				StratagemData.new(
					preload("res://resources/images/stalwart.svg"),
					"stratagem_name.stalwart",
					"v<v^^<",
					StratagemClass.SUPPORT,
					false
				),
			&"sterilizer":
				StratagemData.new(
					preload("res://resources/images/sterilizer.svg"),
					"stratagem_name.sterilizer",
					"v<^v<",
					StratagemClass.SUPPORT,
					true  # TX-41 Sterilizer
				),
			&"stone_burner":
				StratagemData.new(
					preload("res://resources/images/stone_burner.svg"),
					"stratagem_name.stone_burner",
					"v>^vv",
					StratagemClass.SUPPORT,
					true
				),
			&"super_earth_flag":
				StratagemData.new(
					preload("res://resources/images/super_earth_flag.svg"),
					"stratagem_name.super_earth_flag",
					"v^v^",
					StratagemClass.COMMON,
					false
				),
			&"supply_frv":
				StratagemData.new(
					preload("res://resources/images/supply_frv.svg"),
					"stratagem_name.supply_frv",
					"<v<<v^>",
					StratagemClass.SUPPORT,
					false
				),
			&"supply_pack":
				StratagemData.new(
					preload("res://resources/images/supply_pack.svg"),
					"stratagem_name.supply_pack",
					"v<v^^v",
					StratagemClass.SUPPORT,
					false
				),
			&"tectonic_drill":
				StratagemData.new(
					preload("res://resources/images/tectonic_drill.svg"),
					"stratagem_name.tectonic_drill",
					"^v^v^v",
					StratagemClass.COMMON,
					false
				),
			&"tesla_tower":
				StratagemData.new(
					preload("res://resources/images/tesla_tower.svg"),
					"stratagem_name.tesla_tower",
					"v^>^<>",
					StratagemClass.DEFENCE,
					false
				),
			&"upload_data":
				StratagemData.new(
					preload("res://resources/images/upload_data.svg"),
					"stratagem_name.upload_data",
					"<>^^^",
					StratagemClass.COMMON,
					false
				),
			&"warp_pack":
				StratagemData.new(
					preload("res://resources/images/warp_pack.svg"),
					"stratagem_name.warp_pack",
					"v<>v<>",
					StratagemClass.SUPPORT,
					true  # LIFT-182 Warp Pack
				),
		}

## 通用战备排序
const STRATAGEM_ORDER_COMMON: Array[StringName] = [
	&"reinforce",
	&"sos_beacon",
	&"resupply",
	&"eagle_rearm",
	&"call_in_super_destroyer",
	&"seaf_artillery",
	&"hellbomb",
	&"super_earth_flag",
	&"upload_data",
	&"seismic_probe",
	&"cargo_container",
	&"dark_fluid_vessel",
	&"tectonic_drill",
	&"hive_breaker_drill",
	&"prospecting_drill",
]
## 支援战备排序
const STRATAGEM_ORDER_SUPPORT: Array[StringName] = [
	&"hellbomb_portable", #地狱火背包
	&"c4_pack", #C4背包
	&"solo_silo", #单兵导弹
	&"stone_burner", #石焚器
	&"railgun", #磁轨炮
	&"arc_thrower", #电弧发射器
	&"speargun", #矛枪
	&"sta_x3_wasp_launcher", #WASP
	&"spear", #飞矛
	&"quasar_cannon", #类星体
	&"expendable_anti_tank", #次抛
	&"eat_411", #荡平
	&"expendable_napalm", #火次抛
	&"cremator", #焚燃者
	&"flamethrower", #喷火器
	&"sterilizer", #灭菌器
	&"commando", #突击兵
	&"heavy_machine_gun", #重机枪
	&"epoch", #纪元
	&"gl_52_de_escalator", #电榴弹
	&"grenade_launcher", #榴弹发射器
	&"meltagun", #热熔枪
	&"apex", #尖峰
	&"anti_materiel_rifle", #反器材步枪
	&"nova", #新星
	&"airburst_rocket_launcher", #空爆火箭发射器
	&"recoilless_rifle", #无后座炮
	&"one_true_flag", #唯一真旗
	&"defoliation_tool", #除叶工具
	&"cqc_20", #破门锤
	&"laser_cannon", #激光大炮
	&"machine_gun", #中机枪
	&"gl_28", #背包榴弹
	&"maxigun", #重装机枪
	&"bullet_storm", #子弹风暴
	&"stalwart", #盟友
	&"autocannon", #机炮
	&"shield_piercer", #破盾器
	&"jump_pack", #跳包
	&"hover_pack", #飞包
	&"warp_pack", #传送背包
	&"directional_shield", #指向护盾包
	&"shield_generator_pack", #蛋盾包
	&"ballistic_shield_backpack", #防弹护盾背包
	&"supply_pack", #补给背包
	&"guard_dog", #实弹狗
	&"guard_dog_rover", #激光狗
	&"guard_dog_breath", #毒狗
	&"guard_dog_k_9", #电狗
	&"guard_dog_hot_dog", #热狗
	&"emancipator_exosuit",
	&"patriot_exosuit",
	&"lumberer_exosuit",
	&"breakthrough_exosuit",
	&"fast_recon_vehicle",
	&"supply_frv",
	&"incinerator_frv",
	&"maelstrom",
	&"bastion_mk_xvi",
]
## 攻击战备排序
const STRATAGEM_ORDER_ATTACK: Array[StringName] = [
	&"buzzard_mini_nuke_strike", #秃鹫核打击
	&"buzzard_napalm_barrage", #秃鹫凝固汽油弹
	&"eagle_strafing_run",
	&"eagle_gas_strike", #飞鹰毒气
	&"eagle_smoke_strike",
	&"eagle_110mm_rocket_pods",
	&"eagle_napalm_airstrike",
	&"eagle_airstrike",
	&"eagle_cluster_bomb",
	&"eagle_500kg_bomb",
	&"orbital_precision_strike",
	&"orbital_airburst_strike",
	&"orbital_smoke_strike",
	&"orbital_gas_strike",
	&"orbital_ems_strike",
	&"orbital_napalm_barrage",
	&"orbital_120mm_he_barrage",
	&"orbital_380mm_he_barrage",
	&"orbital_laser",
	&"orbital_walking_barrage",
	&"orbital_gatling_barrage",
	&"orbital_railcannon_strike",
]
## 防御战备排序
const STRATAGEM_ORDER_DEFENCE: Array[StringName] = [
	&"gatling_sentry",
	&"machine_gun_sentry",
	&"mortar_sentry",
	&"ems_mortar_sentry",
	&"gas_mortar_sentry",
	&"rocket_sentry",
	&"autocannon_sentry",
	&"flame_sentry",
	&"laser_sentry",
	&"anti_tank_emplacement",
	&"hmg_emplacement",
	&"tesla_tower",
	&"grenadier_battlement",
	&"shield_generator_relay",
	&"anti_tank_mines",
	&"anti_personnel_minefield",
	&"gas_mine",
	&"incendiary_mines",
]
