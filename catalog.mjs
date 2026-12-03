export const catalog=[
  {
    "id": "computer-science",
    "title": "Computer science foundations",
    "subject": "Computer science",
    "source": "https://cs50.harvard.edu/x/",
    "sourceLabel": "Harvard CS50",
    "chapters": [
      {
        "title": "What computers do",
        "subject": "Computer science",
        "text": "A programmable computer represents data and performs operations specified by instructions. Input brings data into a system, processing transforms it, output communicates results, and storage preserves information. A phone taking a photo receives light through a sensor, processes the signal, displays the image, and saves it to storage. Embedded systems may run fixed programs; general-purpose computers can run many different applications.",
        "question": "In the photo example, which stage preserves the image?",
        "answer": "Storage preserves the image so it can be retrieved later.",
        "id": "computer-science-1",
        "number": 1
      },
      {
        "title": "Binary numbers",
        "subject": "Computer science",
        "text": "Binary uses two digits, 0 and 1. Each position has a value that is a power of two. For example, 1011 in binary equals 8 + 0 + 2 + 1 = 11 in decimal. To convert a nonnegative integer to binary, repeatedly divide by two, record each remainder, then read the remainders in reverse order. Binary is useful in digital electronics because two distinguishable states can represent a bit.",
        "question": "Convert 1101 from binary to decimal.",
        "answer": "8 + 4 + 0 + 1 = 13.",
        "id": "computer-science-2",
        "number": 2
      },
      {
        "id": "computer-science-3",
        "number": 3,
        "title": "Algorithms and computational thinking",
        "subject": "Computer science",
        "text": "An algorithm is a finite sequence of precisely specified steps for solving a problem. A program implements an algorithm in a language that a computer can execute. To find a book by title in an unsorted catalog, examine each title in turn, compare it with the requested title, and stop when a match is found or the catalog ends. This is linear search. For n items the worst case needs n comparisons; an empty catalog needs none. A sorted catalog permits binary search, which repeatedly narrows the remaining search interval by comparing its middle item. Binary search requires sorted data and efficient access to the middle item. When designing an algorithm, define its inputs, expected outputs, and behavior for edge cases. Test with an empty list, a match at the beginning, a match at the end, and a missing title.",
        "question": "How many comparisons may linear search need in the worst case for 12 titles?",
        "answer": "12 comparisons, if the last title matches or no title matches."
      },
      {
        "id": "computer-science-4",
        "number": 4,
        "title": "Debugging and testing programs",
        "subject": "Computer science",
        "text": "Debugging is the process of identifying the cause of incorrect behavior and correcting it. A syntax error prevents code from being parsed; a runtime error occurs during execution; a logic error produces an incorrect result without necessarily crashing. For example, a function intended to calculate the average of two numbers must compute (a + b) / 2, not a + b / 2. Test the expected behavior with known answers: average(4, 6) should be 5, average(0, 0) should be 0, and average(-4, 2) should be -1. Reproduce failures with the smallest input you can, inspect intermediate values, change one thing at a time, and rerun tests. Automated regression tests preserve examples of past failures so they are less likely to recur.",
        "question": "What result does 4 + 6 / 2 produce, and why is it not the average?",
        "answer": "7. Division happens before addition; parentheses are needed around 4 + 6."
      }
    ],
    "edition": "0.2",
    "reviewStatus": "AI-assisted draft — not independently reviewed"
  },
  {
    "id": "arithmetic",
    "title": "Everyday mathematics",
    "subject": "Mathematics",
    "source": "https://openstax.org/subjects/math",
    "sourceLabel": "OpenStax mathematics",
    "chapters": [
      {
        "title": "Fractions and percentages",
        "subject": "Mathematics",
        "text": "A fraction a/b represents a divided by b, where b is nonzero. Equivalent fractions have the same value. To add fractions with different denominators, first express them with a common denominator. A percentage represents parts per hundred: 15% = 15/100 = 0.15. A $40 item discounted by 15% costs 40 × (1 − 0.15) = $34, before taxes.",
        "question": "What is 25% of 80?",
        "answer": "0.25 × 80 = 20.",
        "id": "arithmetic-1",
        "number": 1
      }
    ],
    "edition": "0.2",
    "reviewStatus": "AI-assisted draft — not independently reviewed"
  },
  {
    "id": "economics",
    "title": "Economics foundations",
    "subject": "Economics",
    "source": "https://openstax.org/subjects/business",
    "sourceLabel": "OpenStax business and economics",
    "chapters": [
      {
        "title": "Scarcity and opportunity cost",
        "subject": "Economics",
        "text": "Scarcity means resources are limited relative to wants. Opportunity cost is the value of the best alternative you give up when choosing an option. If you can spend an hour studying or earn $15 working, choosing to study gives up the wages if working was the next-best alternative. Economic models simplify reality to help explain choices; their assumptions matter.",
        "question": "Does opportunity cost always involve money?",
        "answer": "No. It may involve time, enjoyment, or other benefits of the next-best alternative.",
        "id": "economics-1",
        "number": 1
      }
    ],
    "edition": "0.2",
    "reviewStatus": "AI-assisted draft — not independently reviewed"
  }
];
export function searchBooks(books,query){const terms=String(query).toLowerCase().trim().split(/\s+/).filter(Boolean);return books.flatMap(b=>b.chapters.map(c=>({book:b,chapter:c}))).filter(({book,chapter})=>terms.every(t=>[book.title,book.subject,chapter.title,chapter.text].join(" ").toLowerCase().includes(t)))}
export function decimalToBinary(value){const s=String(value).trim();if(!/^\d+$/.test(s))return null;const n=Number(s);return Number.isSafeInteger(n)&&n<=1000000?n.toString(2):null}
