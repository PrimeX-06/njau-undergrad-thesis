# 南京农业大学本科生毕业论文（设计）· 自然科学

本项目为非官方 LaTeX 模板，论文提交要求以学校及所在学院的最新通知为准。

本 LaTeX 模板供南京农业大学农、理、工科本科生撰写和排版毕业论文（设计）使用，对应学校 2021 年版《本科生毕业论文参考模板（自然科学）》。模板提供封面、声明、中英文摘要、正文和参考文献的版式，可直接从附带的示例论文开始写作。

## 开始写作

下载完整项目，可先打开 [`main.pdf`](main.pdf) 预览。写作时编辑 `main.tex`，参考文献填在 `references.bib`。编译需要含 `ctex` 和 `gbt7714` 的 TeX Live，以及宋体、黑体、楷体和 Times New Roman。

```sh
latexmk -xelatex main.tex
```

也可依次执行 `xelatex main`、`bibtex main`、`xelatex main`、`xelatex main`。编辑器请选择 **XeLaTeX**。正式打印使用 A4、实际大小（100%）。

在 `\njausetup` 填写中英文题目、学号、学院等信息，日期写作 `2027-06-01`。封面题目可自动折为两行。如需指定折行位置，可另设 `cover-title={第一行\\第二行}`，摘要页仍使用 `title`。封面和两项声明均由文档类直接排版，签名处留白供手签。

**英文摘要标题须指定字号**：学校提供的参考模板和撰写规范中对英文摘要标题的字号要求矛盾，参考模板使用三号，写 `\begin{enabstract}[3]`；而撰写规范要求四号，写 `\begin{enabstract}[4]`。中英文关键词都用 `\keywords{...}` 填写，多项之间用半角逗号分隔。

## 常用命令

- `\chapter`、`\section`、`\subsection`：按“第二章 → 2.1 → 2.1.1”编号并生成目录；用 `\label`、`\ref`、`\eqref` 交叉引用。
- 解释正文中的词语时，在词语后使用 `\footnote{说明文字}` 添加脚注；脚注会自动编号，排在当页页脚。
- `\bicaption{中文题名}{English title}\label{...}`：表题放在表格上方，图题放在图的下方；中英文共用一个编号。`\tablehead{...}` 设置中文表头，在 `tabular` 前加 `\smalltabletext` 可选小五号表中文字。
- `\cite{...}` 与 `\bibliography{references}`：默认使用顺序编码制；类选项 `authoryear` 切换著者–出版年制，重新运行完整编译。
- `\begin{appendix}{标题} ... \end{appendix}` 排印附录并写入目录。`achievements` 为可选的学术成果目录，`acknowledgements` 为致谢。
