//
//  Bag.swift
//  Krieg1
//
//  Created by Mahmoud Alame on 26.08.25.
//

/**
 * إدارة مخزون جرعات الشفاء والفيتامينات.
 */
class Bag {
    var healingPotions: Int
    var vitamins: Int

    init(healingPotions: Int = 3, vitamins: Int = 1) {
        self.healingPotions = healingPotions
        self.vitamins = vitamins
    }

    /**
     * استخدام جرعة شفاء لاستعادة صحة البطل إلى نصف الحد الأقصى.
     */
    func useHealingPotion(hero: Hero, completion: @escaping (String) -> Void) {
        if healingPotions > 0 {
            let halfOfMaxHp = hero.maxHp / 2
            if hero.getHp() < halfOfMaxHp {
                let remainingToHalf = halfOfMaxHp - hero.getHp()
                hero.heal(remainingToHalf)
                completion("\(hero.name) يستخدم جرعة شفاء ويستعيد نصف صحته.")
            } else {
                completion("صحة \(hero.name) أعلى من النصف بالفعل. لم تُستخدم الجرعة.")
            }
            healingPotions -= 1
        } else {
            completion("لا توجد جرعات شفاء متبقية.")
        }
    }

    /**
     * إعطاء فيتامين للبطل لزيادة ضرره.
     */
    func takeVitamin(hero: Hero, completion: @escaping (String) -> Void) {
        if vitamins > 0 {
            hero.takeVitamin()
            vitamins -= 1
            completion("\(hero.name) يستخدم فيتامين.")
        } else {
            completion("لا توجد فيتامينات متبقية.")
        }
    }
}
