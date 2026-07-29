# Maryland (MD) Estate Accounts
This is a program to help generate the required reports ([inventory](https://registers.maryland.gov/main/forms/RW1122and1123update.pdf) and [accounts](https://registers.maryland.gov/main/publications/2016%20Sample%20Account.pdf)) for filing probate in the state of Maryland.

Nothing in this program / script constitutes legal advice. This script is meant only to take the information provided by the Personal Representative, or other person responsible for administering the estate, and put it into the respective schedules. The PR is solely responsible for classifying each transaction by "Schedule" and manually entering in the inventory (including asset values) as well as details on the disposal of assets.

Furthermore, this program does not cover every possible scenario of managing estates. It assumes the account is the First and Final; any estates filing more than one account would need to modify this program to accomplish the carryover of asset/liquid values to subsequent reports. It does not model a report that would include the continued operations of a (Sole Prop) business under the estate. Modifications can be made by any user to make sure their report is accurate to their situation. 

The Personal Representative is responsible for verifying that all of the amounts in the final report are correct. Some of the end calculations (e.g. probate/PR fees and distributions) are calculated for reference, and must be manually entered in the data spreadsheet for the final account.

Finally, an example (google) spreadsheet is included to show how this program would work. Anyone using this script must create their own sheet so that the script can point to that one.

Overall, anyone using these scripts should not expect to apply it immediately, but will need to make modifications so that that the programs reliably work with their bank account output (for the R script) and their estate's situation (for the R Markdown script). It is the author's hope that this will make the preparation of estate accounts easier, and also that because the script can be compiled iteratively, it is a good way to easily understand the status of the estate at any moment.


**All programs are forthcoming as of Jul 2026, hopefully completed/uploaded within the following month.**
