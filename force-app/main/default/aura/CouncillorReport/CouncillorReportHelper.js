({
    createChart: function(component) {
        var chartData = component.get("v.chartData");
        var chartCanvas = component.find("chartCanvas").getElement();
        var ctx = chartCanvas.getContext("2d");

        var chartLabels = chartData.map(function(item) {
            return item.status;
        });

        var chartValues = chartData.map(function(item) {
            return item.days;
        });

        new Chart(ctx, {
            type: "bar",
            data: {
                labels: chartLabels,
                datasets: [{
                    label: "Number of Days",
                    data: chartValues,
                    backgroundColor: "#3498DB"
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                scales: {
                    xAxes: [{
                        ticks: {
                            beginAtZero: true
                        },
                        scaleLabel: {
                            display: true,
                            labelString: "Days"
                        }
                    }],
                    yAxes: [{
                        scaleLabel: {
                            display: true,
                            labelString: "Status"
                        }
                    }]
                }
            }
        });
    }
})