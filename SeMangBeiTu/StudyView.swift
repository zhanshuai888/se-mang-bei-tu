import SwiftUI

/// 背图模式：一次一张图，先自己想答案，再用透明度滑块慢慢把答案显出来对答案。
struct StudyView: View {
    @State private var index = 0
    /// 答案透明度：0 = 完全透明看不见，1 = 完全显示。滑块左右滑动调节。
    @State private var answerOpacity: Double = 0
    @State private var showRedGreen = false

    private var plate: Plate { plates[index] }

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 18) {
                    Text("第 \(plate.id) 号 / 共 38 张")
                        .font(.system(size: 20, weight: .semibold))
                        .padding(.top, 8)

                    Image(plate.imageName)
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: 340, maxHeight: 340)
                        .background(Color.white)
                        .cornerRadius(12)
                        .shadow(radius: 4)

                    // 答案区：透明度由滑块控制
                    VStack(spacing: 6) {
                        Text(plate.answer)
                            .font(.system(size: 44, weight: .bold))
                            .opacity(answerOpacity)
                        Text("正常色觉答案")
                            .font(.system(size: 16))
                            .foregroundColor(.secondary)
                            .opacity(answerOpacity)
                        if showRedGreen {
                            Text("红绿色弱 / 色盲看到：\(plate.redGreen)")
                                .font(.system(size: 16))
                                .foregroundColor(.secondary)
                                .opacity(answerOpacity)
                        }
                    }
                    .frame(minHeight: 110)

                    // 透明度滑块：左 = 透明（看不见），右 = 完全显示
                    VStack(spacing: 8) {
                        HStack {
                            Text("透明")
                                .font(.system(size: 16))
                            Slider(value: $answerOpacity, in: 0...1)
                            Text("显示")
                                .font(.system(size: 16))
                        }
                        Text("左右滑动，调节答案透明度，先偷看一点提示，再滑出来对答案")
                            .font(.system(size: 14))
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.horizontal, 20)

                    HStack(spacing: 12) {
                        Button("显示答案") { withAnimation { answerOpacity = 1 } }
                            .buttonStyle(.borderedProminent)
                            .font(.system(size: 18, weight: .semibold))
                        Button("隐藏答案") { withAnimation { answerOpacity = 0 } }
                            .buttonStyle(.bordered)
                            .font(.system(size: 18, weight: .semibold))
                        Button(showRedGreen ? "隐藏色弱对照" : "色弱对照") {
                            showRedGreen.toggle()
                            if showRedGreen { withAnimation { answerOpacity = 1 } }
                        }
                        .buttonStyle(.bordered)
                        .font(.system(size: 18, weight: .semibold))
                    }

                    HStack(spacing: 12) {
                        Button("上一张") {
                            index = (index - 1 + plates.count) % plates.count
                            answerOpacity = 0
                        }
                        .buttonStyle(.bordered)
                        .font(.system(size: 18, weight: .semibold))
                        .disabled(false)
                        Button("随机") {
                            var next = Int.random(in: 0..<plates.count)
                            while next == index { next = Int.random(in: 0..<plates.count) }
                            index = next
                            answerOpacity = 0
                        }
                        .buttonStyle(.borderedProminent)
                        .font(.system(size: 18, weight: .semibold))
                        Button("下一张") {
                            index = (index + 1) % plates.count
                            answerOpacity = 0
                        }
                        .buttonStyle(.bordered)
                        .font(.system(size: 18, weight: .semibold))
                    }
                    .padding(.bottom, 20)
                }
                .padding(.horizontal, 16)
            }
            .navigationTitle("背图")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
