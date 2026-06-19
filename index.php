<!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">

  <!-- SEO -->
  <title>LUZDALU Jóias — Joalheria Premium | Luxo e Sofisticação</title>
  <meta name="description" content="LUZDALU Jóias — joalheria premium com peças exclusivas em ouro, prata e pedras preciosas. Elegância e sofisticação em cada detalhe.">
  <meta name="keywords" content="joias, joalheria premium, ouro, prata, diamantes, anéis, colares, pulseiras, brincos, joias exclusivas">
  <meta name="robots" content="index, follow">
  <link rel="canonical" href="https://luzdalu.com.br/">

  <!-- Open Graph -->
  <meta property="og:title" content="LUZDALU Jóias — Joalheria Premium">
  <meta property="og:description" content="Peças exclusivas que expressam elegância e sofisticação. Descubra a coleção LUZDALU.">
  <meta property="og:type" content="website">
  <meta property="og:url" content="https://luzdalu.com.br/">
  <meta property="og:image" content="https://luzdalu.com.br/assets/images/og-image.jpg">
  <meta property="og:locale" content="pt_BR">

  <!-- Schema.org -->
  <script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@type": "JewelryStore",
    "name": "LUZDALU Jóias",
    "description": "Joalheria premium com peças exclusivas em ouro, prata e pedras preciosas.",
    "url": "https://luzdalu.com.br",
    "logo": "https://luzdalu.com.br/assets/images/logo.svg",
    "priceRange": "$$$",
    "currenciesAccepted": "BRL"
  }
  </script>

  <!-- Favicon (placeholder) -->
  <link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 32 32'><text y='28' font-size='28'>💎</text></svg>">

  <!-- Bootstrap 5.3 -->
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">

  <!-- Font Awesome 6 -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

  <!-- LUZDALU CSS -->
  <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>

<!-- ============================================================
     LOADING SCREEN
     ============================================================ -->
<div class="loading-screen" id="loading-screen" aria-hidden="true">
  <span class="loading-logo">Luzdalu</span>
  <div class="loading-bar-wrap">
    <div class="loading-bar"></div>
  </div>
</div>

<!-- ============================================================
     NAVBAR
     ============================================================ -->
<header class="navbar-luzdalu" id="navbar" role="banner">
  <div class="nav-container">

    <!-- Ações esquerda -->
    <nav class="nav-menu" aria-label="Menu principal">
      <a href="pages/colecoes.php">Coleções</a>
      <a href="pages/aneis.php">Anéis</a>
      <a href="pages/colares.php">Colares</a>
      <a href="pages/pulseiras.php">Pulseiras</a>
    </nav>

    <!-- Logo central -->
    <a href="index.php" class="nav-logo" aria-label="LUZDALU Jóias — Home">
      <span class="nav-logo-name">Luzdaluass</span>
      <span class="nav-logo-sub">Jóias</span>
    </a>

    <!-- Ações direita -->
    <div class="nav-actions">
      <a href="pages/busca.php" aria-label="Buscar produtos">
        <i class="fa-light fa-magnifying-glass" aria-hidden="true"></i>
      </a>
      <a href="pages/favoritos.php" aria-label="Meus favoritos">
        <i class="fa-light fa-heart" aria-hidden="true"></i>
      </a>
      <a href="pages/carrinho.php" aria-label="Carrinho de compras" style="position:relative;">
        <i class="fa-light fa-bag-shopping" aria-hidden="true"></i>
        <span class="nav-badge" aria-label="3 itens no carrinho">3</span>
      </a>
      <a href="pages/conta.php" aria-label="Minha conta">
        <i class="fa-light fa-circle-user" aria-hidden="true"></i>
      </a>

      <!-- Hambúrguer mobile -->
      <button class="nav-toggle" id="nav-toggle" aria-label="Abrir menu" aria-expanded="false">
        <span></span>
        <span></span>
        <span></span>
      </button>
    </div>

  </div>
</header>

<!-- Mobile Menu Overlay -->
<nav class="nav-mobile-menu" id="mobile-menu" aria-label="Menu mobile" aria-hidden="true">
  <button class="nav-mobile-close" id="mobile-close" aria-label="Fechar menu">
    <i class="fa-light fa-xmark"></i>
  </button>
  <a href="pages/colecoes.php">Coleções</a>
  <a href="pages/aneis.php">Anéis</a>
  <a href="pages/colares.php">Colares</a>
  <a href="pages/pulseiras.php">Pulseiras</a>
  <a href="pages/brincos.php">Brincos</a>
  <a href="pages/sobre.php">Nossa História</a>
  <a href="pages/contato.php">Contato</a>
</nav>

<!-- ============================================================
     HERO BANNER
     ============================================================ -->
