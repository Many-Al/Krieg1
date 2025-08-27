//
//  GameViewModel.swift
//  Krieg1
//
//  Created by Mahmoud Alame on 26.08.25.
//

import Foundation

/**
 * نموذج العرض لإدارة حالة اللعبة وتحديث واجهة المستخدم.
 */
class GameViewModel: ObservableObject {
    @Published var gameStatus: String = ""
    @Published var isGameOver: Bool = false
    private let game: Game

    var heroes: [Hero] { game.team.heroes }
    var opponent: Opponent { game.opponent }
    var bag: Bag { game.bag }
    var currentHero: Hero? { game.currentHero() }

    init() {
        let team = Team(heroes: [
            Krieger(name: "المحارب", maxHp: 200),
            Magician(name: "الساحر", maxHp: 200),
            Krieger(name: "المقاتل", maxHp: 200)
        ])
        let opponent = FinalBoss(name: "الزعيم النهائي", maxHp: 500)
        let bag = Bag(healingPotions: 3, vitamins: 1)
        self.game = Game(team: team, opponent: opponent, bag: bag)
    }

    /**
     * بدء اللعبة.
     */
    func startGame() {
        game.start { [weak self] message in
            self?.gameStatus = message
        }
    }

    /**
     * تنفيذ الدور التالي مع الإجراء أو العنصر المختار.
     */
    func performTurn(action: Action? = nil, hero: Hero? = nil, usePotion: Bool = false, useVitamin: Bool = false) {
        guard !isGameOver else { return }
        game.nextTurn(action: action, hero: hero, usePotion: usePotion, useVitamin: useVitamin) { [weak self] message in
            self?.gameStatus = message
            if message.contains("انتهت اللعبة") || message.contains("تهانينا") {
                self?.isGameOver = true
            }
        }
    }
}
