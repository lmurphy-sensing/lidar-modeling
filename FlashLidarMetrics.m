function [range_m, mean_m, std_m] = FlashLidarMetrics(input, delay_s)
% Round-trip seconds as a vector or first column of a numeric text file.
% Summary statistics describe one stationary target only.
if nargin < 2, delay_s = 0; end
validateattributes(delay_s, {'double'}, {'scalar','real','finite'});
if ischar(input) || isstring(input)
    data = readmatrix(input);
    input = data(:,1);
end
validateattributes(input, {'double'}, {'vector','real','finite','nonempty'});
dt = input(:) - delay_s;
assert(all(dt >= 0), 'Negative corrected time. Check units and delay.');
range_m = (299792458/2) * dt;
mean_m = mean(range_m);
std_m = std(range_m);
if isscalar(range_m), std_m = NaN; end
end
