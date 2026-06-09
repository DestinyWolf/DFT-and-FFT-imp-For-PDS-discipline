clc; clear; close all;

f = 1500; %Maior frequencia
fs = 5*f; %Frequencia de Amostragem
t = -1:1/fs:1; % Geração do vetor de tempo para as amostras


x_amostrado = cos(2*pi*100*t) + (3*sin(2*pi*250*t)) + (5*cos(2*pi*750*t)) + (7*sin(2*pi*1000*t)) + (9*cos(2*pi*1500*t));

%% questão 4. a)
x_4_a = x_amostrado(1:64);
[dft_a, prod_dft_a, sum_dft_a] = MyDFT(x_4_a);
[fft_1_a, prod_fft_1_a, sum_fft_1_a] = MyFFT1(x_4_a); 
[fft_2_a, prod_fft_2_a, sum_fft_2_a] = MyFFT2(x_4_a);

%% questão 4. b)
x_4_b = x_amostrado(1:64);
N_128 = 128;
[dft_b, prod_dft_b, sum_dft_b] = MyDFT(x_4_b, N_128);
[fft_1_b, prod_fft_1_b, sum_fft_1_b] = MyFFT1(x_4_b, N_128); 
[fft_2_b, prod_fft_2_b, sum_fft_2_b] = MyFFT2(x_4_b, N_128);

%% questão 4. c)
x_4_c = x_amostrado(1:128);
[dft_c, prod_dft_c, sum_dft_c] = MyDFT(x_4_c);
[fft_1_c, prod_fft_1_c, sum_fft_1_c] = MyFFT1(x_4_c); 
[fft_2_c, prod_fft_2_c, sum_fft_2_c] = MyFFT2(x_4_c);


%% questão 4. d)
x_4_d = x_amostrado(1:128);
N_256 = 256;
[dft_d, prod_dft_d, sum_dft_d] = MyDFT(x_4_d, N_256);
[fft_1_d, prod_fft_1_d, sum_fft_1_d] = MyFFT1(x_4_d, N_256); 
[fft_2_d, prod_fft_2_d, sum_fft_2_d] = MyFFT2(x_4_d, N_256);

%% questão 4. e)

x_256 = x_amostrado(1:256);
[dft_256_s_z, prod_dft_256_s_z, sum_dft_256_s_z] = MyDFT(x_256);
[fft_1_256_s_z, prod_fft_1_256_s_z, sum_fft_1_256_s_z] = MyFFT1(x_256); 
[fft_2_256_s_z, prod_fft_2_256_s_z, sum_fft_2_256_s_z] = MyFFT2(x_256);

N_512 = 512;
[dft_256_c_z, prod_dft_256_c_z, sum_dft_256_c_z] = MyDFT(x_256, N_512);
[fft_1_256_c_z, prod_fft_1_256_c_z, sum_fft_1_256_c_z] = MyFFT1(x_256, N_512); 
[fft_2_256_c_z, prod_fft_2_256_c_z, sum_fft_2_256_c_z] = MyFFT2(x_256, N_512);

x_512 = x_amostrado(1:512);
[dft_512_s_z, prod_dft_512_s_z, sum_dft_512_s_z] = MyDFT(x_512);
[fft_1_512_s_z, prod_fft_1_512_s_z, sum_fft_1_512_s_z] = MyFFT1(x_512); 
[fft_2_512_s_z, prod_fft_2_512_s_z, sum_fft_2_512_s_z] = MyFFT2(x_512);

N_1024 = 1024;
[dft_512_c_z, prod_dft_512_c_z, sum_dft_512_c_z] = MyDFT(x_512, N_1024);
[fft_1_512_c_z, prod_fft_1_512_c_z, sum_fft_1_512_c_z] = MyFFT1(x_512, N_1024); 
[fft_2_512_c_z, prod_fft_2_512_c_z, sum_fft_2_512_c_z] = MyFFT2(x_512, N_1024);

x_1024 = x_amostrado(1:1024);
[dft_1024_s_z, prod_dft_1024_s_z, sum_dft_1024_s_z] = MyDFT(x_1024);
[fft_1_1024_s_z, prod_fft_1_1024_s_z, sum_fft_1_1024_s_z] = MyFFT1(x_1024); 
[fft_2_1024_s_z, prod_fft_2_1024_s_z, sum_fft_2_1024_s_z] = MyFFT2(x_1024);

