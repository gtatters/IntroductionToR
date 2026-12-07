# =========================================================
# Shiny App: Introduction to R
# Rebuilt from an older learnr tutorial so it can be exported
# with Shinylive and hosted on GitHub Pages.
# Requires: shiny only (base R, no other packages)
#
# Safari note: quiz and exercise cards are written out one by
# one in the UI (no lapply), and answer choices are plain text.
# Building them with lapply() and HTML choices crashed Safari.
# =========================================================

library(shiny)

# Packages attached when the app starts. Anything a code box loads
# with library() is detached again before the next run, so every
# box starts fresh.
base_search <- search()


# ---------------------------------------------------------
# Example data (also loaded into every code box)
# ---------------------------------------------------------
string_array  <- c("red", "blue", "green")
number_array  <- c(1, 2, 3)
number_array2 <- seq(10, 20, length.out = 3)
our_data      <- data.frame(colour = string_array, number = number_array2)

# A fresh workspace for each run of a code box, preloaded with
# the example data (like the setup chunk in the old tutorial)
make_workspace <- function() {
  ws <- new.env(parent = globalenv())
  ws$string_array  <- string_array
  ws$number_array  <- number_array
  ws$number_array2 <- number_array2
  ws$our_data      <- our_data
  ws$string_factor <- as.factor(string_array)
  ws$a <- 4
  ws$c <- "hello"
  ws
}

# Blank image shown before a code box has made a plot
blank_png <- tempfile(fileext = ".png")
png(blank_png, width = 10, height = 10, bg = "transparent")
par(mar = c(0, 0, 0, 0))
plot.new()
invisible(dev.off())

# Swap "smart" quotes (typed by iPads and phones) for straight quotes
fix_quotes <- function(x) {
  x <- gsub("[\u2018\u2019]", "'", x)
  gsub("[\u201C\u201D]", "\"", x)
}


# ---------------------------------------------------------
# Code exercises
# Each: id, code (starting code), solution, hint (optional)
# ---------------------------------------------------------
exercises <- list(
  ex_calc = list(id = "ex_calc",
                 code = "2 + 2\n10 / 4\n3 * (2 + 5)"),
  ex_func = list(id = "ex_func",
                 code = "sqrt(16)                    # square root\nround(3.14159, digits = 2)  # round to 2 decimal places\nmean(c(4, 8, 15))           # average of three numbers"),
  ex_nolib = list(id = "ex_nolib",
                  code = "toTitleCase(\"statistics for biologists\")"),
  ex_lib = list(id = "ex_lib",
                code = "library(tools)\ntoTitleCase(\"statistics for biologists\")"),
  ex1 = list(id = "ex1", code = "a  2+2\na",
             solution = "a <- 2+2\na"),
  ex2 = list(id = "ex2", code = "b <- 10\na + b"),
  ex3 = list(id = "ex3", code = "c <- \"hello\"\nc"),
  ex4 = list(id = "ex4", code = "c + a"),
  ex5 = list(id = "ex5",
             code = "string_array <- c(\"red\", \"blue\", \"green\")\nstring_array\nclass(string_array)"),
  ex6 = list(id = "ex6",
             code = "number_array <- c(1, 2, 3)\nnumber_array\nclass(number_array)"),
  ex7 = list(id = "ex7",
             code = "class(c(\"red\", 1, \"green\", 4)) # mixing strings and numbers will default to character"),
  ex8 = list(id = "ex8", code = "number_array",
             solution = "number_array * 2"),
  ex_seq = list(id = "ex_seq", code = "number_array2 <- seq()\nnumber_array2",
                hint = "Inside seq() you need the minimum, the maximum, and length.out = (how many numbers you want).",
                solution = "number_array2 <- seq(10, 20, length.out = 3)\nnumber_array2"),
  ex_add = list(id = "ex_add", code = "number_array * number_array",
                solution = "number_array + number_array2"),
  ex_frame = list(id = "ex_frame",
                  code = "our_data <- data.frame(colo = string_array, numbr = number_array2)\nour_data\nnames(our_data) # original headers"),
  ex_rename = list(id = "ex_rename",
                   code = "our_data <- data.frame(colo = string_array, numbr = number_array2)\nnames(our_dat)a <- c(\"colour\", \"number\") # give new names\nnames(our_data) # updated headers",
                   solution = "our_data <- data.frame(colo = string_array, numbr = number_array2)\nnames(our_data) <- c(\"colour\", \"number\") # give new names\nnames(our_data) # updated headers"),
  ex_var = list(id = "ex_var", code = "our_data$number"),
  ex_var2 = list(id = "ex_var2", code = "our_data-number * 2",
                 hint = "Use $ to pick out the column, and check the number you multiply by.",
                 solution = "our_data$number * 100"),
  ex_square = list(id = "ex_square", code = "our_data",
                   hint = "Square brackets go straight after the name: our_data[row, column]",
                   solution = "our_data[1, 2]"),
  ex_square2 = list(id = "ex_square2",
                    code = "our_data[, 2] # second column - same as our_data$number\nour_data[2, ] # second row"),
  ex_other = list(id = "ex_other",
                  code = "log(our_data$number)  # natural log transformation\nexp(our_data$number)  # exponential\n10^(our_data$number)  # power of 10\nmean(our_data$number) # calculate the mean"),
  ex_log = list(id = "ex_log", code = "log(our_data$number)",
                solution = "log10(our_data$number)"),
  ex_string = list(id = "ex_string", code = "",
                   hint = "Use as.factor() and save the result with <-",
                   solution = "string_factor <- as.factor(string_array)\nstr(string_factor) # now a factor; the colours have become levels"),
  ex_character = list(id = "ex_character", code = "",
                      hint = "Use as.character() and save the result with <-",
                      solution = "string_factor <- as.character(string_factor)\nstr(string_factor) # back to a character vector"),
  ex_order = list(id = "ex_order",
                  code = "string_factor <- factor(string_array, lvls = c(\"green\", \"blue\", \"red\"))\nstring_factor",
                  solution = "string_factor <- factor(string_array, levels = c(\"green\", \"blue\", \"red\"))\nstring_factor"),
  ex_relevel = list(id = "ex_relevel",
                    code = "string_factor <- relevel(string_factor, \"green\")\nstring_factor",
                    solution = "string_factor <- relevel(string_factor, \"red\")\nstring_factor"),
  ex_ordinal = list(id = "ex_ordinal",
                    code = "ordinal_factor <- factor(c(\"low\", \"med\", \"high\"), levels = c(\"low\", \"med\", \"high\"))\nordinal_factor",
                    hint = "Add one more argument inside factor(), after the levels.",
                    solution = "ordinal_factor <- factor(c(\"low\", \"med\", \"high\"), levels = c(\"low\", \"med\", \"high\"), ordered = TRUE)\nordinal_factor"),
  ex_plot = list(id = "ex_plot", code = "",
                 hint = "plot(y ~ x, data = ...) with circumference as y and age as x.",
                 solution = "plot(circumference ~ age, data = Orange)"),
  ex_plotblue = list(id = "ex_plotblue", code = "plot(circumference ~ age, data = Orange)",
                     hint = "Add col to the plot function, inside the brackets.",
                     solution = "plot(circumference ~ age, data = Orange, col = \"blue\")"),
  ex_plotsolid = list(id = "ex_plotsolid",
                      code = "plot(circumference ~ age, data = Orange, col = \"blue\")",
                      hint = "Add pch to the plot function, inside the brackets.",
                      solution = "plot(circumference ~ age, data = Orange, col = \"blue\", pch = 16)"),
  ex_plotlab = list(id = "ex_plotlab",
                    code = "plot(circumference ~ age, data = Orange, col = \"blue\", pch = 16)",
                    hint = "Add xlab and ylab inside the brackets, with the labels in quotation marks.",
                    solution = "plot(circumference ~ age, data = Orange, col = \"blue\", pch = 16,\n     xlab = \"Age\", ylab = \"Circumference\")")
)


