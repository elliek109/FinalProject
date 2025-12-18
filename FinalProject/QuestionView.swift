//
//  QuestionView.swift
//  FinalProject
//
//  Created by Student on 12/16/25.
//

import SwiftUI


struct QuestionView: View {
    @ObservedObject var viewModel: QuizView
    
    var body: some View {
        VStack(spacing: 20) {
            if viewModel.gameEnded {
                ScoreView(viewModel: viewModel)
            } else {
                Text("Question \(viewModel.currentQuestionIndex + 1)/\(viewModel.questionsToPlay)")
                Text(viewModel.currentQuestion.text)
                    .font(.title)
                    .padding()
                
                ForEach(viewModel.currentQuestion.answers, id: \.self) { answer in
                    Button(action: {
                        viewModel.checkAnswer(answer)
                    }) {
                        Text(answer)
                            .font(.headline)
                            .padding()
                        
                    }
                }
                
                Text("Player: \(viewModel.playerHP)")
                    .padding(.top, 20)
                
                Text("Boss: \(viewModel.bossHP)")
                    .padding(.top, 20)
            }
        }
        .padding()
    }
}


#Preview {
    QuestionView(viewModel: QuizView())
}
