//
//  Game.swift
//  Krieg1
//
//  Created by Mahmoud Alame on 26.08.25.
//

/**
 * إدارة دورة اللعبة والتفاعلات بين الفريق والخصم.
 */
/**
 * إدارة دورة اللعبة والتفاعلات بين الفريق والخصم.
 */
class Game {
    let team: Team // تم إزالة private لجعلها internal
    let opponent: Opponent // تم إزالة private لجعلها internal
    let bag: Bag // تم إزالة private لجعلها internal
    private var currentHeroIndex: Int = 0

    init(team: Team, opponent: Opponent, bag: Bag) {
        self.team = team
        self.opponent = opponent
        self.bag = bag
    }

    /**
     * بدء اللعبة، إدارة الدورات حتى النصر أو الهزيمة.
     */
    func start(completion: @escaping (String) -> Void) {
        completion("مرحبًا بك في اللعبة!\nلتبدأ المعركة!")
        updateStatus(completion: completion)
    }

    /**
     * تنفيذ الدور التالي في اللعبة.
     */
    func nextTurn(action: Action?, hero: Hero?, usePotion: Bool, useVitamin: Bool, completion: @escaping (String) -> Void) {
        var messages: [String] = []

        if let hero = hero, let action = action, !usePotion, !useVitamin {
            hero.performAction(action, opponent: opponent) { message in
                messages.append(message)
            }
        } else if let hero = hero, usePotion {
            bag.useHealingPotion(hero: hero) { message in
                messages.append(message)
            }
        } else if let hero = hero, useVitamin {
            bag.takeVitamin(hero: hero) { message in
                messages.append(message)
            }
        }

        if opponent.isAlive() {
            opponent.doSomeAction(team: team) { message in
                if !message.isEmpty {
                    messages.append(message)
                }
            }
        }

        currentHeroIndex = (currentHeroIndex + 1) % team.heroes.count
        while !team.heroes[currentHeroIndex].isAlive() && team.isAnyHeroAlive() {
            currentHeroIndex = (currentHeroIndex + 1) % team.heroes.count
        }

        messages.append(updateStatus(completion: completion))

        if !team.isAnyHeroAlive() {
            completion("لقد هُزمت بواسطة \(opponent.name). انتهت اللعبة!")
        } else if !opponent.isAlive() {
            completion("تهانينا! لقد هزمت \(opponent.name).")
        } else {
            completion(messages.joined(separator: "\n"))
        }
    }

    /**
     * تحديث حالة اللعبة (نقاط صحة الأبطال والخصم).
     */
    private func updateStatus(completion: @escaping (String) -> Void) -> String {
        let status = team.heroes.map { "\($0.name) - الصحة: \($0.getHp())" }.joined(separator: "\n") + "\nالزعيم: \(opponent.name) - الصحة: \(opponent.hp)"
        completion(status)
        return status
    }

    /**
     * إرجاع البطل الحالي الذي يحين دوره.
     */
    func currentHero() -> Hero? {
        return team.heroes[currentHeroIndex].isAlive() ? team.heroes[currentHeroIndex] : nil
    }
}