N_2048 = 2048;
[dft_1024_c_z, prod_dft_1024_c_z, sum_dft_1024_c_z] = MyDFT(x_1024, N_2048);
[fft_1_1024_c_z, prod_fft_1_1024_c_z, sum_fft_1_1024_c_z] = MyFFT1(x_1024, N_2048); 
[fft_2_1024_c_z, prod_fft_2_1024_c_z, sum_fft_2_1024_c_z] = MyFFT2(x_1024, N_2048);


%% Graficos

% Graficos letra A (N = 64)
figure("Name", "Graficos da letra A da questão 4", "NumberTitle","off");
subplot(2,3,1); plot_frequencia(dft_a, fs, 'DFT'); 
subplot(2,3,2); plot_frequencia(fft_1_a, fs, 'FFT Com dizimação no tempo');
subplot(2,3,3); plot_frequencia(fft_2_a, fs, 'FFT Com dizimação na frequencia');
subplot(2,3,4); plot_fase(dft_a, fs, 'DFT')
subplot(2,3,5); plot_fase(fft_1_a, fs, 'FFT Com dizimação no tempo')
subplot(2,3,6); plot_fase(fft_2_a, fs, 'FFT Com dizimação na frequencia')


% Graficos letra B (N = 128)
figure("Name", "Graficos da letra B da questão 4", "NumberTitle","off");
subplot(2,3,1); plot_frequencia(dft_b, fs, 'DFT');
subplot(2,3,2); plot_frequencia(fft_1_b, fs, 'FFT Com dizimação no tempo');
subplot(2,3,3); plot_frequencia(fft_2_b, fs, 'FFT Com dizimação na frequencia');
subplot(2,3,4); plot_fase(dft_b, fs, 'DFT')
subplot(2,3,5); plot_fase(fft_1_b, fs, 'FFT Com dizimação no tempo')
subplot(2,3,6); plot_fase(fft_2_b, fs, 'FFT Com dizimação na frequencia')

% Graficos letra C (N = 128)
figure("Name", "Graficos da letra C da questão 4", "NumberTitle","off");
subplot(2,3,1); plot_frequencia(dft_c, fs, 'DFT');
subplot(2,3,2); plot_frequencia(fft_1_c, fs, 'FFT Com dizimação no tempo');
subplot(2,3,3); plot_frequencia(fft_2_c, fs, 'FFT Com dizimação na frequencia');
subplot(2,3,4); plot_fase(dft_c, fs, 'DFT')
subplot(2,3,5); plot_fase(fft_1_c, fs, 'FFT Com dizimação no tempo')
subplot(2,3,6); plot_fase(fft_2_c, fs, 'FFT Com dizimação na frequencia')

% Graficos letra D (N = 256)
figure("Name", "Graficos da letra D da questão 4", "NumberTitle","off");
subplot(2,3,1); plot_frequencia(dft_d, fs, 'DFT');
subplot(2,3,2); plot_frequencia(fft_1_d, fs, 'FFT Com dizimação no tempo');
subplot(2,3,3); plot_frequencia(fft_2_d, fs, 'FFT Com dizimação na frequencia');
subplot(2,3,4); plot_fase(dft_d, fs, 'DFT')
subplot(2,3,5); plot_fase(fft_1_d, fs, 'FFT Com dizimação no tempo')
subplot(2,3,6); plot_fase(fft_2_d, fs, 'FFT Com dizimação na frequencia')

% Graficos letra E para 256 amostras sem zero padding (N = 256)
figure("Name", "Graficos da letra E 256 amostras sem padding", "NumberTitle","off");
subplot(2,3,1); plot_frequencia(dft_256_s_z, fs, 'DFT');
subplot(2,3,2); plot_frequencia(fft_1_256_s_z, fs, 'FFT Com dizimação no tempo');
subplot(2,3,3); plot_frequencia(fft_2_256_s_z, fs, 'FFT Com dizimação na frequencia');
subplot(2,3,4); plot_fase(dft_256_s_z, fs, 'DFT')
subplot(2,3,5); plot_fase(fft_1_256_s_z, fs, 'FFT Com dizimação no tempo')
subplot(2,3,6); plot_fase(fft_2_256_s_z, fs, 'FFT Com dizimação na frequencia')

