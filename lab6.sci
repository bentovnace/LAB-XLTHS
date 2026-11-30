clear;
clc;
close;

out_fig_dir = "/work/LAB-XLTHS/Report/Lab/LabsReport/Labs/Lab_6/figures/";

w = linspace(-%pi, %pi, 1001);

X3a = 1 ./ (1 - 0.1 * exp(-%i * w));
mag_3a = abs(X3a);
ph_3a = atan(imag(X3a), real(X3a));

f3a = figure("Figure_name", "Lab 6 - Ex 3a", "Position", [100, 100, 860, 540]);
f3a.background = color("white");
subplot(2, 1, 1);
plot(w, mag_3a, "b-", "thickness", 2);
ax = gca();
ax.margins = [0.11, 0.06, 0.15, 0.12];
ax.data_bounds = [-3.5, 0.88; 3.5, 1.14];
ax.grid = [color("gray"), color("gray")];
title("Amplitude Spectrum |X1(w)| of x1(n) = 0.1^n u(n)", "fontsize", 3);
ylabel("|X1(w)|", "fontsize", 2);
subplot(2, 1, 2);
plot(w, ph_3a, "r-", "thickness", 2);
ax = gca();
ax.margins = [0.11, 0.06, 0.14, 0.22];
ax.data_bounds = [-3.5, -0.12; 3.5, 0.12];
ax.grid = [color("gray"), color("gray")];
title("Phase Spectrum arg(X1(w)) of x1(n) = 0.1^n u(n)", "fontsize", 3);
xlabel("Frequency w (rad/sample)", "fontsize", 2);
ylabel("Phase (rad)", "fontsize", 2);
xs2png(f3a, out_fig_dir + "ex3a_spectrum.png");
close(f3a);

X3b = 1 + exp(-%i * w) + exp(-%i * 2 * w) + exp(-%i * 3 * w);
mag_3b = abs(X3b);
ph_3b = atan(imag(X3b), real(X3b));

f3b = figure("Figure_name", "Lab 6 - Ex 3b", "Position", [100, 100, 860, 540]);
f3b.background = color("white");
subplot(2, 1, 1);
plot(w, mag_3b, "b-", "thickness", 2);
ax = gca();
ax.margins = [0.11, 0.06, 0.15, 0.12];
ax.data_bounds = [-3.5, -0.2; 3.5, 4.4];
ax.grid = [color("gray"), color("gray")];
title("Amplitude Spectrum |X2(w)| of x2(n) = d(n)+d(n-1)+d(n-2)+d(n-3)", "fontsize", 3);
ylabel("|X2(w)|", "fontsize", 2);
subplot(2, 1, 2);
plot(w, ph_3b, "r-", "thickness", 2);
ax = gca();
ax.margins = [0.11, 0.06, 0.14, 0.22];
ax.data_bounds = [-3.5, -3.5; 3.5, 3.5];
ax.grid = [color("gray"), color("gray")];
title("Phase Spectrum arg(X2(w)) of x2(n) = d(n)+d(n-1)+d(n-2)+d(n-3)", "fontsize", 3);
xlabel("Frequency w (rad/sample)", "fontsize", 2);
ylabel("Phase (rad)", "fontsize", 2);
xs2png(f3b, out_fig_dir + "ex3b_spectrum.png");
close(f3b);

printf("Ex 3 max |X1| = %.4f, min |X1| = %.4f\n", max(mag_3a), min(mag_3a));
printf("Ex 3 max |X2| = %.4f\n", max(mag_3b));

H4 = 1 ./ (1 + 0.1 * exp(-%i * w) + 0.2 * exp(-%i * 2 * w));
mag_4 = abs(H4);
ph_4 = atan(imag(H4), real(H4));

