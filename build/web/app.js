/* ==========================================================================
   NAVIRA SPICES & FOOD PRODUCTS PRIVATE LIMITED
   Interactive Corporate Website Controller
   ========================================================================== */

(() => {
  'use strict';

  // State
  let activeCategory = 'All';
  let searchQuery = '';
  let sortMode = 'featured';
  let filteredProducts = [...NAVIRA_PRODUCTS];
  let activeModalIndex = -1;
  let selectedSize = '';
  let selectedGrind = '';

  let activeGalleryCat = 'All';
  let filteredGallery = [...NAVIRA_GALLERY];
  let activeLightboxIndex = -1;

  // DOM Helpers
  const $ = (sel, root = document) => root.querySelector(sel);
  const $$ = (sel, root = document) => Array.from(root.querySelectorAll(sel));
  const esc = (str) => String(str)
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;');

  const buildWhatsAppUrl = (message) =>
    `https://wa.me/${NAVIRA_CONFIG.whatsappNumber}?text=${encodeURIComponent(message)}`;

  const buildMailtoUrl = (subject, body) =>
    `mailto:${NAVIRA_CONFIG.email}?subject=${encodeURIComponent(subject)}&body=${encodeURIComponent(body)}`;

  // --------------------------------------------------------------------------
  // Loader
  // --------------------------------------------------------------------------
  window.addEventListener('load', () => {
    const loader = $('#page-loader');
    if (loader) {
      setTimeout(() => loader.classList.add('hidden'), 260);
    }
  });

  // Fallback in case load event takes long due to external images
  setTimeout(() => {
    const loader = $('#page-loader');
    if (loader) loader.classList.add('hidden');
  }, 2400);

  // --------------------------------------------------------------------------
  // Scroll Progress, Sticky Navbar, Active Link & Back to Top
  // --------------------------------------------------------------------------
  const navbar = $('#navbar');
  const progressBar = $('#scroll-progress');
  const backToTop = $('#back-to-top');
  const navLinks = $$('.nav-links a[href^="#"]');
  const sections = navLinks.map(a => $(a.getAttribute('href'))).filter(Boolean);

  function onScroll() {
    const scrollY = window.scrollY;
    const docHeight = document.documentElement.scrollHeight - window.innerHeight;
    const pct = docHeight > 0 ? Math.min(100, (scrollY / docHeight) * 100) : 0;

    if (progressBar) progressBar.style.width = pct + '%';
    if (navbar) navbar.classList.toggle('scrolled', scrollY > 48);
    if (backToTop) backToTop.classList.toggle('show', scrollY > 520);

    // Highlight active section
    let currentId = sections[0]?.id || 'home';
    for (const sec of sections) {
      if (sec.getBoundingClientRect().top <= 160) {
        currentId = sec.id;
      }
    }
    navLinks.forEach(a => {
      a.classList.toggle('active', a.getAttribute('href') === '#' + currentId);
    });
  }

  window.addEventListener('scroll', onScroll, { passive: true });
  onScroll();

  if (backToTop) {
    backToTop.addEventListener('click', () => {
      window.scrollTo({ top: 0, behavior: 'smooth' });
    });
  }

  // --------------------------------------------------------------------------
  // Mobile Drawer
  // --------------------------------------------------------------------------
  const drawer = $('#mobile-drawer');
  const openDrawerBtn = $('#nav-toggle');
  const closeDrawerBtn = $('#drawer-close');
  const drawerBackdrop = $('#drawer-backdrop');

  function toggleDrawer(open) {
    if (!drawer) return;
    drawer.classList.toggle('open', open);
    drawer.setAttribute('aria-hidden', String(!open));
    document.body.style.overflow = open ? 'hidden' : '';
    if (openDrawerBtn) openDrawerBtn.setAttribute('aria-expanded', String(open));
  }

  openDrawerBtn?.addEventListener('click', () => toggleDrawer(true));
  closeDrawerBtn?.addEventListener('click', () => toggleDrawer(false));
  drawerBackdrop?.addEventListener('click', () => toggleDrawer(false));
  $$('.drawer-links a').forEach(link => {
    link.addEventListener('click', () => toggleDrawer(false));
  });

  // --------------------------------------------------------------------------
  // Scroll Reveal Animations & Animated Counters
  // --------------------------------------------------------------------------
  const revealObserver = new IntersectionObserver((entries, obs) => {
    entries.forEach(entry => {
      if (entry.isIntersecting) {
        entry.target.classList.add('visible');
        obs.unobserve(entry.target);
      }
    });
  }, { threshold: 0.12, rootMargin: '0px 0px -30px 0px' });

  function observeReveals(root = document) {
    $$('.reveal:not(.visible)', root).forEach(el => revealObserver.observe(el));
  }
  observeReveals();

  const counterObserver = new IntersectionObserver((entries, obs) => {
    entries.forEach(entry => {
      if (!entry.isIntersecting) return;
      const el = entry.target;
      const target = Number(el.dataset.target || 0);
      const suffix = el.dataset.suffix || '';
      const duration = 1300;
      const start = performance.now();

      function tick(now) {
        const progress = Math.min(1, (now - start) / duration);
        const eased = 1 - Math.pow(1 - progress, 3);
        el.textContent = Math.round(target * eased) + suffix;
        if (progress < 1) requestAnimationFrame(tick);
      }
      requestAnimationFrame(tick);
      obs.unobserve(el);
    });
  }, { threshold: 0.3 });

  $$('.stat-num[data-target]').forEach(el => counterObserver.observe(el));

  // --------------------------------------------------------------------------
  // Product Catalog Rendering & Filtering
  // --------------------------------------------------------------------------
  const productsGrid = $('#products-grid');
  const productCountEl = $('#product-count');
  const catTabsWrap = $('#category-tabs');
  const searchInput = $('#product-search');
  const sortSelect = $('#product-sort');
  const inquiryProductSelect = $('#inq-product');

  const categories = ['All', ...new Set(NAVIRA_PRODUCTS.map(p => p.category))];

  function renderCategoryTabs() {
    if (!catTabsWrap) return;
    catTabsWrap.innerHTML = categories.map(cat => `
      <button type="button" class="cat-tab ${cat === activeCategory ? 'active' : ''}" data-category="${esc(cat)}">
        ${esc(cat)}
      </button>
    `).join('');

    $$('.cat-tab', catTabsWrap).forEach(btn => {
      btn.addEventListener('click', () => {
        activeCategory = btn.dataset.category;
        $$('.cat-tab', catTabsWrap).forEach(b => b.classList.toggle('active', b === btn));
        applyProductFilters();
      });
    });
  }

  function populateInquirySelect() {
    if (!inquiryProductSelect) return;
    const opts = [
      '<option value="">Select a product or range...</option>',
      '<option value="Bulk Spices & Food Products (Custom Order)">Bulk Spices &amp; Food Products (Custom Order)</option>',
      '<option value="Private Label / Corporate Supply">Private Label / Corporate Supply</option>',
      ...NAVIRA_PRODUCTS.map(p => `<option value="${esc(p.name)}">${esc(p.name)} — ${esc(p.origin)}</option>`)
    ];
    inquiryProductSelect.innerHTML = opts.join('');
  }

  function applyProductFilters() {
    const q = searchQuery.trim().toLowerCase();
    filteredProducts = NAVIRA_PRODUCTS.filter(p => {
      const catOk = activeCategory === 'All' || p.category === activeCategory;
      const textOk = !q ||
        p.name.toLowerCase().includes(q) ||
        p.origin.toLowerCase().includes(q) ||
        p.notes.toLowerCase().includes(q) ||
        p.category.toLowerCase().includes(q) ||
        p.description.toLowerCase().includes(q);
      return catOk && textOk;
    });

    if (sortMode === 'price-asc') {
      filteredProducts.sort((a, b) => a.price - b.price);
    } else if (sortMode === 'price-desc') {
      filteredProducts.sort((a, b) => b.price - a.price);
    } else if (sortMode === 'rating') {
      filteredProducts.sort((a, b) => b.rating - a.rating);
    } else if (sortMode === 'name') {
      filteredProducts.sort((a, b) => a.name.localeCompare(b.name));
    }

    renderProducts();
  }

  function renderProducts() {
    if (!productsGrid) return;
    if (productCountEl) {
      productCountEl.textContent = `Showing ${filteredProducts.length} of ${NAVIRA_PRODUCTS.length} verified products`;
    }

    if (filteredProducts.length === 0) {
      productsGrid.innerHTML = `
        <div style="grid-column:1/-1;text-align:center;padding:56px 20px;background:#fff;border-radius:18px;border:1px solid var(--border-light);">
          <h3 style="font-family:var(--font-serif);font-size:1.35rem;margin-bottom:8px;">No matching products found</h3>
          <p style="color:var(--text-secondary);margin-bottom:18px;">Try another keyword or clear your active filter.</p>
          <button type="button" class="btn btn-dark btn-sm" id="reset-filters-btn">Show All Products</button>
        </div>
      `;
      $('#reset-filters-btn')?.addEventListener('click', () => {
        activeCategory = 'All';
        searchQuery = '';
        if (searchInput) searchInput.value = '';
        renderCategoryTabs();
        applyProductFilters();
      });
      return;
    }

    productsGrid.innerHTML = filteredProducts.map((p, idx) => {
      const waMsg = `Hello Navira Spices & Food Products,\n\nI would like to inquire about:\n• Product: ${p.name}\n• Category: ${p.category}\n• Origin: ${p.origin}\n• Available Sizes: ${p.sizes.join(', ')}\n\nPlease share pricing, MOQ, and delivery details.`;
      const isSpice = p.category === 'Whole Spices';
      const isHoney = p.category === 'Natural Honey';
      const hasPrice = p.price > 0;
      const discount = hasPrice && p.originalPrice > p.price
        ? Math.round(((p.originalPrice - p.price) / p.originalPrice) * 100)
        : 0;
      const fallbackImg = isHoney ? 'images/honey_jars.jpg' : isSpice ? 'images/white_cardamom_bowl.jpg' : 'images/white_cardamom_pack.jpg';
      const badgeClass = isHoney ? 'badge-gold' : isSpice ? 'badge-green' : 'badge-dark';

      return `
        <article class="product-card reveal" style="transition-delay:${Math.min(idx % 6, 5) * 55}ms">
          <div class="product-img-wrap">
            <img src="${esc(p.imageUrl)}" alt="${esc(p.name)}" loading="lazy"
                 onerror="this.onerror=null;this.src='${fallbackImg}';" />
            <div class="product-badges">
              <span class="badge ${badgeClass}">${esc(p.category)}</span>
              ${discount > 0 ? `<span class="badge badge-gold">${discount}% OFF</span>` : ''}
            </div>
          </div>
          <div class="product-body">
            <div class="product-origin-row">
              <span>${esc(p.origin)}</span>
              ${p.rating > 0
                ? `<span class="product-rating" aria-label="Rated ${p.rating} out of 5">★ ${p.rating.toFixed(1)} <span>(${p.reviewCount})</span></span>`
                : `<span class="product-rating" style="color:var(--accent-forest);font-size:0.74rem;text-transform:uppercase;letter-spacing:0.06em;">100% Natural</span>`
              }
            </div>
            <h3 class="product-title">${esc(p.name)}</h3>
            <p class="product-desc">${esc(p.description)}</p>
            <div class="product-specs-mini">
              <span class="spec-pill">${esc(p.roastLevel)}</span>
              ${isHoney
                ? `<span class="spec-pill">Pure Forest Honey</span>`
                : isSpice
                  ? `<span class="spec-pill">Pure Whole Spice</span>`
                  : `<span class="spec-pill">Chicory: ${esc(p.chicory)}</span>`
              }
              <span class="spec-pill">${esc(p.sizes[0])}–${esc(p.sizes[p.sizes.length - 1])}</span>
            </div>
            <div class="product-footer">
              <div class="product-price">
                ${hasPrice
                  ? `<span class="price-current">₹${p.price}</span>${p.originalPrice > p.price ? `<span class="price-original">₹${p.originalPrice}</span>` : ''}`
                  : `<span class="price-current" style="font-size:1.05rem;color:var(--accent-caramel-dark);">Price on Inquiry</span>`
                }
              </div>
              <div class="product-card-actions">
                <button type="button" class="btn btn-outline btn-sm" data-view-id="${esc(p.id)}">Details</button>
                <a class="btn btn-whatsapp btn-sm" href="${esc(buildWhatsAppUrl(waMsg))}" target="_blank" rel="noopener noreferrer" aria-label="Inquire about ${esc(p.name)} on WhatsApp">
                  WhatsApp
                </a>
              </div>
            </div>
          </div>
        </article>
      `;
    }).join('');

    $$('[data-view-id]', productsGrid).forEach(btn => {
      btn.addEventListener('click', () => {
        const idx = filteredProducts.findIndex(p => p.id === btn.dataset.viewId);
        if (idx !== -1) openProductModal(idx);
      });
    });

    observeReveals(productsGrid);
  }

  searchInput?.addEventListener('input', (e) => {
    searchQuery = e.target.value;
    applyProductFilters();
  });

  sortSelect?.addEventListener('change', (e) => {
    sortMode = e.target.value;
    applyProductFilters();
  });

  // --------------------------------------------------------------------------
  // Product Detail Modal
  // --------------------------------------------------------------------------
  const productModal = $('#product-modal');
  const productModalBody = $('#product-modal-body');

  function openProductModal(idx) {
    activeModalIndex = idx;
    const p = filteredProducts[idx];
    if (!p || !productModal || !productModalBody) return;

    selectedSize = p.sizes[0] || '';
    selectedGrind = p.grinds[0] || '';

    renderProductModalContent(p);
    const dialog = $('.modal-dialog', productModal);
    if (dialog) dialog.scrollTop = 0;
    productModal.classList.add('open');
    productModal.setAttribute('aria-hidden', 'false');
    document.body.style.overflow = 'hidden';
  }

  function renderProductModalContent(p) {
    const isSpice = p.category === 'Whole Spices';
    const isHoney = p.category === 'Natural Honey';
    const isNaturalFood = isSpice || isHoney;
    const hasPrice = p.price > 0;
    const updateActionLinks = () => {
      const waBtn = $('#modal-wa-btn');
      const emBtn = $('#modal-em-btn');
      const priceLine = hasPrice ? `• Listed Price: ₹${p.price}\n` : `• Pricing: Request Quote\n`;
      const msg = `Hello Navira Spices & Food Products,\n\nI am interested in ordering:\n• Product: ${p.name}\n• Origin: ${p.origin}\n• Pack Size: ${selectedSize}\n• Variant/Form: ${selectedGrind}\n${priceLine}\nPlease share availability, bulk pricing, and dispatch details.`;
      if (waBtn) waBtn.href = buildWhatsAppUrl(msg);
      if (emBtn) emBtn.href = buildMailtoUrl(`Product Inquiry - ${p.name}`, msg);
    };

    productModalBody.innerHTML = `
      <div class="product-modal-grid">
        <div class="product-modal-img">
          <img src="${esc(p.imageUrl)}" alt="${esc(p.name)}" onerror="this.onerror=null;this.src='${isHoney ? 'images/honey_jars.jpg' : 'images/white_cardamom_pack.jpg'}';" />
        </div>
        <div class="product-modal-body">
          <span class="eyebrow" style="margin-bottom:8px;">${esc(p.category)} • ${esc(p.origin)}</span>
          <h2 style="font-family:var(--font-serif);font-size:1.75rem;line-height:1.2;margin-bottom:10px;">${esc(p.name)}</h2>
          <div style="display:flex;align-items:center;gap:14px;margin-bottom:14px;">
            ${hasPrice
              ? `<span class="price-current" style="font-size:1.6rem;">₹${p.price}</span>${p.originalPrice > p.price ? `<span class="price-original" style="font-size:1rem;">₹${p.originalPrice}</span>` : ''}`
              : `<span class="price-current" style="font-size:1.25rem;color:var(--accent-caramel-dark);">Price on Inquiry</span>`
            }
            ${p.rating > 0
              ? `<span style="font-weight:700;font-size:0.9rem;">★ ${p.rating.toFixed(1)} (${p.reviewCount} reviews)</span>`
              : `<span style="font-weight:700;font-size:0.82rem;color:var(--accent-forest);text-transform:uppercase;letter-spacing:0.06em;">${isHoney ? 'Pure Golden Honey' : '100% Natural Spice'}</span>`
            }
          </div>
          <p style="color:var(--text-secondary);font-size:0.95rem;line-height:1.65;">${esc(p.description)}</p>

          <div class="modal-specs">
            <div class="modal-spec-box"><small>Origin</small><strong>${esc(p.origin)}</strong></div>
            <div class="modal-spec-box"><small>${isNaturalFood ? 'Grade / Type' : 'Roast / Type'}</small><strong>${esc(p.roastLevel)}</strong></div>
            <div class="modal-spec-box"><small>${isNaturalFood ? 'Purity' : 'Chicory Ratio'}</small><strong>${isHoney ? '100% Pure Raw' : isSpice ? '100% Natural Whole' : esc(p.chicory)}</strong></div>
            <div class="modal-spec-box"><small>${isNaturalFood ? 'Aroma Notes' : 'Tasting Notes'}</small><strong>${esc(p.notes)}</strong></div>
          </div>

          <span class="option-label">Available Pack Sizes</span>
          <div class="option-pills" id="modal-sizes">
            ${p.sizes.map(s => `<button type="button" class="option-pill ${s === selectedSize ? 'selected' : ''}" data-size="${esc(s)}">${esc(s)}</button>`).join('')}
          </div>

          <span class="option-label">${isNaturalFood ? 'Available Form' : 'Available Grind / Form'}</span>
          <div class="option-pills" id="modal-grinds">
            ${p.grinds.map(g => `<button type="button" class="option-pill ${g === selectedGrind ? 'selected' : ''}" data-grind="${esc(g)}">${esc(g)}</button>`).join('')}
          </div>

          <p style="font-size:0.78rem;color:var(--text-muted);margin-top:14px;">
            Packaging: ${isHoney ? 'Sealed transparent glass jars &amp; bulk food-grade containers on inquiry.' : isSpice ? 'Sealed aroma-lock retail pouches &amp; bulk sacks available on inquiry.' : 'Eco-friendly kraft / sealed barrier pack (bulk &amp; custom B2B packaging on inquiry).'}
          </p>

          <div style="display:flex;flex-wrap:wrap;gap:10px;margin-top:20px;">
            <a id="modal-wa-btn" class="btn btn-whatsapp btn-sm" target="_blank" rel="noopener noreferrer">Inquire on WhatsApp</a>
            <a id="modal-em-btn" class="btn btn-dark btn-sm">Send Email Inquiry</a>
          </div>

          <div class="modal-nav-row">
            <button type="button" class="btn btn-outline btn-sm" id="modal-prev-btn">← Previous</button>
            <button type="button" class="btn btn-outline btn-sm" id="modal-next-btn">Next →</button>
          </div>
        </div>
      </div>
    `;

    updateActionLinks();

    $$('#modal-sizes .option-pill').forEach(btn => {
      btn.addEventListener('click', () => {
        selectedSize = btn.dataset.size;
        $$('#modal-sizes .option-pill').forEach(b => b.classList.toggle('selected', b === btn));
        updateActionLinks();
      });
    });

    $$('#modal-grinds .option-pill').forEach(btn => {
      btn.addEventListener('click', () => {
        selectedGrind = btn.dataset.grind;
        $$('#modal-grinds .option-pill').forEach(b => b.classList.toggle('selected', b === btn));
        updateActionLinks();
      });
    });

    $('#modal-prev-btn')?.addEventListener('click', () => {
      const nextIdx = (activeModalIndex - 1 + filteredProducts.length) % filteredProducts.length;
      openProductModal(nextIdx);
    });
    $('#modal-next-btn')?.addEventListener('click', () => {
      const nextIdx = (activeModalIndex + 1) % filteredProducts.length;
      openProductModal(nextIdx);
    });
  }

  function closeProductModal() {
    if (!productModal) return;
    productModal.classList.remove('open');
    productModal.setAttribute('aria-hidden', 'true');
    document.body.style.overflow = '';
  }

  $('#product-modal-close')?.addEventListener('click', closeProductModal);
  $('#product-modal-backdrop')?.addEventListener('click', closeProductModal);

  // --------------------------------------------------------------------------
  // Origins Google Maps Chips
  // --------------------------------------------------------------------------
  const originsWrap = $('#origin-chips');
  if (originsWrap) {
    originsWrap.innerHTML = NAVIRA_ORIGINS.map(o => {
      const url = 'https://www.google.com/maps/search/?api=1&query=' + encodeURIComponent(o.query);
      return `
        <a class="origin-chip" href="${esc(url)}" target="_blank" rel="noopener noreferrer">
          <span>
            <strong>${esc(o.name)}</strong><br>
            <span style="font-size:0.78rem;color:var(--text-muted);font-weight:500;">${esc(o.note)}</span>
          </span>
          <small>Maps ↗</small>
        </a>
      `;
    }).join('');
  }

  // --------------------------------------------------------------------------
  // Gallery & Lightbox
  // --------------------------------------------------------------------------
  const galleryFiltersWrap = $('#gallery-filters');
  const galleryGrid = $('#gallery-grid');
  const lightbox = $('#lightbox-modal');
  const lightboxImg = $('#lightbox-img');
  const lightboxCap = $('#lightbox-caption');

  const galleryCats = ['All', ...new Set(NAVIRA_GALLERY.map(g => g.category))];

  function renderGalleryFilters() {
    if (!galleryFiltersWrap) return;
    galleryFiltersWrap.innerHTML = galleryCats.map(cat => `
      <button type="button" class="cat-tab ${cat === activeGalleryCat ? 'active' : ''}" data-gcat="${esc(cat)}">
        ${esc(cat)}
      </button>
    `).join('');

    $$('.cat-tab', galleryFiltersWrap).forEach(btn => {
      btn.addEventListener('click', () => {
        activeGalleryCat = btn.dataset.gcat;
        $$('.cat-tab', galleryFiltersWrap).forEach(b => b.classList.toggle('active', b === btn));
        filteredGallery = activeGalleryCat === 'All'
          ? [...NAVIRA_GALLERY]
          : NAVIRA_GALLERY.filter(g => g.category === activeGalleryCat);
        renderGallery();
      });
    });
  }

  function renderGallery() {
    if (!galleryGrid) return;
    galleryGrid.innerHTML = filteredGallery.map((g, idx) => `
      <div class="gallery-item reveal" data-gidx="${idx}" tabindex="0" role="button" aria-label="View image: ${esc(g.title)}">
        <img src="${esc(g.src)}" alt="${esc(g.title)}" loading="lazy" />
        <div class="gallery-caption">
          <strong>${esc(g.title)}</strong>
          <span>${esc(g.category)}</span>
        </div>
      </div>
    `).join('');

    $$('.gallery-item', galleryGrid).forEach(item => {
      const open = () => openLightbox(Number(item.dataset.gidx));
      item.addEventListener('click', open);
      item.addEventListener('keydown', e => {
        if (e.key === 'Enter' || e.key === ' ') {
          e.preventDefault();
          open();
        }
      });
    });

    observeReveals(galleryGrid);
  }

  function openLightbox(idx) {
    activeLightboxIndex = idx;
    const item = filteredGallery[idx];
    if (!item || !lightbox || !lightboxImg || !lightboxCap) return;
    lightboxImg.src = item.src;
    lightboxImg.alt = item.title;
    lightboxCap.textContent = `${item.title} — ${item.category}`;
    lightbox.classList.add('open');
    lightbox.setAttribute('aria-hidden', 'false');
    document.body.style.overflow = 'hidden';
  }

  function closeLightbox() {
    if (!lightbox) return;
    lightbox.classList.remove('open');
    lightbox.setAttribute('aria-hidden', 'true');
    document.body.style.overflow = '';
  }

  $('#lightbox-close')?.addEventListener('click', closeLightbox);
  $('#lightbox-backdrop')?.addEventListener('click', closeLightbox);
  $('#lightbox-prev')?.addEventListener('click', () => {
    openLightbox((activeLightboxIndex - 1 + filteredGallery.length) % filteredGallery.length);
  });
  $('#lightbox-next')?.addEventListener('click', () => {
    openLightbox((activeLightboxIndex + 1) % filteredGallery.length);
  });

  // Global keyboard support for modals
  document.addEventListener('keydown', e => {
    if (e.key === 'Escape') {
      closeProductModal();
      closeLightbox();
      toggleDrawer(false);
    }
    if (lightbox?.classList.contains('open')) {
      if (e.key === 'ArrowLeft') openLightbox((activeLightboxIndex - 1 + filteredGallery.length) % filteredGallery.length);
      if (e.key === 'ArrowRight') openLightbox((activeLightboxIndex + 1) % filteredGallery.length);
    }
  });

  // --------------------------------------------------------------------------
  // Business Inquiry Form (Real WhatsApp & Email Dispatch — No Fake Submit)
  // --------------------------------------------------------------------------
  const form = $('#inquiry-form');
  const feedback = $('#form-feedback');

  function validateForm() {
    const fields = [
      { id: 'inq-name', check: v => v.trim().length >= 2 },
      { id: 'inq-email', check: v => /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(v.trim()) },
      { id: 'inq-phone', check: v => v.replace(/\D/g, '').length >= 8 },
      { id: 'inq-product', check: v => v.trim().length > 0 },
      { id: 'inq-qty', check: v => v.trim().length > 0 },
      { id: 'inq-message', check: v => v.trim().length >= 8 }
    ];

    let valid = true;
    const data = {};
    fields.forEach(({ id, check }) => {
      const input = $('#' + id);
      if (!input) return;
      const group = input.closest('.form-group');
      const ok = check(input.value);
      group?.classList.toggle('has-error', !ok);
      if (!ok) valid = false;
      data[id] = input.value.trim();
    });
    return { valid, data };
  }

  function composeInquiryText(data) {
    return `NAVIRA SPICES & FOOD PRODUCTS — BUSINESS INQUIRY\n\n` +
      `Customer Name: ${data['inq-name']}\n` +
      `Email: ${data['inq-email']}\n` +
      `Phone: ${data['inq-phone']}\n` +
      `Product Interested In: ${data['inq-product']}\n` +
      `Quantity Required: ${data['inq-qty']}\n\n` +
      `Message:\n${data['inq-message']}`;
  }

  function showFeedback(msg) {
    if (!feedback) return;
    feedback.textContent = msg;
    feedback.classList.add('show');
  }

  form?.addEventListener('submit', e => {
    e.preventDefault();
    const { valid, data } = validateForm();
    if (!valid) {
      showFeedback('Please correct the highlighted fields before sending your inquiry.');
      return;
    }
    const text = composeInquiryText(data);
    window.open(buildWhatsAppUrl(text), '_blank', 'noopener,noreferrer');
    showFeedback('Your verified inquiry has been prepared and opened in WhatsApp (+91 7975725515). Click Send in WhatsApp to complete delivery.');
  });

  $('#btn-send-email')?.addEventListener('click', () => {
    const { valid, data } = validateForm();
    if (!valid) {
      showFeedback('Please correct the highlighted fields before sending your email inquiry.');
      return;
    }
    const subject = `Business Inquiry - ${data['inq-product']} (${data['inq-name']})`;
    const body = composeInquiryText(data);
    window.location.href = buildMailtoUrl(subject, body);
    showFeedback('Your default email client has been opened with a pre-filled inquiry to vinyakakv586@gmail.com.');
  });

  // Footer year
  const yearEl = $('#current-year');
  if (yearEl) yearEl.textContent = String(new Date().getFullYear());

  // Initialize
  renderCategoryTabs();
  populateInquirySelect();
  applyProductFilters();
  renderGalleryFilters();
  renderGallery();
})();
