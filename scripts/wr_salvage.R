# WR salvage, genetically confirmed from Kevin Reece
library(readxl)
library(janitor)
wr_salv <- read_excel("WY10-24 Genetically confirmed WR for Rosie.xlsx") %>% 
  mutate(WaterYear = as.integer(WaterYear),
         Forklength = as.integer(Forklength),
         across("Model Race":"Month", factor)) %>% 
  clean_names() %>% 
  print()

# SCRATCH ####

