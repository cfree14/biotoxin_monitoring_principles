
# Clear workspace
rm(list = ls())

# Setup
################################################################################

# Packages
library(stringr)
library(tidyverse)

# Directories
outdir <- "/Users/cfree/Library/CloudStorage/Dropbox/Chris/UCSB/projects/wc_biotoxin_depuration/data/merged/processed"
plotdir <- "figures"

# Read toxicity data
da_orig <- readRDS(file=file.path(outdir, "WC_domoic_acid_data.Rds"))
dsp_orig <- readRDS(file=file.path(outdir, "WC_dsp_data.Rds"))
psp_orig <- readRDS(file=file.path(outdir, "WC_psp_data.Rds"))

# Build max by state
################################################################################

# Build data
da <- da_orig %>% 
  # Maximum toxicity
  group_by(state, comm_name, species) %>% 
  summarize(max_toxicity_ppm=max(toxicity_ppm)) %>% 
  ungroup()

ggplot(da, mapping=aes(y=comm_name, x=state, label=max_toxicity_ppm, 
                       fill=max_toxicity_ppm, size=max_toxicity_ppm)) +
  geom_point(pch=21, lwd=0.1) +
  # geom_text(data=da , mapping=aes(y=comm_name, x=state, label=max_toxicity_ppm), 
  #           show.legend = F, inherit.aes = F, color="black") +
  # Legend
  scale_fill_gradientn(colors=RColorBrewer::brewer.pal(9, "Spectral") %>% rev()) +
  # Labels
  labs(x="State", y="") +
  # Theme
  theme_bw()
  