f4 = figure("Figure_name", "Lab 6 - Ex 4", "Position", [100, 100, 860, 540]);
f4.background = color("white");
subplot(2, 1, 1);
plot(w, mag_4, "b-", "thickness", 2);
ax = gca();
ax.margins = [0.11, 0.06, 0.15, 0.12];
ax.data_bounds = [-3.5, 0.72; 3.5, 1.32];
ax.grid = [color("gray"), color("gray")];
title("Amplitude Response |H(w)| of y(n) + 0.1y(n-1) + 0.2y(n-2) = x(n)", "fontsize", 3);
ylabel("|H(w)|", "fontsize", 2);
subplot(2, 1, 2);
plot(w, ph_4, "r-", "thickness", 2);
ax = gca();
ax.margins = [0.11, 0.06, 0.14, 0.22];
ax.data_bounds = [-3.5, -0.32; 3.5, 0.32];
ax.grid = [color("gray"), color("gray")];
title("Phase Response arg(H(w)) of y(n) + 0.1y(n-1) + 0.2y(n-2) = x(n)", "fontsize", 3);
xlabel("Frequency w (rad/sample)", "fontsize", 2);
ylabel("Phase (rad)", "fontsize", 2);
xs2png(f4, out_fig_dir + "ex4_system_spectrum.png");
close(f4);

printf("Ex 4 H(0) = %.4f, max |H| = %.4f, H(pi) = %.4f\n", abs(1/1.3), max(mag_4), abs(1/1.1));

H5 = 1 + exp(-%i * w);
X5 = 1 ./ (1 - 0.5 * exp(-%i * w));
Y5 = H5 .* X5;
mag_5 = abs(Y5);
ph_5 = atan(imag(Y5), real(Y5));

f5 = figure("Figure_name", "Lab 6 - Ex 5", "Position", [100, 100, 860, 540]);
f5.background = color("white");
subplot(2, 1, 1);
plot(w, mag_5, "b-", "thickness", 2);
ax = gca();
ax.margins = [0.11, 0.06, 0.15, 0.12];
ax.data_bounds = [-3.5, -0.2; 3.5, 4.4];
ax.grid = [color("gray"), color("gray")];
title("Amplitude Spectrum |Y(w)| of Output y(n)", "fontsize", 3);
ylabel("|Y(w)|", "fontsize", 2);
subplot(2, 1, 2);
plot(w, ph_5, "r-", "thickness", 2);
ax = gca();
ax.margins = [0.11, 0.06, 0.14, 0.22];
ax.data_bounds = [-3.5, -1.8; 3.5, 1.8];
ax.grid = [color("gray"), color("gray")];
title("Phase Spectrum arg(Y(w)) of Output y(n)", "fontsize", 3);
xlabel("Frequency w (rad/sample)", "fontsize", 2);
ylabel("Phase (rad)", "fontsize", 2);
xs2png(f5, out_fig_dir + "ex5_output_spectrum.png");
close(f5);

n5 = 0:7;
x5_t = 0.5.^n5;
y5_conv = convol(x5_t, [1, 1]);
y5_conv = y5_conv(1:8);
y5_theory = [1, 3 * 0.5.^(1:7)];
printf("Ex 5 y(n) diff = %.2e\n", max(abs(y5_conv - y5_theory)));
disp(y5_theory);

F_cont = linspace(-5, 5, 1001);
A_p = 1;
a_p = 2;

X42a = A_p ./ (a_p + %i * 2 * %pi * F_cont);
f42a = figure("Figure_name", "Lab 6 - Ex 4.2a", "Position", [100, 100, 860, 540]);
f42a.background = color("white");
subplot(2, 1, 1);
plot(F_cont, abs(X42a), "b-", "thickness", 2);
ax = gca();
ax.margins = [0.11, 0.06, 0.15, 0.12];
ax.data_bounds = [-5.2, 0; 5.2, 0.55];
ax.grid = [color("gray"), color("gray")];
title("Amplitude Spectrum |Xa(F)| of xa(t) = A e^{-at} u(t) (A=1, a=2)", "fontsize", 3);
ylabel("|Xa(F)|", "fontsize", 2);
subplot(2, 1, 2);
plot(F_cont, atan(imag(X42a), real(X42a)), "r-", "thickness", 2);
ax = gca();
ax.margins = [0.11, 0.06, 0.14, 0.22];
ax.data_bounds = [-5.2, -1.7; 5.2, 1.7];
ax.grid = [color("gray"), color("gray")];
title("Phase Spectrum arg(Xa(F)) of xa(t) = A e^{-at} u(t) (A=1, a=2)", "fontsize", 3);
xlabel("Frequency F (Hz)", "fontsize", 2);
ylabel("Phase (rad)", "fontsize", 2);
xs2png(f42a, out_fig_dir + "ex4_2a_spectrum.png");
close(f42a);

