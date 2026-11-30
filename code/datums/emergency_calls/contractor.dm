/datum/emergency_call/contractors
	name = "VAIPO Contractors (Squad) (Friendly)"
	mob_max = 8
	probability = 15
	home_base = /datum/lazy_template/ert/vai_station
	shuttle_id = MOBILE_SHUTTLE_ID_ERT6

	max_engineers =  1
	max_medics = 1
	max_heavies = 1
	var/max_synths = 1
	var/synths = 0
	var/max_seconds = 1
	var/seconds = 0


/datum/emergency_call/contractors/New()
	..()
	arrival_message = "[MAIN_SHIP_NAME], this is USCSS Samburan with Vanguard's Arrow Interstellar Security Solutions; we are responding to your distress call and boarding in accordance with the Military Aid Act of 2161, authentication code Lima-18153."
	objectives = "Ensure the survival of the [MAIN_SHIP_NAME], eliminate any hostiles, and assist the crew in any way possible."


/datum/emergency_call/contractors/create_member(datum/mind/M, turf/override_spawn_loc)
	var/turf/spawn_loc = override_spawn_loc ? override_spawn_loc : get_spawn_point()

	if(!istype(spawn_loc))
		return //Didn't find a useable spawn point.

	var/mob/living/carbon/human/mob = new(spawn_loc)
	M.transfer_to(mob, TRUE)

	if(!leader && HAS_FLAG(mob.client.prefs.toggles_ert, PLAY_LEADER) && check_timelock(mob.client, JOB_SQUAD_LEADER, time_required_for_job))
		leader = mob
		to_chat(mob, SPAN_ROLE_HEADER("You are a Team Leader of Vanguard's Arrow Interstellar, Primary Operations!"))
		to_chat(mob, SPAN_ROLE_BODY("You are the ultimate authority on what your team does, attempt to achieve your designated orders, but make sure your team makes out out alive as your highest priority."))
		arm_equipment(mob, /datum/equipment_preset/contractor/duty/leader, TRUE, TRUE)
	else if(synths < max_synths && HAS_FLAG(mob.client.prefs.toggles_ert, PLAY_SYNTH) && mob.client.check_whitelist_status(WHITELIST_SYNTHETIC))
		synths++
		to_chat(mob, SPAN_ROLE_HEADER("You are a Support Synthetic of Vanguard's Arrow Interstellar, Primary Operations!"))
		to_chat(mob, SPAN_ROLE_BODY("Stick with the team leader and act as advisory, engineering, and medical support."))
		arm_equipment(mob, /datum/equipment_preset/synth/contractor/duty, TRUE, TRUE)
	else if(seconds < max_seconds && HAS_FLAG(mob.client.prefs.toggles_ert, PLAY_LEADER) && check_timelock(mob.client, JOB_SQUAD_TEAM_LEADER, time_required_for_job))
		seconds++
		to_chat(mob, SPAN_ROLE_HEADER("You are an Adjutant of Vanguard's Arrow Interstellar, Primary Operations!"))
		to_chat(mob, SPAN_ROLE_BODY("You are the second in command of your team, stick close to the team leader and advise them. If they die, take control of the team yourself."))
		arm_equipment(mob, /datum/equipment_preset/contractor/duty/adjutant, TRUE, TRUE)
	else if(medics < max_medics && HAS_FLAG(mob.client.prefs.toggles_ert, PLAY_MEDIC) && check_timelock(mob.client, JOB_SQUAD_MEDIC, time_required_for_job))
		medics++
		to_chat(mob, SPAN_ROLE_HEADER("You are a Medical Specialist of Vanguard's Arrow Interstellar, Primary Operations!"))
		to_chat(mob, SPAN_ROLE_BODY("You are the team's sole medical specialist, focus on keeping your team up and fighting over doing it yourself."))
		arm_equipment(mob, /datum/equipment_preset/contractor/duty/medic, TRUE, TRUE)
	else if(heavies < max_heavies && HAS_FLAG(mob.client.prefs.toggles_ert, PLAY_HEAVY) && check_timelock(mob.client, JOB_SQUAD_SMARTGUN))
		heavies++
		to_chat(mob, SPAN_ROLE_HEADER("You are a Machinegunner of Vanguard's Arrow Interstellar, Primary Operations!"))
		to_chat(mob, SPAN_ROLE_BODY("You are the team's base of fire, stay at the front and keep pressure on whatever you're engaging. If you've lucked out and are equipped with a smartgun, keep in mind that it is locked to frontline mode, though it has better damage in exchange."))
		arm_equipment(mob, /datum/equipment_preset/contractor/duty/heavy, TRUE, TRUE)
	else if(engineers < max_engineers && HAS_FLAG(mob.client.prefs.toggles_ert, PLAY_ENGINEER) && check_timelock(mob.client, JOB_SQUAD_ENGI))
		engineers++
		to_chat(mob, SPAN_ROLE_HEADER("You are a Engineering Specialist of Vanguard's Arrow Interstellar, Primary Operations!"))
		to_chat(mob, SPAN_ROLE_BODY("You are the team's sole engineering specialist, try to stay in a supporting role and provide defenses for your team to fall back to in emergencies. Be careful, you do not start with marine IFF and your sentry guns will engage any marines that walk in front."))
		arm_equipment(mob, /datum/equipment_preset/contractor/duty/engi, TRUE, TRUE)
	else
		to_chat(mob, SPAN_ROLE_HEADER("You are a Contractor of Vanguard's Arrow Interstellar, Primary Operations!"))
		to_chat(mob, SPAN_ROLE_BODY("You are the rank and file of the team, equipped for a particular job depending on your loadout, though still capable of everything in most situations."))
		arm_equipment(mob, /datum/equipment_preset/contractor/duty/standard, TRUE, TRUE)

	print_backstory(mob)

	addtimer(CALLBACK(GLOBAL_PROC, GLOBAL_PROC_REF(to_chat), mob, SPAN_BOLD("Objectives:</b> [objectives]")), 1 SECONDS)


