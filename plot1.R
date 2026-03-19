## Load the datasets
NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")
# Aggregate total emissions by year
total_emissions <- aggregate(Emissions ~ year, NEI, sum)

png("plot1.png", width=480, height=480)
barplot(height=total_emissions$Emissions/10^6, names.arg=total_emissions$year, 
        xlab="Year", ylab=expression('Total PM'[2.5]*' (Millions of Tons)'),
        main=expression('Total PM'[2.5]*' Emissions in the US (1999-2008)'))
dev.off()