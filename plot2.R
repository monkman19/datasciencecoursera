## Load the datasets
NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")
# Filter for Baltimore (fips == "24510")
baltimore <- subset(NEI, fips == "24510")
baltimore_total <- aggregate(Emissions ~ year, baltimore, sum)

png("plot2.png", width=480, height=480)
barplot(height=baltimore_total$Emissions, names.arg=baltimore_total$year, 
        xlab="Year", ylab=expression('Total PM'[2.5]*' (Tons)'),
        main="Total Emissions in Baltimore City, Maryland")
dev.off()