<section class="hero" id="hero" aria-label="Banner principal">
  <div class="hero-bg" aria-hidden="true"></div>

  <div class="hero-content">
    <span class="hero-eyebrow">Nova Coleção 2025</span>

    <h1 class="hero-title">
      A Joia que<br>
      <em>define você.</em>
    </h1>

    <p class="hero-text">
      Peças únicas criadas com materiais nobres, para quem entende
      que o verdadeiro luxo está nos detalhes que apenas você conhece.
    </p>

    <div class="hero-actions">
      <a href="pages/colecoes.php" class="btn-luzdalu" aria-label="Ver coleção completa">
        <span>Descobrir Coleção</span>
        <i class="fa-light fa-arrow-right" aria-hidden="true"></i>
      </a>
      <a href="pages/lancamentos.php" class="btn-luzdalu-ghost" aria-label="Ver lançamentos">
        <i class="fa-light fa-diamond" aria-hidden="true"></i>
        <span>Lançamentos</span>
      </a>
    </div>
  </div>

  <!-- Scroll indicator -->
  <div class="hero-scroll" aria-hidden="true">
    <span>Explorar</span>
    <div class="hero-scroll-line"></div>
  </div>
</section>

<!-- ============================================================
     TRUST STRIP
     ============================================================ -->
<div class="trust-strip" aria-label="Diferenciais LUZDALU">
  <div class="trust-strip-inner">
    <div class="trust-item">
      <i class="fa-light fa-shield-check" aria-hidden="true"></i>
      <span>Certificado de Autenticidade</span>
    </div>
    <div class="trust-item">
      <i class="fa-light fa-truck-fast" aria-hidden="true"></i>
      <span>Frete Grátis acima de R$ 1.500</span>
    </div>
    <div class="trust-item">
      <i class="fa-light fa-rotate-left" aria-hidden="true"></i>
      <span>30 dias para troca</span>
    </div>
    <div class="trust-item">
      <i class="fa-light fa-gem" aria-hidden="true"></i>
      <span>Materiais Certificados</span>
    </div>
    <div class="trust-item">
      <i class="fa-light fa-lock" aria-hidden="true"></i>
      <span>Compra 100% Segura</span>
    </div>
  </div>
</div>

<!-- ============================================================
     CATEGORIAS EM DESTAQUE
     ============================================================ -->
<section class="categories-section" aria-labelledby="categories-title">
  <div class="container-fluid px-4 px-lg-5">

    <div class="row justify-content-center text-center mb-2">
      <div class="col-lg-6 reveal">
        <span class="section-eyebrow">Explore por categoria</span>
        <h2 class="section-title" id="categories-title">
          Cada peça conta<br><em>uma história única</em>
        </h2>
        <div class="gold-divider"></div>
      </div>
    </div>

    <div class="category-grid">
      <!-- Anéis -->
      <article class="category-card reveal reveal-delay-1">
        <img
          class="category-card-img"
          src="https://images.unsplash.com/photo-1605100804763-247f67b3557e?w=600&q=80&auto=format&fit=crop"
          alt="Coleção de anéis exclusivos em ouro"
          loading="lazy"
        >
        <a href="pages/aneis.php" class="category-card-overlay" aria-label="Ver todos os anéis">
          <span class="category-card-tag">Exclusivos</span>
          <h3 class="category-card-title">Anéis</h3>
          <span class="category-card-cta">
            Explorar <i class="fa-light fa-arrow-right" aria-hidden="true"></i>
          </span>
        </a>
      </article>

      <!-- Colares -->
      <article class="category-card reveal reveal-delay-2">
        <img
          class="category-card-img"
          src="https://images.unsplash.com/photo-1611591437281-460bfbe1220a?w=600&q=80&auto=format&fit=crop"
          alt="Colares e gargantilhas premium"
          loading="lazy"
        >
        <a href="pages/colares.php" class="category-card-overlay" aria-label="Ver todos os colares">
          <span class="category-card-tag">Atemporais</span>
          <h3 class="category-card-title">Colares</h3>
          <span class="category-card-cta">
            Explorar <i class="fa-light fa-arrow-right" aria-hidden="true"></i>
          </span>
        </a>
      </article>

      <!-- Pulseiras -->
      <article class="category-card reveal reveal-delay-3">
        <img
          class="category-card-img"
          src="https://images.unsplash.com/photo-1573408301185-9519f94816b5?w=600&q=80&auto=format&fit=crop"
          alt="Pulseiras em ouro e prata"
          loading="lazy"
        >
        <a href="pages/pulseiras.php" class="category-card-overlay" aria-label="Ver todas as pulseiras">
          <span class="category-card-tag">Sofisticadas</span>
          <h3 class="category-card-title">Pulseiras</h3>
          <span class="category-card-cta">
            Explorar <i class="fa-light fa-arrow-right" aria-hidden="true"></i>
          </span>
        </a>
      </article>

      <!-- Brincos -->
      <article class="category-card reveal reveal-delay-4">
        <img
          class="category-card-img"
          src="https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?w=600&q=80&auto=format&fit=crop"
          alt="Brincos com pedras preciosas"
          loading="lazy"
        >
        <a href="pages/brincos.php" class="category-card-overlay" aria-label="Ver todos os brincos">
          <span class="category-card-tag">Elegantes</span>
          <h3 class="category-card-title">Brincos</h3>
          <span class="category-card-cta">
            Explorar <i class="fa-light fa-arrow-right" aria-hidden="true"></i>
          </span>
        </a>
      </article>
    </div>

  </div>
