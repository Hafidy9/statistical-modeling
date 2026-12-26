# Q SCI 482: cleaned coursework analysis; input checks added for reuse.
# Usage: Rscript analysis.R /path/to/kelp.csv
args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 1L) stop("Provide a CSV path")
kelp <- read.csv(args[1])
required <- c("kelp_kg", "depth_m", "otters")
stopifnot(all(required %in% names(kelp)))
print(colSums(is.na(kelp)))
kelp_clean <- na.omit(kelp)
stopifnot(is.numeric(kelp_clean$kelp_kg), is.numeric(kelp_clean$depth_m),
          all(kelp_clean$kelp_kg > 0),
          all(kelp_clean$otters %in% c("absent","present")),
          length(unique(kelp_clean$otters)) == 2L)
kelp_clean$otters <- factor(kelp_clean$otters, levels = c("absent","present"))
print(nrow(kelp_clean))

# Raw-scale interaction and diagnostics
M5 <- lm(kelp_kg ~ depth_m * otters, data = kelp_clean)
print(summary(M5))
print(shapiro.test(residuals(M5)))
print(car::ncvTest(M5))

# Log-scale candidate models
M1 <- lm(log(kelp_kg) ~ depth_m * otters, data = kelp_clean)
M2 <- lm(log(kelp_kg) ~ depth_m + otters, data = kelp_clean)
M3 <- lm(log(kelp_kg) ~ depth_m, data = kelp_clean)
M4 <- lm(log(kelp_kg) ~ otters, data = kelp_clean)
print(summary(M1))
print(shapiro.test(residuals(M1)))
print(car::ncvTest(M1))
print(lmtest::lrtest(M2, M1))

# Compare only models on the same response scale.
a <- c(M1 = MuMIn::AICc(M1), M2 = MuMIn::AICc(M2),
       M3 = MuMIn::AICc(M3), M4 = MuMIn::AICc(M4))
print(data.frame(model = names(a), AICc = as.numeric(a),
                 delta = as.numeric(a - min(a))))
print(t.test(log(kelp_kg) ~ otters, data = kelp_clean, var.equal = TRUE))

# Back-transformed log-scale fitted values (not arithmetic means).
new_data <- data.frame(depth_m = c(10, 10),
                       otters = factor(c("absent","present"),
                                       levels = levels(kelp_clean$otters)))
p <- predict(M1, newdata = new_data)
print(transform(new_data, predicted_log = p, exp_predicted_log = exp(p)))
print(exp(p[2] - p[1]))

pdf("diagnostics.pdf")
par(mfrow = c(2, 2)); plot(M5)
par(mfrow = c(2, 2)); plot(M1)
dev.off()
