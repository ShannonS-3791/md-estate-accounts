# Maryland (MD) Estate Accounts
This is a program to help generate the required reports ([inventory](https://registers.maryland.gov/main/forms/RW1122and1123update.pdf) and [accounts](https://registers.maryland.gov/main/publications/2016%20Sample%20Account.pdf)) for filing probate in the state of Maryland.

Nothing in this program / script constitutes legal advice. This script is meant only to take the information provided by the Personal Representative (PR), or other person responsible for administering the estate, and put it into the respective schedules. The PR is solely responsible for classifying each transaction by "Schedule" and manually entering in the inventory (including asset values) as well as details on the disposal of assets. **The PR is responsible for ensuring that all fees, such as the [probate fee](https://registers.maryland.gov/main/fees.html) set by [MD Estates and Trust Statute §2–206.(b)(2)](https://mgaleg.maryland.gov/mgawebsite/Laws/StatuteText?article=get&section=2-206&enactments=false&archived=false) and [personal representative fee, set by MD Estates and Trust Statute §7–601.(b)(2))](https://mgaleg.maryland.gov/mgawebsite/Laws/StatuteText?article=get&section=7-601&enactments=false), are updated to the current rates, and that the distribution calculations follow the prescriptions from the will.**

Furthermore, this program does not cover every possible scenario of managing estates. It assumes the account is the First and Final; any estates filing more than one account would need to modify this program to accomplish the carryover of asset/liquid values to subsequent reports. It does not model a report that would include the continued operations of a (Sole Prop) business under the estate. Modifications can be made by any user to make sure their report is accurate to their situation. 

Overall, anyone using these scripts should not expect to apply it immediately, but will need to make modifications so that that the programs reliably work with their bank account output (for the R script) and their estate's situation (for the R Markdown script). It is the author's hope that this will make the preparation of estate accounts easier, and also that because the script can be compiled iteratively, it is a good way to easily understand the status of the estate at any moment.

# Required Spreadsheets
An example google sheet workbook is provided. Users should not alter any column names without also altering the respective code in the R Markdown file. All column names are converted to be lower case and use "_" in lieu of spaces in the program.

Please note: the program is set to read directly from google sheets when users are *not* knitting; but it will also save csv files. When knitting, the program will read from the saved csv files. This is a feature to limit google pulls during knitting.

## Banking Transactions
Much of the estate accounts should be draw from the banking transactions, as they occur both post-death in the decedent's bank accounts (before they are closed; if any automatic debits or credits are made) as well as the estate account.

For the most part anything on the "Inventory" (assets) is left off of this sheet. However, when setting up the sheet initially, do include the 'Beginning Balance' of the decedent's bank accounts and cash (i.e. the balance on the date of death) so that once those accounts have been closed, their balance will show as 0.

### Import_Statements R Script
To ensure that the transactions are recorded correctly, there is an R Script (separate from the main markdown file) that takes the csv (as downloaded from the respective bank) and re-orders and renames the columns to match the final output file.

Each user will likely need to modify this file, as every bank has a different csv output of the transaction data. It is recommended that users download an the csv files from their banks, then read that file into R to see the existing column names. Using those names, then modify the program so that those columns are ordered appropriately. It is not necessary that the final column names match the column names in the google spreadsheet, but **it is important that the columns are in the exact same order as the google spreadsheet.**

Transaction downloads should only be for the current period--meaning if a user, for example, has already downloaded and added Jan-Mar to the google spreadsheet, set the download to only include Apr-(current date). Overwrite the previously-used file so that the csv file to be imported is the same. In this example, we have three files, "Checking", "Savings", and "Money Market".

Once the program has been properly modified, users can run the program (at regular intervals convenient to them) and append the data, either using gsheets_append or by copy/pasting **without formatting** from the csv (I find the copy/paste option to be more efficient). Please double-check that transactions are not double-counted, which would usually have resulted from overlapping download dates.

### Manually Modify Banking Transactions
While the program can help with making sure that dates, bank accounts, description, and amounts match the banking transactions exactly, after the transaction data has been appended in google sheets, users will need to manually categorize each transaction by the "Schedule" (i.e. 2 (Principal Receipts), 4 (Income), 5 (Disbursements, and 6 (Distributions)). These options should all be available from a drop-down. Fill in related asset, if applicable (i.e. if a transaction is the deposit of a check from the sale of an asset), which is also available from a dropdown, based on the Inventory sheet.

Note: I've included a Schedule called '0 - Bk Acct Transfer', which is for only when there is shuffling money between banks accounts (e.g. from cash or the decedent's bank to the estate bank; or between savings and checking to cover upcoming expenses). These will not be included in the accounts document created by the R Markdown file, except to verify the balance of each account.

The Tax Entity column will need to be filled in to generate a file for a tax preparer, indicating which expenses would be considered 'personal' meaning they are ones that would be incurred by a living individual, and not a deductible expense; and which of those should be considered 'estate' income or expenses (since an estate is considered a business, with some expenses being deductible). Here income is defined slightly differently for tax purposes, compared to probate purposes (e.g. some principal receipts would be estate 'income' on a tax return). Please consult a tax professional on the proper classification.

Finally descriptions - while the bank will provide descriptions, I found these cumbersome and often unhelpful, so I chose to breakout the 'merchant' into a different category manually (also to help with the final tables in the account), often manually re-wrote the descriptions, and added a 'Description Category' (selected through a drop-down).

Users may also break up one transaction into multiple lines by inserting a row. This may occur, for example, if one check included both the proceeds from a sale (or even the sale of multiple assets, which should be recorded on separate lines), as well as a commission taken out by the seller. Just make sure the sum total equals the original transaction amount.

## Verify
The verify sheet is included to help users ensure the file they are processing actually matches the amounts in the bank. Enter the bank balance (either end of month, or to date, depending on how the transactions were downloaded) manually each time new transactions are added. The R Markdown will check these against the totals


**All programs are forthcoming as of Aug 2026, hopefully completed/uploaded within the following month.**
