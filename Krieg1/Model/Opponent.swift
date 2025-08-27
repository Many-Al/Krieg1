//
//  Opponent.swift
//  Krieg1
//
//  Created by Mahmoud Alame on 26.08.25.
//

/**
 * الفئة الأساسية للخصوم، تتعامل مع الصحة والإجراءات.
 */
/**
 * الفئة الأساسية للخصوم، تتعامل مع الصحة والإجراءات.
 */
class Opponent {
    let name: String
    let maxHp: Int
    var hp: Int
    var actions: [Action]

    
    init(name: String, maxHp: Int) {
        self.name = name/**
                         * الفئة الأساسية للخصوم، تتعامل مع الصحة والإجراءات.
                         */
                        class Opponent {
                            let name: String
                            let maxHp: Int
                            var hp: Int
                            var actions: [Action]

                            init(name: String, maxHp: Int) {
                                self.name = name
                                self.maxHp = maxHp
                                self.hp = maxHp
                                self.actions = []
                            }

                            /**
                             * تنفيذ إجراء ضد فريق الأبطال.
                             */
                            func doSomeAction(team: Team, completion: @escaping (String) -> Void) {
                                completion("")
                            }

                            /**
                             * تطبيق الضرر على الخصم.
                             */
                            func takeDamage(_ damage: Int) {
                                hp = max(hp - damage, 0)
                            }

                            /**
                             * التحقق مما إذا كان الخصم على قيد الحياة.
                             */
                            func isAlive() -> Bool {
                                return hp > 0
                            }
                        }
        self.maxHp = maxHp
        self.hp = maxHp
        self.actions = []
    }

    /**
     * تنفيذ إجراء ضد فريق الأبطال.
     */
    func doSomeAction(team: Team, completion: @escaping (String) -> Void) {
        completion("")
    }

    /**
     * تطبيق الضرر على الخصم.
     */
    func takeDamage(_ damage: Int) {
        hp = max(hp - damage, 0)
    }

    /**
     * التحقق مما إذا كان الخصم على قيد الحياة.
     */
    func isAlive() -> Bool {
        return hp > 0
    }
}
