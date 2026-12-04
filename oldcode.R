# Old code


### Estate Variables
name <- "Jane A Doe"
dod <- "January 1, 2026" #Date of Death
estate_number <- "12345" #From the Probate Court
bk <- "DecBankName" #Bank of Decedent

#Dates
dod_num <- format(as.Date(dod, format = "%B %d, %Y"), format = "%m/%d/%Y")
today   <- format(today(), format = "%m/%d/%Y")

# Other Estate information
cty <- "Baltimore City" #County in which Decedent lived / probate was established
row <- str_c("Register of Wills, ", cty)
pr <- "Mary C Doe" #Name of Personal Representative
estate_bk = "SECU of MD"

# Description Categories that Matter ++++++++++++++++++++++++++++++++++
desc_probate_fee <- "probate fee"
desc_pr_fee      <- "personal representative fee"
desc_iTax        <- "inheritance tax"
desc_dist        <- "distribution"






write.csv(data_full,    "bank_accounts.csv",   na = "", row.names = FALSE)
write.csv(inv,          "inv.csv",       na = "", row.names = FALSE)
write.csv(disposal,     "asset_disposal.csv",  na = "", row.names = FALSE)

write.csv(map_sch,       "map_sch.csv",      na = "", row.names = FALSE)
write.csv(inv_list,      "inv_list.csv",     na = "", row.names = FALSE)
write.csv(probate_fees,  "probate_fee.csv",  na = "", row.names = FALSE)
write.csv(heir_legatee,  "heir_legatee.csv", na = "", row.names = FALSE)
write.csv(bk_verify,     "bk_verify.csv",    na = "", row.names = FALSE)



data_full <- read.csv("bank_accounts.csv") %>% 
  mutate(sch = as.character(sch)) # Reads in as numeric
inv          <- read.csv("inventory.csv")
disposal     <- read.csv("asset_disposal.csv")

map_sch       <- read.csv("map_sch.csv") %>% 
  mutate(sch = as.character(sch)) # Reads in as numeric
inv_list      <- read.csv("inv_list.csv")
probate_fees  <- read.csv("probate_fee.csv")
heir_legatee <- read.csv("heir_legatee.csv")
bk_verify    <- read.csv("bk_verify.csv")