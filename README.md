# 色弱背图

离线 iOS 应用，帮你背记色盲色弱测试图（石原氏 38 版）的答案。

## 功能

- **背图**：一次一张图，先自己想答案，再用透明度滑块慢慢把答案显出来对答案。滑块滑到最左答案完全透明看不见，滑到最右完全显示，中间半透明，用来偷看提示。支持上一张、下一张、随机跳题。
- **测验**：随机出图，输入看到的数字，提交后判对错并计分。
- **速查**：1–25 号数字答案列表 + 26–38 号描线题说明。
- **动物组**：俞自萍色盲检查图动物组（燕子、蝴蝶、鹅、狗、蜻蜓）+ 考驾照常见动物图。

## 构建

本仓库由 GitHub Actions 自动编译（macOS runner + Xcode，不签名）。

- 推送到 `main` 分支或手动触发 Actions，即可产出未签名 IPA。
- 产物：`SeMangBeiTu-unsigned.ipa`（Actions Artifacts 里下载）。
- 未签名 IPA 需自行用 AltStore / TrollStore / SideStore 等工具签名后安装到 iPhone。

## 技术

- SwiftUI，iOS 16.0+，Bundle ID `com.muse.se-mang-bei-tu`。
- 38 张石原测试图已包含在 App 资源里，完全离线使用。
- 图版图片源自 Martin Krzywinski 拍摄并校色的 38 版高清图（mk.bcgsc.ca），仅供个人学习自测，不能代替医院和体检机构的正式检查。
