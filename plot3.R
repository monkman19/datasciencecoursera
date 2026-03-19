## Load the datasets
NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")
library(ggplot2)
baltimore <- subset(NEI, fips == "24510")

png("plot3.png", width=640, height=480)
g <- ggplot(baltimore, aes(factor(year), Emissions, fill=type)) +
  geom_bar(stat="identity") +
  facet_grid(. ~ type) +
  labs(x="Year", y=expression('Total PM'[2.5]*' Emissions'), 
       title="Emissions in Baltimore City by Source Type")
print(g)
dev.off()