% Graficos letra E para 512 amostras com zero padding (N = 512)
figure("Name", "Graficos da letra E para 512 amostras com zero padding", "NumberTitle","off");
subplot(2,3,1); plot_frequencia(dft_256_c_z, fs, 'DFT');
subplot(2,3,2); plot_frequencia(fft_1_256_c_z, fs, 'FFT Com dizimação no tempo');
subplot(2,3,3); plot_frequencia(fft_2_256_c_z, fs, 'FFT Com dizimação na frequencia');
subplot(2,3,4); plot_fase(dft_256_c_z, fs, 'DFT')
subplot(2,3,5); plot_fase(fft_1_256_c_z, fs, 'FFT Com dizimação no tempo')
subplot(2,3,6); plot_fase(fft_2_256_c_z, fs, 'FFT Com dizimação na frequencia')

% Graficos letra E para 512 amostras sem zero padding (N = 512)
figure("Name", "Graficos da letra E para 512 amostras sem zero padding", "NumberTitle","off");
subplot(2,3,1); plot_frequencia(dft_512_s_z, fs, 'DFT');
subplot(2,3,2); plot_frequencia(fft_1_512_s_z, fs, 'FFT Com dizimação no tempo');
subplot(2,3,3); plot_frequencia(fft_2_512_s_z, fs, 'FFT Com dizimação na frequencia');
subplot(2,3,4); plot_fase(dft_512_s_z, fs, 'DFT')
subplot(2,3,5); plot_fase(fft_1_512_s_z, fs, 'FFT Com dizimação no tempo')
subplot(2,3,6); plot_fase(fft_2_512_s_z, fs, 'FFT Com dizimação na frequencia')

% Graficos letra E para 1024 amostras com zero padding (N = 1024) 
figure("Name", "Graficos da letra E para 1024 amostras com zero padding", "NumberTitle","off");
subplot(2,3,1); plot_frequencia(dft_512_c_z, fs, 'DFT');
subplot(2,3,2); plot_frequencia(fft_1_512_c_z, fs, 'FFT Com dizimação no tempo');
subplot(2,3,3); plot_frequencia(fft_2_512_c_z, fs, 'FFT Com dizimação na frequencia');
subplot(2,3,4); plot_fase(dft_512_c_z, fs, 'DFT')
subplot(2,3,5); plot_fase(fft_1_512_c_z, fs, 'FFT Com dizimação no tempo')
subplot(2,3,6); plot_fase(fft_2_512_c_z, fs, 'FFT Com dizimação na frequencia')

% Graficos letra E com 1024 amostras sem zero padding (N = 1024)
figure("Name", "Graficos da letra E com 1024 amostras sem zero padding", "NumberTitle","off");
subplot(2,3,1); plot_frequencia(dft_1024_s_z, fs, 'DFT');
subplot(2,3,2); plot_frequencia(fft_1_1024_s_z, fs, 'FFT Com dizimação no tempo');
subplot(2,3,3); plot_frequencia(fft_2_1024_s_z, fs, 'FFT Com dizimação na frequencia');
subplot(2,3,4); plot_fase(dft_1024_s_z, fs, 'DFT')
subplot(2,3,5); plot_fase(fft_1_1024_s_z, fs, 'FFT Com dizimação no tempo')
subplot(2,3,6); plot_fase(fft_2_1024_s_z, fs, 'FFT Com dizimação na frequencia')

% Graficos letra E para 2048 amostras com zero padding (N = 2048)
figure("Name", "Graficos da letra E para 2048 amostras com zero padding", "NumberTitle","off");
subplot(2,3,1); plot_frequencia(dft_1024_c_z, fs, 'DFT');
subplot(2,3,2); plot_frequencia(fft_1_1024_c_z, fs, 'FFT Com dizimação no tempo');
subplot(2,3,3); plot_frequencia(fft_2_1024_c_z, fs, 'FFT Com dizimação na frequencia');
subplot(2,3,4); plot_fase(dft_1024_c_z, fs, 'DFT')
subplot(2,3,5); plot_fase(fft_1_1024_c_z, fs, 'FFT Com dizimação no tempo')
subplot(2,3,6); plot_fase(fft_2_1024_c_z, fs, 'FFT Com dizimação na frequencia')

