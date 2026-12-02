import SwiftUI

/// 动物组：俞自萍动物组 + 考驾照常见动物图，与背图同一套滑块显现方式。
struct AnimalView: View {
    @State private var index = 0
    @State private var reveal: Double = 0

    private var animal: AnimalPlate { animals[index] }

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 18) {
                    Text("第 \(animal.id) 张 / 共 \(animals.count) 张 · \(animal.code)")
                        .font(.system(size: 20, weight: .semibold))
                        .padding(.top, 8)

                    RevealPlateView(plateName: animal.imageName,
                                    answerName: animal.answerImageName,
                                    reveal: reveal)

                    VStack(spacing: 6) {
                        Text(animal.name)
                            .font(.system(size: 44, weight: .bold))
                            .opacity(reveal)
                        Text("这张图里的动物")
                            .font(.system(size: 16))
                            .foregroundColor(.secondary)
                            .opacity(reveal)
                    }
                    .frame(minHeight: 100)

                    VStack(spacing: 8) {
                        HStack {
                            Text("透明")
                                .font(.system(size: 16))
                            Slider(value: $reveal, in: 0...1)
                            Text("显示")
                                .font(.system(size: 16))
                        }
                        Text("左右滑动，原图慢慢淡出、动物的轮廓透出来，先自己认，再滑满对答案")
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
                    }

                    HStack(spacing: 12) {
                        Button("上一张") {
                            index = (index - 1 + animals.count) % animals.count
                            reveal = 0
                        }
                        .buttonStyle(.bordered)
                        .font(.system(size: 18, weight: .semibold))
                        Button("随机") {
                            var next = Int.random(in: 0..<animals.count)
                            while next == index { next = Int.random(in: 0..<animals.count) }
                            index = next
                            reveal = 0
                        }
                        .buttonStyle(.borderedProminent)
                        .font(.system(size: 18, weight: .semibold))
                        Button("下一张") {
                            index = (index + 1) % animals.count
                            reveal = 0
                        }
                        .buttonStyle(.bordered)
                        .font(.system(size: 18, weight: .semibold))
                    }

                    Text("动物图没有石原 38 版那样全球统一的版本，不同地方、不同版本用的动物不一样。国内体检和考驾照用的是俞自萍色盲检查图，认准 C 组这五个：燕子、蝴蝶、鹅、狗、蜻蜓。")
                        .font(.system(size: 15))
                        .foregroundColor(.secondary)
                        .padding(.horizontal, 8)
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 36)
            }
            .navigationTitle("动物组")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
