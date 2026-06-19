/**
 * LUZDALU JÓIAS — main.js
 * Animações, Scroll Reveal, Navbar, Tabs de Produtos
 */

document.addEventListener('DOMContentLoaded', () => {

  /* ============================================================
     LOADING SCREEN
     ============================================================ */
  const loadingScreen = document.getElementById('loading-screen');

  if (loadingScreen) {
    window.addEventListener('load', () => {
      setTimeout(() => {
        loadingScreen.classList.add('hidden');
        // Dispara animação do hero após loading
        document.querySelector('.hero')?.classList.add('loaded');
      }, 1900);
    });
  } else {
    document.querySelector('.hero')?.classList.add('loaded');
  }

  /* ============================================================
     NAVBAR — scroll + mobile toggle
     ============================================================ */
  const navbar     = document.getElementById('navbar');
  const navToggle  = document.getElementById('nav-toggle');
  const mobileMenu = document.getElementById('mobile-menu');
  const mobileClose= document.getElementById('mobile-close');

  // Scroll behavior
  if (navbar) {
    const onScroll = () => {
      if (window.scrollY > 60) {
        navbar.classList.add('scrolled');
      } else {
        navbar.classList.remove('scrolled');
      }
    };
    window.addEventListener('scroll', onScroll, { passive: true });
    onScroll();
  }

  // Mobile menu
  const openMobile = () => {
    mobileMenu?.classList.add('open');
    document.body.style.overflow = 'hidden';
  };

  const closeMobile = () => {
    mobileMenu?.classList.remove('open');
    document.body.style.overflow = '';
  };

  navToggle?.addEventListener('click', openMobile);
  mobileClose?.addEventListener('click', closeMobile);

  // Fecha ao clicar em link mobile
  mobileMenu?.querySelectorAll('a').forEach(link => {
    link.addEventListener('click', closeMobile);
  });

  /* ============================================================
     SCROLL REVEAL — Intersection Observer
     ============================================================ */
  const revealEls = document.querySelectorAll('.reveal');

  if (revealEls.length) {
    const observer = new IntersectionObserver(
      (entries) => {
        entries.forEach(entry => {
          if (entry.isIntersecting) {
            entry.target.classList.add('is-visible');
            observer.unobserve(entry.target);
          }
        });
      },
      { threshold: 0.12, rootMargin: '0px 0px -40px 0px' }
    );

    revealEls.forEach(el => observer.observe(el));
  }

  /* ============================================================
     TABS DE PRODUTOS
     ============================================================ */
  const tabs     = document.querySelectorAll('.products-tab');
  const tabPanes = document.querySelectorAll('.tab-pane');

  tabs.forEach(tab => {
    tab.addEventListener('click', () => {
      const target = tab.dataset.tab;

      // Atualiza abas
      tabs.forEach(t => t.classList.remove('active'));
      tab.classList.add('active');

      // Atualiza painéis
      tabPanes.forEach(pane => {
        if (pane.id === target) {
          pane.style.display = '';
          // Re-dispara reveal nos itens do pane
          pane.querySelectorAll('.reveal').forEach(el => {
            el.classList.remove('is-visible');
            setTimeout(() => el.classList.add('is-visible'), 50);
          });
        } else {
          pane.style.display = 'none';
        }
      });
    });
  });

  /* ============================================================
     NEWSLETTER — feedback simples
     ============================================================ */
  const newsletterForm = document.getElementById('newsletter-form');

  if (newsletterForm) {
    newsletterForm.addEventListener('submit', (e) => {
      e.preventDefault();
      const email = newsletterForm.querySelector('input[type="email"]').value;

      if (!email || !email.includes('@')) {
        alert('Por favor, informe um e-mail válido.');
        return;
      }

      // Feedback visual
      const btn = newsletterForm.querySelector('.newsletter-submit');
      btn.textContent = 'Inscrito!';
      btn.style.background = '#4A4430';
      btn.style.color = '#F0E6C8';
      newsletterForm.querySelector('input').value = '';

      setTimeout(() => {
        btn.textContent = 'Inscrever-se';
        btn.style.background = '';
        btn.style.color = '';
      }, 3000);
    });
  }

  /* ============================================================
     PARALLAX SUTIL no hero
     ============================================================ */
  const heroBg = document.querySelector('.hero-bg');

  if (heroBg && window.matchMedia('(min-width: 768px)').matches) {
    window.addEventListener('scroll', () => {
      const scrollY = window.scrollY;
      if (scrollY < window.innerHeight) {
        heroBg.style.transform = `scale(1) translateY(${scrollY * 0.25}px)`;
      }
    }, { passive: true });
  }

  /* ============================================================
     CURSOR customizado (desktop only)
     ============================================================ */
  if (window.matchMedia('(min-width: 1024px)').matches) {
    const cursor     = document.createElement('div');
    const cursorDot  = document.createElement('div');
    cursor.className    = 'cursor-ring';
    cursorDot.className = 'cursor-dot';
    document.body.appendChild(cursor);
    document.body.appendChild(cursorDot);

    // Injetar estilos do cursor
    const cursorStyles = document.createElement('style');
    cursorStyles.textContent = `
      .cursor-ring {
        position: fixed;
        width: 36px;
        height: 36px;
        border: 1px solid rgba(201,168,76,0.55);
        border-radius: 50%;
        pointer-events: none;
        z-index: 99999;
        transform: translate(-50%, -50%);
        transition: transform 0.18s cubic-bezier(0.16,1,0.3,1),
                    width 0.3s cubic-bezier(0.16,1,0.3,1),
                    height 0.3s cubic-bezier(0.16,1,0.3,1),
                    opacity 0.3s ease;
        mix-blend-mode: normal;
      }
      .cursor-dot {
        position: fixed;
        width: 4px;
        height: 4px;
        background: var(--gold, #C9A84C);
        border-radius: 50%;
        pointer-events: none;
        z-index: 99999;
        transform: translate(-50%, -50%);
        transition: transform 0.06s ease;
      }
      .cursor-ring.cursor-hover {
        width: 56px;
        height: 56px;
        border-color: rgba(201,168,76,0.85);
        background: rgba(201,168,76,0.06);
      }
    `;
    document.head.appendChild(cursorStyles);

    let cx = 0, cy = 0;
    let tx = 0, ty = 0;

    document.addEventListener('mousemove', (e) => {
      tx = e.clientX;
      ty = e.clientY;
      cursorDot.style.left = tx + 'px';
      cursorDot.style.top  = ty + 'px';
    });

    // Smooth ring follow
    const animateCursor = () => {
      cx += (tx - cx) * 0.15;
      cy += (ty - cy) * 0.15;
      cursor.style.left = cx + 'px';
      cursor.style.top  = cy + 'px';
      requestAnimationFrame(animateCursor);
    };
    animateCursor();

    // Hover em interactivos
    const interactives = document.querySelectorAll('a, button, .product-card, .category-card, .instagram-item');
    interactives.forEach(el => {
      el.addEventListener('mouseenter', () => cursor.classList.add('cursor-hover'));
      el.addEventListener('mouseleave', () => cursor.classList.remove('cursor-hover'));
    });
  }

});