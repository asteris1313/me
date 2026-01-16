
d = 1.2;     
er = 4.6;
t = 1e-3;    

x = rand(1, 5); 
Z0_targets = [25*(1+x(1)), 40*(1+x(2)), 50*(1+x(3)), 80*(1+x(4)), 110*(1+x(5))];

W_results = zeros(1, 5);
Z0_verification = zeros(1, 5);
er_eff_results = zeros(1, 5);

fprintf('Αποτελέσματα για τιμές x : [%.4f, %.4f, %.4f, %.4f, %.4f]\n\n', x);
fprintf('%-15s %-15s %-15s %-15s\n', 'Επιθυμητό Ζ0', 'Πλάτος (W)', 'Νέο Z0', 'Απόκλιση (%)');
fprintf('----------------------------------------------------------------------\n');

for i = 1:5
   
    [er_eff, W] = MicrostripDesign(er, Z0_targets(i), t, d);
    W_results(i) = W;
    
    [~, Z0_calc] = MicrostripImpedance(er, W, t, d);
    Z0_verification(i) = Z0_calc;
    
    deviation = abs(Z0_targets(i) - Z0_calc) / Z0_targets(i) * 100;
    
    fprintf('%-15.2f %-15.4f %-15.2f %-15.4f\n', Z0_targets(i), W, Z0_calc, deviation);
end