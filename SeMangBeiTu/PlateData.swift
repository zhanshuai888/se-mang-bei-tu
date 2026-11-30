import Foundation

/// 一张石原测试图
struct Plate: Identifiable {
    let id: Int
    /// 图片文件名（不含扩展名），对应 Bundle 里的 ishihara-38-test-plates-N.png
    var imageName: String { "ishihara-38-test-plates-\(id)" }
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
