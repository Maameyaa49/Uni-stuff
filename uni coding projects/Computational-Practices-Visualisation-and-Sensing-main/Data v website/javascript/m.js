var margin = {top: 10, right: 20, bottom: 100, left: 150}
var width = 1000 - margin.left - margin.right
var height = 800 - margin.top - margin.bottom


var scatterplot = d3.select("#scatter_plot")
.append("svg")
.attr("width", width + margin.left + margin.right)
.attr("height", height + margin.top + margin.bottom)
.append("g")
.attr("transform",`translate(${margin.left}, ${margin.top})`);

var Tooltip = d3.select("#scatter_plot")
.append("div")
.attr("class", "tooltip")



d3.csv("Happiness Value.csv").then(function(data) {

// Y axis
var y = d3.scaleLinear()
 .domain([0,70000]) 
 .range([ height, 0]);
 scatterplot.append("g")
 .call(d3.axisLeft(y));

 // x axis 
var x = d3.scaleLinear()
 .domain([2, 8])
 .range([ 0, width ]);
 scatterplot.append("g")
 .attr("transform", `translate(0, ${height})`)
 .call(d3.axisBottom(x));

//colours of continent
var color = d3.scaleOrdinal()
//1 =europe 2 =America 3=Asia  4=Oceiana 5=Africa
.domain(["1", "2", "3", "4", "5"])
.range(['#71bc78','#fdfc74',' #ffa343','#75E6DA','#fc2847']);

// creating dots
scatterplot.append("g")
 .selectAll("dot")
 .data(data)
 .enter()
 .append("circle")

 .attr("class", function (d) { 
 return "dot " + d.groupID} )

 .attr("cx", function (d) { 
   return x(d.Happiness_score); 
})

 .attr("cy", function (d) { 
  return y(d.GDP); //gdp will go in here for the y positions 

})

 .attr("r", 6)
 .style("fill", function (d) { return color(d.groupID) } )
 .attr("stroke", "black")
 .style("stroke-width", 1)
 .style("opacity",1)
 .on("mouseover",function (event,d){
    Tooltip.style("opacity",1);
    Tooltip.html("Country:"+ d.Country +"<br/> Happiness score:" + d.Happiness_score + "<br/> GDP:"+ d.GDP)
    .style("left", (event.pageX) + "px")		
    .style("top", (event.pageY) + "px")
})
 
 .on("mouseout", function(event,d) {
    Tooltip.style("opacity", 0)

  
})



// lables
scatterplot.append("text").attr("x", 10).attr("y", 0).text("GDP per capita, PPP (current international $)").attr("alignment-baseline","middle")
scatterplot.append("text").attr("x", 400).attr("y",750 ).text("Happiness scores").attr("alignment-baseline","middle")














})
