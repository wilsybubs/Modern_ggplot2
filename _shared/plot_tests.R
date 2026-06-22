# Shared answer tests for the Modern ggplot2 swirl course.
#
# swirl evaluates AnswerTests in an environment containing an object named `e`.
# These helpers intentionally use only public ggplot2 object behaviour where
# practical and isolate the few structural checks needed for interactive grading.

AUTO_DETECT_NEWVAR <- FALSE

.answer_state <- function() {
  frames <- sys.frames()
  for (index in rev(seq_along(frames))) {
    if (exists("e", envir = frames[[index]], inherits = FALSE)) {
      return(get("e", envir = frames[[index]], inherits = FALSE))
    }
  }
  stop("Could not locate swirl answer state.")
}

.answer_value <- function() {
  .answer_state()$val
}

.answer_expr <- function() {
  .answer_state()$expr
}

.expr_names <- function(expr = .answer_expr()) {
  unique(all.names(expr, functions = TRUE))
}

.normalise_expr <- function(expr) {
  paste(deparse(expr, width.cutoff = 500L), collapse = "")
}

all_tests <- function(...) {
  isTRUE(all(unlist(list(...), use.names = FALSE)))
}

value_is <- function(expected, tolerance = sqrt(.Machine$double.eps)) {
  isTRUE(all.equal(.answer_value(), expected, tolerance = tolerance))
}

value_inherits <- function(class) {
  inherits(.answer_value(), class)
}

expr_any <- function(...) {
  user <- .normalise_expr(.answer_expr())
  candidates <- list(...)
  any(vapply(candidates, function(candidate) {
    parsed <- if (is.character(candidate)) parse(text = candidate)[[1L]] else candidate
    identical(user, .normalise_expr(parsed))
  }, logical(1)))
}

expr_uses <- function(...) {
  required <- unlist(list(...), use.names = FALSE)
  all(required %in% .expr_names())
}

expr_avoids <- function(...) {
  forbidden <- unlist(list(...), use.names = FALSE)
  !any(forbidden %in% .expr_names())
}

object_exists <- function(name, class = NULL) {
  if (!exists(name, envir = globalenv(), inherits = FALSE)) {
    return(FALSE)
  }
  if (is.null(class)) {
    return(TRUE)
  }
  inherits(get(name, envir = globalenv(), inherits = FALSE), class)
}

.as_plot <- function(value = .answer_value()) {
  if (inherits(value, "ggplot")) {
    return(value)
  }
  NULL
}

.mapping_labels <- function(plot) {
  mappings <- c(list(plot$mapping), lapply(plot$layers, function(layer) layer$mapping))
  labels <- character()
  for (mapping in mappings) {
    if (is.null(mapping) || length(mapping) == 0L) {
      next
    }
    current <- stats::setNames(
      vapply(mapping, rlang::as_label, character(1)),
      names(mapping)
    )
    labels <- c(labels, current)
  }
  labels
}

.geom_names <- function(plot) {
  tolower(sub("^Geom", "", vapply(
    plot$layers,
    function(layer) class(layer$geom)[1L],
    character(1)
  )))
}

.stat_names <- function(plot) {
  tolower(sub("^Stat", "", vapply(
    plot$layers,
    function(layer) class(layer$stat)[1L],
    character(1)
  )))
}

.position_names <- function(plot) {
  tolower(sub("^Position", "", vapply(
    plot$layers,
    function(layer) class(layer$position)[1L],
    character(1)
  )))
}

.normalise_mapping_value <- function(x) {
  gsub("`", "", x, fixed = TRUE)
}

plot_check <- function(
    geoms = NULL,
    mappings = NULL,
    functions = NULL,
    facet = NULL,
    coord = NULL,
    labels = NULL,
    min_layers = NULL,
    value = .answer_value()) {
  plot <- .as_plot(value)
  if (is.null(plot)) {
    return(FALSE)
  }

  if (!is.null(min_layers) && length(plot$layers) < min_layers) {
    return(FALSE)
  }

  if (!is.null(geoms)) {
    actual_geoms <- .geom_names(plot)
    wanted_geoms <- tolower(sub("^geom_", "", geoms))
    if (!all(wanted_geoms %in% actual_geoms)) {
      return(FALSE)
    }
  }

  if (!is.null(mappings)) {
    actual_mappings <- .mapping_labels(plot)
    for (aesthetic in names(mappings)) {
      candidates <- actual_mappings[names(actual_mappings) == aesthetic]
      if (!any(
        .normalise_mapping_value(candidates) ==
          .normalise_mapping_value(unname(mappings[[aesthetic]]))
      )) {
        return(FALSE)
      }
    }
  }

  if (!is.null(functions) && !all(functions %in% .expr_names())) {
    return(FALSE)
  }

  if (!is.null(facet) && !inherits(plot$facet, facet)) {
    return(FALSE)
  }

  if (!is.null(coord) && !inherits(plot$coordinates, coord)) {
    return(FALSE)
  }

  if (!is.null(labels)) {
    for (label_name in names(labels)) {
      actual <- plot$labels[[label_name]]
      if (is.null(actual) || !identical(as.character(actual), as.character(labels[[label_name]]))) {
        return(FALSE)
      }
    }
  }

  TRUE
}