</section>

<!-- ============================================================
     COLEÇÃO EM DESTAQUE
     ============================================================ -->
<section class="collections-section" aria-labelledby="collection-title">
  <div class="container-fluid px-0">

    <div class="row justify-content-center text-center mb-0 px-4 px-lg-5">
      <div class="col-lg-6 reveal">
        <span class="section-eyebrow">Coleção Especial</span>
        <h2 class="section-title" id="collection-title">
          O requinte do<br><em>ouro em cada gesto</em>
        </h2>
        <div class="gold-divider"></div>
      </div>
    </div>

    <div class="collection-feature reveal">

      <!-- Imagem -->
      <div class="collection-feature-img">
        <img
          src="https://images.unsplash.com/photo-1599643477877-530eb83abc8e?w=900&q=80&auto=format&fit=crop"
          alt="Coleção Áurea — joias exclusivas em ouro 18k com pedras preciosas"
          loading="lazy"
        >
      </div>

      <!-- Texto -->
      <div class="collection-feature-body">
        <span class="section-eyebrow">Coleção Áurea 2025</span>

        <h3 class="section-title">
          Criada para quem<br>
          <em>nunca passa despercebido</em>
        </h3>

        <div class="gold-divider-left"></div>

        <p class="section-subtitle" style="color: rgba(240,230,200,0.55); max-width: 40ch;">
          Cada peça da coleção Áurea é desenvolvida por ourives com
          mais de 20 anos de experiência, utilizando ouro 18k e
          pedras selecionadas a mão.
        </p>

        <div class="collection-feature-meta">
          <div class="collection-meta-item">
            <span class="meta-num">18k</span>
            <span class="meta-label">Ouro Puro</span>
          </div>
          <div class="collection-meta-item">
            <span class="meta-num">47</span>
            <span class="meta-label">Peças únicas</span>
          </div>
          <div class="collection-meta-item">
            <span class="meta-num">∞</span>
            <span class="meta-label">Elegância</span>
          </div>
        </div>

        <a href="pages/colecao-aurea.php" class="btn-luzdalu" aria-label="Explorar coleção Áurea">
          <span>Explorar Coleção</span>
          <i class="fa-light fa-arrow-right" aria-hidden="true"></i>
        </a>
      </div>

    </div>
  </div>
</section>

<!-- ============================================================
     PRODUTOS — LANÇAMENTOS / MAIS VENDIDOS / EXCLUSIVOS
     ============================================================ -->
