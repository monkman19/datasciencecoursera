## Load the datasets
NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")
# Filter for Baltimore and ON-ROAD source type
baltimore_vehicles <- subset(NEI, fips == "24510" & type == "ON-ROAD")

png("plot5.png", width=480, height=480)
g <- ggplot(baltimore_vehicles, aes(factor(year), Emissions)) +
  geom_bar(stat="identity", fill="steelblue") +
  labs(x="Year", y=expression('Total PM'[2.5]*' Emissions'), 
       title="Motor Vehicle Emissions in Baltimore City")
print(g)
dev.off()