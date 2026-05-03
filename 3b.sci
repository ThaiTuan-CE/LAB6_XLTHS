
omega = linspace(-%pi, %pi, 1000);
X2 = (1 - exp(-%i*4*omega)) ./ (1 - exp(-%i*omega));
ampX2 = abs(X2);
phaseX2 = atan(imag(X2), real(X2));

scf(1);
subplot(2,1,1);
plot(omega, ampX2, 'b');
xtitle("X2(ω) amplitude spectrum", "Frequency ω", "|X2(ω)|");
xlabel("ω"); ylabel("|X2(ω)|");
xgrid();

subplot(2,1,2);
plot(omega, phaseX2, 'g');
xtitle("X2(ω) phase spectrum", "Frequency ω", "X2(ω) phase");
xlabel("ω"); ylabel("Phase [rad]");
xgrid();
