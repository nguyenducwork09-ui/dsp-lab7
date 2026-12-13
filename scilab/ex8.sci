// Exercise 8 - Bon phuong phap tinh chap tuyen tinh cua x va g
// Luu y: Scilab dung "//" de chu thich, khong phai "%" nhu Matlab
funcprot(0);
clear; clc;

x = rand(1, 126);
g = rand(1, 126);
Ny = 126 + 126 - 1;                       // = 251 mau

// METHOD 1: chap truc tiep
y1 = conv(x, g);

// METHOD 2: FFT 246 diem (126 + 120)
X = fft([x zeros(1, 120)]);
G = fft([g zeros(1, 120)]);
y2 = real(ifft(X .* G));

// METHOD 3: FFT 251 diem (126 + 125)
X = fft([x zeros(1, 125)]);
G = fft([g zeros(1, 125)]);
y3 = real(ifft(X .* G));

// METHOD 4: FFT 256 diem (126 + 130)
X = fft([x zeros(1, 130)]);
G = fft([g zeros(1, 130)]);
y4 = real(ifft(X .* G));

mprintf("Do dai: y1 = %d, y2 = %d, y3 = %d, y4 = %d\n", ..
        length(y1), length(y2), length(y3), length(y4));

// So sanh voi Method 1 (dung lam chuan)
e2 = max(abs(y2 - y1(1:246)));
e3 = max(abs(y3 - y1));
e4 = max(abs(y4(1:Ny) - y1));
mprintf("Method 2: sai lech max = %e\n", e2);
mprintf("Method 3: sai lech max = %e\n", e3);
mprintf("Method 4: sai lech max = %e, 5 mau cuoi = %e\n", e4, max(abs(y4(Ny+1:$))));

// Method 2 sai o dau: 5 mau cuoi (n = 246..250) bi quan ve n = 0..4
mprintf("Method 2 - sai lech tai n = 0..4 : "); mprintf("%9.4f", (y2(1:5) - y1(1:5))');
mprintf("\nMethod 1 - cac mau n = 246..250 : "); mprintf("%9.4f", y1(247:251)');
mprintf("\n");
mprintf("Method 2 - sai lech max tai n = 5..245 : %e\n\n", max(abs(y2(6:246) - y1(6:246))));

// Uoc luong so phep nhan thuc (xap xi)
// Method 1: 126*126 phep nhan
// Method 3: N = 251 la so nguyen to -> khong tach radix-2 duoc; neu tinh DFT truc tiep ~ N^2 phep nhan phuc / lan
//           (FFTW cua Scilab dung thuat toan Rader cho N nguyen to nen thuc te nhanh hon, nhung van cham hon N = 256)
// Method 4: N = 256 = 2^8 -> radix-2: (N/2)log2(N) phep nhan phuc / lan
m1 = 126 * 126;
m3 = 4 * (3 * 251^2 + 251);
m4 = 4 * (3 * (256/2) * log2(256) + 256);
mprintf("So phep nhan thuc (uoc luong):\n");
mprintf("  Method 1 (truc tiep)      : %d\n", m1);
mprintf("  Method 3 (DFT 251 diem)   : %d\n", m3);
mprintf("  Method 4 (FFT 256 radix-2): %d\n\n", m4);

// Do thoi gian thuc te (lap nhieu lan cho de do)
K = 2000;
tic(); for i = 1:K, y = conv(x, g); end; t1 = toc();
tic(); for i = 1:K, y = ifft(fft([x zeros(1,125)]) .* fft([g zeros(1,125)])); end; t3 = toc();
tic(); for i = 1:K, y = ifft(fft([x zeros(1,130)]) .* fft([g zeros(1,130)])); end; t4 = toc();
mprintf("Thoi gian %d lan: M1 = %.3f s, M3 = %.3f s, M4 = %.3f s\n", K, t1, t3, t4);

if getscilabmode() <> "NWNI" then
    n = 0:Ny-1;
    scf(0); clf();
    subplot(3, 1, 1);
    plot(n, y1, "k-"); plot(0:245, y2, "r--");
    xgrid(); title("Method 1 (den) va Method 2 (do): sai o n = 0..4");
    subplot(3, 1, 2);
    plot(n, y1, "k-"); plot(n, y3, "b--");
    xgrid(); title("Method 1 (den) va Method 3 (xanh): trung khop");
    subplot(3, 1, 3);
    plot(n, y1, "k-"); plot(0:255, y4, "g--");
    xgrid(); title("Method 1 (den) va Method 4 (xanh la): trung khop, 5 mau cuoi = 0");
    xlabel("n");
end