<section class="products-section" aria-labelledby="products-title">
  <div class="container-fluid px-4 px-lg-5">

    <div class="row justify-content-center text-center mb-2">
      <div class="col-lg-6 reveal">
        <span class="section-eyebrow">Curadoria Especial</span>
        <h2 class="section-title" id="products-title">
          Peças <em>selecionadas</em><br>para você
        </h2>
        <div class="gold-divider"></div>
      </div>
    </div>

    <!-- Tabs -->
    <div class="products-tabs" role="tablist" aria-label="Selecionar categoria de produtos">
      <button class="products-tab active" role="tab" aria-selected="true"  aria-controls="lancamentos" data-tab="lancamentos">Lançamentos</button>
      <button class="products-tab"        role="tab" aria-selected="false" aria-controls="mais-vendidos" data-tab="mais-vendidos">Mais Vendidos</button>
      <button class="products-tab"        role="tab" aria-selected="false" aria-controls="exclusivos" data-tab="exclusivos">Joias Exclusivas</button>
    </div>

    <!-- Pane: Lançamentos -->
    <div class="tab-pane" id="lancamentos" role="tabpanel" aria-labelledby="tab-lancamentos">
      <div class="product-grid">

        <!-- Produto 1 -->
        <article class="product-card reveal reveal-delay-1">
          <div class="product-card-img-wrap">
            <span class="product-badge">Novo</span>
            <img
              src="https://images.unsplash.com/photo-1515562141207-7a88fb7ce338?w=500&q=80&auto=format&fit=crop"
              alt="Anel Solitário Diamante Oval — Coleção Áurea"
              loading="lazy"
            >
            <div class="product-actions" aria-label="Ações do produto">
              <button class="product-action-btn" aria-label="Adicionar aos favoritos">
                <i class="fa-light fa-heart" aria-hidden="true"></i>
              </button>
              <button class="product-action-btn" aria-label="Visualização rápida">
                <i class="fa-light fa-eye" aria-hidden="true"></i>
              </button>
              <button class="product-action-btn" aria-label="Adicionar ao carrinho">
                <i class="fa-light fa-bag-shopping" aria-hidden="true"></i>
              </button>
            </div>
          </div>
          <div class="product-card-body">
            <span class="product-card-category">Anéis · Ouro 18k</span>
            <h3 class="product-card-name">Solitário Oval Diamante</h3>
            <div class="product-card-price">
              <span class="product-price-current">R$ 8.900</span>
            </div>
          </div>
        </article>

        <!-- Produto 2 -->
        <article class="product-card reveal reveal-delay-2">
          <div class="product-card-img-wrap">
            <span class="product-badge">Novo</span>
            <img
              src="https://images.unsplash.com/photo-1611591437281-460bfbe1220a?w=500&q=80&auto=format&fit=crop"
              alt="Colar Veneziana Ouro 18k"
              loading="lazy"
            >
            <div class="product-actions" aria-label="Ações do produto">
              <button class="product-action-btn" aria-label="Adicionar aos favoritos">
                <i class="fa-light fa-heart" aria-hidden="true"></i>
              </button>
              <button class="product-action-btn" aria-label="Visualização rápida">
                <i class="fa-light fa-eye" aria-hidden="true"></i>
              </button>
              <button class="product-action-btn" aria-label="Adicionar ao carrinho">
                <i class="fa-light fa-bag-shopping" aria-hidden="true"></i>
              </button>
            </div>
          </div>
          <div class="product-card-body">
            <span class="product-card-category">Colares · Ouro 18k</span>
            <h3 class="product-card-name">Veneziana Delicada</h3>
            <div class="product-card-price">
              <span class="product-price-current">R$ 3.750</span>
            </div>
          </div>
        </article>

        <!-- Produto 3 -->
        <article class="product-card reveal reveal-delay-3">
          <div class="product-card-img-wrap">
            <img
              src="https://images.unsplash.com/photo-1573408301185-9519f94816b5?w=500&q=80&auto=format&fit=crop"
              alt="Bracelete Riviera com Safiras"
              loading="lazy"
            >
            <div class="product-actions" aria-label="Ações do produto">
              <button class="product-action-btn" aria-label="Adicionar aos favoritos">
                <i class="fa-light fa-heart" aria-hidden="true"></i>
              </button>
              <button class="product-action-btn" aria-label="Visualização rápida">
                <i class="fa-light fa-eye" aria-hidden="true"></i>
              </button>
              <button class="product-action-btn" aria-label="Adicionar ao carrinho">
                <i class="fa-light fa-bag-shopping" aria-hidden="true"></i>
              </button>
            </div>
          </div>
          <div class="product-card-body">
            <span class="product-card-category">Pulseiras · Ouro 18k</span>
            <h3 class="product-card-name">Riviera Safiras</h3>
            <div class="product-card-price">
              <span class="product-price-current">R$ 12.400</span>
              <span class="product-price-old">R$ 14.800</span>
            </div>
          </div>
        </article>

        <!-- Produto 4 -->
        <article class="product-card reveal reveal-delay-4">
          <div class="product-card-img-wrap">
            <span class="product-badge">Exclusivo</span>
            <img
              src="https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?w=500&q=80&auto=format&fit=crop"
              alt="Brincos Gota com Esmeraldas"
              loading="lazy"
            >
            <div class="product-actions" aria-label="Ações do produto">
              <button class="product-action-btn" aria-label="Adicionar aos favoritos">
                <i class="fa-light fa-heart" aria-hidden="true"></i>
              </button>
              <button class="product-action-btn" aria-label="Visualização rápida">
                <i class="fa-light fa-eye" aria-hidden="true"></i>
              </button>
              <button class="product-action-btn" aria-label="Adicionar ao carrinho">
                <i class="fa-light fa-bag-shopping" aria-hidden="true"></i>
              </button>
            </div>
          </div>
          <div class="product-card-body">
            <span class="product-card-category">Brincos · Ouro 18k</span>
            <h3 class="product-card-name">Gota Esmeraldas</h3>
            <div class="product-card-price">
              <span class="product-price-current">R$ 6.200</span>
            </div>
          </div>
        </article>

      </div>
    </div><!-- /lancamentos -->

    <!-- Pane: Mais Vendidos (oculto inicialmente) -->
    <div class="tab-pane" id="mais-vendidos" role="tabpanel" aria-labelledby="tab-mais-vendidos" style="display:none;">
      <div class="product-grid">

        <article class="product-card reveal">
          <div class="product-card-img-wrap">
            <span class="product-badge">Popular</span>
            <img src="https://images.unsplash.com/photo-1601121141461-9d6647bef0a1?w=500&q=80&auto=format&fit=crop" alt="Anel Aparador Ouro" loading="lazy">
            <div class="product-actions">
              <button class="product-action-btn" aria-label="Favoritar"><i class="fa-light fa-heart"></i></button>
              <button class="product-action-btn" aria-label="Ver detalhes"><i class="fa-light fa-eye"></i></button>
              <button class="product-action-btn" aria-label="Comprar"><i class="fa-light fa-bag-shopping"></i></button>
            </div>
          </div>
          <div class="product-card-body">
            <span class="product-card-category">Anéis · Ouro 18k</span>
            <h3 class="product-card-name">Aparador Classic</h3>
            <div class="product-card-price">
              <span class="product-price-current">R$ 2.800</span>
            </div>
          </div>
        </article>

        <article class="product-card reveal reveal-delay-1">
          <div class="product-card-img-wrap">
            <img src="https://images.unsplash.com/photo-1586878341523-7f90bba5b5d1?w=500&q=80&auto=format&fit=crop" alt="Colar Pingente Coração" loading="lazy">
            <div class="product-actions">
              <button class="product-action-btn" aria-label="Favoritar"><i class="fa-light fa-heart"></i></button>
              <button class="product-action-btn" aria-label="Ver detalhes"><i class="fa-light fa-eye"></i></button>
              <button class="product-action-btn" aria-label="Comprar"><i class="fa-light fa-bag-shopping"></i></button>
            </div>
          </div>
          <div class="product-card-body">
            <span class="product-card-category">Colares · Prata 925</span>
            <h3 class="product-card-name">Pingente Coração</h3>
            <div class="product-card-price">
              <span class="product-price-current">R$ 1.450</span>
            </div>
          </div>
        </article>

        <article class="product-card reveal reveal-delay-2">
          <div class="product-card-img-wrap">
            <img src="https://images.unsplash.com/photo-1596944924616-7b38e7cfac36?w=500&q=80&auto=format&fit=crop" alt="Brincos Argola Ouro" loading="lazy">
            <div class="product-actions">
              <button class="product-action-btn" aria-label="Favoritar"><i class="fa-light fa-heart"></i></button>
              <button class="product-action-btn" aria-label="Ver detalhes"><i class="fa-light fa-eye"></i></button>
              <button class="product-action-btn" aria-label="Comprar"><i class="fa-light fa-bag-shopping"></i></button>
            </div>
          </div>
          <div class="product-card-body">
            <span class="product-card-category">Brincos · Ouro 18k</span>
            <h3 class="product-card-name">Argola Minimalista</h3>
            <div class="product-card-price">
              <span class="product-price-current">R$ 3.100</span>
            </div>
          </div>
        </article>

        <article class="product-card reveal reveal-delay-3">
          <div class="product-card-img-wrap">
            <span class="product-badge">Popular</span>
            <img src="https://images.unsplash.com/photo-1617038260897-41a1f14a8ca0?w=500&q=80&auto=format&fit=crop" alt="Pulseira Tennis Diamantes" loading="lazy">
            <div class="product-actions">
              <button class="product-action-btn" aria-label="Favoritar"><i class="fa-light fa-heart"></i></button>
              <button class="product-action-btn" aria-label="Ver detalhes"><i class="fa-light fa-eye"></i></button>
              <button class="product-action-btn" aria-label="Comprar"><i class="fa-light fa-bag-shopping"></i></button>
            </div>
          </div>
          <div class="product-card-body">
            <span class="product-card-category">Pulseiras · Ouro 18k</span>
            <h3 class="product-card-name">Tennis Diamantes</h3>
            <div class="product-card-price">
              <span class="product-price-current">R$ 18.500</span>
            </div>
          </div>
        </article>

      </div>
    </div><!-- /mais-vendidos -->

    <!-- Pane: Exclusivos (oculto inicialmente) -->
    <div class="tab-pane" id="exclusivos" role="tabpanel" aria-labelledby="tab-exclusivos" style="display:none;">
      <div class="product-grid">

        <article class="product-card reveal">
          <div class="product-card-img-wrap">
            <span class="product-badge">Peça Única</span>
            <img src="https://images.unsplash.com/photo-1602173574767-37ac01994b2a?w=500&q=80&auto=format&fit=crop" alt="Anel Escultura Ouro 18k" loading="lazy">
            <div class="product-actions">
              <button class="product-action-btn" aria-label="Favoritar"><i class="fa-light fa-heart"></i></button>
              <button class="product-action-btn" aria-label="Ver detalhes"><i class="fa-light fa-eye"></i></button>
              <button class="product-action-btn" aria-label="Comprar"><i class="fa-light fa-bag-shopping"></i></button>
            </div>
          </div>
          <div class="product-card-body">
            <span class="product-card-category">Anéis · Ouro 18k · Escultura</span>
            <h3 class="product-card-name">Escultura Orgânica</h3>
            <div class="product-card-price">
              <span class="product-price-current">Consulte</span>
            </div>
          </div>
        </article>

        <article class="product-card reveal reveal-delay-1">
          <div class="product-card-img-wrap">
            <span class="product-badge">Peça Única</span>
            <img src="https://images.unsplash.com/photo-1612630741022-b29ec37f8e66?w=500&q=80&auto=format&fit=crop" alt="Colar Alta Joalheria Rubi" loading="lazy">
            <div class="product-actions">
              <button class="product-action-btn" aria-label="Favoritar"><i class="fa-light fa-heart"></i></button>
              <button class="product-action-btn" aria-label="Ver detalhes"><i class="fa-light fa-eye"></i></button>
              <button class="product-action-btn" aria-label="Comprar"><i class="fa-light fa-bag-shopping"></i></button>
            </div>
          </div>
          <div class="product-card-body">
            <span class="product-card-category">Colares · Alta Joalheria</span>
            <h3 class="product-card-name">Collar Rubi Imperial</h3>
            <div class="product-card-price">
              <span class="product-price-current">Consulte</span>
            </div>
          </div>
        </article>

        <article class="product-card reveal reveal-delay-2">
          <div class="product-card-img-wrap">
            <span class="product-badge">Peça Única</span>
            <img src="https://images.unsplash.com/photo-1506630448388-4e683c67ddb0?w=500&q=80&auto=format&fit=crop" alt="Brincos Pétalas Esmeraldas" loading="lazy">
            <div class="product-actions">
              <button class="product-action-btn" aria-label="Favoritar"><i class="fa-light fa-heart"></i></button>
              <button class="product-action-btn" aria-label="Ver detalhes"><i class="fa-light fa-eye"></i></button>
              <button class="product-action-btn" aria-label="Comprar"><i class="fa-light fa-bag-shopping"></i></button>
            </div>
          </div>
          <div class="product-card-body">
            <span class="product-card-category">Brincos · Alta Joalheria</span>
            <h3 class="product-card-name">Pétalas Esmeraldas</h3>
            <div class="product-card-price">
              <span class="product-price-current">Consulte</span>
            </div>
          </div>
        </article>

        <article class="product-card reveal reveal-delay-3">
          <div class="product-card-img-wrap">
            <span class="product-badge">Peça Única</span>
            <img src="https://images.unsplash.com/photo-1605100804763-247f67b3557e?w=500&q=80&auto=format&fit=crop" alt="Anel Parure Diamante Amarelo" loading="lazy">
            <div class="product-actions">
              <button class="product-action-btn" aria-label="Favoritar"><i class="fa-light fa-heart"></i></button>
              <button class="product-action-btn" aria-label="Ver detalhes"><i class="fa-light fa-eye"></i></button>
              <button class="product-action-btn" aria-label="Comprar"><i class="fa-light fa-bag-shopping"></i></button>
            </div>
          </div>
          <div class="product-card-body">
            <span class="product-card-category">Anéis · Diamante Amarelo</span>
            <h3 class="product-card-name">Parure Diamante Sol</h3>
            <div class="product-card-price">
              <span class="product-price-current">Consulte</span>
            </div>
          </div>
        </article>

      </div>
    </div><!-- /exclusivos -->

    <!-- CTA ver mais -->
    <div class="text-center mt-5 reveal">
      <a href="pages/catalogo.php" class="btn-luzdalu-outline">
        <i class="fa-light fa-diamond" aria-hidden="true"></i>
        <span>Ver Catálogo Completo</span>
      </a>
    </div>

  </div>
