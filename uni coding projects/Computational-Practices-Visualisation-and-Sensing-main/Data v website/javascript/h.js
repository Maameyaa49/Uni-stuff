
var width = 1000
var height = 720

var bubbleChart = d3.select("#Bubble_Chart")
    .append("svg")
    .attr("width", width)
    .attr("height", height)


 var Tooltip = d3.select("#Bubble_Chart")
    .append("div")
    .attr("class", "tooltip")
  
  
// getting the data 
d3.csv("Happiness Value.csv").then( function(data) {
  

  
// colour scale for continets 
//1 =europe 2 =America 3=Asia  4=Oceiana 5=Africa
var colour = d3.scaleOrdinal()
    .domain(["1", "2", "3", "4", "5"])
    .range(['#71bc78','#fdfc74',' #ffa343','#75E6DA','#fc2847']);
  
 
var size = d3.scaleLinear()
    .domain([0, 7.8])
    .range([1,25]) // the pixel size of each bubble 

  
// creating the bubbles
var bubble = bubbleChart.append("g")
    .selectAll("circle")
    .data(data)
    .join("circle")
    .attr("class", "bubble")
    .attr("r", function(d){ 
      return size(d.Happiness_score)
    })
    .attr("cx", width )
    .attr("cy", height )    
    .style("fill", function(d){ 
      return colour(d.groupID)
    })
    .attr("stroke", "black")
   

      //tooltip 
      //when mouse is over the bubble
    .on("mouseover",function (event,d){
    Tooltip.style("opacity",1);
    Tooltip.html("Country:"+ d.Country +"<br/> Happiness score:" + d.Happiness_score)
    .style("left", (event.pageX) + "px")		
    .style("top", (event.pageY) + "px")
 


    })
    //when mouse has left the bubble
    .on("mouseout", function(event,d) {
      Tooltip.style("opacity", 0)
 
    
    })

    
     

    
     

// force 
//used https://d3-graph-gallery.com/ to help create the force 
var simulation = d3.forceSimulation()
    .force("center", d3.forceCenter().x(width / 2).y(height / 2))
    .force("charge", d3.forceManyBody().strength(.1))
    .force("collide", d3.forceCollide().strength(.2).radius(function(d){ return (size(d.Happiness_score)+5) }).iterations(1)) 
  
  
simulation
  .nodes(data)
  .on("tick", function(d){
   bubble
  .attr("cx", function(d){ return d.x; })
  .attr("cy", function(d){ return d.y; })
 });








 
  
//creating the legend 
bubbleChart.append("circle").attr("cx",20).attr("cy",130).attr("r", 6).style("fill", "#71bc78")
bubbleChart.append("circle").attr("cx",20).attr("cy",160).attr("r", 6).style("fill", "#fdfc74")
bubbleChart.append("circle").attr("cx",20).attr("cy",190).attr("r", 6).style("fill", "#ffa343")
bubbleChart.append("circle").attr("cx",20).attr("cy",220).attr("r", 6).style("fill", "#75E6DA")
bubbleChart.append("circle").attr("cx",20).attr("cy",250).attr("r", 6).style("fill", "#fc2847")

// text
bubbleChart.append("text").attr("x", 30).attr("y", 130).text("Europe").attr("alignment-baseline","middle")
bubbleChart.append("text").attr("x", 30).attr("y", 160).text("America").attr("alignment-baseline","middle")
bubbleChart.append("text").attr("x", 30).attr("y", 190).text("Asia").attr("alignment-baseline","middle")
bubbleChart.append("text").attr("x", 30).attr("y", 220).text("Oceania").attr("alignment-baseline","middle")
bubbleChart.append("text").attr("x", 30).attr("y", 250).text("Africa").attr("alignment-baseline","middle")










   
  
  })
