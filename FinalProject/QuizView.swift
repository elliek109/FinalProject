//
//  QuizView.swift
//  FinalProject
//
//  Created by Student on 12/16/25.
//

import SwiftUI


class QuizView: ObservableObject {
    @Published var questions: [Question] = [
        Question(text: "What was the most downloaded app of the 2010s?", answers: ["Instagram", "Snapchat", "Facebook"], correctAnswer: "Facebook"),
        Question(text: "What programming language is named after a type of Indonesian coffee?", answers: ["Java", "Python", "C++"],
                correctAnswer: "Java"),
        Question(text: "What does GUI stand for?", answers: ["Ghost Union Idea", "Going Under Identification", "Graphic User Interface"], correctAnswer: "Graphic User Interface"),
        Question(text: "What is the name for a computer virus which replicates itself and uses up all a computer's processing space?", answers: ["Spider", "Worm", "Bug"], correctAnswer: "Worm"),
        Question(text: "What was Google's fourth retired attempt at launching a social media platform?", answers: ["Google+", "Google AI", "Google Gallery"], correctAnswer: "Google+"),
        Question(text: "As of 2019, what company was the source of the largest-known data breach in history?", answers: ["Amazon", "Yahoo", "Google"], correctAnswer: "Yahoo"),
        Question(text: "One gigabyte is equal to how many megabytes?", answers: ["100", "1000", "10000"], correctAnswer: "1000"),
        Question(text: "What popular operating system, launched in 1991, also has its own mascot, Tux the penguin?", answers: ["Windows", "macOS", "Linux"], correctAnswer: "Linux"),
        Question(text: "That connects: in an August 2021 blog post, CEO Ryan Roslansky approved permanent remote work for employees of what business oriented social network company?", answers: ["Indeed", "LinkedIn", "ZipRecruiter"], correctAnswer: "LinkedIn"),
        Question(text: "What delicious computer term did web browser programmer Lou Montulli coin to refer to information that is sent from the browser to the web server?", answers: ["Cookie", "Muffin", "Cake"], correctAnswer: "Cookie")
    ]
    
    @Published var currentQuestionIndex = 0
    @Published var playerHP = 100
    @Published var bossHP = 100
    @Published var gameEnded = false
    @Published var questionsToPlay = 5
    
    var currentQuestion: Question {
        questions[min(currentQuestionIndex, questions.count - 1)]
    }
    func startGame(numberOfQuestions: Int) {
        questions.shuffle()
        questionsToPlay = numberOfQuestions
        currentQuestionIndex = 0
        playerHP = 100
        bossHP = 100
        gameEnded = false
    }
    
    func checkAnswer(_ selectedAnswer: String) {
        if selectedAnswer == currentQuestion.correctAnswer {
            bossHP -= 20
        }
        if selectedAnswer != currentQuestion.correctAnswer {
            playerHP -= 20
        }
        playerHP = max(playerHP, 0)
        bossHP = max(bossHP, 0)
        
        if playerHP == 0 || bossHP == 0 {
            gameEnded = true
            return
        }
        
        if currentQuestionIndex < questionsToPlay - 1 {
            currentQuestionIndex += 1
        } else {
            gameEnded = true
        }
    }
    
    func playAgain() {
        currentQuestionIndex = 0
        playerHP = 100
        bossHP = 100
        gameEnded = false
        questions.shuffle()
    }
    
    var gameResultsText: String {
        if playerHP == 0 {
            return "You Died! Try again later"
        }
        else if bossHP == 0 {
            return "You defeated the boss!"
        } else {
            return "Out of questions!"
        }
    }
}


