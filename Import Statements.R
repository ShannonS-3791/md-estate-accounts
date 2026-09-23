# Transform Bank Data to proper format (columns, etc) for Estate Accounting Sheet

## Load Packages +++++++++++++++++++++++++++++++++++++++++++++++++++++
packages <- c("tidyverse", "dplyr", "janitor", 
              "stringr", "lubridate", "fuzzyjoin",
              "googlesheets4")

###### Install Packages (if necessary)
for (pkg in packages) {
  # Install packages, if necessary
  if (!require(pkg, character.only = TRUE)) {
    install.packages(pkg)
  }
  ###### Load Packages to Library
  library(pkg, character.only = TRUE)
}

## Set Up ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
### Get mapping csv for file and account names
map_bk <- read.csv("map_bk.csv")

### Pull only file names
file_paths <- map_bk %>%
  mutate(csv = str_c(file_name,".csv")) %>%
  pull(csv)
  

## Read Data +++++++++++++++++++++++++++++++++++++++++++++++++++++++++
combo_data <- purrr::map_df(file_paths, 
                            ~read.csv(.x, stringsAsFactors = FALSE) %>% 
                              # Use file_path name to create a file_name column
                              mutate(file_name = .x)) %>%
  clean_names(case = c("snake")) %>%
  mutate(across(where(is.character), ~ coalesce(.x, ""))) %>%
  mutate(file_name = str_remove (file_name,"\\.csv")) %>% #Remove 'csv' from file_name
  left_join(map_bk, by = "file_name") %>% #Map file_name to get the prefferred Account Name
  
  #Modify description and date columns
  mutate(description = ifelse(memo=="",description,str_c(description," - ",memo)),
         date = mdy(posting_date)) %>%
  mutate(schedule         = "",
         rel_asset = "",
         catg = "",
         merchant_name   = "",
         in_kind   = "",
         notes = "",
         tax_entity = "") %>%
  arrange(date) %>%
  select(date, schedule, account_name, rel_asset, merchant_name, description, catg, tax_entity, check_number,  amount)


## Write File ++++++++++++++++++++++++++++++++++++++++++++++++++++++++
write.csv(combo_data,  file= "current_bk_trans.csv", na = "",row.names = FALSE)

### Will you append directly to google? If so, make this "TRUE"
wrt_gs <- FALSE
url <- "https://docs.google.com/spreadsheets/d/1gslR2TJWc70jM12IKLtXO-RuGdXoXpNNT4n2PDF1HoA" # Change to your URL
sheet_name <- "Banking Transactions"

if (wrt_gs) {
  sheet_append(ss = url, data = combo_data, sheet = sheet_name)
}

