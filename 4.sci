
omega = linspace(-%pi, %pi, 1000);
H = exp(%i*2*omega) ./ (exp(%i*2*omega) + 0.1*exp(%i*omega) + 0.2);

ampH = abs(H);
phaseH = atan(imag(H), real(H));

scf(0);
subplot(2,1,1);
plot(omega, ampH, 'b');
xtitle("H(ω) amplitude spectrum", "Frequency ω", "|H(ω)|");
xlabel("ω"); ylabel("|H(ω)|");
xgrid();

subplot(2,1,2);
plot(omega, phaseH, 'r');
xtitle("H(ω) phase spectrum", "Frequency ω", "H(ω) phase");
xlabel("ω"); ylabel("Phase [rad]");
xgrid();
