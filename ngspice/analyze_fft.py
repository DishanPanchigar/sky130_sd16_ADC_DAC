#!/usr/bin/env python3
"""FFT, SQNR/SNDR, SFDR, and ENOB analyzer for ADC/DAC waveforms."""
import sys
import numpy as np


def analyze_samples(samples, fs, skip=16, n_fft=1024, title="Spectrum"):
    data = np.asarray(samples, dtype=np.float64)[skip : skip + n_fft]
    if len(data) < n_fft:
        raise ValueError(f"Need {n_fft} samples after skip={skip}, got {len(data)}")

    # Remove DC
    data = data - np.mean(data)
    # Periodic Hann window (exact zero leakage for coherent bins)
    win = np.hanning(n_fft + 1)[:-1]
    win_norm = np.sum(win) / 2.0
    spec = np.fft.rfft(data * win) / win_norm
    pwr = np.abs(spec) ** 2

    # Exclude DC bins (0..2)
    pwr_ac = pwr.copy()
    pwr_ac[:3] = 0.0

    fund_bin = int(np.argmax(pwr_ac))
    # Integrate fundamental across +/- 2 bins for Hann window
    sig_lo = max(1, fund_bin - 2)
    sig_hi = min(len(pwr) - 1, fund_bin + 2)
    p_sig = np.sum(pwr[sig_lo : sig_hi + 1])

    p_noise_dist = np.sum(pwr_ac) - p_sig
    sndr_db = 10.0 * np.log10(p_sig / max(p_noise_dist, 1e-30))
    enob = (sndr_db - 1.76) / 6.02

    # SFDR: ratio of fundamental peak to highest spur outside +/-2 bins
    spur_pwr = pwr_ac.copy()
    spur_pwr[sig_lo : sig_hi + 1] = 0.0
    max_spur = np.max(spur_pwr)
    sfdr_db = 10.0 * np.log10(pwr[fund_bin] / max(max_spur, 1e-30))

    f_fund = fund_bin * fs / n_fft
    print(f"[{title}] N={n_fft}, fs={fs/1e6:.4f} MHz, f_in={f_fund/1e3:.3f} kHz (bin {fund_bin})")
    print(f"  SNDR = {sndr_db:.2f} dB | SFDR = {sfdr_db:.2f} dB | ENOB = {enob:.2f} bits")
    return sndr_db, sfdr_db, enob


if __name__ == "__main__":
    path = sys.argv[1]
    fs = float(sys.argv[2]) if len(sys.argv) > 2 else 1.25e6
    skip = int(sys.argv[3]) if len(sys.argv) > 3 else 16
    n_fft = int(sys.argv[4]) if len(sys.argv) > 4 else 1024
    vals = np.loadtxt(path)
    analyze_samples(vals, fs=fs, skip=skip, n_fft=n_fft, title=path)
