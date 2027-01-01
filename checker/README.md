# TJUThesis 格式检查器（Blood，A 级）

按《天津大学关于博士、硕士学位论文统一格式的规定（2021年修订202611更新扉页版）》
（原文见 `../docs/spec/`）编码的 A 级自动检查，用 Blood 的 `pdf` 包低层对象 API 实现。

## 运行

```sh
blood run -- ../preview/tjumain-master.pdf
blood test
```

有 FAIL 时退出码为 1。

## 检查项（A 级）

- 全部页面 A4 尺寸
- 字体清单：BaseFont、Subtype、是否嵌入、是否有 ToUnicode
- 书签结构顺序：参考文献→附录→发表论文和参加科研情况说明→致谢
- 必备部分存在性：独创性声明、摘要、目录、参考文献、附录、致谢
- 扉页字段：中图分类号、UDC、学校代码、密级、答辩委员会
- 学位名一致性（博士/硕士学位论文混出现即 FAIL）
- 页眉“天津大学…学位论文”出现页数
- 关键词个数估算（规范 3-7）
- 参考文献序号 [1]..[n] 连续性

## 已知限制（如实）

- `pdf` 包的 `extract_all_text` 不支持 Type0 字体与 ASCII85 流，文本提取为自实现：
  内容流解码（ASCII85+Flate）+ ToUnicode CMap 映射。
- 无 ToUnicode 的 CFF 字体（AdobeSongStd、Fandol、AdobeKaiti 等 xeTeX 常用字体）
  中文 CID 无法映射到 Unicode，文本类检查自动降级为 WARN，不假装查过。
  本仓库三份 preview 即属此类；haimingz 模板的 SimSun/KaiTi 有 ToUnicode，可全查。
- 页码序列、边距几何、字号行距属 B 级，未实现。
