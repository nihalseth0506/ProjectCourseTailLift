function M = Mtorque1(t)
    % u and derivatives
    u   = 0.5 + 0.25 .* sin(10 .* t);
    up  = 2.5 .* cos(10 .* t);
    upp = -25 .* sin(10 .* t);

    % phi and its derivatives
    phi     = acos(u);    % phi in degrees
    phidot  = - up ./ sqrt(1 - u.^2);
    phiddot = - upp ./ sqrt(1 - u.^2) - (up.^2 .* u) ./ (1 - u.^2).^(3/2);

    % M(t) expression
    M = phiddot .* (20/3 + 26 .* (sin(phi).^2)) ...
        + (phidot.^2) .* sin(phi) .* cos(phi) .* (-28) ...
        + phidot .* (20 .* (sin(phi).^2)) ...
        + 98.1 .* cos(phi) ...
        + 200 .* sin(phi) .* (1 - cos(phi));
    
end

