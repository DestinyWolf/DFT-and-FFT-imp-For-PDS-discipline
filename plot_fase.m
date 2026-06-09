function plot_fase(sinal_fft, fs, titulo)
    N = length(sinal_fft);             % Quantidade de pontos calculados
    eixo_f = (0:N-1) * (fs / N);       % Vetor de frequências de 0 até fs


    plot(eixo_f, angle(sinal_fft)*(180/pi), 'LineWidth', 1.5);
    xlim([0 fs/2]);
    xlabel("Frequência (Hz)");          % Corrigido de rad para Hz
    ylabel("Fase (graus)");
    grid on;
    title(titulo);
    set(gcf, 'color', 'w');
end 