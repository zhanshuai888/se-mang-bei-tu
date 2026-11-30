import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            StudyView()
                .tabItem { Label("背图", systemImage: "book.fill") }
            QuizView()
                .tabItem { Label("测验", systemImage: "checkmark.circle.fill") }
            CheatSheetView()
                .tabItem { Label("速查", systemImage: "list.bullet") }
            AnimalView()
                .tabItem { Label("动物组", systemImage: "pawprint.fill") }
        }
    }
}
