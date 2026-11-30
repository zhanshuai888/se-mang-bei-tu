import SwiftUI

/// 背记速查页：1-25 号数字答案列表 + 26-38 号描线说明。
struct CheatSheetView: View {
    var body: some View {
        NavigationView {
            List {
                Section("数字答案（正常色觉）") {
                    ForEach(plates.filter { $0.isNumber }) { p in
                        HStack {
                            Text("第 \(p.id) 号")
                                .font(.system(size: 19))
                            Spacer()
                            Text(p.answer)
                                .font(.system(size: 22, weight: .bold))
                        }
                        .padding(.vertical, 4)
                    }
                }
                Section("26–38 号描线题（没有数字）") {
                    ForEach(plates.filter { !$0.isNumber }) { p in
                        HStack {
                            Text("第 \(p.id) 号")
                                .font(.system(size: 19))
                            Spacer()
                            Text(p.answer)
                                .font(.system(size: 18, weight: .semibold))
                        }
                        .padding(.vertical, 4)
                    }
                }
                Section("背记提示") {
                    Text("1 号 12　2 号 8　3 号 6　4 号 29　5 号 57　6 号 5　7 号 3　8 号 15　9 号 74")
                        .font(.system(size: 17))
                    Text("10 号 2　11 号 6　12 号 97　13 号 45　14 号 5　15 号 7　16 号 16　17 号 73")
                        .font(.system(size: 17))
                    Text("18–21 号：正常人看不到数字（色弱者会看到 5、2、45、73）")
                        .font(.system(size: 17))
                    Text("22 号 26　23 号 42　24 号 35　25 号 96")
                        .font(.system(size: 17))
                }
            }
            .navigationTitle("速查")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
