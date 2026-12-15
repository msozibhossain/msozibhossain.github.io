import re
RULES = [("KEY", r"else|if|while"), ("ID", r"[A-Za-z_]\w*"), ("NUM", r"\d+"),
         ("GE", r">="), ("OP", r"[-+*/=<>();]"), ("", r"\s+")]
def tokens(text):
    while text:
        best = ("", "")
        for name, pattern in RULES:
            m = re.match(pattern, text)
            if m and len(m.group()) > len(best[0]): best = (m.group(), name)
        text = text[len(best[0]) or 1:]
        if best[1]: print(*best, end=" | ")
tokens("if (elsewhere >= 10) x = 1;")
