// Calculation
omega = linspace(-%pi, %pi, 1000);
X1 = 1 ./ (1 - 0.1 * exp(-%i*omega));
ampX1 = abs(X1);
phaseX1 = atan(imag(X1), real(X1));

scf(0);

subplot(2,1,1);
plot(omega, ampX1, 'b');

xtitle("X1(ω) amplitude spectrum", "Frequency ω", "|X1(ω)|");
xlabel("ω"); ylabel("|X1(ω)|");
xgrid();

subplot(2,1,2);
plot(omega, phaseX1, 'g');
xtitle("X1(ω) phase spectrum", "Frequency ω", "X1(ω) phase");
xlabel("ω"); ylabel("Phase [rad]");
xgrid();
