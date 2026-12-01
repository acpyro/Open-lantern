# Foundations of Computer Science
Round Table Press • Open Lantern

Edition 0.3 — Draft for editorial and technical review

Audience: learners with no programming experience. No prerequisites beyond basic reading and arithmetic. All examples use Python 3 and can be tried in a local interpreter. This is an AI-assisted draft containing chapters 1–6 of 32 planned chapters, not a completed or independently reviewed textbook.

## Proposed table of contents

### Part I — Thinking with computers
1. What computers actually do
2. Data, binary and representation
3. Hardware, memory and storage
4. Operating systems and files
5. Algorithms and computational thinking
6. Programming environments and debugging
### Part II — Programming
7. Variables and types
8. Expressions and input
9. Decisions and Boolean logic
10. Repetition and loops
11. Functions and decomposition
12. Lists and collections
13. Strings and text processing
14. Dictionaries and sets
15. Files and exceptions
16. Testing and maintainability
### Part III — Computer science
17. Searching
18. Sorting
19. Measuring algorithm efficiency
20. Recursion
21. Stacks and queues
22. Trees and graphs
23. Databases and relational thinking
24. Networking and the internet
25. Web applications
26. Security and privacy fundamentals
27. Software engineering and version control
28. Accessibility and human-computer interaction
29. Artificial intelligence fundamentals
30. Ethics, reliability and limitations
31. Capstone: build a small information database
32. Final assessment and project review

# Chapter 1 — What computers actually do

## Learning objectives
By the end of this chapter, you should be able to distinguish hardware from software, describe input-processing-output-storage, write an unambiguous algorithm, trace its execution, and test a simple Python program with ordinary and boundary inputs.

## 1.1 A computer is a machine that follows instructions
A computer represents information and performs operations on it according to instructions. A laptop, a phone, a game console and a small controller inside a washing machine are different kinds of computers. They differ in purpose, speed, available memory and interfaces, but each can process information.

Hardware is the physical machinery: processors, memory chips, keyboards and other components. Software consists of instructions and associated data that direct the hardware. A music application is software; the speaker is hardware. Firmware is software closely associated with a device's operation, such as code that initializes hardware.

An operating system manages resources and provides services to applications. When you save a document, the application asks the operating system to perform file operations rather than controlling a storage chip directly. These layers are abstractions: they allow us to use a system without needing to understand every underlying detail at once.

## 1.2 Input, processing, output and storage
Consider a library search. You enter a title, the application searches its catalog, it displays matching books, and it may save your bookmark. These operations illustrate four useful categories:

- Input: information received by the system.
- Processing: operations that transform or examine information.
- Output: information produced by the system.
- Storage: retaining information for later use.

A system need not perform all four operations on every occasion. Some programs produce output without saving it; others perform background processing without displaying anything immediately.

```text
Search text --> Search algorithm --> Matching titles
                       ^
                       |
                  Book catalog
```

**Worked example:** A grade calculator receives three scores, adds them, divides by three, and displays the average. The scores are input, arithmetic is processing, and the average is output. Saving the result in a gradebook adds storage.

**Check your understanding:** A camera takes a picture and writes it to a memory card. What are the input and storage components? The input is light captured by the image sensor and represented as data; storage is the memory card retaining the resulting image file.

## 1.3 Algorithms: instructions with a purpose
An algorithm is a defined procedure for solving a problem or performing a computation. A program is an implementation of one or more procedures in a form a computer can execute. The same algorithm can be implemented in different languages.

Imagine finding the largest score in a list. A human might glance at the list, but a program needs a precise procedure:

1. If there are no scores, report that no maximum exists.
2. Otherwise, treat the first score as the largest seen so far.
3. Examine each remaining score in order.
4. If a score is greater than the largest seen so far, replace that value.
5. Report the largest value after all scores have been examined.

Trace the algorithm on [12, 7, 19, 19, 3].

| Score examined | Largest so far | Reason |
|---|---:|---|
| 12 | 12 | Initial value |
| 7 | 12 | Smaller |
| 19 | 19 | Greater |
| 19 | 19 | Equal |
| 3 | 19 | Smaller |

The result is 19. Notice that initializing the largest value to zero would fail for a list such as [-8, -3, -5]. Starting with an actual element avoids that assumption. The empty list is handled separately because there is no first element.

## 1.4 Your first program
Use Python 3 to run the following example. You do not need to memorize its syntax yet.

```python
scores = [12, 7, 19, 19, 3]
if not scores:
    print("No scores available")
else:
    largest = scores[0]
    for score in scores[1:]:
        if score > largest:
            largest = score
    print(largest)
```

The expected output is `19`. A variable is a name associated with a value. A list holds a sequence of values. `if` chooses whether to execute a block. `for` repeats a block for each element. In Python, indentation determines which statements belong to each block.

Try replacing the list with `[-8, -3, -5]`. The output should be `-3`. Then try `[]`. The output should be `No scores available`. These are tests: deliberately selected inputs and expected outcomes that help us determine whether software behaves correctly.

## 1.5 Errors and debugging
A syntax error occurs when code violates the grammar of the language. A runtime error occurs during execution. A logic error occurs when a program runs but produces an incorrect result. For example, changing `>` to `<` in our program makes it find the smallest value rather than the largest. The code remains valid, but the behavior no longer matches the requirement.

A systematic debugging process is to reproduce the problem, state the expected behavior, inspect intermediate values, change one relevant thing, and rerun both the failing test and previously passing tests. Do not confuse an absence of error messages with proof of correctness.