/datum/emergency_call/contractors/print_backstory(mob/living/carbon/human/M)
	if(ishuman_strict(M))
		to_chat(M, SPAN_BOLD("You were born a citizen of the United Americas, raised in [pick(50;"one of the various member states on Earth", 25;"a well-to-do colony in or close to Sol", 25;"a shitty colony out in the frontier")] to a [pick(25;"average", 70;"poor", 5;"well-established")] family."))
		to_chat(M, SPAN_BOLD("Once you reached adulthood, you ended up serving in the [pick(60;"United States Colonial Marine Corps", 10;"United States Army", 10;"United States AeroSpace Force", 10;"Latin America Colonial Navy", 10;"Canadian Colonial Armed Forces")], as a result of [pick(25;"your patriotism", 25;"a desire to better yourself", 25;"a sense of adventure", 25;"a judicial order as an alternative to prison")]."))
		to_chat(M, SPAN_BOLD("Military service gave you combat experience and many useful skills but changed you."))
		to_chat(M, SPAN_BOLD("After getting out, you decided to make the most of your new skillset, enlisting in a new career as a gun for hire."))
		to_chat(M, SPAN_BOLD("You are a skilled mercenary, making better pay than you ever did back in the military."))
	else
		to_chat(M, SPAN_BOLD("You were brought online in a civilian factory."))
		to_chat(M, SPAN_BOLD("You were programmed with all of the medical and engineering knowledge a military fighting force support asset required."))
		to_chat(M, SPAN_BOLD("You were soon after bought by Vanguard's Arrow Interstellar(VAI) to act as support personnel."))
		to_chat(M, SPAN_BOLD("Some months after your purchase, you were assigned to the USCSS Samburan, a VAI transport vessel."))
	to_chat(M, SPAN_WARNING(FONT_SIZE_BIG("You are [pick(90;"unaware", 10;"faintly aware")] of the existance of xenomorphs.")))
	to_chat(M, SPAN_BOLD("You are employed by Vanguard's Arrow Interstellar(VAI), as a member of VAI Primary Operations(VAIPO)"))
	to_chat(M, SPAN_BOLD("You are stationed on-board the USCSS Samburan, a de-milled Conestoga class purchased second-hand off the Colonial Marshals, who themselves bought it off the USASF following a tragic accident. The Samburan is considered by those who crew it as an unlucky 'ghost' ship."))
	to_chat(M, SPAN_BOLD("Under the directive of the VAI executive board, you have been assist in riot control, corporate security for contracted companies, "))
	to_chat(M, SPAN_BOLD("The USCSS Samburan is staffed with crew of roughly sixty military contractors, and ten support personnel, and a small contingent from VAIRS."))
	to_chat(M, SPAN_BOLD("As a side-objective, VAI has been hired by an unknown benefactor to engage in corporate espionage and sabotage against Weyland-Yutani, do not get into a fight, but attempt to recover Wey-Yu secrets and plans if possible."))
	to_chat(M, SPAN_WARNING(FONT_SIZE_BIG("Your primary objective is to assist the USCMC Force of the [MAIN_SHIP_NAME] however you can.")))
	to_chat(M, SPAN_WARNING(FONT_SIZE_BIG("Your secondary objective is to retrieve any research samples you find.")))
	to_chat(M, SPAN_WARNING(FONT_SIZE_BIG("You are not hostile to WY, and whilst there may be some animosity between you, don't start a firefight.")))
	to_chat(M, SPAN_WARNING("The team leader is in charge of the team, and the adjutant is the second in command."))



