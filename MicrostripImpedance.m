function [er_eff, Z0] = MicrostripImpedance(er, W, t, d)
   
    Wd = W/d;
    
    if Wd <= 1
        F = 1/sqrt(1 + 12*d/W) + 0.04*(1 - Wd)^2;
    else
        F = 1/sqrt(1 + 12*d/W);
    end
    
    
    er_eff = (er + 1)/2 + ((er - 1)/2)*F - ((er - 1)/4.6) * ((t/d)/sqrt(Wd));
    
    
    if Wd <= 1

        Z0 = (60/sqrt(er_eff)) * log(8*d/W + W/(4*d));
    else
        
        Z0 = (120*pi/sqrt(er_eff)) * (Wd + 1.393 + 0.667*log(Wd + 1.44))^-1;
    end
end