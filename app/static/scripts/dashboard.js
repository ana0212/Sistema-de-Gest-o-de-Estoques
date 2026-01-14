document.addEventListener('DOMContentLoaded', function () {
    // Buscar os dados do backend
    fetch('/data_graph')
        .then(response => response.json())
        .then(data => {
            // Estruturar os dados para o Plotly
            const traces = Object.keys(data).map(tipo => ({
                x: data[tipo].map(item => item.data), // Datas no eixo X
                y: data[tipo].map(item => item.quantidade), // Quantidades no eixo Y
                mode: 'lines+markers', // Linhas com pontos
                name: tipo // Nome do tipo de movimentação
            }));

            // Configurações do layout
            const layout = {
                title: 'Movimentações de Estoque',
                xaxis: {
                    title: 'Data',
                    type: 'date',
                    tickformat: '%d-%m-%Y'
                },
                yaxis: {
                    title: 'Quantidade'
                },
                margin: { l: 50, r: 30, t: 50, b: 50 }
            };

            // Renderizar o gráfico
            Plotly.newPlot('graficoMovimentacoes', traces, layout);
        })
        .catch(error => {
            console.error('Erro ao carregar os dados do gráfico:', error);
        });
});
