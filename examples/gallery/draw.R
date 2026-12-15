# Redraw the repository figures with base R and Cairo. No sampling or downloads.
# Run from the checkout root. Optional arguments: output directory, fan CSV.
args <- commandArgs(TRUE)
stopifnot(length(args) <= 2L, capabilities("cairo"))
out <- if (length(args)) args[[1]] else "examples/gallery"
fan_file <- if (length(args) == 2L) args[[2]] else "examples/gallery/fan.csv"
dir.create(out, showWarnings = FALSE, recursive = TRUE)

# Coordinates in design pixels, measured from the top left. Render at 2x.
ink <- "#13233C"
slate <- "#526780"
paper <- "#F5F8FC"
teal <- "#007971"
canvas <- function(name, height, bg = paper) {
  png(file.path(out, paste0(name, ".png")), 2000, 2 * height,
      type = "cairo", res = 144, bg = bg, pointsize = 10)
  par(mar = rep(0, 4), xaxs = "i", yaxs = "i", family = "sans", lend = "round")
  plot.new()
  plot.window(c(0, 1000), c(height, 0))
}
label <- function(x, y, s, size = 16, col = ink, align = 0, bold = FALSE, mono = FALSE)
  text(x, y, s, adj = c(align, .5), cex = size / 10, col = col,
       font = if (bold) 2 else 1, family = if (mono) "DejaVu Sans Mono" else "sans")
dot <- function(x, y, r, fill, border = NA)
  symbols(x, y, circles = rep_len(r, length(x)), add = TRUE,
          inches = FALSE, fg = border, bg = fill)
map <- function(v, limits, to) to[1] + (v - limits[1]) * diff(to) / diff(limits)
band <- function(x, a, b, col)
  polygon(c(x, rev(x)), c(a, rev(b)), col = col, border = NA)

fan <- function() {
  d <- read.csv(fan_file)
  q <- as.matrix(d[, c("q05","q10","q20","q35","q50","q65","q80","q90","q95")])
  stopifnot(identical(d$index, 1:400), all(is.finite(c(q, d$y))), all(q[,2:9] >= q[,1:8]))
  canvas("fan", 396, "#0B142B")
  on.exit(dev.off())
  x <- map(d$index, range(d$index), c(35, 875))
  limits <- range(d$y, q)
  Y <- function(v) map(v, limits, c(344, 59))
  colors <- c("#C3A5FF","#A597FF","#85AFFF","#60DDFF","#FFFFFF",
              "#50FFE3","#95FFCE","#FFE694","#FFAC89")
  fills <- c("#5532A3","#5449D6","#355FDE","#048FC8",
             "#009F9C","#36B998","#E7AB58","#DD6D52")
  for (i in seq(50,400,50)) {
    segments(x[i], 55, x[i], 354, col = "#25314A", lty = "13")
    label(x[i], 372, i, 14, "#ADBDD9", .5, mono = TRUE)
  }
  label(35, 372, "Index", 14, "#ADBDD9", mono = TRUE)
  label(35, 29, "JOINT FIT", 15, "#D9E6FC", bold = TRUE, mono = TRUE)
  label(965, 29, "400 observations", 15, "#BACAE6", 1)
  for (i in 1:8) band(x, Y(q[,i]), Y(q[,i+1]), fills[i])
  for (i in c(1:4,6:9,5))
    lines(x, Y(q[,i]), col = colors[i], lwd = if (i == 5) 3.5 else 1.65)
  dot(x, Y(d$y), 2.05, "#F1F6FFCA", "#10193D66")
  # Spread labels only, never the fitted endpoints.
  end <- Y(q[nrow(q),])
  at <- pmin(338, max(242, mean(end) + 92)) - (0:8) * 23
  for (i in 1:9) {
    lines(c(875, 885, 914, 925), c(end[i], end[i], at[i], at[i]),
          col = colors[i], lwd = 1.1)
    label(934, at[i], substring(colnames(q)[i], 2), 15, colors[i], bold = TRUE, mono = TRUE)
  }
  label(945, min(at)-26, "Percentile", 13, "#BACAE6", .5)
}