</section>

<!-- ============================================================
     BANNER INSTITUCIONAL
     ============================================================ -->
<section class="institutional-banner" aria-labelledby="institutional-title">
  <div class="institutional-banner-bg" aria-hidden="true"></div>

  <div class="institutional-content reveal">
    <span class="section-eyebrow">Nossa Filosofia</span>
    <h2 class="section-title" id="institutional-title">
      Mais de 15 anos<br>
      <em>de excelência</em>
    </h2>
    <p class="section-subtitle">
      Cada joia LUZDALU é criada com a mesma devoção de sempre:
      materiais nobres, artesanato impecável e um carinho que
      você vai sentir ao colocar pela primeira vez.
    </p>
    <a href="pages/sobre.php" class="btn-luzdalu" aria-label="Conhecer nossa história">
      <span>Nossa História</span>
      <i class="fa-light fa-arrow-right" aria-hidden="true"></i>
    </a>
  </div>
</section>

<!-- ============================================================
     DEPOIMENTOS
     ============================================================ -->
<section class="testimonials-section" aria-labelledby="testimonials-title">
  <div class="container-fluid px-4 px-lg-5">

    <div class="row justify-content-center text-center mb-2">
      <div class="col-lg-6 reveal">
        <span class="section-eyebrow">Experiências Reais</span>
        <h2 class="section-title" id="testimonials-title">
          Quem usa<br><em>conta</em>
        </h2>
        <div class="gold-divider"></div>
      </div>
    </div>

    <div class="testimonials-grid">

      <!-- Depoimento 1 -->
      <article class="testimonial-card reveal reveal-delay-1">
        <div class="testimonial-stars" aria-label="Avaliação: 5 estrelas">
          <i class="fa-solid fa-star"></i>
          <i class="fa-solid fa-star"></i>
          <i class="fa-solid fa-star"></i>
          <i class="fa-solid fa-star"></i>
          <i class="fa-solid fa-star"></i>
        </div>
        <blockquote class="testimonial-text">
          "O anel que comprei para o meu noivado é simplesmente perfeito.
          A LUZDALU tem um padrão que eu nunca vi em outra joalheria.
          Vale cada centavo."
        </blockquote>
        <div class="testimonial-author">
          <img
            class="testimonial-avatar"
            src="https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=80&q=80&auto=format&fit=crop&facepad=2"
            alt="Foto de Mariana Costa"
            loading="lazy"
          >
          <div class="testimonial-info">
            <span class="author-name">Mariana Costa</span>
            <span class="author-location">São Paulo, SP</span>
          </div>
        </div>
      </article>

      <!-- Depoimento 2 -->
      <article class="testimonial-card reveal reveal-delay-2">
        <div class="testimonial-stars" aria-label="Avaliação: 5 estrelas">
          <i class="fa-solid fa-star"></i>
          <i class="fa-solid fa-star"></i>
          <i class="fa-solid fa-star"></i>
          <i class="fa-solid fa-star"></i>
          <i class="fa-solid fa-star"></i>
        </div>
        <blockquote class="testimonial-text">
          "Presenteei minha esposa com o colar Veneziana e ela chorou de emoção.
          A embalagem, o atendimento, a peça… tudo no nível mais alto.
          Voltarei com certeza."
        </blockquote>
        <div class="testimonial-author">
          <img
            class="testimonial-avatar"
            src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=80&q=80&auto=format&fit=crop&facepad=2"
            alt="Foto de Ricardo Almeida"
            loading="lazy"
          >
          <div class="testimonial-info">
            <span class="author-name">Ricardo Almeida</span>
            <span class="author-location">Rio de Janeiro, RJ</span>
          </div>
        </div>
      </article>

      <!-- Depoimento 3 -->
      <article class="testimonial-card reveal reveal-delay-3">
        <div class="testimonial-stars" aria-label="Avaliação: 5 estrelas">
          <i class="fa-solid fa-star"></i>
          <i class="fa-solid fa-star"></i>
          <i class="fa-solid fa-star"></i>
          <i class="fa-solid fa-star"></i>
          <i class="fa-solid fa-star"></i>
        </div>
        <blockquote class="testimonial-text">
          "Compro há 3 anos e cada peça é mais linda do que a anterior.
          A qualidade do ouro 18k é impecável. Já indiquei para todas
          as minhas amigas."
        </blockquote>
        <div class="testimonial-author">
          <img
            class="testimonial-avatar"
            src="https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=80&q=80&auto=format&fit=crop&facepad=2"
            alt="Foto de Fernanda Lima"
            loading="lazy"
          >
          <div class="testimonial-info">
            <span class="author-name">Fernanda Lima</span>
            <span class="author-location">Belo Horizonte, MG</span>
          </div>
        </div>
      </article>

    </div>

  </div>