## 1.6 Practical workshop — Design a library search
Design an exact-title search that ignores uppercase and lowercase differences. Assume all titles are strings and an empty query should return no matches.

```python
def find_titles(titles, query):
    query = query.strip().casefold()
    if not query:
        return []
    return [title for title in titles
            if title.strip().casefold() == query]

catalog = ["Physics", "Economics", "Python Basics"]
print(find_titles(catalog, " physics "))
```

Expected output: `['Physics']`.

The function returns a list of matching titles rather than printing inside the search. That separation lets another program display the results however it wants. The function removes surrounding whitespace and normalizes case. This example does not implement partial matching, typo correction or relevance ranking; those are separate design requirements.

Try these tests: `Physics`, `PHYSICS`, `history`, an empty query, and an empty catalog. Explain the expected result before running each test.

## 1.7 Exercises

1. Classify a microphone, a web browser and an SSD as hardware or software.
2. Identify the inputs and outputs of a temperature conversion program.
3. Write an algorithm to find the smallest number in a nonempty list.
4. Trace the maximum algorithm on [4, 9, 2, 10].
5. Explain why initializing the maximum to zero can be incorrect.
6. Give an example of a logic error that produces no error message.
7. Modify the library search to return titles containing the query anywhere in the title. Preserve the empty-query behavior.
8. Design five tests for your modified search, including a boundary case.

## Answer explanations

1. The microphone and SSD are physical hardware; the browser is software.
2. Input is the numerical temperature and, if the program supports multiple scales, the source and target scales. Output is the converted value and its unit.
3. Start with the first element; inspect each remaining element and replace the candidate when a smaller one appears. Return the candidate. Define what happens for an empty list if you later permit one.
4. The successive maximum values are 4, 9, 9, 10.
5. Every number may be negative. Zero could incorrectly remain the maximum even though it does not occur in the list.
6. Dividing the sum of three scores by four instead of three can produce an incorrect average without a runtime error.
7. Replace `title.strip().casefold() == query` with `query in title.strip().casefold()`. Retain the early return for empty queries.
8. For the sample catalog: `py` returns Python Basics; `PHYS` returns Physics; `economics` returns Economics; `zzz` returns no matches; an empty query returns no matches. An empty catalog is another useful boundary test.

## Chapter project
Build a small catalog with at least ten titles. Add exact search and partial search as separate functions. Write at least six assertions that compare actual and expected results. Include an empty catalog, mixed-case queries, and no-match queries. Explain the difference between your two search modes in three sentences.

Assessment rubric: correct search behavior (40%), boundary tests (30%), readable code (20%), explanation (10%).

## Summary
Computers process represented information using instructions. Hardware provides physical resources; software directs computation. Algorithms define procedures, programs implement them, and tests help identify mismatches between intended and actual behavior. Abstraction allows us to reason about complex systems in manageable layers.

## Further reading — suggested resources for editorial verification
- Python documentation, The Python Tutorial: https://docs.python.org/3/tutorial/
- Harvard CS50, Introduction to Computer Science: https://cs50.harvard.edu/x/
- OpenStax, Introduction to Computer Science: consult the current OpenStax catalog for suitable openly licensed computing texts and verify individual licenses before reuse.

This chapter is original AI-assisted instructional material. It has not undergone independent expert review. The links are suggested further reading, not a claim that the resources were consulted or independently verified for this draft.

# Chapter 2 — Data, binary and representation

## Learning objectives
Convert small whole numbers between binary and decimal; distinguish a bit, a byte and a character; explain why the same bytes can represent different things; estimate uncompressed image storage; and use Python to inspect text encodings.

## 2.1 Information versus representation
A school records attendance as present or absent. A person might write P or A; a computer system could store 1 or 0. The underlying fact is the same, but the representation differs. A representation is a convention for mapping information to symbols. The convention must be shared by whoever writes and reads the information.

A bit is a binary digit: either 0 or 1. Physical devices implement these values using distinguishable physical states, such as ranges of voltage. The physical implementation need not literally contain tiny printed zeros and ones. Combining bits makes more patterns possible. Two bits have four patterns (00, 01, 10, 11); three bits have eight. In general, n bits offer 2^n patterns. A byte contains eight bits and offers 256 patterns.

## 2.2 Place value and binary numbers
Decimal place values are powers of ten. The decimal number 347 means 3 × 100 + 4 × 10 + 7 × 1. Binary uses powers of two instead.

| Place | 128 | 64 | 32 | 16 | 8 | 4 | 2 | 1 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Bit pattern | 0 | 0 | 1 | 0 | 1 | 1 | 0 | 1 |

The selected places add up to 32 + 8 + 4 + 1 = 45. Leading zeroes do not change the number's value. They can matter when a system expects a fixed-width field.

To convert 19 to binary, start at the highest power of two no larger than 19: 16. Subtract it, leaving 3. The 8 and 4 places do not fit; the 2 place does, leaving 1; the 1 place also fits. Read the selected places in order: 10011.

Binary addition follows the same carrying principle as decimal addition. When 1 + 1 is added in one binary column, write 0 and carry 1 to the next column. Thus 0111 + 0001 = 1000. An unsigned eight-bit field can hold 0 through 255. If you add one to 255, the mathematical result is 256, which requires nine bits. Some fixed-width systems wrap, others raise an error or use a wider type. Never assume overflow behavior without checking the language and system.

Negative numbers require an additional convention. A common fixed-width scheme is two's complement. With eight bits, the highest bit has weight −128 and the others keep their positive weights; 11111111 then means −1, and the range is −128 to 127. Python integers are not limited to eight bits, so these ranges describe fixed-width representations, not ordinary Python integer arithmetic.