/datum/emergency_call/contractors/platoon
	name = "VAIPO Contractors (Platoon) (Friendly)"
	mob_min = 7
	mob_max = 30
	probability = 0
	max_medics = 3
	max_heavies = 3
	max_engineers = 2
	max_synths = 2
	max_seconds = 2



/datum/emergency_call/contractors_covert
	name = "VAIRS Contractors (Friendly)"
	mob_max = 8


	var/max_synths = 1
	var/synths = 0
	var/max_seconds = 1
	var/seconds = 0

	probability = 5
	max_medics = 1
	max_engineers = 1
	max_heavies = 1
	max_synths = 1
	var/checked_objective = FALSE


/datum/emergency_call/contractors_covert/New()
	..()
	arrival_message = "STr*&e teaM t*is i* th^ S*%b^r*n`, #*u are cLe*% for a*pr*%^h. Pr*mE a*l wE*p^ns and pR*p%r# t% b%@rd." //friendly ert jumpscare
	objectives = "Sabotage Weyland-Yutani efforts, secure xenobiological samples, assist USCMC forces in whatever way possible."

/datum/emergency_call/contractors_covert/proc/check_objective_info()
	if(objective_info)
		objectives = "Sabotage Weyland-Yutani efforts and secure xenobiological samples."
	objectives += "Assist USCMC forces in whatever way is possible."
	checked_objective = TRUE