X42b = (2 * a_p * A_p) ./ (a_p^2 + (2 * %pi * F_cont).^2);
f42b = figure("Figure_name", "Lab 6 - Ex 4.2b", "Position", [100, 100, 860, 540]);
f42b.background = color("white");
subplot(2, 1, 1);
plot(F_cont, abs(X42b), "b-", "thickness", 2);
ax = gca();
ax.margins = [0.11, 0.06, 0.15, 0.12];
ax.data_bounds = [-5.2, 0; 5.2, 1.1];
ax.grid = [color("gray"), color("gray")];
title("Amplitude Spectrum |Xa(F)| of xa(t) = A e^{-a|t|} (A=1, a=2)", "fontsize", 3);
ylabel("|Xa(F)|", "fontsize", 2);
subplot(2, 1, 2);
plot(F_cont, zeros(1, length(F_cont)), "r-", "thickness", 2);
ax = gca();
ax.margins = [0.11, 0.06, 0.14, 0.22];
ax.data_bounds = [-5.2, -1; 5.2, 1];
ax.grid = [color("gray"), color("gray")];
title("Phase Spectrum arg(Xa(F)) of xa(t) = A e^{-a|t|} (Phase = 0)", "fontsize", 3);
xlabel("Frequency F (Hz)", "fontsize", 2);
ylabel("Phase (rad)", "fontsize", 2);
xs2png(f42b, out_fig_dir + "ex4_2b_spectrum.png");
close(f42b);

F_tri = linspace(-4, 4, 1001);
tau_p = 1;
X43a = zeros(1, length(F_tri));
for idx = 1:length(F_tri)
    if abs(F_tri(idx)) < 1e-12 then
        X43a(idx) = tau_p;
    else
        X43a(idx) = tau_p * (sin(%pi * F_tri(idx) * tau_p) / (%pi * F_tri(idx) * tau_p))^2;
    end
end
f43a = figure("Figure_name", "Lab 6 - Ex 4.3a", "Position", [100, 100, 860, 540]);
f43a.background = color("white");
subplot(2, 1, 1);
plot(F_tri, abs(X43a), "b-", "thickness", 2);
ax = gca();
ax.margins = [0.11, 0.06, 0.15, 0.12];
ax.data_bounds = [-4.2, -0.05; 4.2, 1.1];
ax.grid = [color("gray"), color("gray")];
title("Amplitude Spectrum |Xa(F)| of Triangular Pulse (tau=1)", "fontsize", 3);
ylabel("|Xa(F)|", "fontsize", 2);
subplot(2, 1, 2);
plot(F_tri, zeros(1, length(F_tri)), "r-", "thickness", 2);
ax = gca();
ax.margins = [0.11, 0.06, 0.14, 0.22];
ax.data_bounds = [-4.2, -1; 4.2, 1];
ax.grid = [color("gray"), color("gray")];
title("Phase Spectrum arg(Xa(F)) of Triangular Pulse (Phase = 0)", "fontsize", 3);
xlabel("Frequency F (Hz)", "fontsize", 2);
ylabel("Phase (rad)", "fontsize", 2);
xs2png(f43a, out_fig_dir + "ex4_3a_spectrum.png");
close(f43a);

