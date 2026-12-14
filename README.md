# binary-to-Thermometer
A binary-to-thermometer decoder converts a binary number into thermometer (unary) code.

It takes a binary input bin_in of width bin_width and produces an output thermo_out whose width is 2**bin_width.
The lowest bin_in bits of thermo_out are set to 1
All higher bits are set to 0

| bin_in | thermo_out (example with bin_width = 3 → 8 bits) |
| --- | --- |
| 0 | 0000_0000 |
| 1 | 0000_0001 |
| 2 | 0000_0011 |
| 3 | 0000_0111 |
| 4 | 0000_1111 |
| 5 | 0001_1111 |
| 6 | 0011_1111 |
| 7 | 0111_1111 |

bin_in = 0 → all zeros
Largest bin_in (2**bin_width - 1) → only the top bit of thermo_out remains 0

Waveform:

<img width="747" height="188" alt="image" src="https://github.com/user-attachments/assets/260f722f-c68b-4978-8381-52b299b78eb9" />