## 2.3 Text and encodings
A written character is not automatically a byte. Unicode assigns code points to characters and other text elements. UTF-8 is an encoding that represents Unicode code points using one to four bytes. Some visible characters consist of several code points, such as a letter plus a combining accent. ASCII characters occupy one byte in UTF-8; many other characters use more.

Imagine a library catalog that incorrectly assumes every character occupies one byte. It could truncate a name midway through a multibyte sequence, producing invalid UTF-8. The correct approach is to manipulate text as text and encode it when exchanging or storing bytes.

```python
word = "café"
encoded = word.encode("utf-8")
print(len(word))       # 4 code points
print(len(encoded))    # 5 bytes
print(encoded.hex())   # 636166c3a9
assert encoded.decode("utf-8") == word
```

Try the same with `"cat"` and `"你好"`. Python's `len` on a string counts code points, not necessarily visible characters. On bytes, it counts bytes. Reading text with the wrong encoding may produce incorrect characters or raise an exception.

## 2.4 Images, audio and storage estimates
An uncompressed RGB image often stores three eight-bit channel values per pixel: red, green and blue. The pixel (255, 0, 0) represents maximum red and no green or blue in a typical eight-bit RGB representation. A grayscale image using one eight-bit channel has 256 possible intensity values per pixel.

For a simplified 800 × 600 RGB image with no metadata or padding:

1. Pixels = 800 × 600 = 480,000.
2. Bytes per pixel = 3.
3. Total = 1,440,000 bytes, or 1.44 MB using decimal units.

A real file might be smaller due to compression or larger due to metadata, padding or additional channels. Lossless compression allows exact reconstruction of the original data. Lossy compression discards some information to reduce size; it may be acceptable for listening or viewing but unsuitable where exact recovery matters.

Digital audio can represent a changing signal by measuring its amplitude at regular intervals. A simplified mono audio stream at 44,100 samples per second and 16 bits per sample needs 88,200 bytes per second before compression and headers. Two channels double that raw storage requirement. Sample rate and bit depth have different roles: sampling measures across time, while bit depth affects the number of quantization levels available.

Decimal storage units use powers of 1,000: 1 kB = 1,000 bytes. Binary units use powers of 1,024: 1 KiB = 1,024 bytes. Check which convention is used when comparing capacity figures.

## 2.5 Lab: a representation inspector
Run the following in Python 3. Predict the output before running it. Change the integer and text independently, then describe what changed and why.

```python
number = 45
print(f"Binary: {number:08b}")
print(f"Hexadecimal: {number:02x}")
assert int("00101101", 2) == 45
text = "Library"
print(list(text.encode("utf-8")))
print(800 * 600 * 3)
```

Hexadecimal uses sixteen symbols, 0–9 and A–F. Each hexadecimal digit corresponds to four bits. It is a compact notation for binary patterns: 0010 1101 is 2D in hexadecimal. It does not change the information represented.

## 2.6 Practice and assessment
1. Convert binary 10110 to decimal.
2. Convert decimal 27 to binary.
3. How many patterns do six bits provide?
4. What is the largest unsigned number representable in ten bits?
5. Calculate the raw size in bytes of a 1920 × 1080 image with four eight-bit channels.
6. Explain why copying the first four bytes of UTF-8 text is not always equivalent to copying four characters.
7. Explain how 11111111 can mean 255 or −1 without changing any bits.
8. Design a one-byte attendance record for eight days, where each bit represents presence or absence. State your ordering convention.

### Answers and explanations
1. 16 + 4 + 2 = 22. 2. 11011, because 16 + 8 + 2 + 1 = 27. 3. 64 patterns. 4. 2^10 − 1 = 1023. 5. 8,294,400 bytes before headers or compression. 6. A code point can use multiple UTF-8 bytes; a byte slice can split the encoding. 7. Unsigned and two's-complement interpretations apply different weights to the highest bit. 8. One valid convention: Monday through the eighth day from the most significant to least significant bit, present = 1. Document the dates and the rule so a reader can decode it.

### Practical project and rubric
Create a small data-size calculator that accepts width, height and bytes per pixel (or starts with fixed variables if you have not learned input yet). Test it with a 1 × 1 image, an 800 × 600 image and a 1920 × 1080 image. Award one point each for correct formula, correct test results, unit labels, explanation of assumptions and readable code. Target 4/5 and correct every calculation error before continuing.

### References and further reading
- Python Software Foundation, Built-in Types: https://docs.python.org/3/library/stdtypes.html
- Unicode Consortium, UTF and BOM FAQ: https://www.unicode.org/faq/utf_bom.html

# Chapter 3 — Hardware, memory and storage

## Learning objectives
Describe the roles of CPU, RAM, storage and input/output; trace a program from storage to execution; distinguish capacity from performance; identify plausible bottlenecks using evidence; explain why backups are necessary.

## 3.1 The parts of a computer
A computer is a coordinated system, not just a processor. The central processing unit (CPU) executes machine instructions. Main memory (usually RAM) holds active data and instructions. Persistent storage retains files across ordinary shutdowns. Input/output devices let the system communicate with people, networks and other equipment. A motherboard and interconnects provide pathways between components.

A useful mental model is a desk and filing cabinet. RAM is the working desk; storage is the filing cabinet; the processor is the worker following instructions. The analogy has limits: real computers can move data automatically and use multiple levels of memory, and processors do not understand tasks as humans do.

```text
Input devices --> CPU <--> RAM
                   |        |
                   +-- I/O and storage controllers -- Persistent storage
                   |
                   +--> Output devices
```

