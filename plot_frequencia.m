% =========================================================================
%  FUNÇÃO AUXILIAR PARA CORREÇÃO DO EIXO DE FREQUÊNCIA
% =========================================================================
function plot_frequencia(sinal_fft, fs, titulo)
    N = length(sinal_fft);             % Quantidade de pontos calculados
    eixo_f = (0:N-1) * (fs / N);       % Vetor de frequências de 0 até fs
    
    % Plota usando o eixo calculado
    plot(eixo_f, abs(sinal_fft), 'LineWidth', 1.5);
    
    % Limita o gráfico até fs para não mostrar espaços vazios indesejados
    xlim([0 fs/2]); 
    
    xlabel("Frequência (Hz)");          % Corrigido de rad para Hz
    ylabel("Magnitude");
    grid on;
    title(titulo);
    set(gcf, 'color', 'w');
end