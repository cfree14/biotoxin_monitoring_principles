
# Clear workspace
rm(list = ls())

# Setup
################################################################################

# Packages
library(stringr)
library(tidyverse)

# Directories
indir <- "data/aquamaps/raw"
outdir <- "data/aquamaps/raw"
tabledir <- "tables"
plotdir <- "figures"

# Read species key
spp_key <- read.csv("/Users/cfree/Library/CloudStorage/Dropbox/Chris/UCSB/projects/wc_biotoxin_depuration/data/merged/species_key/species_key1.csv")


# Build data
################################################################################

# Files to merge
files2merge <- list.files(indir)

# Loop through and merge
ras_all <- purrr::map_df(files2merge, function(x){
  
  df <- read.csv(file.path(outdir, x))
  
})

lats <- ras_all %>% 
  group_by(species) %>% 
  summarize(lat_dd_s=min(lat_dd),
            lat_dd_n=max(lat_dd)) %>% 
  ungroup()


ggplot(lats, aes(x=pmax(lat_dd_s, 32), xend=lat_dd_n, y=reorder(species, lat_dd_n) )) +
  geom_segment() +
  # Ref line
  geom_vline(xintercept=42) +
  # Theme
  theme_bw()