This is a logical model, not a literal wiring diagram. Modern devices vary in their architecture and may integrate several components on one chip.

## 3.2 What the CPU does
A CPU repeatedly performs instructions. A simple teaching model describes fetching an instruction, decoding its meaning and executing the required operation. An addition instruction might read values from registers, perform arithmetic and store the result in a register. Real processors can overlap, reorder or predict operations while preserving the required observable behavior.

Registers are small storage locations inside the processor. Caches keep copies of frequently accessed data closer to the processing circuitry. RAM provides much larger working capacity. Storage offers persistent capacity at different performance characteristics. These layers balance speed, size, cost and persistence.

A CPU's clock rate measures cycles per second, not the number of completed high-level tasks. Two different CPU designs running at the same clock rate can have different performance. Multiple cores allow work to proceed in parallel when the software and workload support it. Adding cores cannot automatically speed up a purely sequential task by the same factor.

A graphics processing unit (GPU) is designed for workloads with substantial parallelism. It is useful for graphics and many numerical tasks, but it does not automatically replace a CPU for all kinds of work.

## 3.3 Working memory and persistent storage
Typical RAM loses its contents when power is removed. Saving a file moves information into a persistent storage system, although writes may be temporarily buffered. Properly closing a file and following safe shutdown or removal procedures helps ensure data is actually written.

A solid-state drive (SSD) usually stores data using nonvolatile flash memory. A hard disk drive (HDD) uses rotating magnetic platters. They differ in access characteristics, mechanical construction and cost. Both can fail, so neither is a backup by itself.

When memory demand grows, an operating system may reclaim cache space, move some data to secondary storage, compress memory or terminate processes, depending on its design and configuration. Sustained paging to storage can reduce responsiveness. Low available RAM is not proven merely by observing a high percentage of memory in use: some of that use may be reclaimable cache.

## 3.4 Worked example: why is my computer slow?
A student opens a large spreadsheet while a video conference is running. The system becomes sluggish. Possible explanations include high CPU demand, memory pressure, a slow storage operation, thermal throttling or poor network performance. Buying a new CPU without measuring anything may not solve the issue.

A practical troubleshooting sequence:
1. Reproduce the symptom and note which applications are involved.
2. Open the operating system's resource monitor or task manager.
3. Observe CPU load, memory pressure, storage activity and network activity over the period of the symptom.
4. Close an unneeded application normally and repeat the test.
5. Record the result. Change one factor at a time so you can compare outcomes.

High utilization is a clue, not proof of a fault. For example, 100% CPU usage during a legitimate video export may be expected. A single busy CPU core may limit a program even if overall CPU utilization seems low.

## 3.5 Capacity calculations
Suppose four applications use approximately 1.2 GB, 0.8 GB, 2.0 GB and 1.5 GB of working memory. A simplified sum is 5.5 GB. If a system has 8 GB of installed RAM, that leaves 2.5 GB before accounting for the operating system, other tasks, reserved memory, caches and sharing. Real memory accounting is more complex, but the exercise illustrates why application requirements alone do not determine total capacity needs.

Storage performance has at least two useful dimensions: latency, the time to respond to a request, and throughput, the amount transferred per unit time. In an idealized transfer at 100 MB/s, copying 2,000 MB takes 20 seconds. Actual time includes overhead and may vary with file sizes, caching and device behavior.

## 3.6 Lab: compare two approaches to processing data
This lab uses generated numbers only. `sum(range(...))` consumes an iterable without first storing every number in a list. The explicit list holds references to many objects. Both compute the same value, but their memory needs differ. Timing varies by machine; do not infer a universal speed ranking from one run.

```python
from time import perf_counter
n = 100_000
start = perf_counter()
values = list(range(n))
result_a = sum(values)
elapsed_a = perf_counter() - start
start = perf_counter()
result_b = sum(range(n))
elapsed_b = perf_counter() - start
assert result_a == result_b == n * (n - 1) // 2
print("List:", elapsed_a, "seconds")
print("Range:", elapsed_b, "seconds")
```

Repeat three times and record timings. Explain which approach constructs an explicit list, why the outputs match, and why a timing observation does not by itself measure RAM consumption. If the machine is constrained, reduce n rather than increasing it.

## 3.7 Backups and responsible hardware practice
Synchronization can propagate accidental deletion or unwanted changes; it is not automatically a recoverable backup. Keep independent copies and test restoration using a harmless sample file. A backup you have never restored is an untested recovery plan. Protect backup data from unauthorized access. Do not open power supplies or work on energized components; hardware servicing may require manufacturer guidance and qualified help.

## 3.8 Practice and assessment
1. Classify CPU, RAM, SSD and keyboard by their main roles.
2. Why is clock frequency alone insufficient to compare CPUs?
3. What is the distinction between latency and throughput?
4. At an idealized 250 MB/s, how long does a 5,000 MB transfer take?
5. Why could a CPU-heavy task show low overall usage on a multi-core system?
6. A computer slows down only during video calls. What evidence would help distinguish a network problem from a local compute problem?
7. Explain why synchronization alone may fail to protect against deletion.

### Answers and explanations
1. CPU: computation; RAM: active working data; SSD: persistent storage; keyboard: input. 2. Architecture, instructions per cycle, software, cores and other constraints differ. 3. Latency is delay; throughput is transfer rate. 4. 20 seconds, excluding overhead. 5. A sequential task may saturate one core. 6. Observe resource usage and call/network statistics during the issue; compare with a known-good connection or local test. 7. Deletion can synchronize across devices, so an independent recoverable version is needed.

