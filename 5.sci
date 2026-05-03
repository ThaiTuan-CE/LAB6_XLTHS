
omega = linspace(-%pi, %pi, 1000);
H = 1 + exp(-%i * omega);
X = 1 ./ (1 - 0.5 * exp(-%i * omega));

Y = H .* X;

ampY = abs(Y);
phaseY = atan(imag(Y), real(Y));

scf(3);
subplot(2,1,1);
plot(omega, ampY, 'b');
xtitle("Y(ω) amplitude spectrum", "Frequency ω", "|Y(ω)|");
xgrid();

subplot(2,1,2);
plot(omega, phaseY, 'r');
xtitle("Y(ω) phase spectrum", "Frequency ω", "Phase [rad]");
xgrid();
