funcprot(0);
clear; clc;

function y = lconv_fft(x, h)
    L = length(x);
    M = length(h);
    Ny = L + M - 1;
    N = 2 ^ ceil(log2(Ny));
    X = fft([x(:)', zeros(1, N - L)]);
    H = fft([h(:)', zeros(1, N - M)]);
    y = ifft(X .* H);
    y = y(1:Ny);
    if isreal(x) & isreal(h) then
        y = real(y);
    end
endfunction

x = [1, 2, 3];
h = [1, -1, 2, 4, 0.5];
y1 = lconv_fft(x, h);
y2 = conv(x, h);
mprintf("Test 1:\n");
mprintf("  lconv_fft : "); mprintf("%7.2f", y1'); mprintf("\n");
mprintf("  conv      : "); mprintf("%7.2f", y2'); mprintf("\n");
mprintf("  sai lech max = %e\n\n", max(abs(y1 - y2)));

x = rand(1, 50);
h = rand(1, 23);
y1 = lconv_fft(x, h);
y2 = conv(x, h);
mprintf("Test 2 (L = 50, M = 23): do dai = %d, sai lech max = %e\n", ..
        length(y1), max(abs(y1 - y2)));

if getscilabmode() <> "NWNI" then
    scf(0); clf();
    n = 0:length(y1)-1;
    subplot(2, 1, 1);
    plot2d3(n, y1, style = 2);
    xgrid(); title("Chap tuyen tinh bang FFT (lconv_fft)"); xlabel("n"); ylabel("y(n)");
    subplot(2, 1, 2);
    plot2d3(n, y2, style = 5);
    xgrid(); title("Chap tuyen tinh bang conv"); xlabel("n"); ylabel("y(n)");
end