### Practical project and rubric
Create a one-page resource report for a computer you can safely use or a hypothetical 8 GB RAM system. Identify the CPU, RAM capacity and storage type if known; describe the difference between these resources; record a baseline and one non-destructive workload observation; propose an evidence-based next step. Award one point for each of those five deliverables. Mark unknown values as unknown rather than guessing.

### References and further reading
- Computer History Museum, Computer History: https://www.computerhistory.org/timeline/
- Python Software Foundation, time module: https://docs.python.org/3/library/time.html

# Chapter 4 — Operating systems and files

## Learning objectives
Distinguish an operating system from an application; explain processes, permissions and files; navigate paths safely; read and write a text file with Python; recognize common file errors and test recovery.

## 4.1 The operating system as a resource manager
An operating system provides abstractions and manages access to hardware. Applications use services to open files, allocate memory, receive input and communicate over networks. The kernel is the core component responsible for essential resource management and isolation. A complete operating system environment also includes system utilities and often a graphical interface.

An application is a program designed to accomplish a task, such as editing a document. A process is an executing instance of a program, with resources assigned to it. Multiple processes can execute the same program. A thread is an execution path within a process; threads in a process can share memory, which is useful but requires care when coordinating access.

The operating system scheduler decides when runnable tasks receive CPU time. On a single core, switching rapidly between tasks can create the appearance of simultaneous work. Multiple cores can execute different tasks at the same time. Applications can also wait for input or storage rather than using a CPU continuously.

## 4.2 Files, directories and paths
A file system organizes stored data and associated metadata. A directory provides a way to organize named entries. A path identifies a location by its components. File names and extension conventions vary between operating systems and applications.

```text
study/
  mathematics/
    notes.txt
  computing/
    chapter-04.txt
```

A relative path such as `computing/chapter-04.txt` is interpreted relative to a starting location, often the current working directory. An absolute path specifies a location starting at the file system's root or drive. On Windows, paths may include a drive prefix; on Unix-like systems, absolute paths commonly start with `/`. Python's `pathlib` helps construct paths without manually joining platform-specific separators.

File extensions indicate conventions, not guaranteed content. Renaming `notes.txt` to `notes.jpg` does not transform text into an image. Applications must interpret the actual bytes using an appropriate format.

## 4.3 Permissions and isolation
A user account represents an identity within a computer system. Permissions determine what that identity may do with resources. Read, write and execute are common permission concepts, although actual rules vary by operating system. Running routine tasks as an administrator creates unnecessary risk because mistakes can affect more of the system.

Isolation helps prevent unrelated applications from corrupting one another's memory or files. It is not perfect protection: applications may still have permission to modify important user documents. A file that a user can read is not automatically safe to execute. Treat unknown attachments and programs cautiously, and obtain software from trustworthy sources.

## 4.4 Lab: create a safe study notebook
The following example uses a temporary directory to avoid changing an existing file. It shows how a program can create, read and update a text file. The temporary directory is removed automatically when the `with` block finishes, so this example is a demonstration, not permanent note storage.

```python
from pathlib import Path
from tempfile import TemporaryDirectory
with TemporaryDirectory() as folder:
    path = Path(folder) / "notes.txt"
    path.write_text("Chapter 4: Files\n", encoding="utf-8")
    original = path.read_text(encoding="utf-8")
    with path.open("a", encoding="utf-8") as notes:
        notes.write("A file stores data.\n")
    updated = path.read_text(encoding="utf-8")
    assert updated == original + "A file stores data.\n"
    print(updated)
```

`write_text` replaces existing contents if the file already exists; append mode (`"a"`) adds to the end. Exclusive creation mode (`"x"`) fails if the file exists. The `with` statement closes the file when control leaves the block, including when an exception occurs. Explicit UTF-8 encoding makes the intended convention clear.

## 4.5 Recognize and handle errors
A file might not exist, a user might not have permission, the storage device might be full, or the contents might not decode as expected. Good error handling identifies a problem without silently pretending the operation succeeded.

```python
from pathlib import Path
from tempfile import TemporaryDirectory
with TemporaryDirectory() as folder:
    missing = Path(folder) / "not-created.txt"
    try:
        text = missing.read_text(encoding="utf-8")
    except FileNotFoundError:
        print("No saved notes yet.")
```

This handles one expected condition. It does not hide other failures such as permission errors. Avoid using broad exception handlers that suppress every problem; they can make diagnosis harder. More detailed exception handling appears later in this book.

## 4.6 Worked example: simple versioned notes
Consider a student editing a valuable essay. A single file is convenient but vulnerable to accidental overwriting. A minimal version convention might keep `essay-v01.txt` and `essay-v02.txt` separately. The version number is meaningful only when the naming convention is applied consistently. A backup should be independent of the working copy. Professional version-control systems add history, comparison and collaboration, which we will cover in a later chapter.

## 4.7 Practice and assessment
1. Give two operating system responsibilities that an ordinary application relies on.
2. Explain the difference between a program and a process.
3. If your working directory is `study`, what relative path reaches the chapter file in the example tree?
4. Why does renaming a file extension not convert the file?
5. What is the difference between write and append modes?
6. Why might a routine task be safer without administrator privileges?
7. Why is catching `FileNotFoundError` preferable to ignoring all exceptions in the example?
8. Modify the notebook lab to append two lines and verify the final contents.

