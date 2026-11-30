import SwiftUI

/// 动物组答案页：俞自萍动物组 + 考驾照常见动物图。
struct AnimalView: View {
    var body: some View {
        NavigationView {
            List {
                Section("俞自萍色盲检查图 · 动物组（C 组）") {
                    animalRow(name: "C1", answer: "燕子")
                    animalRow(name: "C2", answer: "蝴蝶")
                    animalRow(name: "C3", answer: "鹅")
                    animalRow(name: "C4", answer: "狗")
                    animalRow(name: "D1", answer: "蜻蜓")
                }
                Section("同本其他组（参考）") {
                    Text("A 组数字：A1 17、A2 628、A3 4、A4 7")
                        .font(.system(size: 18))
                    Text("B 组图形：B1 圆形、B2 五角星、B3 6、B4 三角")
                        .font(.system(size: 18))
                }
                Section("考驾照体检常见的动物图") {
                    ForEach(["羚羊", "马", "鹿", "山羊", "牛"], id: \.self) { name in
                        Text(name)
                            .font(.system(size: 20, weight: .semibold))
                            .padding(.vertical, 4)
                    }
                }
                Section("说明") {
                    Text("动物图没有石原 38 版那样全球统一的版本，不同地方、不同版本用的动物不一样。国内体检和考驾照用的是俞自萍色盲检查图，认准上面 C 组这五个：燕子、蝴蝶、鹅、狗、蜻蜓。")
                        .font(.system(size: 17))
                }
            }
            .navigationTitle("动物组")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func animalRow(name: String, answer: String) -> some View {
        HStack {
            Text(name)
                .font(.system(size: 19))
            Spacer()
            Text(answer)
                .font(.system(size: 22, weight: .bold))
        }
        .padding(.vertical, 4)
    }
}
