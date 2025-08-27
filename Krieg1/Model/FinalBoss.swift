//
//  FinalBoss.swift
//  Krieg1
//
//  Created by Mahmoud Alame on 26.08.25.
//

/**
 * فئة الزعيم النهائي، خصم قوي بإجراءات متعددة.
 */
/**
 * فئة الزعيم النهائي، خصم قوي بإجراءات متعددة.
 */
class FinalBoss: Opponent {
    private var isUsedUnderBoss: Bool = false

    override init(name: String, maxHp: Int) {
        super.init(name: name, maxHp: maxHp)
        actions = [
            Action(name: "FireBall", damage: 70),
            Action(name: "Hunt", damage: 10),
            Action(name: "UseUnderBoss", damage: 0)
        ]
    }

    override func doSomeAction(team: Team, completion: @escaping (String) -> Void) {
        let randomAction = isUsedUnderBoss ? actions.filter { $0.name != "UseUnderBoss" }.randomElement()! : actions.randomElement()!
        switch randomAction.name {
        case "FireBall":
            team.heroes.forEach { hero in
                hero.takeDamage(randomAction.damage)
                completion("\(name) يستخدم كرة النار، يسبب \(randomAction.damage) ضرر لـ \(hero.name).")
            }
        case "Hunt":
            let randomHero = team.heroes.randomElement()!
            let dmgBy10Percent = Int(Double(randomHero.getHp()) * 0.10)
            randomHero.takeDamage(dmgBy10Percent)
            completion("\(name) يستخدم الصيد، يسبب \(dmgBy10Percent) ضرر لـ \(randomHero.name).")
        case "UseUnderBoss":
            isUsedUnderBoss = true
            completion("\(name) يستدعي زعيمًا فرعيًا!")
        default:
            completion("")
        }
    }
}