# ---------------------------------------------------------
# Quiz questions
# type: "single" (radio buttons) or "text" (type an answer)
# single: choices, correct (index), msgs (one per choice, "" for none),
#         shuffle (TRUE = random order on each page load)
# text:   answers (accepted answers; spaces, quotes and () ignored)
# ---------------------------------------------------------
quiz_bank <- list(
  
  # ---- Tab 1: Packages ----
  q0_1 = list(id = "q0_1", type = "single", shuffle = TRUE,
              text = paste("You run some code and R replies: could not find function.",
                           "If the function comes from a package, what is the most likely fix?"),
              choices = c("Load the package with library()",
                          "Restart your computer",
                          "Reinstall R",
                          "Put the function name in quotation marks"),
              correct = 1,
              msgs = c(paste("R can only use functions from packages that are loaded.",
                             "(If the package has never been installed, you would need",
                             "install.packages() first, but only once.)"),
                       "Restarting clears R's memory, so the package still won't be loaded.",
                       "The package just needs loading; R itself is fine.",
                       "Quotation marks make text into a string, not a function.")),
  
  # ---- Tab 2: Variables ----
  q1_1 = list(id = "q1_1", type = "text",
              text = "Type the code to load the package lattice:",
              answers = c("library(lattice)")),
  q1_2 = list(id = "q1_2", type = "single", shuffle = TRUE,
              text = "Which of these is the standard way to assign information to a variable in R?",
              choices = c("<-", "-", "->", "~"),
              correct = 1,
              msgs = c("",
                       "That is a minus sign, used for subtraction.",
                       paste("This does work in R (it assigns to the right, as in 4 -> a),",
                             "but <- is the standard, and the one we will use."),
                       "The tilde is used in formulas, such as y ~ x in plots and models.")),
  
  # ---- Tab 3: Arrays ----
  q2_1 = list(id = "q2_1", type = "single", shuffle = FALSE,
              text = paste("If I saved the word \"rainbow\" as a variable called r, would",
                           "this be classed as a character or a numeric vector in R?"),
              choices = c("character", "numeric"),
              correct = 1,
              msgs = c("It's a string, so R stores it as a character. You can check with class().",
                       "Text in quotation marks is never numeric.")),
  q2_2 = list(id = "q2_2", type = "single", shuffle = TRUE,
              text = "Which of these codes will divide the number array by 10?",
              choices = c("number_array / 10", "10 / number_array",
                          "number_array * 10", "10 * number_array"),
              correct = 1,
              msgs = c("", "This divides 10 by each number, which is the other way round.",
                       "* is multiply, not divide.", "* is multiply, not divide.")),
  q2_3 = list(id = "q2_3", type = "single", shuffle = TRUE,
              text = "What would happen if I ran number_array + 4?",
              choices = c("It would add 4 to each observation in number_array",
                          "It would add 4 to the end of number_array",
                          "It would add 4 to the beginning of number_array",
                          "It would add 4 more observations to number_array"),
              correct = 1,
              msgs = c("R applies the calculation to every number in the array.",
                       "To add a value to the end you would use c(number_array, 4).",
                       "To add a value to the start you would use c(4, number_array).",
                       "")),
  q2_4 = list(id = "q2_4", type = "text",
              text = "Type the code to see how many observations are in number_array:",
              answers = c("length(number_array)")),
  
  # ---- Tab 4: Data frames ----
  q3_1 = list(id = "q3_1", type = "single", shuffle = FALSE,
              text = paste("If I have information stored in two columns and 5 rows,",
                           "is this a data frame or an array?"),
              choices = c("data frame", "array"),
              correct = 1,
              msgs = c("There are multiple columns, so it's a data frame.",
                       "An array is a single set of values. Two columns make a data frame.")),
  q3_2 = list(id = "q3_2", type = "single", shuffle = TRUE,
              text = "What does class() call a data frame?",
              choices = c("data.frame", "numeric", "character", "integer"),
              correct = 1,
              msgs = c("", "", "", "")),
  q3_3 = list(id = "q3_3", type = "text",
              text = paste("How many rows (observations) are in the trees data set,",
                           "according to its structure (str) shown above?"),
              answers = c("31")),
  
  # ---- Tab 5: Columns and cells ----
  q4_1 = list(id = "q4_1", type = "single", shuffle = TRUE,
              text = "Which observation will our_data[2, 1] show?",
              choices = c("First row, second column", "Second row, first column",
                          "First row, all columns", "Second column, all rows"),
              correct = 2,
              msgs = c("Remember: rows come first, then columns.", "", "", "")),
  q4_2 = list(id = "q4_2", type = "single", shuffle = TRUE,
              text = "How would you do the equivalent of our_data$colour using square brackets?",
              choices = c("our_data[, 2]", "our_data[2, ]", "our_data[, 1]", "our_data[1, ]"),
              correct = 3,
              msgs = c("Column 2 is number, not colour.",
                       "This gives the second row.",
                       "colour is the first column, and leaving the row blank gives all rows.",
                       "This gives the first row.")),
  q4_3 = list(id = "q4_3", type = "single", shuffle = FALSE,
              text = "True or false: R reads data frames as columns, then rows.",
              choices = c("True", "False"),
              correct = 2,
              msgs = c("It's the other way round: [row, column].",
                       "R reads rows first, then columns: [row, column].")),
  
  # ---- Tab 6: Calculations ----
  q5_1 = list(id = "q5_1", type = "single", shuffle = FALSE,
              text = "What does ^ mean in R when used on numbers?",
              choices = c("To the power of", "To make a superscript"),
              correct = 1,
              msgs = c("For example, 10^2 is 100.",
                       "R code is plain text, so there is no superscript. ^ means 'to the power of'.")),
  
  # ---- Tab 7: Factors ----
  q6_1 = list(id = "q6_1", type = "single", shuffle = TRUE,
              text = "What are the levels of a factor?",
              choices = c("A numeric array",
                          "A discrete continuous variable",
                          "The sub-categories of a categorical variable"),
              correct = 3,
              msgs = c("", "", "")),
  q6_2 = list(id = "q6_2", type = "single", shuffle = TRUE,
              text = "What will relevel() do to a factor?",
              choices = c("Make one chosen level the first level",
                          "Create a factor",
                          "Make the levels ordered",
                          "Specify the order of all the levels"),
              correct = 1,
              msgs = c("The other levels keep their order behind it.",
                       "as.factor() or factor() create a factor.",
                       "That is what ordered = TRUE does.",
                       "That is what levels = c(...) inside factor() does.")),
  q6_3 = list(id = "q6_3", type = "text",
              text = "What is the function to turn a factor into a character vector (without brackets)?",
              answers = c("as.character")),
  
  # ---- Tab 10: Recap ----
  q7_1 = list(id = "q7_1", type = "single", shuffle = TRUE,
              text = "What does # mean in R code?",
              choices = c("Hashtag", "Number", "Comment", "Missing data"),
              correct = 3,
              msgs = c("", "", "Anything after # on a line is ignored by R.", "")),
  q7_2 = list(id = "q7_2", type = "single", shuffle = TRUE,
              text = "What does NA mean in R?",
              choices = c("Hashtag", "Number", "Comment", "Missing data"),
              correct = 4,
              msgs = c("", "", "", "")),
  q7_3 = list(id = "q7_3", type = "text",
              text = "What is the output if you ran the lines of code shown above?",
              answers = c("30", "[1]30"))
)


