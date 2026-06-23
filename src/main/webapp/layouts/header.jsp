<%@ page pageEncoding="utf-8"%>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<!-- Tailwind CSS via CDN -->
<script src="https://cdn.tailwindcss.com"></script>
<script>
  tailwind.config = {
    theme: {
      extend: {
        colors: {
          brand: {
            bg: '#FAFAF6',        // Soft Ivory
            beige: '#F4EFE6',     // Cozy Beige
            primary: '#FF8A50',   // Warm Pastel Orange
            primaryHover: '#E06B33',
            charcoal: '#2D2D2A',  // Dark Text
            sage: '#8FAF9F',      // Sage Green (Organic)
          }
        },
        fontFamily: {
          sans: ['Inter', 'sans-serif'],
          serif: ['Playfair Display', 'serif']
        }
      }
    }
  }
</script>

<!-- Google Fonts (Inter & Playfair Display) -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Playfair+Display:ital,wght@0,400;0,600;0,700;1,400&display=swap" rel="stylesheet">

<style>
  body {
    background-color: #FAFAF6;
    font-family: 'Inter', sans-serif;
  }
</style>
