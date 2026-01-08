# Package ID: edi.1955.1 Cataloging System:https://pasta.edirepository.org.
# Data set title: Sacramento trawl – Genetic Determination of Population of Origin 2017-2023.
# Data set creator:  Scott Blankenship - Cramer Fish Sciences - Genidaqs 
# Contact:  Kevin Reece -  California Department of Water Resources  - kevin.reece@water.ca.gov
# Contact:  Joshua Israel -  U.S. Bureau of Reclamation  - jaisrael@usbr.gov
# Contact:  Elissa Buttermore -  U.S. Bureau of Reclamation  - ebuttermore@usbr.gov
# Contact:  Brian Mahardja -  U.S. Bureau of Reclamation  - 
# Stylesheet v2.15 for metadata conversion into program: John H. Porter, Univ. Virginia, jporter@virginia.edu      
# Uncomment the following lines to have R clear previous work, or set a working directory
# rm(list=ls())      

# setwd("C:/users/my_name/my_dir")       



options(HTTPUserAgent="EDI_CodeGen")


inUrl1  <- "https://pasta.lternet.edu/package/data/eml/edi/1955/1/f40f7323cc239ed925d28900210f9e46" 
infile1 <- tempfile()
try(download.file(inUrl1,infile1,method="curl",extra=paste0(' -A "',getOption("HTTPUserAgent"),'"')))
if (is.na(file.size(infile1))) download.file(inUrl1,infile1,method="auto")


dt1 <-read.csv(infile1,header=F 
               ,skip=1
               ,sep=","  
               ,quot='"' 
               , col.names=c(
                 "ID",     
                 "SampleDate",     
                 "ForkLength",     
                 "Julian",     
                 "Genetic_Assignment",     
                 "Prob_Assignment",     
                 "greb1L_classification",     
                 "LAD_Race",     
                 "FieldID"    ), check.names=TRUE)

unlink(infile1)

# Fix any interval or ratio columns mistakenly read in as nominal and nominal columns read as numeric or dates read as strings

if (class(dt1$ID)!="factor") dt1$ID<- as.factor(dt1$ID)                                   
# attempting to convert dt1$SampleDate dateTime string to R date structure (date or POSIXct)                                
tmpDateFormat<-"%Y-%m-%d %H:%M" 
tmp1SampleDate<-as.POSIXct(dt1$SampleDate,format=tmpDateFormat)
# Keep the new dates only if they all converted correctly
if(nrow(dt1[dt1$SampleDate != "",]) == length(tmp1SampleDate[!is.na(tmp1SampleDate)])){dt1$SampleDate <- tmp1SampleDate } else {print("Date conversion failed for dt1$SampleDate. Please inspect the data and do the date conversion yourself.")}                                                                    

if (class(dt1$ForkLength)=="factor") dt1$ForkLength <-as.numeric(levels(dt1$ForkLength))[as.integer(dt1$ForkLength) ]               
if (class(dt1$ForkLength)=="character") dt1$ForkLength <-as.numeric(dt1$ForkLength)
if (class(dt1$Julian)=="factor") dt1$Julian <-as.numeric(levels(dt1$Julian))[as.integer(dt1$Julian) ]               
if (class(dt1$Julian)=="character") dt1$Julian <-as.numeric(dt1$Julian)
if (class(dt1$Genetic_Assignment)!="factor") dt1$Genetic_Assignment<- as.factor(dt1$Genetic_Assignment)
if (class(dt1$Prob_Assignment)=="factor") dt1$Prob_Assignment <-as.numeric(levels(dt1$Prob_Assignment))[as.integer(dt1$Prob_Assignment) ]               
if (class(dt1$Prob_Assignment)=="character") dt1$Prob_Assignment <-as.numeric(dt1$Prob_Assignment)
if (class(dt1$greb1L_classification)!="factor") dt1$greb1L_classification<- as.factor(dt1$greb1L_classification)
if (class(dt1$LAD_Race)!="factor") dt1$LAD_Race<- as.factor(dt1$LAD_Race)
if (class(dt1$FieldID)!="factor") dt1$FieldID<- as.factor(dt1$FieldID)

# Convert Missing Values to NA for non-dates



# Here is the structure of the input data frame:
str(dt1)                            
attach(dt1)                            
# The analyses below are basic descriptions of the variables. After testing, they should be replaced.                 

summary(ID)
summary(SampleDate)
summary(ForkLength)
summary(Julian)
summary(Genetic_Assignment)
summary(Prob_Assignment)
summary(greb1L_classification)
summary(LAD_Race)
summary(FieldID) 
# Get more details on character variables

summary(as.factor(dt1$ID)) 
summary(as.factor(dt1$Genetic_Assignment)) 
summary(as.factor(dt1$greb1L_classification)) 
summary(as.factor(dt1$LAD_Race)) 
summary(as.factor(dt1$FieldID))
detach(dt1)  

# added
rm(infile1, inUrl1, tmp1SampleDate, tmpDateFormat) # retains data file 'dt1'

# save raw data
saveRDS(dt1, "sactrawl_runid/dt1.rds")