air <- function() {
  d <- read.csv("engineering/E45_SPod_1Hz_Window/results_3265072/fits.csv.gz")
  stopifnot(identical(d$sec, 600:3599), all(d$observed),
            all(is.finite(d$y)), all(d$H_t05_lo <= d$H_t05_hi))
  peak <- which.max(d$y)
  stopifnot(d$sec[peak] == 1753L)
  canvas("spod", 344)
  on.exit(dev.off())
  x <- map(d$sec, c(600,3600), c(83,963))
  Y <- function(v) map(v, c(1375,1920), c(285,55))
  label(31, 29, "SPod   /   Sensor d", 19, bold = TRUE)
  label(962, 29, "Rubbertown, KY     ·     15 June 2018", 16, slate, 1)
  for (v in seq(1400,1900,100)) {
    segments(83,Y(v),963,Y(v),col="#DCE4EF")
    label(69,Y(v),v,14,slate,1,mono=TRUE)
  }
  tick <- seq(83,963,length.out=6)
  label(tick,310,c("13:20","13:30","13:40","13:50","14:00","14:10"),14,slate,.5,mono=TRUE)
  # Magnify the baseline separately, preserving the complete signal at left.
  hi <- d$sec >= 1680 & d$sec <= 1860
  band(x, Y(d$y), Y(d$H_t05_fit), "#D7DFE9")
  band(x[hi], Y(d$y[hi]), Y(d$H_t05_fit[hi]), "#FFC06B")
  lines(x, Y(d$y), col = "#657894", lwd = 1.2)
  lines(x[hi],Y(d$y[hi]),col = "#B6560A",lwd = 1.35)
  lines(x, Y(d$H_t05_fit), col = teal, lwd = 3.3)
  dot(x[peak],Y(d$y[peak]),4.6,"#C9570F")
  segments(x[peak]-9,Y(d$y[peak]),x[peak]-47,Y(d$y[peak]),col="#B6560A")
  label(x[peak]-56,Y(d$y[peak]),"1,899 counts",17,ink,1,TRUE)
  label(x[peak]-56,Y(d$y[peak])+22,"13:39:13",15,slate,1,mono=TRUE)
  segments(95,161,123,161,col="#657894",lwd=1.7)
  label(135,161,"Sensor reading",16)
  segments(95,187,123,187,col=teal,lwd=3.3)
  label(135,187,"5th percentile",16)
  rect(567,57,965,215,col="white",border="#D3DDEB")
  label(585,79,"Baseline at the first peak",16,ink,bold=TRUE)
  label(585,101,"Pointwise 95% posterior interval",14,slate)
  zoom <- d$sec >= 1740 & d$sec <= 1780
  u <- map(d$sec[zoom],c(1740,1780),c(624,931))
  Z <- function(v) map(v,c(1512,1542),c(178,115))
  label(613,Z(c(1520,1535)),c(1520,1535),13,slate,1,mono=TRUE)
  band(u,Z(d$H_t05_lo[zoom]),Z(d$H_t05_hi[zoom]),"#87DFCF")
  lines(u,Z(d$H_t05_fit[zoom]),col=teal,lwd=2.2)
  label(c(635,911),196,c("13:39:00","13:39:40"),13,slate,.5,mono=TRUE)
}