</section>

<!-- ============================================================
     INSTAGRAM
     ============================================================ -->
<section class="instagram-section" aria-labelledby="instagram-title">
  <div class="container-fluid px-4 px-lg-5">

    <div class="row justify-content-center text-center reveal">
      <div class="col-lg-6">
        <span class="section-eyebrow">Instagram</span>
        <h2 class="section-title" id="instagram-title">
          Siga nossa<br><em>galeria</em>
        </h2>
        <div class="gold-divider"></div>
      </div>
    </div>

    <div class="instagram-grid reveal">
      <div class="instagram-item">
        <img src="https://images.unsplash.com/photo-1605100804763-247f67b3557e?w=300&q=80&auto=format&fit=crop" alt="Post Instagram LUZDALU — anel solitário" loading="lazy">
        <div class="instagram-item-overlay"><i class="fa-brands fa-instagram" aria-hidden="true"></i></div>
      </div>
      <div class="instagram-item">
        <img src="https://images.unsplash.com/photo-1611591437281-460bfbe1220a?w=300&q=80&auto=format&fit=crop" alt="Post Instagram LUZDALU — colar elegante" loading="lazy">
        <div class="instagram-item-overlay"><i class="fa-brands fa-instagram" aria-hidden="true"></i></div>
      </div>
      <div class="instagram-item">
        <img src="https://images.unsplash.com/photo-1573408301185-9519f94816b5?w=300&q=80&auto=format&fit=crop" alt="Post Instagram LUZDALU — pulseira dourada" loading="lazy">
        <div class="instagram-item-overlay"><i class="fa-brands fa-instagram" aria-hidden="true"></i></div>
      </div>
      <div class="instagram-item">
        <img src="https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?w=300&q=80&auto=format&fit=crop" alt="Post Instagram LUZDALU — brincos com pedras" loading="lazy">
        <div class="instagram-item-overlay"><i class="fa-brands fa-instagram" aria-hidden="true"></i></div>
      </div>
      <div class="instagram-item">
        <img src="https://images.unsplash.com/photo-1599643477877-530eb83abc8e?w=300&q=80&auto=format&fit=crop" alt="Post Instagram LUZDALU — joias editoriais" loading="lazy">
        <div class="instagram-item-overlay"><i class="fa-brands fa-instagram" aria-hidden="true"></i></div>
      </div>
      <div class="instagram-item">
        <img src="https://images.unsplash.com/photo-1588444837495-c6cfeb53f32d?w=300&q=80&auto=format&fit=crop" alt="Post Instagram LUZDALU — anel com diamante" loading="lazy">
        <div class="instagram-item-overlay"><i class="fa-brands fa-instagram" aria-hidden="true"></i></div>
      </div>
    </div>

    <div class="text-center">
      <a href="https://instagram.com/luzdalu" class="instagram-handle" target="_blank" rel="noopener noreferrer" aria-label="Seguir LUZDALU no Instagram">
        <i class="fa-brands fa-instagram" aria-hidden="true"></i>
        @luzdalu.joias
      </a>
    </div>

  </div>
