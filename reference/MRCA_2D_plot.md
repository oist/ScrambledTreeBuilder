# 2D MRCA plot

2D plot of the statistics extracted for each MRCA. Optionally plots
error bars and the pair data in addition to its aggregated statistics.

## Usage

``` r
MRCA_2D_plot(
  pairwise_data,
  clades = NULL,
  x = "percent_difference_local",
  y = "index_avg_strandDiscord",
  errorbars = TRUE,
  pairs = TRUE,
  xlim = 40,
  ylim = 1
)
```

## Arguments

- pairwise_data:

  A results data frame produced by
  [`formatStats()`](https://oist.github.io/ScrambledTreeBuilder/reference/formatStats.md),
  with MRCAs annotated with
  [`recordAncestor()`](https://oist.github.io/ScrambledTreeBuilder/reference/recordAncestor.md).

- clades:

  A
  [`FocalCladeList`](https://oist.github.io/ScrambledTreeBuilder/reference/FocalCladeList.md)
  object.

- x, y:

  Column names for the statistics to plot.

- errorbars:

  Plot the error bars?

- pairs:

  Plot the pairs?

- xlim, ylim:

  Maximal X and Y value.

## Value

A
[`ggplot2::ggplot2`](https://ggplot2.tidyverse.org/reference/ggplot2-package.html)
object in which some information was added for the
[`plotly::ggplotly`](https://rdrr.io/pkg/plotly/man/ggplotly.html)
function to generate hover information.

## See also

[`averageResults()`](https://oist.github.io/ScrambledTreeBuilder/reference/averageResults.md)

Other Plotting functions:
[`cladeBars()`](https://oist.github.io/ScrambledTreeBuilder/reference/cladeBars.md),
[`ellipsePlot()`](https://oist.github.io/ScrambledTreeBuilder/reference/ellipsePlot.md),
[`plotSubsample()`](https://oist.github.io/ScrambledTreeBuilder/reference/plotSubsample.md),
[`treeHeatMap()`](https://oist.github.io/ScrambledTreeBuilder/reference/treeHeatMap.md),
[`visualizeTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/visualizeTree.md)

## Author

Charles Plessy, Takahiro Fujita

## Examples

``` r
MRCA_2D_plot(Halo_DF, Halo_FocalClades) + ggplot2::labs(x="nucl. diff", y="scrambling")

MRCA_2D_plot(averageResults(Halo_DF), Halo_FocalClades)

MRCA_2D_plot(Halo_DF, Halo_FocalClades) |> plotly::ggplotly(tooltip ="text")

{"x":{"data":[{"x":[22.263009383330832,18.693337888433931,18.686018953238587,22.066279064462719,18.700656823629274,22.492605129143413,21.990690498293702,22.502462841423494],"y":[0.61708518750000008,0.60638172499999998,0.60541994999999993,0.46624690000000002,0.60734350000000004,0.76674635000000002,0.46771724999999997,0.76763025000000007],"text":["MRCA: 10<br>Clade: Halobacterium<br>x: 22.26<br>y: 0.62<br>n: 4","MRCA: 11<br>Clade: Halobacterium<br>x: 18.69<br>y: 0.61<br>n: 2","Pair: Halobacterium_litoreum vs Halobacterium_noricense<br>x: 18.69<br>y: 0.61<br>Clade: Halobacterium","Pair: Halobacterium_litoreum vs Halobacterium_salinarum<br>x: 22.07<br>y: 0.47<br>Clade: Halobacterium","Pair: Halobacterium_noricense vs Halobacterium_litoreum<br>x: 18.7<br>y: 0.61<br>Clade: Halobacterium","Pair: Halobacterium_noricense vs Halobacterium_salinarum<br>x: 22.49<br>y: 0.77<br>Clade: Halobacterium","Pair: Halobacterium_salinarum vs Halobacterium_litoreum<br>x: 21.99<br>y: 0.47<br>Clade: Halobacterium","Pair: Halobacterium_salinarum vs Halobacterium_noricense<br>x: 22.5<br>y: 0.77<br>Clade: Halobacterium"],"type":"scatter","mode":"markers","marker":{"autocolorscale":false,"color":"rgba(0,0,255,1)","opacity":[1,1,0.69999999999999996,0.69999999999999996,0.69999999999999996,0.69999999999999996,0.69999999999999996,0.69999999999999996],"size":[15.118110236220474,15.118110236220474,7.559055118110237,7.559055118110237,7.559055118110237,7.559055118110237,7.559055118110237,7.559055118110237],"symbol":"circle","line":{"width":1.8897637795275593,"color":"rgba(0,0,255,1)"}},"hoveron":"points","name":"Halobacterium","legendgroup":"Halobacterium","showlegend":true,"xaxis":"x","yaxis":"y","hoverinfo":"text","frame":null},{"x":[17.007639789367062,17.069553725104498,16.945725853629625],"y":[0.68249804999999997,0.68278854999999994,0.68220755],"text":["MRCA: 8<br>Clade: Haloferax<br>x: 17.01<br>y: 0.68<br>n: 2","Pair: Haloferax_mediterranei vs Haloferax_volcanii<br>x: 17.07<br>y: 0.68<br>Clade: Haloferax","Pair: Haloferax_volcanii vs Haloferax_mediterranei<br>x: 16.95<br>y: 0.68<br>Clade: Haloferax"],"type":"scatter","mode":"markers","marker":{"autocolorscale":false,"color":"rgba(0,205,0,1)","opacity":[1,0.69999999999999996,0.69999999999999996],"size":[15.118110236220474,7.559055118110237,7.559055118110237],"symbol":"circle","line":{"width":1.8897637795275593,"color":"rgba(0,205,0,1)"}},"hoveron":"points","name":"Haloferax","legendgroup":"Haloferax","showlegend":true,"xaxis":"x","yaxis":"y","hoverinfo":"text","frame":null},{"x":[28.885361969305688,25.141350020045774,29.293838831272566,27.230716382891856,24.449671649459702,29.412931047631176,27.384246625720607,24.488968348298556,31.071385212153189,29.080998597083365,26.439678631592585,29.642079887934727,30.470851358832789,31.092223772675382,29.472993064307971,27.239157600136323,27.37937003492938,29.108597216147828,27.492935289893765,24.462791117771815,24.738582536419699,26.268407836732294,29.304856816312579,27.488609770967514],"y":[0.92671407500000003,0.86799300000000001,0.92335500000000004,0.93587155,0.81191725000000003,0.92796955000000003,0.94601109999999999,0.86699419999999994,0.92673784999999997,0.87577210000000005,0.92102529999999994,0.91636229999999996,0.92764475000000002,0.92564435,0.89246705000000004,0.93620385000000006,0.94675920000000002,0.87340225000000005,0.98966865000000004,0.81921244999999998,0.86691089999999993,0.92189790000000005,0.89314439999999995,0.99041124999999997],"text":["MRCA: 7<br>Clade: Other<br>x: 28.89<br>y: 0.93<br>n: 16","MRCA: 9<br>Clade: Other<br>x: 25.14<br>y: 0.87<br>n: 6","Pair: Halobacterium_litoreum vs Haloferax_mediterranei<br>x: 29.29<br>y: 0.92<br>Clade: Other","Pair: Halobacterium_litoreum vs Haloferax_volcanii<br>x: 27.23<br>y: 0.94<br>Clade: Other","Pair: Halobacterium_litoreum vs Salarchaeum_japonicum<br>x: 24.45<br>y: 0.81<br>Clade: Other","Pair: Halobacterium_noricense vs Haloferax_mediterranei<br>x: 29.41<br>y: 0.93<br>Clade: Other","Pair: Halobacterium_noricense vs Haloferax_volcanii<br>x: 27.38<br>y: 0.95<br>Clade: Other","Pair: Halobacterium_noricense vs Salarchaeum_japonicum<br>x: 24.49<br>y: 0.87<br>Clade: Other","Pair: Halobacterium_salinarum vs Haloferax_mediterranei<br>x: 31.07<br>y: 0.93<br>Clade: Other","Pair: Halobacterium_salinarum vs Haloferax_volcanii<br>x: 29.08<br>y: 0.88<br>Clade: Other","Pair: Halobacterium_salinarum vs Salarchaeum_japonicum<br>x: 26.44<br>y: 0.92<br>Clade: Other","Pair: Haloferax_mediterranei vs Halobacterium_litoreum<br>x: 29.64<br>y: 0.92<br>Clade: Other","Pair: Haloferax_mediterranei vs Halobacterium_noricense<br>x: 30.47<br>y: 0.93<br>Clade: Other","Pair: Haloferax_mediterranei vs Halobacterium_salinarum<br>x: 31.09<br>y: 0.93<br>Clade: Other","Pair: Haloferax_mediterranei vs Salarchaeum_japonicum<br>x: 29.47<br>y: 0.89<br>Clade: Other","Pair: Haloferax_volcanii vs Halobacterium_litoreum<br>x: 27.24<br>y: 0.94<br>Clade: Other","Pair: Haloferax_volcanii vs Halobacterium_noricense<br>x: 27.38<br>y: 0.95<br>Clade: Other","Pair: Haloferax_volcanii vs Halobacterium_salinarum<br>x: 29.11<br>y: 0.87<br>Clade: Other","Pair: Haloferax_volcanii vs Salarchaeum_japonicum<br>x: 27.49<br>y: 0.99<br>Clade: Other","Pair: Salarchaeum_japonicum vs Halobacterium_litoreum<br>x: 24.46<br>y: 0.82<br>Clade: Other","Pair: Salarchaeum_japonicum vs Halobacterium_noricense<br>x: 24.74<br>y: 0.87<br>Clade: Other","Pair: Salarchaeum_japonicum vs Halobacterium_salinarum<br>x: 26.27<br>y: 0.92<br>Clade: Other","Pair: Salarchaeum_japonicum vs Haloferax_mediterranei<br>x: 29.3<br>y: 0.89<br>Clade: Other","Pair: Salarchaeum_japonicum vs Haloferax_volcanii<br>x: 27.49<br>y: 0.99<br>Clade: Other"],"type":"scatter","mode":"markers","marker":{"autocolorscale":false,"color":"rgba(127,127,127,1)","opacity":[1,1,0.69999999999999996,0.69999999999999996,0.69999999999999996,0.69999999999999996,0.69999999999999996,0.69999999999999996,0.69999999999999996,0.69999999999999996,0.69999999999999996,0.69999999999999996,0.69999999999999996,0.69999999999999996,0.69999999999999996,0.69999999999999996,0.69999999999999996,0.69999999999999996,0.69999999999999996,0.69999999999999996,0.69999999999999996,0.69999999999999996,0.69999999999999996,0.69999999999999996],"size":[15.118110236220474,15.118110236220474,7.559055118110237,7.559055118110237,7.559055118110237,7.559055118110237,7.559055118110237,7.559055118110237,7.559055118110237,7.559055118110237,7.559055118110237,7.559055118110237,7.559055118110237,7.559055118110237,7.559055118110237,7.559055118110237,7.559055118110237,7.559055118110237,7.559055118110237,7.559055118110237,7.559055118110237,7.559055118110237,7.559055118110237,7.559055118110237],"symbol":"circle","line":{"width":1.8897637795275593,"color":"rgba(127,127,127,1)"}},"hoveron":"points","name":"Other","legendgroup":"Other","showlegend":true,"xaxis":"x","yaxis":"y","hoverinfo":"text","frame":null},{"x":[22.263009383330832,18.693337888433931],"y":[0.61708518750000008,0.60638172499999998],"text":["MRCA: 10<br>Clade: Halobacterium<br>x: 22.26<br>y: 0.62<br>n: 4","MRCA: 11<br>Clade: Halobacterium<br>x: 18.69<br>y: 0.61<br>n: 2"],"type":"scatter","mode":"lines","opacity":1,"line":{"color":"transparent"},"error_y":{"array":[0.17332555988939513,0.0013601552489515001],"arrayminus":[0.17332555988939513,0.0013601552489515001],"type":"data","width":0,"symmetric":false,"color":"rgba(0,0,255,1)"},"name":"Halobacterium","legendgroup":"Halobacterium","showlegend":false,"xaxis":"x","yaxis":"y","hoverinfo":"text","error_x":{"array":[0.27258794213830129,0.010350537415384053],"arrayminus":[0.27258794213830129,0.010350537415384053],"type":"data","width":0,"symmetric":false,"color":"rgba(0,0,255,1)"},"frame":null},{"x":[17.007639789367062],"y":[0.68249804999999997],"text":"MRCA: 8<br>Clade: Haloferax<br>x: 17.01<br>y: 0.68<br>n: 2","type":"scatter","mode":"lines","opacity":1,"line":{"color":"transparent"},"error_y":{"array":[0.0004108290398693315],"arrayminus":[0.0004108290398693315],"type":"data","width":0,"symmetric":false,"color":"rgba(0,205,0,1)"},"name":"Haloferax","legendgroup":"Haloferax","showlegend":false,"xaxis":"x","yaxis":"y","hoverinfo":"text","error_x":{"array":[0.087559527619777811],"arrayminus":[0.087559527619777811],"type":"data","width":0,"symmetric":false,"color":"rgba(0,205,0,1)"},"frame":null},{"x":[28.885361969305688,25.141350020045774],"y":[0.92671407500000003,0.86799300000000001],"text":["MRCA: 7<br>Clade: Other<br>x: 28.89<br>y: 0.93<br>n: 16","MRCA: 9<br>Clade: Other<br>x: 25.14<br>y: 0.87<br>n: 6"],"type":"scatter","mode":"lines","opacity":1,"line":{"color":"transparent"},"error_y":{"array":[0.033494032491281134,0.047422280471346001],"arrayminus":[0.033494032491281134,0.047422280471346001],"type":"data","width":0,"symmetric":false,"color":"rgba(127,127,127,1)"},"name":"Other","legendgroup":"Other","showlegend":false,"xaxis":"x","yaxis":"y","hoverinfo":"text","error_x":{"array":[1.3576666308852836,0.94684752198073241],"arrayminus":[1.3576666308852836,0.94684752198073241],"type":"data","width":0,"symmetric":false,"color":"rgba(127,127,127,1)"},"frame":null}],"layout":{"margin":{"t":23.305936073059364,"r":7.3059360730593621,"b":37.260273972602747,"l":48.949771689497723},"paper_bgcolor":"rgba(255,255,255,1)","font":{"color":"rgba(0,0,0,1)","family":"","size":14.611872146118724},"xaxis":{"domain":[0,1],"automargin":true,"type":"linear","autorange":false,"range":[-2,42],"tickmode":"array","ticktext":["0","10","20","30","40"],"tickvals":[0,10,20,30,40],"categoryorder":"array","categoryarray":["0","10","20","30","40"],"nticks":null,"ticks":"","tickcolor":null,"ticklen":3.6529680365296811,"tickwidth":0,"showticklabels":true,"tickfont":{"color":"rgba(77,77,77,1)","family":"","size":11.68949771689498},"tickangle":-0,"showline":false,"linecolor":null,"linewidth":0,"showgrid":true,"gridcolor":"rgba(235,235,235,1)","gridwidth":0.66417600664176002,"zeroline":false,"anchor":"y","title":{"text":"x","font":{"color":"rgba(0,0,0,1)","family":"","size":14.611872146118724}},"hoverformat":".2f"},"yaxis":{"domain":[0,1],"automargin":true,"type":"linear","autorange":false,"range":[-0.050000000000000003,1.05],"tickmode":"array","ticktext":["0.00","0.25","0.50","0.75","1.00"],"tickvals":[0,0.25,0.5,0.75,1],"categoryorder":"array","categoryarray":["0.00","0.25","0.50","0.75","1.00"],"nticks":null,"ticks":"","tickcolor":null,"ticklen":3.6529680365296811,"tickwidth":0,"showticklabels":true,"tickfont":{"color":"rgba(77,77,77,1)","family":"","size":11.68949771689498},"tickangle":-0,"showline":false,"linecolor":null,"linewidth":0,"showgrid":true,"gridcolor":"rgba(235,235,235,1)","gridwidth":0.66417600664176002,"zeroline":false,"anchor":"x","title":{"text":"y","font":{"color":"rgba(0,0,0,1)","family":"","size":14.611872146118724}},"hoverformat":".2f"},"shapes":[],"showlegend":true,"legend":{"bgcolor":null,"bordercolor":null,"borderwidth":0,"font":{"color":"rgba(0,0,0,1)","family":"","size":11.68949771689498},"title":{"text":"clade","font":{"color":"rgba(0,0,0,1)","family":"","size":14.611872146118724}}},"hovermode":"closest","barmode":"relative"},"config":{"doubleClick":"reset","modeBarButtonsToAdd":["hoverclosest","hovercompare"],"showSendToCloud":false},"source":"A","attrs":{"19aa86fca7f":{"x":{},"y":{},"colour":{},"text":{},"size":{},"alpha":{},"type":"scatter"},"19aa9484095":{"x":{},"y":{},"colour":{},"text":{},"ymin":{},"ymax":{}},"19aa6ef707fc":{"x":{},"y":{},"colour":{},"text":{},"xmin":{},"xmax":{}}},"cur_data":"19aa86fca7f","visdat":{"19aa86fca7f":["function (y) ","x"],"19aa9484095":["function (y) ","x"],"19aa6ef707fc":["function (y) ","x"]},"highlight":{"on":"plotly_click","persistent":false,"dynamic":false,"selectize":false,"opacityDim":0.20000000000000001,"selected":{"opacity":1},"debounce":0},"shinyEvents":["plotly_hover","plotly_click","plotly_selected","plotly_relayout","plotly_brushed","plotly_brushing","plotly_clickannotation","plotly_doubleclick","plotly_deselect","plotly_afterplot","plotly_sunburstclick"],"base_url":"https://plot.ly"},"evals":[],"jsHooks":[]}
```