crossings <- function() {
  path <- "engineering/E47_Extreme_Ours_n500/results_3253204"
  ind <- read.csv(file.path(path, "ind_cross_k1e3.csv"))
  # Each count over all six levels appears on multiple per-level rows.
  designs <- expand.grid(noise = c("Normal","Mixed","Beta"), baseline = c("VS","S"),
                         stringsAsFactors = FALSE)
  counts <- vapply(seq_len(nrow(designs)), function(i) {
    b <- designs$baseline[i]
    e <- designs$noise[i]
    joint <- read.csv(file.path(path, sprintf("joint_fits_k1e3_%s_%s.csv", b, e)))
    sep <- unique(ind[ind$baseline == b & ind$noise == e, c("seed","cross_all6")])
    both <- unique(joint[c("data_seed","cross_all6")])
    stopifnot(identical(sort(sep$seed), 1:100), identical(sort(both$data_seed), 1:100),
              all(joint$evaluable), all(joint$min_gap_draws >= 0))
    cbind(sep$cross_all6[order(sep$seed)], both$cross_all6[order(both$data_seed)])
  }, matrix(0, 100, 2))
  stopifnot(all(is.finite(counts)), all(counts >= 0), sum(counts[,2,]) == 0)
  canvas("crossings", 373)
  on.exit(dev.off())
  centers <- c(301,419,537,674,792,910)
  label(34,35,"Data sets with",19,bold=TRUE)
  label(34,60,"a crossing",19,bold=TRUE)
  label(centers[c(2,5)],30,c("Varying smoothness","Sinusoid"),18,ink,.5,TRUE)
  label(centers,61,rep(c("Gaussian","Mixture","Beta"),2),16,slate,.5)
  segments(605,20,605,312,col="#D1DCE9")
  for (j in 1:2) {
    cy <- c(137,263)[j]
    label(34,cy-20,c("Separate fits","Joint fit")[j],18,bold=TRUE)
    total <- sum(counts[,j,] > 0)
    label(34,cy+15,sprintf("%d / 600",total),26,c("#AF401D",teal)[j],bold=TRUE)
    for (i in 1:6) {
      x <- centers[i] + ((0:99) %% 10 - 4.5)*9.9
      y <- cy + ((0:99) %/% 10 - 4.5)*9.9
      crossed <- counts[,j,i]>0
      rect(x[crossed]-3.9,y[crossed]-3.9,x[crossed]+3.9,y[crossed]+3.9,
           col="#D75432",border=NA)
      if (any(!crossed)) dot(x[!crossed],y[!crossed],3.35,teal)
    }
  }
  rect(34,340,45,351,col="#D75432",border=NA)
  dot(259,345,5,teal)
  label(c(56,275),345,c("At least one crossing","No crossings"),15,slate)
  label(962,345,"100 simulated data sets per grid",15,slate,1)
}

proofs <- function() {
  # Selected direct imports of the two proof files, from left to right.
  inputs <- list(c("Denominator","Localization","Shells","Reduction"),
                 c("Product","SupNorm","Constraint","Posterior"))
  paths <- c("RandLam/Final", "RandLamJoint/Main")
  for (i in 1:2) {
    src <- readLines(paste0("lean/BQTF/",paths[i],".lean"))
    deps <- paste0("import BQTF.", dirname(paths[i]), ".", inputs[[i]])
    if (i == 2) deps <- c(deps, "import BQTF.RandLam.Final")
    stopifnot(all(deps %in% src))
  }
  canvas("proofs", 254, "#0B142B")
  on.exit(dev.off())
  label(35,29,"LEAN 4",15,"#C9DAF5",bold=TRUE,mono=TRUE)
  label(965,29,"Selected proof dependencies",16,"#C9DAF5",1)
  for (i in 1:2) {
    accent <- c("#B6A6FF","#62E7C9")[i]
    ys <- seq(78,207,length.out=4)
    edge <- c(194,804)[i]
    direction <- c(1,-1)[i]
    dest <- edge+direction*81
    label(edge-direction*15,ys,inputs[[i]],16,"#F2F6FF",if(i==1) 1 else 0,mono=TRUE)
    t <- seq(0,1,length.out=81)
    for (yy in ys) {
      lines(edge+(dest-edge)*t, yy+(142-yy)*(3*t^2-2*t^3),
            col=adjustcolor(accent,.67),lwd=1.7)
      dot(edge,yy,3.5,accent)
    }
    dot(dest,142,5,accent)
    cx <- c(372,628)[i]
    label(cx,108,paste("THEOREM",i),15,accent,.5,TRUE,TRUE)
    label(cx,142,c("Single level","Joint levels")[i],23,"white",.5,TRUE)
    label(cx,176,paste0(basename(paths[i]),".lean"),15,"#BDCDE8",.5,mono=TRUE)
  }
  segments(459,142,535,142,col="#A7C5E9",lwd=2)
  lines(c(528,537,528),c(135,142,149),col="#A7C5E9",lwd=2)
}

fan()
air()
crossings()
proofs()