</section>

<!-- ============================================================
     NEWSLETTER
     ============================================================ -->
<section class="newsletter-section" aria-labelledby="newsletter-title">
  <div class="container-fluid px-4 px-lg-5">
    <div class="newsletter-inner reveal">
      <span class="section-eyebrow">Lista Exclusiva</span>
      <h2 class="section-title" id="newsletter-title">
        Seja a primeira<br><em>a descobrir</em>
      </h2>
      <div class="gold-divider"></div>
      <p class="section-subtitle">
        Receba lançamentos, coleções exclusivas e ofertas especiais
        diretamente no seu e-mail antes de todo mundo.
      </p>

      <form class="newsletter-form" id="newsletter-form" novalidate aria-label="Formulário de inscrição na newsletter">
        <label for="newsletter-email" class="visually-hidden">Seu melhor e-mail</label>
        <input
          type="email"
          id="newsletter-email"
          name="email"
          class="newsletter-input"
          placeholder="Seu melhor e-mail"
          required
          autocomplete="email"
          aria-required="true"
        >
        <button type="submit" class="newsletter-submit">
          Inscrever-se
        </button>
      </form>

      <p class="newsletter-privacy">
        Seus dados estão protegidos. Sem spam, apenas exclusividades.
      </p>
    </div>
  </div>