/datum/emergency_call/contractors_covert/print_backstory(mob/living/carbon/human/M)
	if(ishuman_strict(M))
		to_chat(M, SPAN_BOLD("You were born a citizen of the United Americas, raised in [pick(50;"one of the various member states on Earth", 25;"a well-to-do colony in or close to Sol", 25;"a shitty colony out in the frontier")] to a [pick(25;"average", 70;"poor", 5;"well-established")] family."))
		to_chat(M, SPAN_BOLD("Once you reached adulthood, you ended up serving in the [pick(60;"United States Colonial Marine Corps", 10;"United States Army", 10;"United States AeroSpace Force", 10;"Latin America Colonial Navy", 10;"Canadian Colonial Armed Forces")], as a result of [pick(25;"your patriotism", 25;"a desire to better yourself", 25;"a sense of adventure", 25;"a judicial order as an alternative to prison")]."))
		to_chat(M, SPAN_BOLD("Military service gave you combat experience and many useful skills but changed you."))
		to_chat(M, SPAN_BOLD("After getting out, you decided to make the most of your new skillset, enlisting in a new career as a gun for hire."))
		to_chat(M, SPAN_BOLD("You are a skilled mercenary, making better pay than you ever did back in the military."))
	else
		to_chat(M, SPAN_BOLD("You were brought online in a civilian factory."))
		to_chat(M, SPAN_BOLD("You were programmed with all of the medical and engineering knowledge a military fighting force support asset required."))
		to_chat(M, SPAN_BOLD("You were soon after bought by Vanguard's Arrow Interstellar(VAI) to act as support personnel."))
		to_chat(M, SPAN_BOLD("Some months after your purchase, you were assigned to the USCSS Samburan, a VAI transport vessel."))
	to_chat(M, SPAN_WARNING("You are aware of the existance of xenomorphs, and the threat they pose."))
	to_chat(M, SPAN_BOLD("You are employed by Vanguard's Arrow Interstellar(VAI), as a member of the VAI Research and Studies Group(VAIRS)"))
	to_chat(M, SPAN_BOLD("You are stationed on-board the USCSS Samburan, a de-milled Conestoga class purchased second-hand off the Colonial Marshals, who themselves bought it off the USASF following a tragic accident. The Samburan is considered by those who crew it as an unlucky 'ghost' ship."))
	to_chat(M, SPAN_BOLD("The USCSS Samburan is staffed with crew of roughly 60 members of VAIPO, a support team of ten, and twenty others also assigned to VAIRS like yourself."))
	to_chat(M, SPAN_BOLD("The VAIRS contingent onboard the Samburan's current mission is to patrol the Neroid sector and strike targets of opportunity, as part of VAIRS' ongoing campaign of sabotage and espionage against Weyland-Yutani, on behalf of the Grant Corporation, Lasalle Bionational, and other smaller companies and organisations."))
	to_chat(M, SPAN_WARNING(FONT_SIZE_BIG("Your primary objective is to secure any Weyland-Yutani secrets, research, or intelligence, secure xenobiological samples, as well as rescue any research personnel recovered from the surface of the planet below.")))
	to_chat(M, SPAN_WARNING(FONT_SIZE_BIG("Your secondary objective is to assist the USCMC Force of the [MAIN_SHIP_NAME] however you can.")))
	to_chat(M, SPAN_WARNING(FONT_SIZE_BIG("Do not start a firefight with W-Y forces on-board a USCM vessel.")))
	to_chat(M, SPAN_WARNING("The team leader is in charge of the team, and the adjutant is the second in command."))

