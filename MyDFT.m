% Codigo feito por Maike de Oliveira Nascimento como parte da atividade
% avaliativa parcial da segunda unidade da disciplina de Processamento
% Digital de Sinais
%
%Data: 25/05/2026


%Essa função calcula a DFT de um sequencia
%parametros y é o retorno, x é a sequencia, N (opicional) é o numero de amostras que a
%janela vai ter

function [y, n_prod, n_sum] = MyDFT(x, N) %N é o tamanho da janela e x são os valores de entrada
    
    %completando com zeros, se o tamanho da amostra for menor que o tamanho
    %da janela
    
    if nargin < 2 %isso aqui é pra não precisar passar o length sempre
        %obs.: nem sabia que no matlab dava ai pedi ajuda pra fazer esse
        %enfeite para o gemini
        N = length(x);
    end


    % caso N seja maior, menor ou igual ao tamanho de x
    if N > length(x)
        tmp_x = [x zeros(1, N-length(x))];
    elseif N < length(x)
        tmp_x = x(1:N);
    else
        tmp_x = x;
    end


    n_prod = 0;
    n_sum = 0;
    y = zeros(1, N); %pro matlab não reclamar que não foi declarado antes
    for k = 1:1:N %for para o k
        k_for_calc = k-1; %como a DTF começa de 0 mas o matlab começa de 1 
        % é necessario fazer essa pequena correção
        
        sum = 0;
        for n = 1:1:N %for para o n
            n_for_calc = n-1; %mesma explicação do k
            sum = sum + tmp_x(n)*exp(-1j*(2*pi/N)*k_for_calc*n_for_calc); %aqui é feito a conta da dft e acumulada
            
            %incremento dos produtos e somas
            n_prod = n_prod + 1;
            n_sum = n_sum + 1;
        end

        y(k) = sum; %atribui o valor da soma para o indice k do vetor y
    end


end