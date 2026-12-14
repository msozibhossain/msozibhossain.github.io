// The teaching site's two small conveniences: finding a lecture or demo by a word, and showing a student's e-mail on a press.
'use strict';
const find = document.querySelector('[data-find]');
if (find) {
  const items = [...document.querySelectorAll('.lectures > li, [data-item]')], none = document.querySelector('[data-none]');
  const heads = [...document.querySelectorAll('.cols h2, main section')].filter(h => !h.closest('aside'));
  find.addEventListener('input', () => {
    const words = find.value.toLowerCase().split(/\s+/).filter(Boolean);
    for (const li of items) li.hidden = !words.every(w => li.textContent.toLowerCase().includes(w));
    for (const h of heads) { const box = h.tagName === 'H2' ? h.nextElementSibling : h; h.hidden = !!box && !box.querySelector('li:not([hidden])'); }
    none.hidden = items.some(li => !li.hidden);
  });
}
for (const b of document.querySelectorAll('.mail')) b.addEventListener('click', () => {
  const a = document.createElement('a'), to = atob(b.dataset.u) + '@' + atob(b.dataset.h);
  a.href = 'mailto:' + to; a.textContent = to; b.replaceWith(a); a.focus();
});