/datum/emergency_call/contractors_covert/create_member(datum/mind/M, turf/override_spawn_loc)
	var/turf/spawn_loc = override_spawn_loc ? override_spawn_loc : get_spawn_point()

	if(!istype(spawn_loc))
		return //Didn't find a useable spawn point.

	if(!checked_objective)
		check_objective_info()

	var/mob/living/carbon/human/H = new(spawn_loc)
	M.transfer_to(H, TRUE)

	if(!leader && HAS_FLAG(H.client.prefs.toggles_ert, PLAY_LEADER) && check_timelock(H.client, JOB_SQUAD_LEADER, time_required_for_job))    //First one spawned is always the leader.
		leader = H
		to_chat(H, SPAN_ROLE_HEADER("You are a Team Leader of Vanguard's Arrow Interstellar, Research and Studies Group!"))
		to_chat(H, SPAN_ROLE_BODY("You are the ultimate authority on what your team does, attempt to achieve your designated orders, but make sure your team makes out out alive as your highest priority."))
		arm_equipment(H, /datum/equipment_preset/contractor/covert/leader, TRUE, TRUE)
	else if(synths < max_synths && HAS_FLAG(H.client.prefs.toggles_ert, PLAY_SYNTH) && H.client.check_whitelist_status(WHITELIST_SYNTHETIC))
		synths++
		to_chat(H, SPAN_ROLE_HEADER("You are a Support Synthetic of Vanguard's Arrow Interstellar, Research and Studies Group!"))
		to_chat(H, SPAN_ROLE_BODY("Stick with the team leader and act as advisory, engineering, and medical support."))
		arm_equipment(H, /datum/equipment_preset/synth/contractor/covert, TRUE, TRUE)
	else if(seconds < max_seconds && HAS_FLAG(H.client.prefs.toggles_ert, PLAY_LEADER) && check_timelock(H.client, JOB_SQUAD_TEAM_LEADER, time_required_for_job))
		seconds++
		to_chat(H, SPAN_ROLE_HEADER("You are an Adjutant of Vanguard's Arrow Interstellar, Research and Studies Group!"))
		to_chat(H, SPAN_ROLE_BODY("You are the second in command of your team, stick close to the team leader and advise them. If they die, take control of the team yourself."))
		arm_equipment(H, /datum/equipment_preset/contractor/duty/adjutant, TRUE, TRUE)
	else if(medics < max_medics && HAS_FLAG(H.client.prefs.toggles_ert, PLAY_MEDIC) && check_timelock(H.client, JOB_SQUAD_MEDIC, time_required_for_job))
		medics++
		to_chat(H, SPAN_ROLE_HEADER("You are a Medical Specialist of Vanguard's Arrow Interstellar, Research and Studies Group!"))
		to_chat(H, SPAN_ROLE_BODY("You are the team's sole medical specialist, focus on keeping your team up and fighting over doing it yourself."))
		arm_equipment(H, /datum/equipment_preset/contractor/covert/medic, TRUE, TRUE)
	else if(heavies < max_heavies && HAS_FLAG(H.client.prefs.toggles_ert, PLAY_SMARTGUNNER) && check_timelock(H.client, JOB_SQUAD_SMARTGUN, time_required_for_job))
		heavies++
		to_chat(H, SPAN_ROLE_HEADER("You are a Machinegunner of Vanguard's Arrow Interstellar, Research and Studies Group!"))
		to_chat(H, SPAN_ROLE_BODY("You are the team's base of fire, stay at the front and keep pressure on whatever you're engaging. If you've lucked out and are equipped with a smartgun, keep in mind that it is locked to frontline mode, though it has better damage in exchange."))
		arm_equipment(H, /datum/equipment_preset/contractor/covert/heavy, TRUE, TRUE)
	else if(engineers < max_engineers && HAS_FLAG(H.client.prefs.toggles_ert, PLAY_ENGINEER) && check_timelock(H.client, JOB_SQUAD_ENGI))
		engineers++
		to_chat(H, SPAN_ROLE_HEADER("You are a Engineering Specialist of Vanguard's Arrow Interstellar, Research and Studies Group!"))
		to_chat(H, SPAN_ROLE_BODY("You are the team's sole engineering specialist, try to stay in a supporting role and provide defenses for your team to fall back to in emergencies. Be careful, you do not start with marine IFF and your sentry guns will engage any marines that walk in front."))
		arm_equipment(H, /datum/equipment_preset/contractor/covert/engi, TRUE, TRUE)
	else
		to_chat(H, SPAN_ROLE_HEADER("You are a Contractor of Vanguard's Arrow Interstellar, Research and Studies Group!"))
		to_chat(H, SPAN_ROLE_BODY("You are the rank and file of the team, equipped for a particular job depending on your loadout, though still capable of everything in most situations."))
		arm_equipment(H, /datum/equipment_preset/contractor/covert/standard, TRUE, TRUE)

	print_backstory(H)

	addtimer(CALLBACK(GLOBAL_PROC, GLOBAL_PROC_REF(to_chat), H, SPAN_BOLD("Objectives:</b> [objectives]")), 1 SECONDS)