### Answers and explanations
1. Examples: scheduling CPU time, managing memory and providing file access. 2. A program is stored instructions; a process is an executing instance with assigned resources. 3. `computing/chapter-04.txt`. 4. Names and underlying byte formats are different. 5. Write mode replaces existing contents; append adds new content at the end. 6. Fewer privileges limit the resources that accidental or malicious operations can affect. 7. A narrowly targeted handler addresses the expected issue while leaving other failures visible. 8. Add a second `notes.write(...)` and change the expected string in the assertion to include both lines with their newline characters.

### Practical project and rubric
Create a study-note program in a temporary directory. It must create a file, append a second entry, read the result, verify the expected text and demonstrate the missing-file message using a different filename. Award one point per requirement. Extend the exercise by explaining what would change if the program needed permanent storage, including where the user chooses to save notes and how to avoid overwriting existing work.

### References and further reading
- Python Software Foundation, Reading and Writing Files: https://docs.python.org/3/tutorial/inputoutput.html#reading-and-writing-files
- Python Software Foundation, pathlib: https://docs.python.org/3/library/pathlib.html
- Remzi H. Arpaci-Dusseau and Andrea C. Arpaci-Dusseau, Operating Systems: Three Easy Pieces: https://pages.cs.wisc.edu/~remzi/OSTEP/ (external textbook; link only)

# Chapter 5 — Algorithms and computational thinking

## Learning objectives
By the end of this chapter, you should be able to turn a problem statement into a precise specification, break a task into smaller operations, represent an algorithm using pseudocode, trace decisions and repeated operations, and test a solution against ordinary and boundary inputs. You will design a small library search program using Python 3. You do not need to memorize Python syntax yet; later chapters explain each construct in greater depth.

## 5.1 Begin with the problem, not the code
Imagine a student opens Open Lantern and searches for a textbook about networking. Before writing a program, decide what a successful search means. Should it match an entire title or just part of one? Should uppercase letters matter? What happens if the search field is empty? Is a result a title, a book identifier or a link to a page?

A **specification** describes the behavior a solution must provide. It may state inputs, outputs, rules, assumptions and error behavior. An algorithm is a procedure that implements that behavior. A program expresses the procedure in a form a computer can execute. These distinctions matter: two programs might use very different algorithms while satisfying the same specification.

For our first search, define these rules:

- Input: a list of title strings and a query string.
- Output: a list of matching title strings, in their original order.
- Ignore surrounding whitespace in the query and compare using case-insensitive text.
- Match a title if it contains the normalized query as a contiguous substring.
- Return an empty list when the normalized query is empty or nothing matches.
- Preserve duplicates; do not change the original catalog.

These rules deliberately exclude spelling correction, ranking and searching inside chapter content. A specification makes limitations visible instead of promising behavior the software does not deliver.

## 5.2 Four useful computational thinking practices
**Decomposition** divides a large task into smaller tasks. A search feature might consist of loading a catalog, normalizing a query, finding matches, sorting or ranking them, and displaying results. Smaller tasks are easier to test individually.

**Pattern recognition** identifies similarities. A search by author and a search by title both compare text. This observation might lead to a shared comparison helper.

**Abstraction** keeps important information while hiding unnecessary details. A library catalog might represent each book using an identifier, title and subject. A first search algorithm does not need to know how book covers are drawn or how a disk stores the catalog.

**Algorithm design** specifies the steps that transform inputs into outputs. Good design also considers what happens when assumptions fail.

These are not rigid stages. In real development, discovering a missing requirement can cause you to revise your decomposition or change your algorithm.

## 5.3 Pseudocode, sequence, selection and repetition
Pseudocode is a human-readable representation of an algorithm, not a single formal programming language. It can help a developer reason about behavior without worrying about exact syntax.

```text
SEARCH TITLES(catalog, query)
    needle = NORMALIZE(query)
    matches = empty list
    IF needle is empty
        RETURN matches
    FOR each title in catalog
        IF NORMALIZE(title) contains needle
            APPEND title to matches
    RETURN matches
```

The steps execute in sequence. The IF instruction selects whether a particular action happens. The FOR instruction repeats a block for each catalog entry. These three control structures are fundamental to ordinary imperative programming. Indentation makes the nesting visible: adding a matching title happens only inside the conditional, which is itself inside the loop.

A useful way to describe correctness is a **loop invariant**: a property that remains true at a particular point in every iteration. In this search, before processing each new title, `matches` contains exactly the matching titles already examined, in order. Initially none have been examined. Each iteration either appends the current matching title or leaves the list alone. When the loop ends, the invariant covers the entire catalog.

## 5.4 Worked example: trace the search
The query is `"  NET  "`. Its normalized form is `"net"`.

| Title examined | Normalized title contains `net`? | Matches after this step |
|---|---|---|
| Computer Basics | No | [] |
| Networking Essentials | Yes | [Networking Essentials] |
| Python Programming | No | [Networking Essentials] |
| Internet Fundamentals | Yes | [Networking Essentials, Internet Fundamentals] |

Notice that the word Internet contains the substring `net`. A word-prefix search would behave differently. The algorithm is not incorrect just because another reasonable search strategy exists; it must be evaluated against the stated requirements.

## 5.5 Lab: implement and test a title search
Copy the example into a Python 3 file named `search_lab.py` and run it. You can also paste the complete code into a Python environment that supports multi-line input.

`def` defines a reusable function, `return` sends a result back to the caller, `for` repeats the indented block, and `append` adds an item to the end of a list. These constructs are introduced gradually in later chapters.