n44 = -6:6;
x44_period = [3, 2, 1, 0, 1, 2];
x44_sig = zeros(1, length(n44));
for idx = 1:length(n44)
    m_idx = pmodulo(n44(idx), 6);
    x44_sig(idx) = x44_period(m_idx + 1);
end
k44 = 0:5;
ck44 = fft(x44_period) / 6;
mag44 = abs(ck44);
ph44 = zeros(1, 6);
for idx = 1:6
    if mag44(idx) > 1e-10 then
        ph44(idx) = atan(imag(ck44(idx)), real(ck44(idx)));
    end
end
printf("Ex 4.4 Pt = %.6f, Pf = %.6f\n", mean(x44_period.^2), sum(mag44.^2));

f44 = figure("Figure_name", "Lab 6 - Ex 4.4", "Position", [100, 100, 860, 680]);
f44.background = color("white");
subplot(3, 1, 1);
plot2d3(n44, x44_sig, 2);
plot(n44, x44_sig, "bo");
ax = gca();
ax.margins = [0.11, 0.06, 0.16, 0.12];
ax.data_bounds = [-6.5, -0.3; 6.5, 3.5];
ax.grid = [color("gray"), color("gray")];
title("Periodic Signal x(n) (Period N = 6)", "fontsize", 3);
ylabel("x(n)", "fontsize", 2);
subplot(3, 1, 2);
plot2d3(k44, mag44, 5);
plot(k44, mag44, "ro");
ax = gca();
ax.margins = [0.11, 0.06, 0.16, 0.12];
ax.data_bounds = [-0.5, -0.1; 5.5, 1.8];
ax.grid = [color("gray"), color("gray")];
title("Magnitude Spectrum |ck|", "fontsize", 3);
ylabel("|ck|", "fontsize", 2);
subplot(3, 1, 3);
plot2d3(k44, ph44, 3);
plot(k44, ph44, "gd");
ax = gca();
ax.margins = [0.11, 0.06, 0.16, 0.24];
ax.data_bounds = [-0.5, -0.5; 5.5, 0.5];
ax.grid = [color("gray"), color("gray")];
title("Phase Spectrum arg(ck)", "fontsize", 3);
xlabel("Harmonic index k (n in top plot)", "fontsize", 2);
ylabel("Phase (rad)", "fontsize", 2);
xs2png(f44, out_fig_dir + "ex4_4_signal_spectrum.png");
close(f44);

n45 = 0:7;
x45 = 2 + 2*cos(%pi*n45/4) + cos(%pi*n45/2) + 0.5*cos(3*%pi*n45/4);
ck45 = fft(x45) / 8;
psd45 = abs(ck45).^2;
printf("Ex 4.5 Power = %.4f\n", sum(psd45));

f45 = figure("Figure_name", "Lab 6 - Ex 4.5", "Position", [100, 100, 860, 440]);
f45.background = color("white");
plot2d3(n45, psd45, 2);
plot(n45, psd45, "bo");
ax = gca();
ax.margins = [0.11, 0.06, 0.14, 0.16];
ax.data_bounds = [-0.5, -0.2; 7.5, 4.5];
ax.grid = [color("gray"), color("gray")];
title("Power Density Spectrum |ck|^2 of x(n) (N = 8)", "fontsize", 3);
xlabel("Harmonic index k", "fontsize", 2);
ylabel("|ck|^2", "fontsize", 2);
xs2png(f45, out_fig_dir + "ex4_5_psd.png");
close(f45);

X49a = zeros(1, length(w));
for idx = 1:length(w)
    if abs(w(idx)) < 1e-12 then
        X49a(idx) = 6;
    else
        X49a(idx) = (1 - exp(-%i * 6 * w(idx))) / (1 - exp(-%i * w(idx)));
    end
