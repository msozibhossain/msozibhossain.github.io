const yearElement = document.getElementById("year");
if (yearElement) yearElement.textContent = new Date().getFullYear();

function formatDate(dateInput) {
  const date = new Date(dateInput);
  return date.toLocaleDateString("en-GB", {
    day: "2-digit",
    month: "short",
    year: "numeric",
  });
}

const lastUpdatedElement = document.getElementById("last-updated");
async function setLastUpdated() {
  if (!lastUpdatedElement) return;

  const owner = "msozibhossain";
  const repo = "msozibhossain.github.io";
  const label = "Last updated on:";

  try {
    const response = await fetch(
      `https://api.github.com/repos/${owner}/${repo}/commits?per_page=1`,
      { headers: { Accept: "application/vnd.github+json" } }
    );
    if (!response.ok) throw new Error(`GitHub API status ${response.status}`);
    const commits = await response.json();
    const lastCommitDate =
      commits?.[0]?.commit?.committer?.date ?? commits?.[0]?.commit?.author?.date;
    if (lastCommitDate) {
      lastUpdatedElement.textContent = `${label} ${formatDate(lastCommitDate)}`;
      return;
    }
    throw new Error("No commit date found in GitHub API response.");
  } catch (error) {
    console.warn("GitHub API date fetch failed, using local fallback.", error);
  }

  try {
    const fallbackResponse = await fetch("last-updated.txt");
    if (!fallbackResponse.ok) {
      throw new Error(`Fallback status ${fallbackResponse.status}`);
    }
    const text = (await fallbackResponse.text()).trim();
    if (text) {
      lastUpdatedElement.textContent = text;
      return;
    }
    throw new Error("Fallback file returned empty text.");
  } catch (error) {
    console.warn("Local fallback failed, using current date.", error);
    lastUpdatedElement.textContent = `${label} ${formatDate(new Date())}`;
  }
}
setLastUpdated();

const navToggle = document.querySelector(".nav-toggle");
const navLinks = document.querySelector(".nav-links");
if (navToggle && navLinks) {
  navToggle.addEventListener("click", () => {
    navLinks.classList.toggle("open");
  });
}