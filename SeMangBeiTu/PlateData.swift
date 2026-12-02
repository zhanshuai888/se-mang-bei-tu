import Foundation
import SwiftUI

/// 从 App Bundle 里按文件名加载图片（散装 PNG 不在资产目录里，
/// SwiftUI 的 Image(名称) 读不到，必须走 Bundle 路径）。
func bundleUIImage(_ name: String) -> UIImage? {
    if let p = Bundle.main.path(forResource: name, ofType: "png") {
        return UIImage(contentsOfFile: p)
    }
    return UIImage(named: name)
}

final class PlateImageCache {
    static let shared = PlateImageCache()
    private var cache: [String: UIImage] = [:]
    func image(_ name: String) -> UIImage? {
        if let c = cache[name] { return c }
        let ui = bundleUIImage(name)
        if let ui { cache[name] = ui }
        return ui
    }
}

func bundleImage(_ name: String) -> Image {
    if let ui = PlateImageCache.shared.image(name) {
        return Image(uiImage: ui)
    }
    return Image(systemName: "photo")
}

/// 圆盘图 + 答案层叠加：上层原图随滑块淡出，底层「只剩答案」的图透出来。
struct RevealPlateView: View {
    let plateName: String
    let answerName: String
    /// 0 = 只看原图，1 = 只剩答案
    let reveal: Double

    var body: some View {
        GeometryReader { geo in
            let side = min(geo.size.width, 340)
            ZStack {
                Color.white
                bundleImage(answerName)
                    .resizable()
                    .scaledToFit()
                bundleImage(plateName)
                    .resizable()
                    .scaledToFit()
                    .opacity(1 - reveal)
            }
            .frame(width: side, height: side)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .shadow(radius: 4)
            .frame(maxWidth: .infinity)
        }
        .aspectRatio(1, contentMode: .fit)
        .frame(maxWidth: 340)
    }
}

/// 一张石原测试图
struct Plate: Identifiable {
    let id: Int
    /// 图片文件名（不含扩展名），对应 Bundle 里的 ishihara-38-test-plates-N.png
    var imageName: String { "ishihara-38-test-plates-\(id)" }
    /// 答案层图片（只剩答案的点，透明底），对应 answer-N.png
    var answerImageName: String { "answer-\(id)" }
    /// 正常色觉答案
    let answer: String
    /// 是否为数字题（1-25 号）。26-38 号为描线题，没有数字答案。
    let isNumber: Bool
    /// 红绿色弱 / 色盲看到的内容（供参考）
    let redGreen: String
}