end
f49a = figure("Figure_name", "Lab 6 - Ex 4.9a", "Position", [100, 100, 860, 540]);
f49a.background = color("white");
subplot(2, 1, 1);
plot(w, abs(X49a), "b-", "thickness", 2);
ax = gca();
ax.margins = [0.11, 0.06, 0.15, 0.12];
ax.data_bounds = [-3.5, -0.3; 3.5, 6.5];
ax.grid = [color("gray"), color("gray")];
title("Amplitude Spectrum |X(w)| of x(n) = u(n) - u(n-6)", "fontsize", 3);
ylabel("|X(w)|", "fontsize", 2);
subplot(2, 1, 2);
plot(w, atan(imag(X49a), real(X49a)), "r-", "thickness", 2);
ax = gca();
ax.margins = [0.11, 0.06, 0.14, 0.22];
ax.data_bounds = [-3.5, -3.5; 3.5, 3.5];
ax.grid = [color("gray"), color("gray")];
title("Phase Spectrum arg(X(w)) of x(n) = u(n) - u(n-6)", "fontsize", 3);
xlabel("Frequency w (rad/sample)", "fontsize", 2);
ylabel("Phase (rad)", "fontsize", 2);
xs2png(f49a, out_fig_dir + "ex4_9a_spectrum.png");
close(f49a);

n49f = -4:4;
x49f = 2 - 0.5 * n49f;
X49f = zeros(1, length(w));
for k_idx = 1:length(n49f)
    X49f = X49f + x49f(k_idx) * exp(-%i * w * n49f(k_idx));
end
X49f_closed = zeros(1, length(w));
for idx = 1:length(w)
    wi = w(idx);
    if abs(wi) < 1e-12 then
        X49f_closed(idx) = 18;
    else
        X49f_closed(idx) = 2 * sin(4.5 * wi) / sin(0.5 * wi) + %i * (sin(wi) + 2*sin(2*wi) + 3*sin(3*wi) + 4*sin(4*wi));
    end
end
printf("Ex 2d/4.9f formula max error = %.2e\n", max(abs(X49f - X49f_closed)));

f49f = figure("Figure_name", "Lab 6 - Ex 4.9f", "Position", [100, 100, 860, 540]);
f49f.background = color("white");
subplot(2, 1, 1);
plot(w, abs(X49f), "b-", "thickness", 2);
ax = gca();
ax.margins = [0.11, 0.06, 0.15, 0.12];
ax.data_bounds = [-3.5, 0; 3.5, 19.5];
ax.grid = [color("gray"), color("gray")];
title("Amplitude Spectrum |X(w)| of x(n) = 2 - 0.5n (|n| <= 4)", "fontsize", 3);
ylabel("|X(w)|", "fontsize", 2);
subplot(2, 1, 2);
plot(w, atan(imag(X49f), real(X49f)), "r-", "thickness", 2);
ax = gca();
ax.margins = [0.11, 0.06, 0.14, 0.22];
ax.data_bounds = [-3.5, -3.5; 3.5, 3.5];
ax.grid = [color("gray"), color("gray")];
title("Phase Spectrum arg(X(w)) of x(n) = 2 - 0.5n (|n| <= 4)", "fontsize", 3);
xlabel("Frequency w (rad/sample)", "fontsize", 2);
ylabel("Phase (rad)", "fontsize", 2);
xs2png(f49f, out_fig_dir + "ex4_9f_spectrum.png");
close(f49f);

X49g = -2 * %i * (2 * sin(2 * w) + sin(w));
f49g = figure("Figure_name", "Lab 6 - Ex 4.9g", "Position", [100, 100, 860, 540]);
f49g.background = color("white");
subplot(2, 1, 1);
plot(w, abs(X49g), "b-", "thickness", 2);
ax = gca();
ax.margins = [0.11, 0.06, 0.15, 0.12];
ax.data_bounds = [-3.5, -0.3; 3.5, 6.2];
ax.grid = [color("gray"), color("gray")];
title("Amplitude Spectrum |X(w)| of x(n) = {-2, -1, 0, 1, 2}", "fontsize", 3);
ylabel("|X(w)|", "fontsize", 2);
subplot(2, 1, 2);
ph49g = zeros(1, length(w));
for idx = 1:length(w)
    val = 2 * sin(2 * w(idx)) + sin(w(idx));
    if abs(val) < 1e-12 then
        ph49g(idx) = 0;
    elseif val > 0 then
        ph49g(idx) = -%pi / 2;
    else
        ph49g(idx) = %pi / 2;
    end
