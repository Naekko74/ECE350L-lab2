function [y, ny] = my_discr_conv(x, nx, h, nh)
% my_discr_conv Discrete-time convolution with correct time axis
%
%   [y, ny] = my_discr_conv(x, nx, h, nh)
%
%   Inputs:
%       x  - vector containing signal x[n]
%       nx - vector of indices corresponding to x[n]
%       h  - vector containing signal h[n]
%       nh - vector of indices corresponding to h[n]
%
%   Outputs:
%       y  - result of convolution y[n] = x[n] * h[n]
%       ny - vector of indices corresponding to y[n]

    % Perform convolution using MATLAB's conv function
    y = conv(x, h);

    % The first index of y is the sum of the first indices of x and h
    ny_start = nx(1) + nh(1);

    % The last index of y is the sum of the last indices of x and h
    ny_end   = nx(end) + nh(end);

    % Construct the time axis for y
    ny = ny_start : ny_end;

end