```python
def normalize(text):
    return text.strip().casefold()


def search_titles(catalog, query):
    needle = normalize(query)
    matches = []
    if not needle:
        return matches
    for title in catalog:
        if needle in normalize(title):
            matches.append(title)
    return matches


catalog = ["Computer Basics", "Networking Essentials",
           "Python Programming", "Internet Fundamentals"]
assert search_titles(catalog, "  NET  ") == [
    "Networking Essentials", "Internet Fundamentals"]
assert search_titles(catalog, "python") == ["Python Programming"]
assert search_titles(catalog, "astronomy") == []
assert search_titles(catalog, "   ") == []
assert search_titles([], "python") == []
assert search_titles(["Math", "Math"], "math") == ["Math", "Math"]
assert catalog[0] == "Computer Basics" and len(catalog) == 4
print("Search checks passed.")
```

Expected output: `Search checks passed.` An assertion evaluates a condition and raises an exception if the condition is false. It is useful in learning and testing, but Python can disable assertions when run with optimization, so applications should not rely on assertions to enforce essential input validation.

`strip()` removes leading and trailing whitespace. `casefold()` supports more comprehensive Unicode case-insensitive comparisons than simply converting many characters to lowercase. It does not automatically remove accents or solve all language-specific search requirements. The example assumes every title and query is a string; supporting other types would require changing the specification and adding tests.

## 5.6 Compare approaches without premature optimization
The current search examines every title for a nonempty query. If the catalog contains 100 titles, it examines 100; if it contains 10,000, it examines 10,000. This is a linear number of title examinations. The actual work per examination also depends on the lengths of the title and query and on the text comparison implementation.

A lookup table could speed up exact title matches, but a dictionary mapping full titles to books does not by itself solve arbitrary substring search. A search index can support faster retrieval at the cost of storage and index-building work. Large systems also need to consider updates, relevance, language and accessibility of results. A simple correct algorithm is a useful baseline against which later designs can be measured.

## 5.7 Practice and assessment
1. Distinguish a specification from an algorithm and a program.
2. Decompose a calculator into at least three smaller tasks.
3. Trace the search algorithm on ["Algebra", "Linear Algebra", "Biology"] with query "algebra".
4. Why does the query consisting only of spaces produce no matches?
5. What would go wrong if `matches = []` were placed inside the loop?
6. Give a test for duplicate titles and explain the expected behavior.
7. How would you change the specification to support searching by subject as well as title?
8. Explain why inspecting every title is not necessarily the best strategy for a very large catalog.

### Answers and explanations
1. A specification says what behavior is required; an algorithm describes a procedure; a program implements a procedure in executable form. 2. For example, receive input, validate numeric values and the selected operation, calculate a result, and display it. 3. The first and second titles match; the third does not. The result preserves that order. 4. Normalization removes surrounding whitespace, leaving an empty string, which the specification explicitly handles. 5. Earlier results would be discarded on each iteration. 6. Searching `["Math", "Math"]` for `"math"` returns two matching entries because the specification preserves duplicates. 7. Represent books as records with a subject field and define a match as a substring in either field; decide how duplicate records are handled. 8. Its work grows with catalog size; an index may reduce query work but adds other costs.

### Practical project and rubric
Create a catalog of at least eight titles from three subjects. Write a title-search specification and implement it using the example as a starting point. Test a matching query, a query with different capitalization and surrounding whitespace, multiple matches, no matches, and an empty query. Award one point each for a clear specification, correct matching, preserving order, handling empty queries, and passing all five test categories. Extension: design pseudocode for searching by title and subject without writing the full program yet.

### References and further reading
- Python Software Foundation, More Control Flow Tools: https://docs.python.org/3/tutorial/controlflow.html
- Python Software Foundation, Text Sequence Type — str: https://docs.python.org/3/library/stdtypes.html#text-sequence-type-str
- MIT OpenCourseWare, Introduction to Computer Science and Programming in Python: https://ocw.mit.edu/courses/6-0001-introduction-to-computer-science-and-programming-in-python-fall-2016/ (external course)

# Chapter 6 — Programming environments and debugging

## Learning objectives
By the end of this chapter, you should be able to distinguish a source file, editor, interpreter and terminal; run a Python script; recognize syntax errors, exceptions and incorrect results; use a repeatable debugging procedure; and write a small set of automated checks for a corrected program.

## 6.1 The tools that turn source code into behavior
A **source file** contains instructions written in a programming language. An **editor** lets you create and modify that text. An integrated development environment (IDE) usually combines an editor with additional tools, such as debugging and project management. A **terminal** provides a text interface to run commands. A **shell** interprets those commands and starts programs. The Python interpreter executes Python code; common implementations perform intermediate compilation steps internally, so the labels interpreted and compiled are not mutually exclusive categories.

For learning Python, you need a working Python 3 environment and an editor or browser-based interpreter. Install software only from a source you trust. If you have access to a school-managed computer, follow its software installation policy rather than bypassing it.

## 6.2 Run your first source file
Create a folder called `python-study` somewhere you can find it. Open it with your editor. Create a plain-text file named `hello.py` with the following content.

```python
print("Welcome to Open Lantern!")
print(3 + 4)
```

Open a terminal in that folder. On many Windows installations, `py -3 --version` displays the installed Python 3 version, and `py -3 hello.py` runs the file. On many macOS and Linux systems, use `python3 --version` and `python3 hello.py`. Some environments use `python` instead; check its version first. These are alternative commands, not commands that all need to work on every system.

Expected output:

```text
Welcome to Open Lantern!
7
```

If your terminal reports that Python cannot be found, confirm that Python is installed and consult the official setup documentation for your operating system. If Python reports that the file cannot be opened, confirm the current folder and filename, including the extension. In a browser-based interpreter, you may instead paste the code and select Run; file and terminal features vary between services.

