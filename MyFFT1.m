% Codigo feito por Maike de Oliveira Nascimento como parte da atividade
% avaliativa parcial da segunda unidade da disciplina de Processamento
% Digital de Sinais
%
%Data: 25/05/2026

%faz o calculo da fft com dizimação no tempo
%parametros y é o retorno, x é a sequencia, N (opicional) é o numero de amostras que a
%janela vai ter

function [y, n_prod, n_sum] = MyFFT1(x, N)
     %N é o tamanho da janela e x são os valores de entrada
    %completando com zeros, se o tamanho da amostra for menor que o tamanho
    %da janela

    if nargin < 2 %isso aqui é pra não precisar passar o length sempre
        %obs.: nem sabia que no matlab dava ai pedi ajuda pra fazer esse
        %enfeite para o gemini
        N = length(x);
    end

       %caso N não seja potencia de 2
    if floor(log2(N)) ~= log2(N)
        disp("patrão, N não é não potencia de dois não, mas ja foi resolvido com zero padding")
        N = 2^ceil(log2(N));
    end
    
    % caso N seja maior, menor ou igual ao tamanho de x
    %tmp_x é uma variavel temporaria
    if N > length(x)
        tmp_x = [x zeros(1, N-length(x))]; %isso aqui é pro zero padding
    elseif N < length(x) %oh, se tu me passa um N menor que o numero de amostras, na minha cabeça, 
        % tu quer uma janela menor
        
        tmp_x = x(1:N);
    else
        tmp_x = x;
    end

    %aqui eu chamo a função que de fato faz o calculo da FFT, e possui o
    %controle de quantas recursões aconteceram
    [y, n_prod, n_sum] = recursao_com_controle(tmp_x, N, 1);  

end 


%mais uma coisa que aprendi hj, que pode ter duas funções dentro de um .m
%mas que ele so enxerga aquela que ta ali em cima
function [y, n_prod, n_sum] = recursao_com_controle(tmp_x, N, nivel)
    n_prod = 0;
    n_sum = 0;
    y = zeros(1,N); %pra evitar o matlab reclamar

   
    %Eu fiz recursivo, na minha cabeça era mais facil

    %caso base, se o tamnho de x é unitario, então eu posso retornar ele
    %pois e^0 é 1;
    if isscalar(tmp_x) %descobri hoje isso, serve pra ver se o tamanho de tmp_x é unitario!
        y = tmp_x;
        return
    elseif nivel > 4 % se bater o numero de iterações maxima, chama a DFT pra calcular o que ficou faltando
        [y, n_prod, n_sum] = MyDFT(tmp_x);
        return;
    else
        %caso não seja o caso base

        %separo a parte do x par e do x impar
        x_par = tmp_x(1:2:end);
        x_impar = tmp_x(2:2:end);

        %as chamadas recursivas para a parte par e impar
        [y_par, n_prod1, n_sum1] = recursao_com_controle(x_par, length(x_par), nivel+1);
        [y_impar, n_prod2, n_sum2] = recursao_com_controle(x_impar, length(x_impar), nivel+1);
        
        n_prod = n_prod1 + n_prod2; %incremento do produto e da soma vindos das outras recursões
        n_sum = n_sum1 + n_sum2;
        %aqui eu so junto o que voltou da recursão 
        for k= 1:1:(N/2)
            k_for_calc = k-1; %como matlab começa em 1 eu ajusto isso para as contas 
            % darem certo (eu testei sem e deu errado o valor DC vai pro fim rsrsrsrs)

            w = exp(-1j*(2*pi/N)*k_for_calc); %da primeira vez, eu esqueci q dava pra fazer isso
            %e tava calculando duas vezes, disperdicio de processamento

            y_impar_atual = w*y_impar(k); %pra evitar duas multiplicações, eu faço essa antes
            %e depois so faço a soma e subtração

            n_prod = n_prod+1; %incremento do produto

            y(k) = y_par(k) + y_impar_atual; %o que so soma normal
            y(k+(N/2)) = y_par(k) - y_impar_atual; %o que subtrai la na borboleta
            
            n_sum = n_sum + 2; %incremento da soma

        end
        return; %ai aqui eu vou retornando depois de completar o for ali de cima
    end
end