</section>

<!-- ============================================================
     FOOTER
     ============================================================ -->
<footer class="footer" role="contentinfo">

  <div class="footer-main">

    <!-- Marca -->
    <div class="footer-brand">
      <span class="footer-logo-name">Luzdalu</span>
      <span class="footer-logo-sub">Jóias</span>
      <p>
        Joalheria premium com mais de 15 anos criando peças
        que expressam a sofisticação e elegância de quem as usa.
      </p>
      <div class="footer-social" aria-label="Redes sociais">
        <a href="https://instagram.com/luzdalu" class="footer-social-link" target="_blank" rel="noopener noreferrer" aria-label="Instagram LUZDALU">
          <i class="fa-brands fa-instagram" aria-hidden="true"></i>
        </a>
        <a href="https://facebook.com/luzdalu" class="footer-social-link" target="_blank" rel="noopener noreferrer" aria-label="Facebook LUZDALU">
          <i class="fa-brands fa-facebook-f" aria-hidden="true"></i>
        </a>
        <a href="https://pinterest.com/luzdalu" class="footer-social-link" target="_blank" rel="noopener noreferrer" aria-label="Pinterest LUZDALU">
          <i class="fa-brands fa-pinterest-p" aria-hidden="true"></i>
        </a>
        <a href="https://wa.me/5500000000000" class="footer-social-link" target="_blank" rel="noopener noreferrer" aria-label="WhatsApp LUZDALU">
          <i class="fa-brands fa-whatsapp" aria-hidden="true"></i>
        </a>
      </div>
    </div>

    <!-- Coleções -->
    <div class="footer-col">
      <span class="footer-col-title">Coleções</span>
      <nav class="footer-nav" aria-label="Coleções">
        <a href="pages/aneis.php">Anéis</a>
        <a href="pages/colares.php">Colares</a>
        <a href="pages/pulseiras.php">Pulseiras</a>
        <a href="pages/brincos.php">Brincos</a>
        <a href="pages/lancamentos.php">Lançamentos</a>
        <a href="pages/exclusivos.php">Exclusivos</a>
      </nav>
    </div>

    <!-- Atendimento -->
    <div class="footer-col">
      <span class="footer-col-title">Atendimento</span>
      <nav class="footer-nav" aria-label="Atendimento">
        <a href="pages/rastrear-pedido.php">Rastrear Pedido</a>
        <a href="pages/trocas.php">Trocas e Devoluções</a>
        <a href="pages/tamanhos.php">Guia de Tamanhos</a>
        <a href="pages/cuidados.php">Cuidados com Joias</a>
        <a href="pages/contato.php">Fale Conosco</a>
      </nav>
    </div>

    <!-- Institucional -->
    <div class="footer-col">
      <span class="footer-col-title">Institucional</span>
      <nav class="footer-nav" aria-label="Institucional">
        <a href="pages/sobre.php">Nossa História</a>
        <a href="pages/certificacoes.php">Certificações</a>
        <a href="pages/sustentabilidade.php">Sustentabilidade</a>
        <a href="pages/privacidade.php">Política de Privacidade</a>
        <a href="pages/termos.php">Termos de Uso</a>
      </nav>
    </div>

  </div>

  <!-- Footer bottom -->
  <div class="footer-bottom">
    <p>© 2025 LUZDALU Jóias. Todos os direitos reservados. KIIL <i>Sistemas Web</i></p>
    <div class="footer-payments" aria-label="Formas de pagamento aceitas">
      <i class="fa-brands fa-cc-visa" aria-label="Visa" title="Visa"></i>
      <i class="fa-brands fa-cc-mastercard" aria-label="Mastercard" title="Mastercard"></i>
      <i class="fa-brands fa-cc-amex" aria-label="American Express" title="American Express"></i>
      <i class="fa-brands fa-pix" aria-label="PIX" title="PIX"></i>
    </div>
  </div>

</footer>

<!-- Bootstrap 5.3 JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<!-- LUZDALU JS -->
<script src="assets/js/main.js"></script>

</body>
</html>