## 6.3 Three common categories of bugs
A **syntax error** means the code cannot be parsed according to the language's grammar. For instance, `print("hello"` is missing a closing parenthesis. A **runtime exception** occurs during execution, such as dividing an integer by zero. A **logic error** occurs when a program runs but produces a result inconsistent with its specification.

The following table gives diagnostic examples. The first two are intentionally incorrect; do not add them to a working script without expecting an error.

| Expression or statement | Problem | Correction |
|---|---|---|
| `print("hello"` | Missing closing parenthesis | `print("hello")` |
| `10 / 0` | Division by zero | Decide how zero denominators should be handled |
| `(10 + 20) / 3` for a two-item mean | Incorrect denominator | `(10 + 20) / 2` |

A traceback shows execution context leading to an exception. Start with the exception type and message near the end, then locate the relevant source line. The root cause may be earlier than the line where the failure becomes visible. For example, a division by zero may result from an earlier calculation that unexpectedly returned zero.

## 6.4 A debugging procedure you can repeat
1. Reproduce the issue with a small, known input. Record actual output and expected output.
2. Check the specification. Sometimes the expected result, rather than the program, is wrong.
3. Locate the first point where behavior diverges. Inspect values using a debugger or temporary print statements.
4. Form one hypothesis, change one relevant thing, and run the same test again.
5. Add a test covering the original failure; run earlier tests too, to detect regressions.
6. Remove temporary diagnostic output and document what changed.

Do not silence an exception simply to make the program appear successful. A visible failure is often more useful than incorrect data accepted without warning.

## 6.5 Worked debugging example: a study-score calculator
A learner wants to calculate the mean of a nonempty sequence of numeric quiz scores, returning `None` for an empty sequence. A programmer accidentally adds one to the number of scores in the denominator.

```python
def buggy_mean(scores):
    if not scores:
        return None
    return sum(scores) / (len(scores) + 1)


scores = [80, 100]
print("Actual:", buggy_mean(scores))
print("Expected:", 90)
```

Expected demonstration output: `Actual: 60.0` followed by `Expected: 90`. To find the cause, trace the calculation. The total is 180. There are two scores. The program divides by three instead of two. Fix the denominator rather than changing the input or expected result.

```python
def mean_score(scores):
    if not scores:
        return None
    return sum(scores) / len(scores)


assert mean_score([80, 100]) == 90
assert mean_score([50]) == 50
assert mean_score([0, 0]) == 0
assert mean_score([]) is None
assert mean_score([0, 100]) == 50
print("Mean score checks passed.")
```

The function's contract assumes a sequence of numeric values, such as a list of quiz scores. It does not validate a scoring scale or accept numeric strings. If the program is used for actual grading, additional rules are needed, including allowed ranges, rounding, missing assessments and weighting. An unweighted mean is not appropriate for every course.

## 6.6 Step-through debugging and regression tests
A breakpoint asks a debugger to suspend execution at a selected point. While paused, you can inspect variable values. Step over usually executes the current line without stepping into function calls; step into follows a call; continue resumes execution until another stopping condition occurs. Exact commands depend on your debugger.

For the buggy mean, set a breakpoint at the return statement and inspect `scores`, `sum(scores)` and `len(scores)`. The debugger is an observation tool; it does not automatically know the correct expected result. You can achieve similar insight with temporary `print` statements if a debugger is unavailable.

A regression test checks behavior that was previously working or that was fixed after a failure. When a future developer edits `mean_score`, the `[80, 100]` test helps catch a return of the old denominator defect. The single-item test detects a related mistake. Testing empty input verifies the explicit no-scores contract. Tests cannot prove that every possible input works, but carefully chosen cases reduce uncertainty.

## 6.7 Practice and assessment
1. What is the difference between an editor and an interpreter?
2. Why might `python3 hello.py` work on one computer but not another?
3. Identify the bug category for `print(2 + )`.
4. Identify the bug category for `int("abc")`.
5. A program prints 3 for the mean of [2, 6]. What should you do before changing code?
6. Why is an empty-input test important for `mean_score`?
7. Explain what a breakpoint does.
8. Why should you rerun old tests after fixing a new bug?

### Answers and explanations
1. The editor modifies source text; the interpreter executes Python code. 2. Installation, operating system conventions and executable search paths differ. 3. Syntax error: the expression is incomplete. 4. Runtime exception (`ValueError`): the text cannot be parsed as an integer in that form. 5. Verify the expected result (4), reproduce the failure and inspect the calculations to identify where the difference arises. 6. Dividing by the number of scores would otherwise divide by zero, and the specification requires `None` for no scores. 7. It pauses execution at a selected point so the developer can inspect program state. 8. A change that fixes one problem may accidentally break another previously correct behavior.

### Practical project and rubric
A library tracks how many pages a reader has completed across a list of sessions. Design a function that returns the total number of pages, including zero for no sessions. Write four tests: no sessions, one session, several sessions and a session of zero pages. Intentionally introduce a small logic error (for example, subtract one from the final total), observe a failed test, fix it and rerun the full set. Award one point each for a clear specification, correct function, all four tests, a documented reproduction of the bug, and a verified correction. Negative page counts are outside the scope of this simple contract; explain how you would validate them in a real application.

### References and further reading
- Python Software Foundation, Using Python: https://docs.python.org/3/using/index.html
- Python Software Foundation, Errors and Exceptions: https://docs.python.org/3/tutorial/errors.html
- Python Software Foundation, pdb — The Python Debugger: https://docs.python.org/3/library/pdb.html