# ---------------------------------------------------------
# Tab names and Previous / Next buttons
# ---------------------------------------------------------
tab_names <- c("1. Packages", "2. Variables", "3. Arrays", "4. Data Frames",
               "5. Columns & Cells", "6. Calculations", "7. Factors",
               "8. Comments & NA", "9. Plotting", "10. Recap Quiz")

# Buttons at the bottom of tab i; clicking also jumps back to the
# top of the page
nav_buttons <- function(i) {
  prev_btn <- if (i > 1)
    actionButton(paste0("prev_", i), paste0("\u25C0  Previous: ", tab_names[i - 1]),
                 class = "nav-btn nav-prev", onclick = "window.scrollTo(0, 0);")
  next_btn <- if (i < length(tab_names))
    actionButton(paste0("next_", i), paste0("Next: ", tab_names[i + 1], "  \u25B6"),
                 class = "nav-btn nav-next", onclick = "window.scrollTo(0, 0);")
  div(class = "nav-row", prev_btn, next_btn)
}


# ---------------------------------------------------------
# UI builders (each card is called explicitly in the UI)
# ---------------------------------------------------------

# Inline formatting that doesn't add a stray space before punctuation
cd <- function(...) tags$code(..., .noWS = "outside")
st <- function(...) strong(..., .noWS = "outside")
it <- function(...) em(..., .noWS = "outside")

# Text box that won't auto-capitalise or auto-correct on an iPad
plain_text_input <- function(id) {
  div(class = "form-group shiny-input-container", style = "width:100%;",
      tags$input(id = id, type = "text", class = "form-control",
                 autocapitalize = "off", autocorrect = "off",
                 autocomplete = "off", spellcheck = "false",
                 placeholder = "Type your answer here"))
}

