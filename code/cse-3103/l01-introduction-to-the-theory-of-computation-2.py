import re

text = "ruet cse eee cse ece civil"

print(re.findall(r"\bcse\b", text))   # one word
print(re.findall(r"\be\w*", text))    # all words that start with e