let plates: [Plate] = [
    Plate(id: 1,  answer: "12", isNumber: true,  redGreen: "12"),
    Plate(id: 2,  answer: "8",  isNumber: true,  redGreen: "3"),
    Plate(id: 3,  answer: "6",  isNumber: true,  redGreen: "5"),
    Plate(id: 4,  answer: "29", isNumber: true,  redGreen: "70"),
    Plate(id: 5,  answer: "57", isNumber: true,  redGreen: "35"),
    Plate(id: 6,  answer: "5",  isNumber: true,  redGreen: "2"),
    Plate(id: 7,  answer: "3",  isNumber: true,  redGreen: "5"),
    Plate(id: 8,  answer: "15", isNumber: true,  redGreen: "17"),
    Plate(id: 9,  answer: "74", isNumber: true,  redGreen: "21"),
    Plate(id: 10, answer: "2",  isNumber: true,  redGreen: "看不到"),
    Plate(id: 11, answer: "6",  isNumber: true,  redGreen: "看不到"),
    Plate(id: 12, answer: "97", isNumber: true,  redGreen: "看不到"),
    Plate(id: 13, answer: "45", isNumber: true,  redGreen: "看不到"),
    Plate(id: 14, answer: "5",  isNumber: true,  redGreen: "看不到"),
    Plate(id: 15, answer: "7",  isNumber: true,  redGreen: "看不到"),
    Plate(id: 16, answer: "16", isNumber: true,  redGreen: "看不到"),
    Plate(id: 17, answer: "73", isNumber: true,  redGreen: "看不到"),
    Plate(id: 18, answer: "看不到", isNumber: true, redGreen: "5"),
    Plate(id: 19, answer: "看不到", isNumber: true, redGreen: "2"),
    Plate(id: 20, answer: "看不到", isNumber: true, redGreen: "45"),
    Plate(id: 21, answer: "看不到", isNumber: true, redGreen: "73"),
    Plate(id: 22, answer: "26", isNumber: true,  redGreen: "红色盲 6 / 绿色盲 2"),
    Plate(id: 23, answer: "42", isNumber: true,  redGreen: "红色盲 2 / 绿色盲 4"),
    Plate(id: 24, answer: "35", isNumber: true,  redGreen: "红色盲 5 / 绿色盲 3"),
    Plate(id: 25, answer: "96", isNumber: true,  redGreen: "红色盲 6 / 绿色盲 9"),
    Plate(id: 26, answer: "紫 + 红两条线", isNumber: false, redGreen: "只看到一条线"),
    Plate(id: 27, answer: "紫 + 红两条线", isNumber: false, redGreen: "只看到一条线"),
    Plate(id: 28, answer: "看不到线", isNumber: false, redGreen: "能描出一条线"),
    Plate(id: 29, answer: "看不到线", isNumber: false, redGreen: "能描出一条线"),
    Plate(id: 30, answer: "蓝绿色线", isNumber: false, redGreen: "看不到 / 描错"),
    Plate(id: 31, answer: "蓝绿色线", isNumber: false, redGreen: "看不到 / 描错"),
    Plate(id: 32, answer: "橙色线", isNumber: false, redGreen: "看不到 / 描错"),
    Plate(id: 33, answer: "橙色线", isNumber: false, redGreen: "看不到 / 描错"),
    Plate(id: 34, answer: "蓝绿 + 黄绿线", isNumber: false, redGreen: "只看到部分线"),
    Plate(id: 35, answer: "蓝绿 + 黄绿线", isNumber: false, redGreen: "只看到部分线"),
    Plate(id: 36, answer: "紫 + 橙线", isNumber: false, redGreen: "只看到部分线"),
    Plate(id: 37, answer: "紫 + 橙线", isNumber: false, redGreen: "只看到部分线"),
    Plate(id: 38, answer: "橙色线（对照）", isNumber: false, redGreen: "橙色线（对照）"),
]

/// 测验用的数字题（1-25 号）。18-21 号正确答案是“看不到”。
let quizPlates: [Plate] = plates.filter { $0.isNumber }

/// 判断测验输入是否正确。18-21 号接受“无 / 看不到 / 没有 / 空”。
func isQuizCorrect(plate: Plate, input: String) -> Bool {
    let t = input.trimmingCharacters(in: .whitespacesAndNewlines)
    if (18...21).contains(plate.id) {
        return ["无", "看不到", "没有", "空", "0", "没有数字"].contains(t)
    }
    return t == plate.answer
}

/// 一张动物组图
struct AnimalPlate: Identifiable {
    let id: Int
    let code: String
    let name: String
    var imageName: String { "animal-\(id)" }
    var answerImageName: String { "animal-answer-\(id)" }
}

let animals: [AnimalPlate] = [
    AnimalPlate(id: 1, code: "俞自萍 C1", name: "燕子"),
    AnimalPlate(id: 2, code: "俞自萍 C2", name: "蝴蝶"),
    AnimalPlate(id: 3, code: "俞自萍 C3", name: "鹅"),
    AnimalPlate(id: 4, code: "俞自萍 C4", name: "狗"),
    AnimalPlate(id: 5, code: "俞自萍 D1", name: "蜻蜓"),
    AnimalPlate(id: 6, code: "驾照常见", name: "羚羊"),
    AnimalPlate(id: 7, code: "驾照常见", name: "马"),
    AnimalPlate(id: 8, code: "驾照常见", name: "鹿"),
    AnimalPlate(id: 9, code: "驾照常见", name: "山羊"),
    AnimalPlate(id: 10, code: "驾照常见", name: "牛"),
]
