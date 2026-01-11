# Club Football Match Data Analysis

# Import
soccer <- read.csv("Matches.csv")
head(soccer)
colnames(soccer)

# Total Goals and Total Shots on Target
soccer$TotalGoals <- soccer$FTHome + soccer$FTAway
soccer$TotalShotsOnTarget <- soccer$HomeTarget + soccer$AwayTarget

# Display Stats
head(soccer[, c("FTHome", "FTAway", "TotalGoals", "HomeTarget", "AwayTarget", "TotalShotsOnTarget")])

# Goal Statistics
mean_goals <- mean(soccer$TotalGoals, na.rm = TRUE)
median_goals <- median(soccer$TotalGoals, na.rm = TRUE)
sd_goals <- sd(soccer$TotalGoals, na.rm = TRUE)
max_goals <- max(soccer$TotalGoals, na.rm = TRUE)

# Shots on Target Statistics
mean_shotsTarget <- mean(soccer$TotalShotsOnTarget, na.rm = TRUE)
median_shotsTarget <- median(soccer$TotalShotsOnTarget, na.rm = TRUE)
sd_shotsTarget <- sd(soccer$TotalShotsOnTarget, na.rm = TRUE)
max_shotsTarget <- max(soccer$TotalShotsOnTarget, na.rm = TRUE)

list(
  Goals = c(Mean = mean_goals, Median = median_goals, SD = sd_goals, Max = max_goals),
  ShotsOnTarget = c(Mean = mean_shotsTarget, Median = median_shotsTarget, SD = sd_shotsTarget, Max = max_shotsTarget)
)
install.packages("ggplot2")
library(ggplot2)

# Histogram of Total Goals per Game
ggplot(soccer, aes(x = TotalGoals)) +
  geom_histogram(binwidth = 1, fill = "steelblue", color = "black") +
  labs(title = "Histogram of Total Goals per Game",
       x = "Total Goals in a Match",
       y = "Number of Matches") +
  theme_minimal()
# Histogram of Total Short on Target per Game
ggplot(soccer, aes(x = TotalShotsOnTarget)) +
  geom_histogram(binwidth = 1, fill = "lightgreen", color = "black") +
  labs(title = "Histogram of Shots on Target per Game",
       x = "Total Shots on Target in a Match",
       y = "Number of Matches") +
  theme_minimal()

