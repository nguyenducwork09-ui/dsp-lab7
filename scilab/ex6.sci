funcprot(0);
clear; clc;

function y = cconv_direct(x, h)
    N = length(x);
    if length(h) <> N then
        error("cconv_direct: hai day phai cung do dai");
    end
    y = zeros(1, N);
    for n = 0:N-1
        for m = 0:N-1
            y(n+1) = y(n+1) + x(m+1) * h(pmodulo(n - m, N) + 1);
        end
    end
endfunction

function y = cconv_fft(x, h)
    N = length(x);
    if length(h) <> N then
        error("cconv_fft: hai day phai cung do dai");
    end
    y = ifft(fft(x) .* fft(h));
    if isreal(x) & isreal(h) then
        y = real(y);              // bo phan ao rat nho do sai so lam tron
    end
endfunction

g = [1, 2, 1, -1];
h = [0, 1/3, -1/3, 1/3];
y1 = cconv_direct(g, h);
y2 = cconv_fft(g, h);
mprintf("Test 1 (Exercise 4):\n");
mprintf("  truc tiep : "); mprintf("%8.4f", y1'); mprintf("\n");
mprintf("  qua FFT   : "); mprintf("%8.4f", y2'); mprintf("\n");
mprintf("  sai lech max = %e\n\n", max(abs(y1 - y2)));

N = 16;
x = rand(1, N);
v = rand(1, N);
y1 = cconv_direct(x, v);
y2 = cconv_fft(x, v);
mprintf("Test 2 (ngau nhien, N = %d): sai lech max = %e\n", N, max(abs(y1 - y2)));

if getscilabmode() <> "NWNI" then
    scf(0); clf();
    n = 0:N-1;
    subplot(2, 1, 1);
    plot2d3(n, y1, style = 2); plot(n, y1, "bo");
    xgrid(); title("Chap vong truc tiep"); xlabel("n"); ylabel("y(n)");
    subplot(2, 1, 2);
    plot2d3(n, y2, style = 5); plot(n, y2, "r*");
    xgrid(); title("Chap vong qua FFT"); xlabel("n"); ylabel("y(n)");
end
