//
//  Magician.swift
//  Krieg1
//
//  Created by Mahmoud Alame on 26.08.25.
//

/**
 * فئة الساحر، بطل يمتلك إجراءات هجوم وشفاء.
 */
class Magician: Hero {
    override init(name: String, maxHp: Int) {
        super.init(name: name, maxHp: maxHp)
        actions = [
            Action(name: "BallOfSnow", damage: 40),
            Action(name: "Heal", damage: -20)
        ]
    }
}