quiz_card <- function(q) {
  input_ui <- if (q$type == "text") {
    plain_text_input(q$id)
  } else {
    ord <- seq_along(q$choices)
    if (isTRUE(q$shuffle)) ord <- sample(ord)
    radioButtons(q$id, NULL,
                 choices = setNames(as.character(ord), q$choices[ord]),
                 selected = character(0),
                 width = "100%")
  }
  div(class = "quiz-card",
      p(st(q$text)),
      input_ui,
      actionButton(paste0(q$id, "_check"), "Submit Answer", class = "quiz-btn"),
      uiOutput(paste0(q$id, "_fb"))
  )
}

quiz_caption <- function(text) h4(text, class = "quiz-caption")

# Runnable code box
exercise_card <- function(ex) {
  n_rows <- max(2, length(strsplit(ex$code, "\n")[[1]]) + 1)
  hint_btn <- if (!is.null(ex$hint))
    actionButton(paste0(ex$id, "_hint"), "Hint", class = "ex-btn-light")
  sol_btn <- if (!is.null(ex$solution))
    actionButton(paste0(ex$id, "_sol"), "Solution", class = "ex-btn-light")
  hint_panel <- if (!is.null(ex$hint))
    conditionalPanel(paste0("input.", ex$id, "_hint % 2 == 1"),
                     div(class = "hint-box", st("Hint: "), ex$hint))
  sol_panel <- if (!is.null(ex$solution))
    conditionalPanel(paste0("input.", ex$id, "_sol % 2 == 1"),
                     tags$pre(class = "code-box", ex$solution))
  div(class = "ex-card",
      tags$textarea(id = paste0(ex$id, "_code"), class = "form-control code-input",
                    rows = n_rows, autocapitalize = "off", autocorrect = "off",
                    autocomplete = "off", spellcheck = "false",
                    ex$code),
      div(class = "ex-buttons",
          actionButton(paste0(ex$id, "_run"), "Run Code", class = "quiz-btn"),
          hint_btn,
          sol_btn,
          actionButton(paste0(ex$id, "_reset"), "Start Over", class = "ex-btn-light")),
      hint_panel,
      sol_panel,
      uiOutput(paste0(ex$id, "_out")),
      imageOutput(paste0(ex$id, "_plot"), height = "auto")
  )
}

# Grey explanation panel (same look as other apps)
info_box <- function(...) {
  div(style = "background-color:#f9f9f9;
               padding:12px 16px;
               border-radius:6px;
               border:1px solid #ddd;
               margin-top:10px;
               margin-bottom:10px;",
      ...)
}

# Teal "key point" box (replaces the > quotes in the old tutorial)
key_box <- function(...) {
  div(class = "key-box", ...)
}

code_box <- function(text) tags$pre(class = "code-box", text)

trees_str <- paste(capture.output(str(trees)), collapse = "\n")


