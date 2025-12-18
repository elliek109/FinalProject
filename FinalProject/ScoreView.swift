//
//  ScoreView.swift
//  FinalProject
//
//  Created by Student on 12/16/25.
//

import SwiftUI

struct ScoreView: View {
    @ObservedObject var viewModel: QuizView
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Game over")
                .font(.largeTitle)
            Text(viewModel.gameResultsText)
                .font(.headline)
            Text("Final Score")
                .font(.title2)
            Text("Player HP: \(viewModel.playerHP)")
                .font(.title2)
            Text("Boss HP: \(viewModel.bossHP)")
                .font(.title2)
            
            Button(action: {
                viewModel.playAgain()
            }) {
                Text("Play Again")
                    .padding()
            }
        }
        .padding()
    }
}

#Preview {
    ScoreView(viewModel: QuizView())
}
