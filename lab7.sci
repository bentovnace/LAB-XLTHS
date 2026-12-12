clear;
clc;
close;

out_fig_dir = "/work/LAB-XLTHS/Report/Lab/LabsReport/Labs/Lab_7/figures/";

X1a = fft([20, 5]);
X1b = fft([3, 2, 5, 1]);
printf("Ex 1a: "); disp(X1a);
printf("Ex 1b: "); disp(X1b);

X2 = [3.1, 5.5 + 8.0*%i, 2.5 + 4.6*%i, 9.3 - 6.3*%i, -1.7 + 5.2*%i, -1.7 - 5.2*%i, 9.3 + 6.3*%i, 2.5 - 4.6*%i, 5.5 - 8.0*%i];
x2_rec = ifft(X2);
printf("Ex 2 max imag(ifft(X2)) = %.2e\n", max(abs(imag(x2_rec))));

X3 = [5, 6, 1, 2, 9];
x3 = ifft(X3);
n3 = 0:4;
g3 = exp(%i * 2 * %pi * 2 * n3 / 5) .* x3;
G3 = real(fft(g3));
printf("Ex 3 G(k): "); disp(round(G3));

g4 = [1, 2, 1, -1];
h4 = [0, 1/3, -1/3, 1/3];
y4 = real(ifft(fft(g4) .* fft(h4)));
printf("Ex 4 y(n): "); disp(y4);

N5 = 20;
n5 = 0:(N5 - 1);
x5 = sin(2 * %pi * 2 * n5 / N5);
X5 = fft(x5);
printf("Ex 5 X(2) = %.4f + %.4fj, X(18) = %.4f + %.4fj\n", real(X5(3)), imag(X5(3)), real(X5(19)), imag(X5(19)));

f5a = figure("Figure_name", "Lab 7 - Ex 5a Signal", "Position", [100, 100, 860, 440]);
f5a.background = color("white");
plot2d3(n5, x5, 2);
plot(n5, x5, "bo");
ax = gca();
ax.margins = [0.11, 0.06, 0.14, 0.18];
ax.data_bounds = [-0.5, -1.25; 19.5, 1.25];
ax.grid = [color("gray"), color("gray")];
title("20-Point Signal x(n) = sin(4*pi*n/20)", "fontsize", 3);
xlabel("n", "fontsize", 2);
ylabel("x(n)", "fontsize", 2);
xs2png(f5a, out_fig_dir + "ex5_signal.png");
close(f5a);

k5 = 0:(N5 - 1);
f5b = figure("Figure_name", "Lab 7 - Ex 5b DFT", "Position", [100, 100, 860, 540]);
f5b.background = color("white");
subplot(2, 1, 1);
plot2d3(k5, abs(X5), 2);
plot(k5, abs(X5), "bo");
ax = gca();
ax.margins = [0.11, 0.06, 0.15, 0.12];
ax.data_bounds = [-0.5, -0.5; 19.5, 11.5];
ax.grid = [color("gray"), color("gray")];
title("DFT Magnitude Spectrum |X(k)| of x(n)", "fontsize", 3);
ylabel("|X(k)|", "fontsize", 2);
subplot(2, 1, 2);
plot2d3(k5, imag(X5), 5);
plot(k5, imag(X5), "rd");
ax = gca();
ax.margins = [0.11, 0.06, 0.14, 0.22];
ax.data_bounds = [-0.5, -12; 19.5, 12];
ax.grid = [color("gray"), color("gray")];
title("Imaginary Part Im{X(k)} of DFT Coefficients", "fontsize", 3);
xlabel("Frequency index k", "fontsize", 2);
ylabel("Im{X(k)}", "fontsize", 2);
xs2png(f5b, out_fig_dir + "ex5_dft.png");
close(f5b);

function y = circ_conv_dft(x, h)
    N = length(x);
    if length(h) ~= N then
        error("Input sequences must have equal length");
    end
    x = x(:).';
    h = h(:).';
    y = real(ifft(fft(x) .* fft(h)));
endfunction

function y = circ_conv_direct(x, h)
    N = length(x);
    if length(h) ~= N then
        error("Input sequences must have equal length");
    end
    x = x(:).';
    h = h(:).';
    y = zeros(1, N);
    for n = 0:(N - 1)
        acc = 0;
        for m = 0:(N - 1)
            idx = pmodulo(n - m, N) + 1;
            acc = acc + x(m + 1) * h(idx);
        end
        y(n + 1) = acc;
    end
endfunction

y6_dft_a = circ_conv_dft(g4, h4);
y6_dir_a = circ_conv_direct(g4, h4);
printf("Ex 6 test 1 diff = %.2e\n", max(abs(y6_dft_a - y6_dir_a)));

x6 = [1, 2, 3, 4];
h6 = [2, -1, 0, 3];
y6_dft = circ_conv_dft(x6, h6);
y6_dir = circ_conv_direct(x6, h6);
printf("Ex 6 test 2 y_dft: "); disp(y6_dft);
printf("Ex 6 test 2 y_dir: "); disp(y6_dir);
printf("Ex 6 test 2 diff = %.2e\n", max(abs(y6_dft - y6_dir)));

