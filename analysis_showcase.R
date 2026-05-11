library(haven)
library(dplyr)
library(ggplot2)
library(survey)
library(broom)

data <- read_dta("combine.DTA")
dim(data)

dhs_design <- svydesign(
  ids = ~psu,
  strata = ~strata,
  weights = ~weight,
  data = data,
  nest = TRUE
)


data$abstinence <- factor(
  data$e1,
  levels = c(0,1),
  labels = c("Abstinent", "Had sex")
)


data$abstinence_yes <- ifelse(data$e1 == 0, 1, 0)

dhs_design <- update(
  dhs_design,
  abstinence = data$abstinence,
  abstinence_yes = data$abstinence_yes
)

prop.table(svytable(~abstinence, dhs_design)) * 100

prev <- prop.table(svytable(~abstinence, dhs_design)) * 100

prev_df <- as.data.frame(prev)

names(prev_df) <- c("abstinence", "percentage")
ggplot(prev_df,
       aes(x = abstinence,
           y = percentage,
           fill = abstinence)) +
  geom_col(width = 0.6) +
  geom_text(
    aes(label = paste0(round(percentage, 1), "%")),
    vjust = -0.5,
    size = 5
  ) +
  scale_y_continuous(
    limits = c(0, 100),
    breaks = seq(0, 100, 20)
  ) +
  labs(
    title = "Weighted Prevalence of Sexual Abstinence among Myanmar Youths",
    x = "Sexual abstinence status",
    y = "Weighted percentage",
    fill = "Sexual abstinence"
  ) +
  theme_minimal()
ggsave(
  "Figure1_Weighted_Prevalence.png",
  width = 7,
  height = 5,
  dpi = 300
)

data$age_group <- factor(data$a1,
                         levels = c(0,1),
                         labels = c("15-19", "20-24"))

data$sex <- factor(data$a2,
                   levels = c(0,1),
                   labels = c("Male", "Female"))

data$region <- factor(data$a4,
                      levels = c(0,1,2,3),
                      labels = c("Delta and lowland",
                                 "Hilly",
                                 "Coastal",
                                 "Plains"))

data$residence <- factor(data$a5,
                         levels = c(0,1),
                         labels = c("Urban",
                                    "Rural"))

data$education <- factor(data$a9,
                         levels = c(0,1),
                         labels = c("Low education",
                                    "High education"))

data$employment <- factor(data$a7,
                          levels = c(0,1),
                          labels = c("Unemployed",
                                     "Employed"))

data$wealth <- factor(data$a8,
                      levels = c(0,1,2,3,4),
                      labels = c("Poorest",
                                 "Poorer",
                                 "Middle",
                                 "Richer",
                                 "Richest"))

data$media <- factor(data$b6,
                     levels = c(0,1),
                     labels = c("No media exposure",
                                "Media exposure"))

data$tobacco <- factor(data$b7,
                       levels = c(0,1),
                       labels = c("No tobacco use",
                                  "Tobacco use"))

data$sti_awareness <- factor(data$c12,
                             levels = c(0,1),
                             labels = c("No",
                                        "Yes"))

data$hiv_knowledge <- factor(data$c13,
                             levels = c(0,1,2),
                             labels = c("Low",
                                        "Moderate",
                                        "High"))

data$contraception_knowledge <- factor(data$d5,
                                       levels = c(0,1,2),
                                       labels = c("Low",
                                                  "Moderate",
                                                  "High"))

dhs_design <- update(
  dhs_design,
  age_group = data$age_group,
  sex = data$sex,
  region = data$region,
  residence = data$residence,
  education = data$education,
  employment = data$employment,
  wealth = data$wealth,
  media = data$media,
  tobacco = data$tobacco,
  sti_awareness = data$sti_awareness,
  hiv_knowledge = data$hiv_knowledge,
  contraception_knowledge = data$contraception_knowledge
)

edu_tab <- prop.table(
  svytable(~education + abstinence, dhs_design),
  margin = 1
) * 100

edu_df <- as.data.frame(edu_tab)

ggplot(edu_df,
       aes(x = education,
           y = Freq,
           fill = abstinence)) +
  geom_col(position = "dodge") +
  geom_text(
    aes(label = paste0(round(Freq, 1), "%")),
    position = position_dodge(width = 0.9),
    vjust = -0.4,
    size = 4
  ) +
  scale_y_continuous(
    limits = c(0, 100),
    breaks = seq(0, 100, 20)
  ) +
  labs(
    title = "Weighted Sexual Abstinence by Education Level",
    x = "Education level",
    y = "Weighted percentage",
    fill = "Sexual abstinence"
  ) +
  theme_minimal()
ggsave(
  "Figure2_Education_Abstinence.png",
  width = 8,
  height = 5,
  dpi = 300
)


