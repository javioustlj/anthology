# Anthology LaTeX Template

这是一套用于摘抄成册的 LaTeX 模板，适合诗、词、名言警句、散文片段和中英对照内容。默认使用 A4 纸张，面向电子 PDF 和常规打印。

## Build

需要 XeLaTeX：

```bash
make
```

或者直接运行：

```bash
latexmk
```

生成文件在 `build/main.pdf`。

## Structure

- `main.tex`: 全书入口，负责组织前言、目录、正文和后记。
- `.latexmkrc`: XeLaTeX 编译规则和 `build/` 输出目录。
- `Makefile`: 极简构建入口，调用 `latexmk`。
- `config/metadata.tex`: 书名、作者、题记等元信息。
- `config/fonts.tex`: 中英文字体与回退字体。
- `styles/anthology.sty`: 页面、标题、页眉和条目环境。
- `content/`: 摘抄内容，中文和英文按题材拆分成独立卷。

## Entry Types

古诗、词、现代诗、歌词：

```tex
\begin{poempiece}[李白]{静夜思}[唐]
床前明月光，疑是地上霜。
举头望明月，低头思故乡。
\end{poempiece}
\entrysource{《全唐诗》}
\entrynote{自己的札记。}
\entrytags{月光 / 故乡 / 唐诗}
```

古诗、现代诗和歌词可使用 `poempiece`；词使用 `cipiece`。

词：

```tex
\begin{cipiece}[苏轼]{水调歌头}[明月几时有][宋]
\cistanza{上阕}
明月几时有？把酒问青天。
不知天上宫阙，今夕是何年。
\cistanza{下阕}
转朱阁，低绮户，照无眠。
\end{cipiece}
\entrysource{苏轼《水调歌头·明月几时有》}
```

名言：

```tex
\begin{quotepiece}[孔子]{知之为知之}[《论语·为政》]
知之为知之，不知为不知，是知也。
\end{quotepiece}
```

散文：

```tex
\begin{prosepiece}[王勃]{滕王阁序}[节选]
落霞与孤鹜齐飞，秋水共长天一色。
\end{prosepiece}
```

中英对照：

```tex
\begin{parallelpiece}[William Shakespeare / 自译]{Hamlet}
To be, or not to be: that is the question.
\switchcolumn
生存，还是毁灭：这是一个问题。
\end{parallelpiece}
```

## Notes

- 建议每条摘抄都写清出处，方便以后校订。
- 正文默认有七卷：中文诗词、英文诗词、中文散文、英文散文、中文名言警句、英文名言警句、中英对照；其中中文散文分为文言散文和白话散文。
- 卷标题和节标题保持左对齐；诗词题目和散文标题居中，名言和中英对照条目标题左对齐。
- 诗词和散文条目标题会作为 subsection 级目录项写入 PDF，方便在目录和书签中索引具体篇目。
- 诗词正文使用“文本块居中、块内左对齐”的排法；词可用 `\cistanza{上阕}`、`\cistanza{下阕}` 在源码中标记分阕，版面只保留分段留白。
- A4 版式默认使用四号正文，页边距和诗词行宽按打印阅读调整。
- 字体默认优先使用 `Source Han Serif SC Medium` 作为中文主字体，`LXGW WenKai` 作为中文诗词字体，`Source Serif 4` 作为英文主字体；缺失时会回退到系统可用字体。
- 若要添加新卷，在 `content/` 新建 `.tex` 文件，并在 `main.tex` 中 `\input{...}`。
- 如果本机缺字体，可以在 `config/fonts.tex` 中替换为自己喜欢的中英文字体。
