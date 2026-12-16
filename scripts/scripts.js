document.addEventListener("DOMContentLoaded", () => {
  const year = new Date().getFullYear();
  const el = document.querySelector("#year");
  if (el) el.textContent = year;
});