wealth_tab <- prop.table(
  svytable(~wealth + abstinence, dhs_design),
  margin = 1
) * 100

wealth_df <- as.data.frame(wealth_tab)

ggplot(wealth_df,
       aes(x = wealth,
           y = Freq,
           fill = abstinence)) +
  geom_col(position = "dodge") +
  geom_text(
    aes(label = paste0(round(Freq, 1), "%")),
    position = position_dodge(width = 0.9),
    vjust = -0.4,
    size = 4
  ) +
  scale_y_continuous(
    limits = c(0, 100),
    breaks = seq(0, 100, 20)
  ) +
  labs(
    title = "Weighted Sexual Abstinence by Wealth Index",
    x = "Wealth index",
    y = "Weighted percentage",
    fill = "Sexual abstinence"
  ) +
  theme_minimal()

ggsave(
  "Figure3_Wealth_Abstinence.png",
  width = 8,
  height = 5,
  dpi = 300
)

media_tab <- prop.table(
  svytable(~media + abstinence, dhs_design),
  margin = 1
) * 100

media_df <- as.data.frame(media_tab)

ggplot(media_df,
       aes(x = media,
           y = Freq,
           fill = abstinence)) +
  geom_col(position = "dodge") +
  geom_text(
    aes(label = paste0(round(Freq, 1), "%")),
    position = position_dodge(width = 0.9),
    vjust = -0.4,
    size = 4
  ) +
  scale_y_continuous(
    limits = c(0, 100),
    breaks = seq(0, 100, 20)
  ) +
  labs(
    title = "Weighted Sexual Abstinence by Media Exposure",
    x = "Media exposure",
    y = "Weighted percentage",
    fill = "Sexual abstinence"
  ) +
  theme_minimal()

ggsave(
  "Figure4_Media_Abstinence.png",
  width = 8,
  height = 5,
  dpi = 300
)

tobacco_tab <- prop.table(
  svytable(~tobacco + abstinence, dhs_design),
  margin = 1
) * 100

tobacco_df <- as.data.frame(tobacco_tab)

ggplot(tobacco_df,
       aes(x = tobacco,
           y = Freq,
           fill = abstinence)) +
  geom_col(position = "dodge") +
  geom_text(
    aes(label = paste0(round(Freq, 1), "%")),
    position = position_dodge(width = 0.9),
    vjust = -0.4,
    size = 4
  ) +
  scale_y_continuous(
    limits = c(0, 100),
    breaks = seq(0, 100, 20)
  ) +
  labs(
    title = "Weighted Sexual Abstinence by Tobacco Use",
    x = "Tobacco use",
    y = "Weighted percentage",
    fill = "Sexual abstinence"
  ) +
  theme_minimal()

ggsave(
  "Figure5_Tobacco_Abstinence.png",
  width = 8,
  height = 5,
  dpi = 300
)

model_weighted <- svyglm(
  abstinence_yes ~ age_group +
    sex +
    region +
    residence +
    education +
    employment +
    wealth +
    media +
    tobacco +
    sti_awareness +
    hiv_knowledge +
    contraception_knowledge,
  design = dhs_design,
  family = quasibinomial()
)

summary(model_weighted)

or_table <- broom::tidy(
  model_weighted,
  exponentiate = TRUE,
  conf.int = TRUE
)

or_table_clean <- or_table %>%
  mutate(
    `P-value` = ifelse(
      p.value < 0.001,
      "<0.001",
      round(p.value, 3)
    )
  ) %>%
  rename(
    `Odds Ratio` = estimate,
    `Standard Error` = std.error,
    `Z statistic` = statistic,
    `Lower CI` = conf.low,
    `Upper CI` = conf.high
  )

or_table_clean

write.csv(
  or_table_clean,
  "Weighted_Logistic_Regression_Results.csv",
  row.names = FALSE
)


forest_df <- or_table %>%
  filter(term != "(Intercept)")

ggplot(forest_df,
       aes(x = estimate,
           y = reorder(term, estimate))) +
  
  geom_point(size = 3) +
  
  geom_errorbarh(
    aes(xmin = conf.low,
        xmax = conf.high),
    height = 0.2
  ) +
  
  geom_vline(
    xintercept = 1,
    linetype = "dashed",
    color = "red"
  ) +
  
  scale_x_continuous(
    breaks = seq(0, 4, 0.5)
  ) +
  
  labs(
    title = "Factors Associated with Sexual Abstinence",
    x = "Adjusted Odds Ratio (95% CI)",
    y = "Variables"
  ) +
  
  theme_minimal()

ggsave(
  "Figure6_ForestPlot_Adjusted_OR.png",
  width = 10,
  height = 7,
  dpi = 300
)