# Modern ggplot2

An interactive [swirl](https://swirlstats.com/) course for learning modern
ggplot2 through short, cumulative exercises in the R console.

The course targets R 4.1 or newer, swirl 2.4.5 or newer, and ggplot2 4.x. It
follows the visualization sequence in Tom Verbeke's *Data and programming
skills* course while using current ggplot2 syntax and additional material from
the official ggplot2 and R for Data Science documentation.

## Installation from GitHub

Install `swirl` from CRAN if it is not already installed:

```r
install.packages("swirl")
```

Then install this course directly from GitHub:

```r
library(swirl)

# Store courses in a writable folder in your home directory.
course_dir <- file.path(path.expand("~"), "swirl_courses")
dir.create(course_dir, recursive = TRUE, showWarnings = FALSE)
options(swirl_courses_dir = course_dir)

install_course_github(
  github_username = "wilsybubs",
  course_name = "Modern_ggplot2",
  branch = "main"
)
```

The personal course directory avoids permission errors that can occur when
swirl is installed in a read-only system library, particularly under
`/Library/Frameworks/R.framework/` on macOS.

The course files, `MANIFEST`, and lesson directories are located directly at
the repository root, which is the layout expected by
`install_course_github()`.

Start the course:

```r
swirl()
```

When prompted, choose **Modern ggplot2** and then select a lesson.

swirl will offer to install any missing lesson dependencies. The extension
lessons use `ggrepel` and `patchwork`.

### Starting the course in a later R session

Set the same course directory before starting swirl:

```r
library(swirl)
options(swirl_courses_dir = file.path(path.expand("~"), "swirl_courses"))
swirl()
```

To make this setting permanent, add the following line to your user
`~/.Rprofile` file:

```r
options(swirl_courses_dir = file.path(path.expand("~"), "swirl_courses"))
```

### Updating an existing installation

Remove the old copy and install the current GitHub version:

```r
library(swirl)

course_dir <- file.path(path.expand("~"), "swirl_courses")
dir.create(course_dir, recursive = TRUE, showWarnings = FALSE)
options(swirl_courses_dir = course_dir)

uninstall_course("Modern_ggplot2")

install_course_github(
  github_username = "wilsybubs",
  course_name = "Modern_ggplot2",
  branch = "main"
)
```

## Lessons

1. Grammar and your first plot
2. Mappings and fixed settings
3. Scatterplots and smoothers
4. Distributions
5. Bars, statistics, and positions
6. Lines, areas, and reference marks
7. Grouping and facets
8. Coordinates and transformations
9. Scales
10. Colour and accessibility
11. Labels, guides, and annotations
12. Themes and branding
13. Exporting and combining plots
14. Debugging and capstone

## Alternative installation

If you received the packaged `Modern_ggplot2.swc` file, install it with:

```r
library(swirl)

course_dir <- file.path(path.expand("~"), "swirl_courses")
dir.create(course_dir, recursive = TRUE, showWarnings = FALSE)
options(swirl_courses_dir = course_dir)

install_course(swc_path = "/path/to/Modern_ggplot2.swc")
swirl()
```

To install a local clone of this repository:

```r
library(swirl)
install_course_directory("/path/to/Modern_ggplot2")
swirl()
```

## Contributing and development

Clone or fork the repository before making changes. Lesson order is defined by
`MANIFEST`. Each lesson follows the standard swirl structure with
`lesson.yaml`, `initLesson.R`, `customTests.R`, and `dependson.txt`.

The answer tests inspect resulting ggplot objects instead of accepting only one
exact spelling of valid R code. Before publishing changes, run
`swirlify::test_course()` and work through any changed exercises interactively.

## Data

The bundled Gapminder extract contains country, continent, year, life
expectancy, population, and GDP-per-capita observations. It is distributed
under CC0; see [SOURCES.md](SOURCES.md).

## License

Course code and lesson content are available under the
[MIT License](LICENSE). The bundled Gapminder data remains available under
CC0.
