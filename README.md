# :triangular_ruler: tongji-visual

同济大学视觉形象标识合集 (非官方制作)，提供校徽 / 校名的矢量图，以便于组织下模板仓库的编译。

点击[此处](https://www.tongji.edu.cn/xxgk1/xxbs1.htm)查看同济大学官方网站的标识说明。

## 使用方法

`pdf/` 与 `svg/` 中是可直接使用的矢量图，由 `eps/` 中的文件生成，页面紧贴图形边缘、不留白边。在 LaTeX 中插入：

```latex
\includegraphics[height=1cm]{path/to/tongji-logo-blue.pdf}
```

网页、幻灯片等可使用 `svg/` 中的同名文件。

## 包含内容

* 同济大学校名 (tongji-name)
* 同济大学校徽 (tongji-logo)
  * 蓝色版 (tongji-logo-blue)
  * 紫色版 (tongji-logo-purple)
  * 黑色版 (tongji-logo-black)：用于黑白印刷，同济大学研究生院 2025 年 10 月发布的学位论文封面示例中的校徽即为黑色

每个标识都有四种格式：

| 目录 | 格式 |
| --- | --- |
| `eps/` | EPS 源文件 |
| `ps/` | PostScript 文件，图形与 `eps/` 中的同名文件相同 |
| `pdf/` | PDF，由 `eps/` 生成 |
| `svg/` | SVG，由 `pdf/` 生成 |

## 重新生成 pdf / svg

`scripts/build.sh` 将 `eps/` 中的每个文件转换为 `pdf/` 与 `svg/` 中的同名文件，需要 Ghostscript 与 poppler（`pdftocairo`）。仓库中的文件由 Ubuntu 24.04（amd64）的这两个工具生成；修改或新增 EPS 文件后，在仓库根目录用 Docker 在同一环境中重新生成，并一同提交：

```sh
docker run --rm --platform linux/amd64 -v "$PWD":/work -w /work ubuntu:24.04 \
  sh -c 'apt-get update && apt-get install -y --no-install-recommends ghostscript poppler-utils && scripts/build.sh'
```

其他版本的工具生成的图形相同，但文件内容不同。CI 在每个 Pull Request 中重新生成这些文件，与提交的文件不一致时失败。

## 免责 & 声明

本素材库中所有图案、标识、文字及其组合的版权均归同济大学（或实际所有人）所有。

制作本素材库的目的仅仅是对一些合法的使用提供便利，素材库的作者及存储和下载服务提供者对使用本素材库所产生的后果不承担任何直接或间接责任。任何在本素材库的基础上进行的衍生、创作或其他任何行为所可能直接或间接引发的法律纠纷均由行为人承担相应法律责任，包括但不限于滥用学校标志、未经授权的商业使用以及恶意篡改等。

具体而言，本素材库中的 ps / eps 文件及由其生成的 pdf / svg 文件均为非官方组织出于为毕业设计论文、答辩幻灯片、推荐信等 LaTeX 模版的编写提供便利而制作。素材库内素材禁止擅自商用，且禁止未经允许的使用、分发、传播，仅用于项目所有人的存储。素材库中素材仅为提供个人学习、研究或欣赏方面的便利。素材库中素材均为软件辅助生成，仅用于组织下其他模板的编译。

由于本素材库由非官方组织制作，同步较为缓慢，难免与官方网站上的说明存在出入。若出现较大差别或本素材库违背了官方网站的说明，请通过 “[Issues](https://github.com/TJ-CSCCG/tongji-visual/issues)” 告知。

素材库中素材若存在侵权行为，联系确认后将立即删除。

## 致谢

* 感谢 [ustctug/ustclogo](https://github.com/ustctug/ustclogo) 提供了 “免责声明” 的写作指导。
