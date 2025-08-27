//
//  Team.swift
//  Krieg1
//
//  Created by Mahmoud Alame on 26.08.25.
//

/**
 * إدارة فريق الأبطال.
 */
class Team {
    let heroes: [Hero]

    init(heroes: [Hero]) {
        self.heroes = heroes
    }

    /**
     * التحقق مما إذا كان أي بطل على قيد الحياة.
     */
    func isAnyHeroAlive() -> Bool {
        return heroes.contains { $0.isAlive() }
    }

    /**
     * البحث عن بطل باسمه.
     */
    func findHeroByName(_ heroName: String) -> Hero? {
        return heroes.first { $0.name == heroName }
    }
}
