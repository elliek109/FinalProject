//
//  ContentView.swift
//  FinalProject
//
//  Created by Student on 12/16/25.
//

import SwiftUI
struct Question: Identifiable, Hashable {
    let id = UUID()
    let text: String
    let answers: [String]
    let correctAnswer: String
    

}
struct ContentView: View {
    @StateObject private var viewModel = QuizView()
    @State private var selectedQuestions = 5
    
    let questionOptions = [5,8]
    
    var body: some View {
        NavigationView {
            VStack {
                Text("Pick the number of questions you want")
                    .font(.title2)
                Picker("Number of questions", selection: $selectedQuestions) {
                    ForEach(questionOptions, id: \.self) { number in
                        Text("\(number) questions")
                            .tag(number)
                    }
                }
                NavigationLink {
                    QuestionView(viewModel: viewModel)
                        .onAppear {
                            viewModel.startGame(numberOfQuestions: selectedQuestions)
                        }
                } label: {
                    Text("Start Game")
                }
            }
            .padding()
            .navigationTitle("Duel Trivia")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ContentView()
}
