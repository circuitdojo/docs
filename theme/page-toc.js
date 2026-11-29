(function () {
  let scrollTimeout = null;
  const HEADER_OFFSET = 112;

  function initPageToc() {
    const sidetoc = document.querySelector(".sidetoc");
    const pagetoc = document.querySelector(".pagetoc");
    if (!sidetoc || !pagetoc) return;

    const main = document.querySelector("#mdbook-content main");
    if (!main) return;

    const headers = Array.from(main.querySelectorAll("h2 a.header, h3 a.header, h4 a.header"));
    if (headers.length === 0) {
      sidetoc.classList.add("is-empty");
      return;
    }

    const links = headers.map((header) => {
      const link = document.createElement("a");
      link.textContent = header.textContent;
      link.href = header.getAttribute("href");
      link.className = "pagetoc-" + header.parentElement.tagName;
      pagetoc.appendChild(link);
      return { header, link };
    });

    function setActive(activeLink) {
      links.forEach(({ link }) => {
        link.classList.toggle("active", link === activeLink);
      });
    }

    links.forEach(({ link }) => {
      link.addEventListener("click", () => {
        clearTimeout(scrollTimeout);
        setActive(link);
        scrollTimeout = setTimeout(() => {
          scrollTimeout = null;
        }, 500);
      });
    });

    function updateOnScroll() {
      if (scrollTimeout) return;

      const atBottom =
        window.scrollY > 0 &&
        window.innerHeight + window.scrollY >= document.documentElement.scrollHeight - 8;
      if (atBottom) {
        setActive(links[links.length - 1].link);
        return;
      }

      let current = links[0].link;
      for (let i = 0; i < links.length; i++) {
        const rect = links[i].header.getBoundingClientRect();
        if (rect.top <= HEADER_OFFSET) {
          current = links[i].link;
        } else {
          break;
        }
      }
      setActive(current);
    }

    updateOnScroll();
    window.addEventListener("scroll", updateOnScroll, { passive: true });
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", initPageToc);
  } else {
    initPageToc();
  }
})();
