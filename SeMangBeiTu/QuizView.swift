import SwiftUI

/// 测验模式：随机出图，输入看到的数字，判对错并计分。
struct QuizView: View {
    @State private var order: [Plate] = quizPlates.shuffled()
    @State private var pos = 0
    @State private var input = ""
    @State private var correct = 0
    @State private var answered = 0
    @State private var result: String? = nil
    @State private var finished = false
    @FocusState private var inputFocused: Bool

    private var plate: Plate { order[pos] }

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 18) {
                    if finished {
                        Text("测验完成")
                            .font(.system(size: 26, weight: .bold))
                            .padding(.top, 20)
                        Text("答对 \(correct) / \(answered) 题")
                            .font(.system(size: 44, weight: .bold))
                        Text(scoreComment)
                            .font(.system(size: 18))
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 24)
                        Button("再测一次") { restart() }
                            .buttonStyle(.borderedProminent)
                            .font(.system(size: 20, weight: .semibold))
                            .padding(.top, 10)
                    } else {
                        Text("第 \(pos + 1) / \(order.count) 题　已答对 \(correct) 题")
                            .font(.system(size: 18, weight: .semibold))
                            .padding(.top, 8)

                        bundleImage(plate.imageName)
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: 340, maxHeight: 340)
                            .background(Color.white)
                            .cornerRadius(12)
                            .shadow(radius: 4)

                        Text("你看到的数字是？")
                            .font(.system(size: 20, weight: .semibold))
                        Text("（18–21 号正常人看不到数字，填“无”）")
                            .font(.system(size: 14))
                            .foregroundColor(.secondary)

                        TextField("输入数字", text: $input)
                            .keyboardType(.numberPad)
                            .font(.system(size: 28, weight: .bold))
                            .multilineTextAlignment(.center)
                            .textFieldStyle(.roundedBorder)
                            .frame(maxWidth: 220)
                            .focused($inputFocused)

                        if let result {
                            Text(result)
                                .font(.system(size: 22, weight: .bold))
                                .foregroundColor(result.hasPrefix("答对") ? .green : .red)
                        }

                        HStack(spacing: 12) {
                            Button("提交") { submit() }
                                .buttonStyle(.borderedProminent)
                                .font(.system(size: 20, weight: .semibold))
                                .disabled(input.trimmingCharacters(in: .whitespaces).isEmpty || result != nil)
                            Button("下一题") { next() }
                                .buttonStyle(.bordered)
                                .font(.system(size: 20, weight: .semibold))
                                .disabled(result == nil)
                            Button("结束测验") { finished = true }
                                .buttonStyle(.bordered)
                                .font(.system(size: 20, weight: .semibold))
                        }
                        .padding(.bottom, 20)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 36)
            }
            .navigationTitle("测验")
            .navigationBarTitleDisplayMode(.inline)
            .onAppear { inputFocused = true }
        }
    }

    private var scoreComment: String {
        guard answered > 0 else { return "" }
        let rate = Double(correct) / Double(answered)
        if rate >= 0.85 { return "很好，基本都记住了，继续保持。" }
        if rate >= 0.6 { return "还不错，错的那几张去背图模式再过一遍。" }
        return "还要多背几遍，先去背图模式把答案过一遍再来测。"
    }

    private func submit() {
        let ok = isQuizCorrect(plate: plate, input: input)
        answered += 1
        if ok { correct += 1 }
        result = ok ? "答对了！" : "答错了，正确答案是：\(plate.answer)"
        inputFocused = false
    }

    private func next() {
        if pos + 1 >= order.count {
            finished = true
        } else {
            pos += 1
            input = ""
            result = nil
            inputFocused = true
        }
    }

    private func restart() {
        order = quizPlates.shuffled()
        pos = 0
        input = ""
        correct = 0
        answered = 0
        result = nil
        finished = false
        inputFocused = true
    }
}
