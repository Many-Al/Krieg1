//
//  Hero.swift
//  Krieg1
//
//  Created by Mahmoud Alame on 26.08.25.
//

import Foundation

/**
 * الفئة الأساسية للأبطال، تتعامل مع الإجراءات، الصحة، والتعزيزات.
 */
class Hero {
    let name: String
    let maxHp: Int
    var hp: Int
    var actions: [Action]
    var isProtectiveSpell: Bool = false
    var isTakingVitamin: Bool = false

    init(name: String, maxHp: Int) {
        self.name = name
        self.maxHp = maxHp
        self.hp = maxHp
        self.actions = []
    }

    /**
     * تنفيذ إجراء (هجوم، شفاء، أو تعويذة حماية).
     */
    func performAction(_ action: Action, opponent: Opponent, completion: @escaping (String) -> Void) {
        var damage = action.damage
        if isTakingVitamin {
            damage = Int(Double(damage) * 1.10)
            isTakingVitamin = false
        }
        switch damage {
        case 0:
            isProtectiveSpell = true
            completion("\(name) يلقي تعويذة حماية.")
        case let d where d > 0:
            let finalDamage = Int.random(in: 0...100) >= 30 ? Int(Double(damage) * 1.5) : damage
            opponent.takeDamage(finalDamage)
            let message = Int.random(in: 0...100) >= 30 ? "\(name) يهاجم \(opponent.name) بضرر \(finalDamage) (ضربة قوية)!" : "\(name) يهاجم \(opponent.name) بضرر \(finalDamage)."
            completion(message)
        default:
            heal(-damage)
            completion("\(name) يشفي بمقدار \(-damage) نقطة صحة.")
        }
    }

    /**
     * تطبيق الضرر مع احترام تعويذة الحماية.
     */
    func takeDamage(_ damage: Int) {
        if !isProtectiveSpell {
            hp = max(hp - damage, 0)
        }
        isProtectiveSpell = false
    }

    /**
     * شفاء البطل دون تجاوز الحد الأقصى للصحة.
     */
    func heal(_ healing: Int) {
        hp = min(hp + healing, maxHp)
    }

    /**
     * تفعيل تعزيز الفيتامين لزيادة الضرر.
     */
    func takeVitamin() {
        isTakingVitamin = true
    }

    /**
     * التحقق مما إذا كان البطل على قيد الحياة.
     */
    func isAlive() -> Bool {
        return hp > 0
    }

    /**
     * إرجاع نقاط الصحة الحالية.
     */
    func getHp() -> Int {
        return hp
    }
}
