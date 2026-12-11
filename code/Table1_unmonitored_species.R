

# Clear workspace
rm(list = ls())

# Setup
################################################################################

# Packages
library(stringr)
library(tidyverse)

# Directories
indir <- "data/toxicities_from_lit/raw"
outdir <- "data/toxicities_from_lit/processed"
tabledir <- "tables"

# Read data
pst <- readRDS(file=file.path(outdir, "max_pst_observed_in_literature.Rds"))
da <- readRDS(file=file.path(outdir, "max_da_observed_in_literature.Rds"))

# Export
################################################################################

# Build table
da_use <- da %>% 
  # Harvested
  filter(harvested_yn=="yes") %>% 
  # Above action level
  filter(max_toxicity_ppm>20) %>% 
  # Summarize
  arrange(comm_name, sci_name, desc(max_toxicity_ppm)) %>% 
  group_by(comm_name, sci_name, tissue) %>% 
  summarize(max_toxicity_ppm=max(max_toxicity_ppm),
            locations=paste(unique(location), collapse="; "),
            studies=paste(unique(study), collapse=", ")) %>% 
  ungroup() %>% 
  # Arrange
  arrange(desc(max_toxicity_ppm)) %>% 
  # Format for merge
  mutate(toxin="Domoic acid") %>% 
  select(toxin, everything()) %>% 
  rename(max_toxicity = max_toxicity_ppm)
da_use

# Build table
pst_use <- pst %>% 
  # Harvested
  filter(harvested_yn=="yes") %>% 
  # Above action level
  filter(max_toxicity_ug100g>40) %>% 
  # Summarize
  arrange(comm_name, sci_name, desc(max_toxicity_ug100g)) %>% 
  group_by(comm_name, sci_name, tissue) %>% 
  summarize(max_toxicity_ug100g=max(max_toxicity_ug100g),
            locations=paste(unique(location), collapse="; "),
            studies=paste(unique(study), collapse=", ")) %>% 
  ungroup() %>% 
  # Arrange
  arrange(desc(max_toxicity_ug100g)) %>% 
  # Format for merge
  mutate(toxin="PST") %>% 
  select(toxin, everything()) %>% 
  rename(max_toxicity = max_toxicity_ug100g)

# Build 
data <- bind_rows(pst_use, da_use) %>% 
  # Format
  mutate(species=paste0(comm_name, " (", sci_name, ")"),
         max_toxicity=ifelse(toxin=="PST", paste(max_toxicity, "ug/100g"), paste(max_toxicity, "ppm"))) %>% 
  # Select
  select(toxin, species, tissue, max_toxicity, locations, studies)

# Export
write.csv(data, file=file.path(tabledir, "Table1_unmonitored_species.csv"), row.names=F)


