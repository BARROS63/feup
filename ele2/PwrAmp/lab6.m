%Finding the E12 closest Resistors

E12 = [1.0 1.2 1.5 1.8 2.2 2.7 3.3 3.9 4.7 5.6 6.8 8.2 ...
       10 12 15 18 22 27 33 39 47 56 68 82 ...
       100 120 150 180 220 270 330 390 470 560 680 820 ...
       1000 1200 1500 1800 2200 2700 3300 3900 4700 5600 6800 8200 ...
       10000 12000 15000 18000 22000 27000 33000 39000 47000 56000 68000 82000];


R = [220 820 220 560 560 2500 320 1230 132.5 4700 4700 3125 0 0 0.82 0.82];

R_E12 = zeros(1,length(R));

x = size(E12);

for d = 1:length(R)
    best_match = E12(1);
    smallest_diff = abs(R(d) - E12(1));
         for f = 2:length(E12)
             current_diff = abs(R(d) - E12(f));
             if current_diff < smallest_diff
                 smallest_diff = current_diff;
                 best_match = E12(f);
             end
         end
    R_E12(d) = best_match;
    fprintf('R%d = %d\n', d, R_E12(d));
end
    