%% Geração das Tabelas comparativas

% =========================================================================
%  CONSOLIDAÇÃO DOS DADOS (VETORES)
%  =========================================================================
Cenarios = { ...
    '4.a (N=64, sem padding)'; '4.b (N=128, com padding)'; ...
    '4.c (N=128, sem padding)'; '4.d (N=256, com padding)'; ...
    '4.e (N=256, sem padding)'; '4.e (N=512, com padding)'; ...
    '4.e (N=512, sem padding)'; '4.e (N=1024, com padding)'; ...
    '4.e (N=1024, sem padding)'; '4.e (N=2048, com padding)' ...
};

N_Pontos = [64; 128; 128; 256; 256; 512; 512; 1024; 1024; 2048];

% Somas
Somas_DFT   = [sum_dft_a; sum_dft_b; sum_dft_c; sum_dft_d; sum_dft_256_s_z; sum_dft_256_c_z; sum_dft_512_s_z; sum_dft_512_c_z; sum_dft_1024_s_z; sum_dft_1024_c_z];
Somas_FFT1  = [sum_fft_1_a; sum_fft_1_b; sum_fft_1_c; sum_fft_1_d; sum_fft_1_256_s_z; sum_fft_1_256_c_z; sum_fft_1_512_s_z; sum_fft_1_512_c_z; sum_fft_1_1024_s_z; sum_fft_1_1024_c_z];
Somas_FFT2  = [sum_fft_2_a; sum_fft_2_b; sum_fft_2_c; sum_fft_2_d; sum_fft_2_256_s_z; sum_fft_2_256_c_z; sum_fft_2_512_s_z; sum_fft_2_512_c_z; sum_fft_2_1024_s_z; sum_fft_2_1024_c_z];

% Produtos
Prods_DFT   = [prod_dft_a; prod_dft_b; prod_dft_c; prod_dft_d; prod_dft_256_s_z; prod_dft_256_c_z; prod_dft_512_s_z; prod_dft_512_c_z; prod_dft_1024_s_z; prod_dft_1024_c_z];
Prods_FFT1  = [prod_fft_1_a; prod_fft_1_b; prod_fft_1_c; prod_fft_1_d; prod_fft_1_256_s_z; prod_fft_1_256_c_z; prod_fft_1_512_s_z; prod_fft_1_512_c_z; prod_fft_1_1024_s_z; prod_fft_1_1024_c_z];
Prods_FFT2  = [prod_fft_2_a; prod_fft_2_b; prod_fft_2_c; prod_fft_2_d; prod_fft_2_256_s_z; prod_fft_2_256_c_z; prod_fft_2_512_s_z; prod_fft_2_512_c_z; prod_fft_2_1024_s_z; prod_fft_2_1024_c_z];

% Criando os objetos table do MATLAB
tab_somas = table(Cenarios, N_Pontos, Somas_DFT, Somas_FFT1, Somas_FFT2, ...
    'VariableNames', {'Questão / Cenário', 'N', 'Somas DFT', 'FFT (Tempo)', 'FFT (Freq)'});

tab_prods = table(Cenarios, N_Pontos, Prods_DFT, Prods_FFT1, Prods_FFT2, ...
    'VariableNames', {'Questão / Cenário', 'N', 'Produtos DFT', 'FFT (Tempo)', 'FFT (Freq)'});

% =========================================================================
%  CRIANDO AS JANELAS GRÁFICAS DE TABELA (UIFIGURE)
%  =========================================================================

% --- Janela 1: Somas ---
fig1 = uifigure('Name', 'Comparativo de Somas', 'Position', [100 500 560 320]);
uit1 = uitable(fig1, 'Data', tab_somas, 'Position', [20 20 520 280]);
uit1.ColumnWidth = {180, 40, 100, 100, 100}; % Ajusta a largura das colunas

% --- Janela 2: Produtos ---
fig2 = uifigure('Name', 'Comparativo de Produtos', 'Position', [680 500 560 320]);
uit2 = uitable(fig2, 'Data', tab_prods, 'Position', [20 20 520 280]);
uit2.ColumnWidth = {180, 40, 100, 100, 100};