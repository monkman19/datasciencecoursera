## Load the datasets
NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")
# Subset both cities for motor vehicles
both_cities <- subset(NEI, (fips == "24510" | fips == "06037") & type == "ON-ROAD")

# Map FIPS to City Names
both_cities$city <- ifelse(both_cities$fips == "24510", "Baltimore", "Los Angeles")

png("plot6.png", width=640, height=480)
g <- ggplot(both_cities, aes(factor(year), Emissions, fill=city)) +
  geom_bar(stat="identity") +
  facet_grid(. ~ city, scales="free") + # free scales helps compare relative change
  labs(x="Year", y=expression('Total PM'[2.5]*' Emissions'), 
       title="Comparison of Vehicle Emissions: Baltimore vs. LA")
print(g)
dev.off()