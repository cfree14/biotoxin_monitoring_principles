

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

# Read data
da_orig <- readxl::read_excel(file.path(indir, "toxicity_results_from_lit.xlsx"), sheet="DA")
pst_orig <- readxl::read_excel(file.path(indir, "toxicity_results_from_lit.xlsx"), sheet="PST")

# Format DA data
################################################################################

# TO-DO
# Format date

# Format data
da <- da_orig %>% 
  # Format species
  mutate(sci_name=stringr::str_trim(sci_name),
         sci_name=recode(sci_name, 
                         "Eopsetta exillis" = "Lyopsetta exilis",      
                         "Errex zachirus" = "Glyptocephalus zachirus",      
                         "Pleuronectes decurrens" = "Pleuronichthys decurrens", 
                         "Pleuronectes vetulus" = "Parophrys vetulus"))

# Check names
freeR::check_names(da$sci_name)

# Check species
spp_key <- da %>% 
  count(comm_name, sci_name)
freeR::which_duplicated(spp_key$comm_name)
freeR::which_duplicated(spp_key$sci_name)

# Tissue
table(da$tissue)


# Format PST data
################################################################################

# Format
pst <- pst_orig %>% 
  # Format species
  mutate(sci_name=recode(sci_name,
                         "Cancer magister" = "Metacarcinus magister",     
                         "Clupea pallas" = "Clupea pallasii",      
                         "Pleuronectes vetulus" = "Parophrys vetulus",
                         "Polinices lewisii" = "Neverita lewisii",   
                         "Thais lima" = "Nucella lima")) %>% 
  # Format toxicitiy
  mutate(max_toxicity_ug100g=recode(max_toxicity_ug100g,
                                    "positive"="",
                                    "trace"="",
                                    "N/A"="") %>% as.numeric(.))

# Check names
freeR::check_names(pst$sci_name)

# Check species
spp_key <- pst %>% 
  count(comm_name, sci_name)
freeR::which_duplicated(spp_key$comm_name)
freeR::which_duplicated(spp_key$sci_name)

# Tissue
table(pst$tissue)

# Export
################################################################################