n6 = 0:3;
f6 = figure("Figure_name", "Lab 7 - Ex 6 Circular Conv", "Position", [100, 100, 860, 540]);
f6.background = color("white");
subplot(2, 1, 1);
plot2d3(n6, y6_dft, 2);
plot(n6, y6_dft, "bo");
ax = gca();
ax.margins = [0.11, 0.06, 0.15, 0.12];
ax.data_bounds = [-0.5, 0; 3.5, 16];
ax.grid = [color("gray"), color("gray")];
title("Circular Convolution Using DFT (FFT/IFFT)", "fontsize", 3);
ylabel("y_dft(n)", "fontsize", 2);
subplot(2, 1, 2);
plot2d3(n6, y6_dir, 5);
plot(n6, y6_dir, "rd");
ax = gca();
ax.margins = [0.11, 0.06, 0.14, 0.22];
ax.data_bounds = [-0.5, 0; 3.5, 16];
ax.grid = [color("gray"), color("gray")];
title("Circular Convolution Direct Formula (No DFT)", "fontsize", 3);
xlabel("n", "fontsize", 2);
ylabel("y_direct(n)", "fontsize", 2);
xs2png(f6, out_fig_dir + "ex6_circ_conv.png");
close(f6);

function y = lin_conv_fft(x, h)
    x = x(:).';
    h = h(:).';
    Nx = length(x);
    Nh = length(h);
    L = Nx + Nh - 1;
    xp = [x, zeros(1, L - Nx)];
    hp = [h, zeros(1, L - Nh)];
    y = real(ifft(fft(xp) .* fft(hp)));
    y = y(1:L);
endfunction

x7 = [1, 2, 3, 4, 5];
h7 = [1, -1, 2];
y7_fft = lin_conv_fft(x7, h7);
y7_conv = conv(x7, h7);
printf("Ex 7 y_fft: "); disp(y7_fft);
printf("Ex 7 y_conv: "); disp(y7_conv);
printf("Ex 7 diff = %.2e\n", max(abs(y7_fft - y7_conv)));

n7 = 0:(length(y7_conv) - 1);
f7 = figure("Figure_name", "Lab 7 - Ex 7 Linear Conv", "Position", [100, 100, 860, 540]);
f7.background = color("white");
subplot(2, 1, 1);
plot2d3(n7, y7_fft, 2);
plot(n7, y7_fft, "bo");
ax = gca();
ax.margins = [0.11, 0.06, 0.15, 0.12];
ax.data_bounds = [-0.5, 0; 6.5, 12];
ax.grid = [color("gray"), color("gray")];
title("Linear Convolution Using FFT with Zero-Padding", "fontsize", 3);
ylabel("y_fft(n)", "fontsize", 2);
subplot(2, 1, 2);
plot2d3(n7, y7_conv, 3);
plot(n7, y7_conv, "gd");
ax = gca();
ax.margins = [0.11, 0.06, 0.14, 0.22];
ax.data_bounds = [-0.5, 0; 6.5, 12];
ax.grid = [color("gray"), color("gray")];
title("Linear Convolution Using Scilab conv()", "fontsize", 3);
xlabel("n", "fontsize", 2);
ylabel("y_conv(n)", "fontsize", 2);
xs2png(f7, out_fig_dir + "ex7_lin_conv.png");
close(f7);

rand("seed", 0);
x8 = rand(1, 126);
g8 = rand(1, 126);
y8_m1 = conv(x8, g8);
y8_m2 = real(ifft(fft([x8, zeros(1, 120)]) .* fft([g8, zeros(1, 120)])));
y8_m3 = real(ifft(fft([x8, zeros(1, 125)]) .* fft([g8, zeros(1, 125)])));
y8_m4 = real(ifft(fft([x8, zeros(1, 130)]) .* fft([g8, zeros(1, 130)])));

err_m2 = abs(y8_m2 - y8_m1(1:246));
printf("Ex 8 Method 2 max error = %.4f\n", max(err_m2));
printf("Ex 8 Method 3 max error = %.2e\n", max(abs(y8_m3 - y8_m1)));
printf("Ex 8 Method 4 max error = %.2e (tail = %.2e)\n", max(abs(y8_m4(1:251) - y8_m1)), max(abs(y8_m4(252:256))));

n8 = 0:245;
f8 = figure("Figure_name", "Lab 7 - Ex 8 Aliasing", "Position", [100, 100, 860, 440]);
f8.background = color("white");
plot2d3(n8, err_m2, 5);
ax = gca();
ax.margins = [0.11, 0.06, 0.14, 0.18];
ax.data_bounds = [-5, -0.1; 250, max(err_m2) * 1.15];
ax.grid = [color("gray"), color("gray")];
title("Method 2 Time-Domain Aliasing Error |y2(n) - y1(n)| (L = 246 < 251)", "fontsize", 3);
xlabel("Sample index n", "fontsize", 2);
ylabel("Absolute Error", "fontsize", 2);
xs2png(f8, out_fig_dir + "ex8_aliasing_check.png");
close(f8);