end
plot(w, ph49g, "r-", "thickness", 2);
ax = gca();
ax.margins = [0.11, 0.06, 0.14, 0.22];
ax.data_bounds = [-3.5, -1.9; 3.5, 1.9];
ax.grid = [color("gray"), color("gray")];
title("Phase Spectrum arg(X(w)) of x(n) = {-2, -1, 0, 1, 2}", "fontsize", 3);
xlabel("Frequency w (rad/sample)", "fontsize", 2);
ylabel("Phase (rad)", "fontsize", 2);
xs2png(f49g, out_fig_dir + "ex4_9g_spectrum.png");
close(f49g);

M_h = 3; A_h = 1;
n49h = -M_h:M_h;
x49h = A_h * (2*M_h + 1 - abs(n49h));
X49h_num = zeros(1, length(w));
for k_idx = 1:length(n49h)
    X49h_num = X49h_num + x49h(k_idx) * exp(-%i * w * n49h(k_idx));
end
X49h_closed = zeros(1, length(w));
for idx = 1:length(w)
    wi = w(idx);
    if abs(wi) < 1e-12 then
        X49h_closed(idx) = A_h * (3*M_h^2 + 3*M_h + 1);
    else
        X49h_closed(idx) = A_h * M_h * sin((M_h + 0.5)*wi)/sin(0.5*wi) + A_h * (sin((M_h + 1)*0.5*wi)/sin(0.5*wi))^2;
    end
end
printf("Ex 4.9h closed form max error = %.2e\n", max(abs(X49h_num - X49h_closed)));

n411 = -5:3;
y411 = [0.5, 0, 1 - 0.5*%i, 2, 1 + 2*%i, 0, 0.5 - 2*%i, 0, 0.5*%i];

f411 = figure("Figure_name", "Lab 6 - Ex 4.11", "Position", [100, 100, 860, 540]);
f411.background = color("white");
subplot(2, 1, 1);
plot2d3(n411, real(y411), 2);
plot(n411, real(y411), "bo");
ax = gca();
ax.margins = [0.11, 0.06, 0.15, 0.12];
ax.data_bounds = [-5.5, -0.5; 3.5, 2.5];
ax.grid = [color("gray"), color("gray")];
title("Real Part Re{y(n)} of Inverse DTFT Output", "fontsize", 3);
ylabel("Re{y(n)}", "fontsize", 2);
subplot(2, 1, 2);
plot2d3(n411, imag(y411), 5);
plot(n411, imag(y411), "rd");
ax = gca();
ax.margins = [0.11, 0.06, 0.14, 0.22];
ax.data_bounds = [-5.5, -2.5; 3.5, 2.5];
ax.grid = [color("gray"), color("gray")];
title("Imaginary Part Im{y(n)} of Inverse DTFT Output", "fontsize", 3);
xlabel("n", "fontsize", 2);
ylabel("Im{y(n)}", "fontsize", 2);
xs2png(f411, out_fig_dir + "ex4_11_signal.png");
close(f411);

x411_n = -3:1;
x411_v = [1, 0, -1, 2, 3];
X411 = zeros(1, length(w));
for k_idx = 1:length(x411_n)
    X411 = X411 + x411_v(k_idx) * exp(-%i * w * x411_n(k_idx));
end
Y411_from_X = imag(X411) + real(X411) .* exp(%i * 2 * w);
Y411_from_y = zeros(1, length(w));
for k_idx = 1:length(n411)
    Y411_from_y = Y411_from_y + y411(k_idx) * exp(-%i * w * n411(k_idx));
end
printf("Ex 4.11 spectrum max error = %.2e\n", max(abs(Y411_from_X - Y411_from_y)));
