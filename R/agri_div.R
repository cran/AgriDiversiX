agri_div <- function(data,
                     summary = c("none","year","zone","overall")) {

  summary <- match.arg(summary)

  # -----------------------------
  # Input validation
  # -----------------------------
  if(!all(c("Year","Zone") %in% names(data))){
    stop("Data must contain 'Year' and 'Zone' columns")
  }

  crops <- setdiff(names(data), c("Year","Zone"))

  if(length(crops) < 2){
    stop("At least two crop columns are required")
  }

  # -----------------------------
  # Prepare crop matrix
  # -----------------------------
  mat <- as.matrix(data[, crops])

  row_sum <- rowSums(mat)

  row_sum[row_sum == 0] <- NA

  p <- mat / row_sum

  # avoid log(0)
  p[p == 0] <- 1e-10

  # -----------------------------
  # Diversification Indices
  # -----------------------------
  HI  <- rowSums(p^2)

  SI  <- 1 - HI

  EN  <- rowSums(p * log(1/p)) / log(ncol(mat))

  OI  <- rowSums((p - 1/ncol(mat))^2) / (1/ncol(mat))

  IMP <- apply(p, 1, max)

  # -----------------------------
  # Create result
  # -----------------------------
  result <- data

  result$HI  <- round(HI, 3)
  result$SI  <- round(SI, 3)
  result$EN  <- round(EN, 3)
  result$OI  <- round(OI, 3)
  result$IMP <- round(IMP, 3)

  # -----------------------------
  # Diversification interpretation
  # -----------------------------
  interpret_div <- function(idx){
    ifelse(idx <= 0.33, "Low",
           ifelse(idx <= 0.66, "Moderate", "High"))
  }

  result$Diversification <- interpret_div(result$SI)

  # -----------------------------
  # Summary options
  # -----------------------------
  if(summary == "year"){
    result <- aggregate(cbind(HI,SI,EN,OI,IMP) ~ Year,
                        data = result,
                        mean,
                        na.rm = TRUE)
  }

  if(summary == "zone"){
    result <- aggregate(cbind(HI,SI,EN,OI,IMP) ~ Zone,
                        data = result,
                        mean,
                        na.rm = TRUE)
  }

  if(summary == "overall"){
    result <- data.frame(
      HI  = mean(result$HI, na.rm = TRUE),
      SI  = mean(result$SI, na.rm = TRUE),
      EN  = mean(result$EN, na.rm = TRUE),
      OI  = mean(result$OI, na.rm = TRUE),
      IMP = mean(result$IMP, na.rm = TRUE)
    )
  }

  return(result)
}