layer_has <- function(
    geom = NULL,
    parameter,
    expected,
    layer = NULL,
    value = .answer_value()) {
  plot <- .as_plot(value)
  if (is.null(plot)) {
    return(FALSE)
  }

  indices <- seq_along(plot$layers)
  if (!is.null(layer)) {
    indices <- intersect(indices, as.integer(layer))
  }
  if (!is.null(geom)) {
    indices <- indices[.geom_names(plot)[indices] == tolower(sub("^geom_", "", geom))]
  }
  if (length(indices) == 0L) {
    return(FALSE)
  }

  any(vapply(indices, function(index) {
    candidate <- plot$layers[[index]]
    if (identical(parameter, "show.legend")) {
      return(isTRUE(all.equal(candidate$show.legend, expected)))
    }
    if (identical(parameter, "outlier.shape")) {
      actual <- candidate$geom_params$outlier_gp$shape
      return(
        (is.na(expected) && length(actual) == 1L && is.na(actual)) ||
          isTRUE(all.equal(actual, expected))
      )
    }
    if (is.data.frame(candidate$data) && parameter %in% names(candidate$data)) {
      actual <- candidate$data[[parameter]]
      return(isTRUE(all.equal(actual, expected)))
    }
    pools <- list(
      candidate$aes_params,
      candidate$geom_params,
      candidate$stat_params
    )
    values <- lapply(pools, function(pool) pool[[parameter]])
    any(vapply(values, function(actual) {
      !is.null(actual) && isTRUE(all.equal(actual, expected))
    }, logical(1)))
  }, logical(1)))
}

layer_uses_stat <- function(stat, value = .answer_value()) {
  plot <- .as_plot(value)
  !is.null(plot) && tolower(sub("^stat_", "", stat)) %in% .stat_names(plot)
}

layer_uses_position <- function(position, value = .answer_value()) {
  plot <- .as_plot(value)
  !is.null(plot) && tolower(sub("^position_", "", position)) %in% .position_names(plot)
}

scale_for <- function(
    aesthetic,
    transform = NULL,
    discrete = NULL,
    value = .answer_value()) {
  plot <- .as_plot(value)
  if (is.null(plot)) {
    return(FALSE)
  }
  scales <- plot$scales$scales
  matches <- Filter(function(scale) aesthetic %in% scale$aesthetics, scales)
  if (length(matches) == 0L) {
    return(FALSE)
  }
  any(vapply(matches, function(scale) {
    transform_ok <- if (is.null(transform)) {
      TRUE
    } else {
      identical(tolower(scale$trans$name), tolower(transform))
    }
    discrete_ok <- if (is.null(discrete)) {
      TRUE
    } else {
      isTRUE(scale$is_discrete()) == isTRUE(discrete)
    }
    transform_ok && discrete_ok
  }, logical(1)))
}

theme_has <- function(
    element,
    property = NULL,
    expected = NULL,
    value = .answer_value()) {
  plot <- .as_plot(value)
  if (is.null(plot)) {
    return(FALSE)
  }
  theme_element <- plot$theme[[element]]
  if (is.null(theme_element)) {
    return(FALSE)
  }
  if (is.null(property)) {
    return(TRUE)
  }
  actual <- theme_element[[property]]
  !is.null(actual) && isTRUE(all.equal(actual, expected))
}

coord_ratio_is <- function(expected, value = .answer_value()) {
  plot <- .as_plot(value)
  !is.null(plot) &&
    !is.null(plot$coordinates$ratio) &&
    isTRUE(all.equal(plot$coordinates$ratio, expected))
}

file_created <- function(path_object, min_bytes = 100L) {
  if (!exists(path_object, envir = globalenv(), inherits = FALSE)) {
    return(FALSE)
  }
  path <- get(path_object, envir = globalenv(), inherits = FALSE)
  length(path) == 1L &&
    file.exists(path) &&
    isTRUE(file.info(path)$size >= min_bytes)
}

object_plot_check <- function(name, ...) {
  if (!exists(name, envir = globalenv(), inherits = FALSE)) {
    return(FALSE)
  }
  plot_check(..., value = get(name, envir = globalenv(), inherits = FALSE))
}

capstone_complete <- function() {
  if (!exists("final_plot", envir = globalenv(), inherits = FALSE)) {
    return(FALSE)
  }
  plot <- get("final_plot", envir = globalenv(), inherits = FALSE)
  plot_check(
    geoms = c("point", "smooth"),
    mappings = c(x = "gdpPercap", y = "lifeExp", colour = "continent"),
    facet = "FacetWrap",
    labels = c(
      title = "Life expectancy and income in 2007",
      x = "GDP per capita",
      y = "Life expectancy"
    ),
    min_layers = 2L,
    value = plot
  ) &&
    scale_for("x", transform = "log-10", value = plot) &&
    !is.null(plot$theme$legend.position)
}
