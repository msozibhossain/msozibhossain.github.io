// The teaching site's small conveniences: the menu on a phone, the chips and the search that narrow a list,
// copying code, and showing a student's e-mail on a press (so it is not in the file for harvesters).
'use strict';
{
const bar = document.querySelector('.top'), menu = document.querySelector('.menu');
if (menu) menu.addEventListener('click', () => { const open = bar.classList.toggle('open'); menu.setAttribute('aria-expanded', open); });

const items = [...document.querySelectorAll('[data-item]')], find = document.querySelector('[data-find]'), none = document.querySelector('[data-none]');
const chips = [...document.querySelectorAll('[data-filter]')];
let want = '';
function narrow() {
  const words = (find ? find.value : '').toLowerCase().split(/\s+/).filter(Boolean);
  for (const el of items) el.hidden = !(!want || el.dataset.tag === want) || !words.every(w => el.textContent.toLowerCase().includes(w));
  for (const g of document.querySelectorAll('[data-group], .team')) g.hidden = !g.querySelector('[data-item]:not([hidden])');
  for (const h of document.querySelectorAll('.cols .part')) { const ol = h.nextElementSibling; h.hidden = !!ol && !ol.querySelector('[data-item]:not([hidden])'); }
  if (none) none.hidden = items.some(el => !el.hidden);
}
for (const b of chips) b.addEventListener('click', () => {
  want = b.dataset.filter;
  for (const c of chips) c.setAttribute('aria-pressed', c === b);
  narrow();
});
if (find) find.addEventListener('input', narrow);

for (const b of document.querySelectorAll('.copy')) b.addEventListener('click', async () => {
  try { await navigator.clipboard.writeText(b.closest('.codebox').querySelector('code').textContent); b.textContent = 'Copied'; }
  catch { b.textContent = 'Select and copy'; }
  setTimeout(() => { b.textContent = 'Copy'; }, 1800);
});
for (const b of document.querySelectorAll('.mail')) b.addEventListener('click', () => {
  const a = document.createElement('a'), to = atob(b.dataset.u) + '@' + atob(b.dataset.h);
  a.href = 'mailto:' + to; a.textContent = to; a.className = 'address'; b.replaceWith(a); a.focus();
});
}
