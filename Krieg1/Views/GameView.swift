//
//  GameView.swift
//  Krieg1
//
//  Created by Mahmoud Alame on 26.08.25.
//

import SwiftUI

/**
 * واجهة اللعبة الرئيسية تعرض حالة اللعبة وأدوات التحكم.
 */
struct GameView: View {
    @StateObject private var viewModel = GameViewModel()

    var body: some View {
        VStack {
            Text("لعبة تقمص الأدوار")
                .font(.largeTitle)
                .padding()

            ScrollView {
                Text(viewModel.gameStatus)
                    .padding()
                    .font(.body)
            }

            if !viewModel.isGameOver, let currentHero = viewModel.currentHero {
                Text("دور \(currentHero.name)")
                    .font(.headline)
                    .padding()

                // اختيار الإجراء
                ForEach(currentHero.actions, id: \.name) { action in
                    Button(action: {
                        viewModel.performTurn(action: action, hero: currentHero)
                    }) {
                        Text("استخدام \(action.name)")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    .padding(.horizontal)
                }

                // اختيار العنصر
                Picker("اختر بطلًا للعنصر", selection: Binding(
                    get: { currentHero.name },
                    set: { _ in }
                )) {
                    ForEach(viewModel.heroes.filter { $0.isAlive() }, id: \.name) { hero in
                        Text(hero.name).tag(hero.name)
                    }
                }
                .pickerStyle(MenuPickerStyle())
                .padding()

                Button(action: {
                    if let hero = viewModel.heroes.first(where: { $0.name == currentHero.name }) {
                        viewModel.performTurn(hero: hero, usePotion: true)
                    }
                }) {
                    Text("استخدام جرعة شفاء (\(viewModel.bag.healingPotions) متبقية)")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(viewModel.bag.healingPotions > 0 ? Color.green : Color.gray)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .padding(.horizontal)
                .disabled(viewModel.bag.healingPotions <= 0)

                Button(action: {
                    if let hero = viewModel.heroes.first(where: { $0.name == currentHero.name }) {
                        viewModel.performTurn(hero: hero, useVitamin: true)
                    }
                }) {
                    Text("استخدام فيتامين (\(viewModel.bag.vitamins) متبقي)")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(viewModel.bag.vitamins > 0 ? Color.orange : Color.gray)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .padding(.horizontal)
                .disabled(viewModel.bag.vitamins <= 0)
            } else {
                Text(viewModel.isGameOver ? "انتهت اللعبة" : "بدء اللعبة...")
                    .font(.title)
                    .padding()
            }
        }
        .onAppear {
            viewModel.startGame()
        }
    }
}

struct GameView_Previews: PreviewProvider {
    static var previews: some View {
        GameView()
    }
}