# ---------------------------------------------------------
# UI
# ---------------------------------------------------------
ui <- fluidPage(
  
  tags$head(
    tags$style(HTML("
      body { font-size: 16px; font-variant-ligatures: none; }
      .quiz-card, .ex-card {
        background-color: #f7f7f7;
        padding: 14px 18px;
        border-radius: 8px;
        border: 1px solid #ddd;
        margin-bottom: 14px;
      }
      .ex-card { background-color: #ffffff; }
      .quiz-card .radio label { font-size: 16px; }
      .quiz-caption { color: #009499; margin-top: 18px; }
      .quiz-btn {
        background-color: #569BBD;
        color: white;
        border: none;
        padding: 6px 12px;
        margin-top: 4px;
        margin-bottom: 6px;
        font-size: 14px;
      }
      .quiz-btn:hover { background-color: #3E7C99; color: white; }
      .quiz-btn:active, .ex-btn-light:active { transform: scale(0.97); }
      .ex-btn-light {
        background-color: #ffffff;
        color: #3E7C99;
        border: 1px solid #569BBD;
        padding: 5px 12px;
        margin-top: 4px;
        margin-bottom: 6px;
        font-size: 14px;
      }
      .ex-btn-light:hover { background-color: #eaf3f8; color: #3E7C99; }
      .ex-buttons { margin-top: 6px; }
      .code-input {
        font-family: Menlo, Consolas, 'Courier New', monospace;
        font-size: 15px;
        background-color: #f0f0f0;
        width: 100%;
        resize: vertical;
      }
      .fb-correct {
        background-color: #e8f5e9;
        border-left: 5px solid #2e7d32;
        padding: 8px 12px;
        border-radius: 4px;
        margin-top: 8px;
      }
      .fb-wrong, .err-box {
        background-color: #fdf0e7;
        border-left: 5px solid #E07B39;
        padding: 8px 12px;
        border-radius: 4px;
        margin-top: 8px;
      }
      .err-box { font-family: Menlo, Consolas, 'Courier New', monospace;
                 font-size: 14px; white-space: pre-wrap; }
      .hint-box {
        background-color: #fff8e1;
        border-left: 5px solid #f9a825;
        padding: 8px 12px;
        border-radius: 4px;
        margin-top: 8px;
      }
      .key-box {
        background-color: #eef7f8;
        border-left: 5px solid #009499;
        padding: 10px 14px;
        border-radius: 4px;
        margin: 10px 0;
      }
      pre.code-box {
        background-color: #f0f0f0;
        border: 1px solid #ccc;
        border-radius: 4px;
        padding: 8px 12px;
        font-size: 95%;
        white-space: pre-wrap;
        margin-top: 8px;
      }
      pre.out-box {
        background-color: #ffffff;
        border: 1px solid #ccc;
        border-radius: 4px;
        padding: 8px 12px;
        font-size: 95%;
        margin-top: 8px;
        white-space: pre-wrap;
      }
      .ex-card img { max-width: 100%; height: auto; margin-top: 8px; }
      .tab-content { padding-top: 12px; }
      .nav-row {
        display: flex;
        justify-content: space-between;
        gap: 12px;
        margin-top: 24px;
        padding-top: 16px;
        border-top: 2px solid #ddd;
      }
      .nav-btn {
        background-color: #009499;
        color: white;
        border: none;
        padding: 10px 18px;
        font-size: 16px;
        border-radius: 6px;
      }
      .nav-btn:hover { background-color: #007579; color: white; }
      .nav-btn:active { transform: scale(0.97); }
      .nav-next { margin-left: auto; }
      .nav-tabs > li > a { font-size: 15px; }
    "))
  ),
  
  titlePanel("Introduction to R"),
  
  tabsetPanel(
    id = "main_tabs",
    
    # ==================== 1. PACKAGES ====================
    tabPanel(
      tab_names[1],
      h3("R structure and terminology"),
      key_box(
        p(style = "margin-bottom:0;",
          st("About the code boxes in this tutorial: "),
          "R runs right here in your web browser. You can edit the code in",
          " the grey boxes and press ", st("Run Code"), " to see what happens.",
          " Each box starts fresh, with the example data already loaded.")
      ),
      
      h4("R as a calculator"),
      p("At its simplest, R is a calculator. Press ", st("Run Code"),
        " to see the answers, then try changing the numbers:"),
      exercise_card(exercises$ex_calc),
      
      h4("Functions"),
      p("Most of the work in R is done by ", st("functions"), ". A function",
        " takes the input you put inside its brackets, does something with",
        " it, and gives back a result. Think of a function as a kitchen",
        " appliance: a toaster takes bread in and gives toast back."),
      exercise_card(exercises$ex_func),
      p("Some functions need extra settings, called ", st("arguments"),
        ", separated by commas. In ", cd("round(3.14159, digits = 2)"),
        ", the argument ", cd("digits = 2"), " tells ", cd("round()"),
        " how many decimal places to keep."),
      
      h4("Packages"),
      p("Functions are stored in ", st("packages"), ", and all your packages",
        " are kept in your ", st("library"), ". When you download R, it comes",
        " with a basic set of packages that work straight out of the box. This",
        " is called ", st("base R"), ". People also write extra packages and",
        " share them freely, but where possible we will stick to base R."),
      p("Not every package is ", st("loaded"), " when R starts. The function ",
        cd("toTitleCase()"), " capitalises titles, but it lives in a package",
        " called ", cd("tools"), " that R doesn't load by default. Run this",
        " and see what happens:"),
      exercise_card(exercises$ex_nolib),
      p("R can't find the function, because its package isn't loaded. The ",
        cd("library()"), " function loads a package so R can use its",
        " functions. Now run the same line with ", cd("library(tools)"),
        " first:"),
      exercise_card(exercises$ex_lib),
      key_box(
        p(st("Installing vs loading:")),
        tags$ul(style = "margin-bottom:0;",
                tags$li(cd("install.packages(\"name\")"), " downloads a package onto",
                        " your computer. You only do this ", st("once"), "."),
                tags$li(cd("library(name)"), " loads an installed package so you can",
                        " use it. You do this ", st("every time"), " you open R,",
                        " usually at the top of your script.")
        )
      ),
      p("For example, the start of a script that uses the ", cd("MASS"),
        " package would look like this:"),
      code_box("# set up MASS\nlibrary(MASS) # load the MASS package"),
      quiz_caption("Recap!"),
      quiz_card(quiz_bank$q0_1),
      nav_buttons(1)
    ),
    
    # ==================== 2. VARIABLES ====================
    tabPanel(
      tab_names[2],
      h3("Variables"),
      p("Information is stored in R's memory as ", st("variables"), ". These",
        " can be ", st("numbers"), " (e.g. 1, 2, 3) or ", st("strings"),
        " (called characters, e.g. ", cd("\"hello\""), "). Strings are",
        " identified by quotation marks (", cd("\""), " or ",
        cd("'"), "). RStudio colour-codes these different types for you."),
      p("To send information to R, type the code into the Console and press",
        " Enter, or write it in a script and press Run (or Ctrl+Enter, or",
        " Cmd+Enter on a Mac). Try typing this into the Console in RStudio",
        " and pressing Enter:"),
      code_box("2+2"),
      key_box(st("Remember to press Enter. Typing the code doesn't run it.")),
      p("Usually, information is ", st("assigned a name"), " so we can use it",
        " later. The information is then a ", st("named variable"), ". We",
        " assign information to a variable using a left-pointing arrow ",
        cd("<-"), "."),
      p("Modify this code to assign ", cd("2+2"), " to the variable called ",
        cd("a"), ". Press Run Code. If you are correct, it should give you ",
        cd("4"), "."),
      exercise_card(exercises$ex1),
      p("The named variable ", cd("a"), " is now stored in R's short-term",
        " memory (called RAM, random access memory; also a good album by Daft",
        " Punk). This is different from long-term memory, like files saved on",
        " your computer. When you close R, RAM is cleared, like your browser",
        " history when you use private mode!"),
      p("If you enter ", cd("a"), " in the console, it will give you the",
        " answer to ", cd("2+2"), ". In RStudio's Environment tab you",
        " should see ", cd("a"), " listed."),
      key_box(st("Variable names are case sensitive and can combine (most)",
                 " symbols, letters and numbers, but no spaces.")),
      p("Variables simplify our code because we can call them from memory. If",
        " we have another variable ", cd("b"), ", we can add ",
        cd("a"), " and ", cd("b"), ":"),
      exercise_card(exercises$ex2),
      p("We can assign strings to variables too:"),
      exercise_card(exercises$ex3),
      key_box(st("Variable names should be informative and meaningful.")),
      p("Calculations don't work on strings: you can't add strings together.",
        " Running ", cd("c + a"), " should give an error:"),
      exercise_card(exercises$ex4),
      quiz_caption("Recap!"),
      quiz_card(quiz_bank$q1_1),
      quiz_card(quiz_bank$q1_2),
      nav_buttons(2)
    ),
    
    # ==================== 3. ARRAYS ====================
    tabPanel(
      tab_names[3],
      h3("Arrays"),
      p("Variables can store multiple pieces of information in an ",
        st("array"), ". (R's own name for this is a ", st("vector"),
        ", and you will see that word in R's help pages.) All the values in an",
        " array must be the same type of data: strings and numbers can't be mixed."),
      p(cd("c"), " stands for concatenate (meaning link together). Put",
        " your data inside the brackets, separated by commas. Spaces are",
        " optional, but they make code easier to read. We can use ",
        cd("class()"), " to see what type of data a variable holds:",
        " \"character\" for strings, \"numeric\" for numbers."),
      exercise_card(exercises$ex5),
      exercise_card(exercises$ex6),
      p("If you mix strings and numbers, R turns everything into strings:"),
      exercise_card(exercises$ex7),
      p("If you do a calculation on a number array, R applies it to every",
        " number. ", cd("*"), " is multiply and ", cd("/"),
        " is divide."),
      p("Change the code to multiply ", cd("number_array"), " by 2:"),
      exercise_card(exercises$ex8),
      quiz_caption("Recap!"),
      quiz_card(quiz_bank$q2_1),
      quiz_card(quiz_bank$q2_2),
      quiz_card(quiz_bank$q2_3),
      tags$hr(),
      p("You can add arrays together as long as they have the same ",
        st("length"), " (number of values). ", cd("length()"),
        " tells you how many observations are in a variable."),
      quiz_card(quiz_bank$q2_4),
      p(cd("seq()"), " generates a sequence of numbers. It takes the",
        " general form ",
        cd("seq(minimum, maximum, length.out = <number of observations>)"),
        "."),
      p("Complete the code below to create a sequence of 3 numbers between 10",
        " and 20, saved to a variable called ", cd("number_array2"), ":"),
      exercise_card(exercises$ex_seq),
      p("What do you get when you add two number arrays together? Modify this",
        " code to add ", cd("number_array"), " and ",
        cd("number_array2"), ":"),
      exercise_card(exercises$ex_add),
      nav_buttons(3)
    ),
    
    # ==================== 4. DATA FRAMES ====================
    tabPanel(
      tab_names[4],
      h3("Data frames"),
      p("Data are often stored in several arrays, which we can combine as ",
        st("columns"), " and ", st("rows"), ". This is a ",
        st("data frame"), ". The columns have ", st("names"),
        " (column headers), which you can check or change using ",
        cd("names()"), "."),
      p("Run this code and see if you can match the output with the code:"),
      exercise_card(exercises$ex_frame),
      p("We can rename the columns by giving ", cd("names()"), " a",
        " character vector of new names. Here is the code to rename the column",
        " headers, but there is an error. Fix the code and press Run Code. If",
        " you are correct, the new column names will be ",
        cd("\"colour\""), " and ", cd("\"number\""), "."),
      exercise_card(exercises$ex_rename),
      p("We can look at information about our data in a few ways:"),
      code_box(paste("ncol(our_data)  # the number of columns",
                     "nrow(our_data)  # the number of rows",
                     "str(our_data)   # summary of data types: num = numeric, chr = character",
                     "class(our_data) # type of variable", sep = "\n")),
      quiz_caption("Recap!"),
      quiz_card(quiz_bank$q3_1),
      quiz_card(quiz_bank$q3_2),
      p("Here is the structure of ", cd("trees"), ", a data set built into R:"),
      tags$pre(class = "out-box", paste0("> str(trees)\n", trees_str)),
      quiz_card(quiz_bank$q3_3),
      nav_buttons(4)
    ),
    
    # ==================== 5. COLUMNS AND CELLS ====================
    tabPanel(
      tab_names[5],
      h3("Variables in a data frame"),
      p("Now that there is a mix of numbers and strings, we can't do",
        " calculations on our data frame as a whole. Instead, we specify which",
        " variable (column) we want. We use ", cd("$"), " to pick a",
        " column by its name."),
      p("What would you expect if you ran the code below?"),
      exercise_card(exercises$ex_var),
      key_box(
        p("The bit before the ", cd("$"), " is the name of the data",
          " frame stored in R's memory. The bit after the ", cd("$"),
          " is the name of the variable within the data frame that we want:"),
        p(cd("data_frame_name$variable_name")),
        p(style = "margin-bottom:0;",
          "This is really important to understand, because it is how we tell R",
          " which information we want from its memory. We will see it again and",
          " again.")
      ),
      p("Modify the code below to multiply the ", cd("number"),
        " column in the data frame ", cd("our_data"), " by 100:"),
      exercise_card(exercises$ex_var2),
      p("We can also pick out a single cell of a data frame by giving its row",
        " and column number in square brackets ", cd("[ ]"), "."),
      key_box(st("R reads rows first, then columns: [row, column]")),
      p("Change the code to show the first row and second column of ",
        cd("our_data"), ". The output should be ",
        cd(as.character(our_data[1, 2])), "."),
      exercise_card(exercises$ex_square),
      p("Leaving out a number shows every value in that row or column:"),
      exercise_card(exercises$ex_square2),
      quiz_caption("Recap!"),
      quiz_card(quiz_bank$q4_1),
      quiz_card(quiz_bank$q4_2),
      quiz_card(quiz_bank$q4_3),
      nav_buttons(5)
    ),
    
    # ==================== 6. CALCULATIONS ====================
    tabPanel(
      tab_names[6],
      h3("Other calculations"),
      p("R also has built-in functions for many calculations. Here are some",
        " examples:"),
      exercise_card(exercises$ex_other),
      p("If ", cd("log()"), " takes the natural log of a numeric array,",
        " how would you change the code below to take the log base 10 instead?"),
      exercise_card(exercises$ex_log),
      quiz_caption("Recap!"),
      quiz_card(quiz_bank$q5_1),
      nav_buttons(6)
    ),
    
    # ==================== 7. FACTORS ====================
    tabPanel(
      tab_names[7],
      h3("Factors"),
      p("Sometimes we need our character strings to represent categorical",
        " groups. That's where ", st("factors"), " come in. A factor is a",
        " special class of variable made up of groups, or sub-categories,",
        " called ", st("levels"), ". We can turn character strings into",
        " factors and back again with ", cd("as.factor()"), " and ",
        cd("as.character()"), ", saving the output as a variable."),
      p("Turn ", cd("string_array"), " into a factor called ",
        cd("string_factor"), ":"),
      exercise_card(exercises$ex_string),
      p("Now turn ", cd("string_factor"), " back into a character vector:"),
      exercise_card(exercises$ex_character),
      p("Factors matter for statistical tests because they set the ",
        it("order"), " in which R handles the groups. Otherwise R puts them in",
        " alphabetical order."),
      p("To summarise:"),
      tags$table(class = "table table-bordered", style = "max-width:650px;",
                 tags$thead(tags$tr(tags$th("Type of data"), tags$th("Example"),
                                    tags$th("R class"))),
                 tags$tbody(
                   tags$tr(tags$td("numeric"), tags$td("1, 2, 3"),
                           tags$td("numeric (num)")),
                   tags$tr(tags$td("strings"), tags$td("\"I\", \"like\", \"R\""),
                           tags$td("character (chr)")),
                   tags$tr(tags$td("categorical (ordinal or nominal)"),
                           tags$td("\"group A\", \"group B\""),
                           tags$td("factor with levels"))
                 )
      ),
      p("We can reorder the levels of a factor by listing all the levels in",
        " the order we want, using ", cd("levels = c(...)"), "."),
      p("Fix the typo in this code to create ", cd("string_factor"),
        " with the levels in the order ",
        cd("c(\"green\", \"blue\", \"red\")"), ":"),
      exercise_card(exercises$ex_order),
      p("We can also use ", cd("relevel()"), ", but it only sets which",
        " level comes first. Change this code to make red the first level of ",
        cd("string_factor"), ":"),
      exercise_card(exercises$ex_relevel),
      p("So far these have been nominal categories (no natural order). For",
        " ordinal categories, which do have a natural order, we add ",
        cd("ordered = TRUE"), ". Add the missing part of this code to",
        " make ", cd("ordinal_factor"), " an ordered factor:"),
      exercise_card(exercises$ex_ordinal),
      p("R treats ordered factors a little differently from unordered ones, but",
        " that difference won't matter for what we do here. Unordered factors",
        " with their levels in the order we want will be fine."),
      quiz_caption("Recap!"),
      quiz_card(quiz_bank$q6_1),
      quiz_card(quiz_bank$q6_2),
      quiz_card(quiz_bank$q6_3),
      nav_buttons(7)
    ),
    
    # ==================== 8. COMMENTS AND NA ====================
    tabPanel(
      tab_names[8],
      h3("Commenting"),
      p("The ", cd("#"), " (hash or pound) sign marks a ",
        st("comment"), ". R ignores anything after it on that line.",
        " Comments are for writing notes that tell the reader what is going",
        " on; you have seen examples throughout this tutorial. They become",
        " really important when you share your code with someone else,",
        " including your future self."),
      code_box("mean(our_data$number) # this part is a comment, and R ignores it"),
      tags$hr(),
      h3("Missing data"),
      p("R marks missing data as ", cd("NA"), " (\"not available\")."),
      nav_buttons(8)
    ),
    
    # ==================== 9. PLOTTING ====================
    tabPanel(
      tab_names[9],
      h3("Plotting"),
      key_box(
        p(style = "margin-bottom:0;",
          "The base R function to make a plot is ",
          cd("plot(y axis ~ x axis, data = data frame)"), ".")
      ),
      p("Use this to plot the circumference of orange trees on the y axis",
        " against their age on the x axis. The data frame is called ",
        cd("Orange"), ", with columns called ",
        cd("circumference"), " and ", cd("age"), ". It comes",
        " built into R, so you don't need to load anything first."),
      exercise_card(exercises$ex_plot),
      key_box(
        p(style = "margin-bottom:0;",
          "You can change the colour of the points with ",
          cd("col = \"colour name\""), ", putting the name of the",
          " colour in quotation marks.")
      ),
      p("Change the points to blue:"),
      exercise_card(exercises$ex_plotblue),
      key_box(
        p(style = "margin-bottom:0;",
          "You can change the point type with ", cd("pch = number"),
          ". Each number is a different symbol; you can look them up online",
          " or in R's help with ", cd("?points"), ".")
      ),
      p("Change the points to solid-filled points (the number is 16):"),
      exercise_card(exercises$ex_plotsolid),
      key_box(
        p(style = "margin-bottom:0;",
          "You can change the axis labels with ", cd("xlab = \"label\""),
          " and ", cd("ylab = \"label\""), " inside ",
          cd("plot()"), ".")
      ),
      p("Last one: give the axes capitalised labels (Age and Circumference):"),
      exercise_card(exercises$ex_plotlab),
      nav_buttons(9)
    ),
    
    # ==================== 10. RECAP ====================
    tabPanel(
      tab_names[10],
      h3("Recap quiz"),
      p("That's the basics of R. We will come back to these ideas throughout",
        " the practicals."),
      quiz_card(quiz_bank$q7_1),
      quiz_card(quiz_bank$q7_2),
      code_box("cat <- 10\ndog <- 20\ncat + dog"),
      quiz_card(quiz_bank$q7_3),
      nav_buttons(10)
    )
  ),
  
  tags$hr(),
  helpText("Glenn Tattersall, PhD")
)


# ---------------------------------------------------------
# SERVER
# ---------------------------------------------------------
server <- function(input, output, session) {
  
  # ---- Previous / Next tab buttons ----
  for (i in seq_along(tab_names)) {
    local({
      ii <- i
      if (ii < length(tab_names)) {
        observeEvent(input[[paste0("next_", ii)]], {
          updateTabsetPanel(session, "main_tabs", selected = tab_names[ii + 1])
        })
      }
      if (ii > 1) {
        observeEvent(input[[paste0("prev_", ii)]], {
          updateTabsetPanel(session, "main_tabs", selected = tab_names[ii - 1])
        })
      }
    })
  }
  
  # ---- Quiz feedback (one observer per question) ----
  for (q in quiz_bank) {
    local({
      qq <- q
      fb <- reactiveVal(NULL)
      
      observeEvent(input[[paste0(qq$id, "_check")]], {
        ans <- input[[qq$id]]
        
        if (is.null(ans) || length(ans) == 0 || ans == "") {
          fb(div(class = "fb-wrong", "Please give an answer first."))
          return()
        }
        
        if (qq$type == "text") {
          clean <- function(x) gsub("[[:space:]\"'()]", "", fix_quotes(x))
          if (clean(ans) %in% clean(qq$answers)) {
            fb(div(class = "fb-correct", strong("Correct!")))
          } else {
            fb(div(class = "fb-wrong", strong("Not quite. "),
                   "Check your spelling, brackets and capital letters",
                   " (R is case sensitive), then try again."))
          }
          return()
        }
        
        picked <- as.integer(ans)
        msg    <- qq$msgs[picked]
        if (picked == qq$correct) {
          fb(div(class = "fb-correct", strong("Correct! "), msg))
        } else {
          fb(div(class = "fb-wrong", strong("Not quite. "), msg, " Try again!"))
        }
      })
      
      output[[paste0(qq$id, "_fb")]] <- renderUI({ fb() })
    })
  }
  
  # ---- Code exercises (one set of observers per code box) ----
  for (ex in exercises) {
    local({
      ee  <- ex
      res <- reactiveVal(NULL)
      
      observeEvent(input[[paste0(ee$id, "_run")]], {
        code <- fix_quotes(input[[paste0(ee$id, "_code")]])
        ws   <- make_workspace()
        
        # Unload any packages a previous code box loaded
        for (pk in setdiff(search(), base_search)) {
          if (startsWith(pk, "package:"))
            try(detach(pk, character.only = TRUE), silent = TRUE)
        }
        out  <- character(0)
        err  <- NULL
        warn <- character(0)
        
        exprs <- tryCatch(parse(text = code, keep.source = FALSE),
                          error = function(e) {
                            err <<- conditionMessage(e)
                            NULL
                          })
        
        f <- tempfile(fileext = ".png")
        png(f, width = 800, height = 500, res = 110)
        dev.control(displaylist = "enable")
        has_plot <- FALSE
        
        tryCatch({
          for (i in seq_along(exprs)) {
            msg <- NULL
            o <- capture.output({
              msg <- tryCatch(
                withCallingHandlers({
                  v <- withVisible(eval(exprs[[i]], ws))
                  if (v$visible) print(v$value)
                  NULL
                }, warning = function(w) {
                  warn <<- c(warn, conditionMessage(w))
                  invokeRestart("muffleWarning")
                }),
                error = function(e) conditionMessage(e))
            })
            out <- c(out, o)
            if (!is.null(msg)) { err <- msg; break }
          }
          rp <- recordPlot()
          has_plot <- length(rp[[1]]) > 0
        }, finally = dev.off())
        
        res(list(out = out, err = err, warn = warn,
                 plot = if (has_plot) f else NULL))
      })
      
      observeEvent(input[[paste0(ee$id, "_reset")]], {
        updateTextAreaInput(session, paste0(ee$id, "_code"), value = ee$code)
        res(NULL)
      })
      
      output[[paste0(ee$id, "_out")]] <- renderUI({
        r <- res()
        if (is.null(r)) return(NULL)
        tagList(
          if (length(r$out) > 0)
            tags$pre(class = "out-box", paste(r$out, collapse = "\n")),
          if (length(r$warn) > 0)
            div(class = "err-box", paste("Warning:", r$warn, collapse = "\n")),
          if (!is.null(r$err))
            div(class = "err-box", paste("Error:", r$err)),
          if (length(r$out) == 0 && is.null(r$err) && is.null(r$plot))
            p(style = "color:#666; margin-top:8px;",
              em("The code ran, but there was nothing to print."))
        )
      })
      
      output[[paste0(ee$id, "_plot")]] <- renderImage({
        r <- res()
        if (is.null(r) || is.null(r$plot)) {
          list(src = blank_png, contentType = "image/png", alt = "")
        } else {
          list(src = r$plot, contentType = "image/png", alt = "Your plot")
        }
      }, deleteFile = FALSE)
    })
  }
}

# Create the Shiny app object ---------------------------------
shinyApp(ui = ui, server = server)