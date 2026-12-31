# Computer Organization and Assembly Language

![NASM · Assemble .asm  /  DOSBox · Run the .COM file  /  Debugger · Inspect AX and CX](.github/images/guide.svg)

Coursework and practice programs for 16-bit x86 assembly. The repository includes lab handouts, NASM solutions, assignment exercises, and midterm practice for use with DOSBox and the AFD debugger.

## Repository guide

| Area | Contents |
| --- | --- |
| [Lab manuals](Manuals/README.md) | Eight handouts and solutions for Labs 1–3 |
| [Practice](Practice/README.md) | Register and memory drills, branching, loops, and sorting exercises |
| [Assignments](Assignments/README.md) | Assignment 2 and 3 solutions, plus the supplied materials |
| [Midterm exercises](Assembly%20Language/README.md) | Stack frames, text-mode video, and array routines |
| [DOSBox documentation](Documentation/README.txt) | Archived DOSBox 0.74-3 documentation |

## Local tools

Install NASM and DOSBox outside the source tree. For debugger exercises, place your course-provided copy of `AFD.EXE` in the repository root so the mounted drive exposes it as `C:\AFD.EXE`. AFD is optional for running the examples.

The historical DOSBox helper scripts expect `DOSBox.exe` on the Windows search path. The manual and codec instructions describe the older Windows installation. Use the equivalent files from your local DOSBox installation for those steps.

## Assemble an exercise

Use a Windows-compatible NASM on your `PATH`. From the repository root, build the Lab 2 summation exercise into the local `build` directory.

```powershell
New-Item -ItemType Directory -Force build | Out-Null
nasm -f bin -o build\SUM.COM -l build\SUM.LST Manuals\SOL.Manual02\T7.asm
```

`-f bin` emits a flat binary. The source uses `[org 0x0100]` for the DOS `.COM` entry offset. The listing includes the emitted bytes and their source lines.

## Run and debug in DOSBox

Start your local DOSBox installation. Replace the example path with your checkout location, then enter these commands in DOSBox.

```text
mount c "C:\path\to\COAL"
c:
cd \build
SUM.COM
```

The example stores `1 + 2 + 3 + 4 + 5 + 6 = 21` in the word labeled `sum`. It exits without printing. If you have installed AFD as described above, stay in `C:\BUILD` and run `C:\AFD.EXE SUM.COM` to step through the loop and inspect that word before the DOS exit call.

## Check your first debugger run

In [T7.asm](Manuals/SOL.Manual02/T7.asm), pause immediately after each `ADD AX, CX`. Read both registers before `LOOP` decrements the counter.

| Iteration | 1 | 2 | 3 | 4 | 5 | 6 |
| --- | --- | --- | --- | --- | --- | --- |
| CX (decimal) | 6 | 5 | 4 | 3 | 2 | 1 |
| AX (hex) | 0006 | 000B | 000F | 0012 | 0014 | 0015 |

After the store, look for bytes `15 00` at `sum`. The DOS exit sequence overwrites AX, so the memory view is the better final checkpoint.

## Coursework notes

Build each standalone source separately. A few files are exercise drafts, and some examples are intended for stepping through registers or memory in a debugger. The [practice](Practice/README.md#lab-3-practice) and [midterm](Assembly%20Language/README.md) indexes identify the known items that require work before they can be assembled or run.
