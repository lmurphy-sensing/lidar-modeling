% Synthetic round-trip times. No measurements required.
targets = [1;10;25;50];
tof = 2*targets/299792458;
for delay = [0 1e-9]
    r = FlashLidarMetrics(tof+delay, delay);
    assert(max(abs(r-targets)) < 1e-10)
end
[~,mu,s] = FlashLidarMetrics(tof(2)+[-1;0;1]*1e-10);
assert(abs(mu-10)<1e-10 && abs(s-0.0149896229)<1e-10)
disp(table(targets,tof*1e9,r,'VariableNames',{'Target_m','Time_ns','Range_m'}))
