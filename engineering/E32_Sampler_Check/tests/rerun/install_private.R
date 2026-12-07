# E32 T1 (ED approval 12-07): install clarabel, GIGrvg, invgamma, MCMCpack (and any missing dependencies) from CRAN, Windows binaries,
# into a PRIVATE library only (argument 1). The user and system libraries are not touched. Prints version and source of each.
lib <- normalizePath(commandArgs(TRUE)[1], winslash = "/", mustWork = TRUE)
pk <- c("clarabel", "GIGrvg", "invgamma", "MCMCpack"); repo <- "https://cloud.r-project.org"
before <- rownames(installed.packages(lib.loc = lib))
install.packages(pk, lib = lib, repos = repo, type = "binary", dependencies = c("Depends", "Imports", "LinkingTo"))
ip <- installed.packages(lib.loc = lib)
new <- setdiff(rownames(ip), before)
cat("PRIVATE LIB:", lib, "\nrepository:", repo, "(type = binary)\n")
for (p in rownames(ip)) cat(sprintf("  %-12s %-10s %s\n", p, ip[p, "Version"], if (p %in% pk) "requested" else "dependency"))
.libPaths(c(lib, .libPaths()))
for (p in pk) cat(sprintf("  load %-10s %s (from %s)\n", p, requireNamespace(p, quietly = TRUE), tryCatch(dirname(find.package(p)), error = function(e) "NOT FOUND")))
