# 中国科学技术大学学术学位研究生学位论文中期报告 LaTeX 模板

从已填写的 `thesis_midterm_ustc` 抽取，保留原报告的封面、说明页、简况表、正文边框、章节层级、图表样式、成果页、工作计划、签名区和评审表。它是现有报告的独立可编辑模板，不代表学校最新官方发布版本。

原姓名、学号、导师、课题、摘要、实验结果、论文专利清单及研究图表均已替换为占位内容。学生类别和培养方式默认不勾选。包中不含原报告 PDF、历史备份或实验数据。

## 编译

使用 UTF-8 编码和 **XeLaTeX + Biber**。本机已使用 TeX Live 2024 验证。先解压整个目录，再在该目录运行 `build.bat`（Windows），或依次运行：

```sh
xelatex -interaction=nonstopmode -halt-on-error main.tex
biber main
xelatex -interaction=nonstopmode -halt-on-error main.tex
xelatex -interaction=nonstopmode -halt-on-error main.tex
```

也可运行 `latexmk -xelatex main.tex`。输出为 `main.pdf`，包内 `template-preview.pdf` 为占位模板的预览。

为保留原稿字形，使用 Times New Roman、Cambria Math、SimSun、SimHei、FangSong、KaiTi、Microsoft YaHei、STXingkai、STKaiti、DengXian、Segoe UI Symbol 字体。部分字体由 Windows/Office 提供；若缺少字体，请安装合法可用的字体或在 `format.tex` 字体配置区改为本机字体。Linux/macOS/Overleaf 需要相应调整，替换字体会影响版式。

主要宏包包括 ctex、fontspec、xeCJK、unicode-math、amsmath、geometry、TikZ、tcolorbox、biblatex 等；建议使用完整 TeX Live。GB/T 7714-2025 样式已随包附带，不需要原工作区。

## 填写位置

| 文件 | 用途 |
| --- | --- |
| `data/report-data.tex` | 个人信息、题目、摘要、关键词、勾选项、科研项目及评审意见 |
| `data/chapters/background.tex` | 背景、目标、动机、总体框架及完成进展 |
| `data/chapters/work-one.tex` | 研究一的五个小节 |
| `data/chapters/work-two.tex` | 研究二的五个小节 |
| `data/chapters/work-three.tex` | 研究三的五个小节 |
| `data/chapters/progress-plan.tex` | 各项研究待解决措施、成果与后续计划 |
| `data/references.bib` | 参考文献数据库 |
| `report-visuals.tex` | 通用表格组件与可编辑技术路线占位图 |
| `format.tex` | 字体、尺寸、边框、分页和文档装配 |

题目封面用 `\USTCMidtermSetThesisTitleLines{第一行}{第二行}` 手动分行；短题目第二行可留空，同时更新中英文题目字段。封面底部“二零二五年三月 制表”是原表版本日期，个人填表日期在数据文件中设置。

`\USTCMidtermSetStudentCategory{master}` 表示硕士，`doctor` 表示博士；`\USTCMidtermSetStudyMode{fulltime}` 表示全日制，`parttime` 表示非全日制。填空值时均不勾选。评审结论、成员及签名保留空白。

默认沿用三项研究结构，每项的 1—5 小节在各自文件内，第 6 小节由模板自动输出。若增减研究项或重排小节，需同步调整 `format.tex` 中的 `MRRenderDifficultyModel`。如只需自由正文，可将结构化背景和难点导语置空，改用 `\USTCMidtermSetOverallProgress{正文}`、`\USTCMidtermSetDifficultyAnalysis{正文}`。

## 图、表、公式和文献

已包含通用路线图、三线表、公式和一条参考文献示例，均用于说明用法，正式填写时请替换或删除。

插图放入 `figures/`，在正文内容内调用：

```tex
\MRInsertFigure[width=0.9\linewidth]{figures/example.png}{图片说明}{fig:example}
% 多页 PDF 可用 [width=0.9\linewidth,page=2]
如图~\ref{fig:example}所示。
```

表格调用为 `\MRReportTable{表题}{标签}{列格式}{表格内容}{表下注释}`，参见研究一的示例。公式使用 `equation` 环境和 `\label` / `\ref`。正文引用使用 `\cite{文献键}`，并将要输出的键写入 `\USTCMidtermSetProgressBibliographyKeys{键一,键二}`。不要只增加引用而遗漏该文献列表字段。

## 版式注意

封面字段、摘要、关键词及评审意见使用固定尺寸，超过容量时会报错，应压缩文字或合理调整版式。正文支持跨页及浮动图表；成果与计划独立起页，沿用当前报告格式。成果清单建议控制在一页：原版对超长成果框的边框与页码存在待核对的分页问题，填写长内容后应逐页检查。全文页数会随内容变化。

特殊字符使用 LaTeX 转义，例如 `\%`、`\_`、`\&`、`\#`。不要删除字段参数的花括号。正式使用前请搜索“待填写”“占位”“示例”，并检查所有图表、引用、签名位置及页码。

## 许可

保留原模板的 MIT `LICENSE`。随附参考文献样式使用 LPPL 1.3c 或后续版本，来源与版本见 `vendor/biblatex-gb7714-2025/README.md`。字体不随包分发。
