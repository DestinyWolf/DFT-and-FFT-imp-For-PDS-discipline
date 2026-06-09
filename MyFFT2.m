% Codigo feito por Maike de Oliveira Nascimento como parte da atividade
% avaliativa parcial da segunda unidade da disciplina de Processamento
% Digital de Sinais
%
%Data: 25/05/2026


%faz o calculo da fft com dizimação na frequencia
%parametros y é o retorno, x é a sequencia, N (opicional) é o numero de amostras que a
%janela vai ter

function [y, n_prod, n_sum] = MyFFT2(x, N)
    
    if nargin < 2 % isso aq ve se passou o N ou não
        N = length(x);
    end
    
   %caso N não seja potencia de 2
    if floor(log2(N)) ~= log2(N)
        disp("patrão, N não é não potencia de dois não, mas ja foi resolvido com zero padding")
        N = 2^ceil(log2(N));
    end

    if N > length(x) %verifica se o N é maior, menor ou igual a x
        tmp_x = [x zeros(1, N-length(x))];
    elseif N < length(x)
        tmp_x = x(1:N);
    else
        tmp_x = x;
    end

    n_prod = 0;
    n_sum = 0;
    y = zeros(1,length(tmp_x)); %pro matlab não reclamar de não ter declarado antes

 
    if isscalar(tmp_x) %verifica se é apenas um numero, este é o caso base
        y = tmp_x;
        return;
    else
        x_up = tmp_x(1:1:(N/2)); %amostras superiores
        x_down = tmp_x((N/2)+1:1:N); %amostras inferiores

        y_soma = zeros(1, N/2); %cria os vetores pra guardar as somas e as subtrações das borboletas
        y_sub = zeros(1, N/2);

        for n=1:1:N/2  %Faz o calculo da borboleta atual
            n_for_calc = n-1; %matlab começa em 1 eu preciso que ele comece em 0 na contra
            y_soma(n) = x_up(n) + x_down(n); %esse é so a soma
            y_sub(n) = (x_up(n) - x_down(n))*exp(-1j*(2*pi/length(tmp_x))*n_for_calc); %esse é multiplicado po W_l^n
            
            %incremento do produto e soma
            n_prod = n_prod + 1;
            n_sum = n_sum + 2;
        end
            
        [y_freq_par, n_prod1, n_sum1] = MyFFT2(y_soma); %aqui é a parte recursiva, que vai até o tamnho ser 1 
        [y_freq_impar, n_prod2, n_sum2] = MyFFT2(y_sub);

        y(1:2:end) = y_freq_par; %aqui os indices pares vão pro seus lugares e os indices impares tambem
        y(2:2:end+1) = y_freq_impar;

        %incremento dos produtos e soma
        n_prod = n_prod+n_prod1 + n_prod2;
        n_sum = n_sum + n_sum1 + n_sum2;
    end
    return;
   

end