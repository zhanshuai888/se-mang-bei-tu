import SwiftUI

/// 背图模式：一次一张图，先自己想答案，再拖滑块让原图淡出、
/// 只剩答案的点透出来对答案（与网页版同一套显现方式）。
struct StudyView: View {
    @State private var index = 0
    /// 显现程度：0 = 只看原图，1 = 只剩答案的点。滑块左右滑动调节。
    @State private var reveal: Double = 0
    @State private var showRedGreen = false

    private var plate: Plate { plates[index] }

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 18) {
                    Text("第 \(plate.id) 号 / 共 38 张")
                        .font(.system(size: 20, weight: .semibold))
                        .padding(.top, 8)

                    RevealPlateView(plateName: plate.imageName,
                                    answerName: plate.answerImageName,
                                    reveal: reveal)

                    // 答案文字：随滑块一起淡入
                    VStack(spacing: 6) {
                        Text(plate.answer)
                            .font(.system(size: 44, weight: .bold))
                            .opacity(reveal)
                        Text("正常色觉答案")
                            .font(.system(size: 16))
                            .foregroundColor(.secondary)
                            .opacity(reveal)
                        if showRedGreen {
                            Text("红绿色弱 / 色盲看到：\(plate.redGreen)")
                                .font(.system(size: 16))
                                .foregroundColor(.secondary)
                                .opacity(reveal)
                        }
                    }
                    .frame(minHeight: 110)

                    // 滑块：左 = 原图，右 = 只剩答案
                    VStack(spacing: 8) {
                        HStack {
                            Text("透明")
                                .font(.system(size: 16))
                            Slider(value: $reveal, in: 0...1)
                            Text("显示")
                                .font(.system(size: 16))
                        }
                        Text("左右滑动，原图慢慢淡出、答案的点透出来，先偷看一点提示，再滑满对答案")
                            .font(.system(size: 14))
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.horizontal, 20)

                    HStack(spacing: 12) {
                        Button("显示答案") { withAnimation { reveal = 1 } }
                            .buttonStyle(.borderedProminent)
                            .font(.system(size: 18, weight: .semibold))
                        Button("隐藏答案") { withAnimation { reveal = 0 } }
                            .buttonStyle(.bordered)
                            .font(.system(size: 18, weight: .semibold))
                        Button(showRedGreen ? "隐藏色弱对照" : "色弱对照") {
                            showRedGreen.toggle()
                            if showRedGreen { withAnimation { reveal = 1 } }
                        }
                        .buttonStyle(.bordered)
                        .font(.system(size: 18, weight: .semibold))
                    }

                    HStack(spacing: 12) {
                        Button("上一张") {
                            index = (index - 1 + plates.count) % plates.count
                            reveal = 0
                        }
                        .buttonStyle(.bordered)
                        .font(.system(size: 18, weight: .semibold))
                        Button("随机") {
                            var next = Int.random(in: 0..<plates.count)
                            while next == index { next = Int.random(in: 0..<plates.count) }
                            index = next
                            reveal = 0
                        }
                        .buttonStyle(.borderedProminent)
                        .font(.system(size: 18, weight: .semibold))
                        Button("下一张") {
                            index = (index + 1) % plates.count
                            reveal = 0
                        }
                        .buttonStyle(.bordered)
                        .font(.system(size: 18, weight: .semibold))
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 36)
            }
            .navigationTitle("背图")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
