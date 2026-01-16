function [er_eff, W] = MicrostripDesign(er, Z0, t, d)
    
    A = (Z0/60) * sqrt((er + 1)/2) + ((er - 1)/(er + 1)) * (0.23 + 0.11/er);
    
    B = (60 * pi^2) / (Z0 * sqrt(er));
    
    
    if A > 1.52
        Wd = (8 * exp(A)) / (exp(2*A) - 2);
    else 
        Wd = (2/pi) * (B - 1 - log(2*B - 1) + ((er - 1)/(2*er)) * (log(B - 1) + 0.39 - 0.61/er));
    end
    
    W = Wd * d;
    
    [er_eff, ~] = MicrostripImpedance(er, W, t, d);
end