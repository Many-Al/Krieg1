//
//  Krieger.swift
//  Krieg1
//
//  Created by Mahmoud Alame on 26.08.25.
//

/**
 * فئة المحارب، بطل يمتلك إجراءات هجوم وتعويذة حماية.
 */
/**
 * فئة المحارب، بطل يمتلك إجراءات هجوم وتعويذة حماية.
 */
class Krieger: Hero {
    override init(name: String, maxHp: Int) {
        super.init(name: name, maxHp: maxHp)
        actions = [
            Action(name: "Hit", damage: 20),
            Action(name: "Protective Spell", damage: 0)
        ]
    }
}
