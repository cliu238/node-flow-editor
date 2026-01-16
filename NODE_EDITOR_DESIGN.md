# Node Flow Editor - Design Specification

## Design System Overview

**Product Type:** Developer Tool / Visual Workflow Editor
**Style:** Dark Mode (OLED) - Professional, Minimal, Code-Focused
**Stack:** HTML + Tailwind CSS
**Reference:** Similar to Node-RED, Blender Nodes, n8n

---

## Color Palette

### Base Colors (Dark Theme)
```css
--bg-primary: #000000      /* Deep black background */
--bg-secondary: #121212    /* Dark grey panels */
--bg-tertiary: #0A0E27     /* Midnight blue accents */
--bg-canvas: #0D0D0D       /* Canvas background */

--border-subtle: #1E1E1E   /* Subtle borders */
--border-default: #2A2A2A  /* Default borders */
--border-hover: #3A3A3A    /* Hover state borders */

--text-primary: #F1F5F9    /* Primary text (slate-100) */
--text-secondary: #94A3B8  /* Secondary text (slate-400) */
--text-muted: #64748B      /* Muted text (slate-500) */

--accent-blue: #3B82F6     /* Primary accent (blue-500) */
--accent-blue-hover: #2563EB /* Hover state (blue-600) */
--accent-success: #10B981  /* Success state (green-500) */
--accent-error: #EF4444    /* Error state (red-500) */
--accent-warning: #F59E0B  /* Warning state (amber-500) */
```

### Node & Connection Colors
```css
--node-bg: #1A1A1A         /* Node background */
--node-border: #2E2E2E     /* Node border */
--node-selected: #3B82F6   /* Selected node border */
--node-hover: #252525      /* Node hover background */

--connection-default: #475569  /* Connection line (slate-600) */
--connection-active: #3B82F6   /* Active connection (blue-500) */
--connection-hover: #60A5FA    /* Hover connection (blue-400) */
```

---

## Typography

### Font Families
```css
--font-mono: 'JetBrains Mono', 'Consolas', 'Monaco', monospace;
--font-sans: 'IBM Plex Sans', -apple-system, system-ui, sans-serif;
```

**Google Fonts Import:**
```html
<link href="https://fonts.googleapis.com/css2?family=IBM+Plex+Sans:wght@300;400;500;600;700&family=JetBrains+Mono:wght@400;500;600;700&display=swap" rel="stylesheet">
```

### Type Scale
```css
--text-xs: 0.75rem;    /* 12px - Parameter labels */
--text-sm: 0.875rem;   /* 14px - Secondary text */
--text-base: 1rem;     /* 16px - Body text */
--text-lg: 1.125rem;   /* 18px - Section headers */
--text-xl: 1.25rem;    /* 20px - Panel titles */
--text-2xl: 1.5rem;    /* 24px - Main headings */
```

### Font Usage
- **UI Text:** IBM Plex Sans (sidebar, panels, buttons)
- **Code/Data:** JetBrains Mono (parameter names, values, JSON file names)
- **Node Labels:** IBM Plex Sans Medium (600 weight)
- **Parameter Values:** JetBrains Mono Regular (400 weight)

---

## Layout Structure

### 3-Column Grid Layout

```
┌─────────────────────────────────────────────────────────────┐
│  Navbar (h-14, z-50, bg-black/95, backdrop-blur)           │
├─────────────┬───────────────────────────────┬───────────────┤
│             │                               │               │
│   LEFT      │         CANVAS                │    RIGHT      │
│  SIDEBAR    │       (Infinite Grid)         │  PROPERTIES   │
│             │                               │               │
│  w-64       │       flex-1                  │  w-80         │
│  bg-[#121212] │     bg-[#0D0D0D]          │  bg-[#121212] │
│             │                               │               │
│  File Tree  │   Drag-Drop Nodes             │  Edit Panel   │
│             │   + Connections               │  (Conditional)│
│             │                               │               │
└─────────────┴───────────────────────────────┴───────────────┘
```

### Spacing System
```css
--space-xs: 0.25rem;   /* 4px */
--space-sm: 0.5rem;    /* 8px */
--space-md: 1rem;      /* 16px */
--space-lg: 1.5rem;    /* 24px */
--space-xl: 2rem;      /* 32px */
--space-2xl: 3rem;     /* 48px */
```

### Z-Index Scale
```css
--z-base: 1;           /* Canvas elements */
--z-nodes: 10;         /* Nodes */
--z-connections: 5;    /* Connection lines (below nodes) */
--z-sidebar: 20;       /* Sidebars */
--z-dropdown: 30;      /* Dropdowns, tooltips */
--z-modal: 40;         /* Modals */
--z-navbar: 50;        /* Top navbar */
```

---

## Component Specifications

### 1. Top Navbar

**Height:** `h-14` (56px)
**Background:** `bg-black/95 backdrop-blur-md`
**Border:** `border-b border-[#1E1E1E]`
**Z-Index:** `z-50`

**Content:**
- Logo/Title (left)
- Quick actions (center): Save, Export, Undo, Redo
- Settings icon (right)

```html
<nav class="h-14 bg-black/95 backdrop-blur-md border-b border-[#1E1E1E] fixed top-0 left-0 right-0 z-50">
  <div class="h-full px-4 flex items-center justify-between">
    <!-- Logo -->
    <div class="flex items-center gap-3">
      <div class="w-8 h-8 bg-blue-500 rounded-lg"></div>
      <h1 class="text-lg font-semibold text-slate-100">Node Flow</h1>
    </div>

    <!-- Actions -->
    <div class="flex items-center gap-2">
      <button class="px-3 py-1.5 text-sm text-slate-300 hover:text-slate-100 transition-colors duration-200">
        Undo
      </button>
      <button class="px-4 py-1.5 bg-blue-500 hover:bg-blue-600 text-white rounded-lg transition-colors duration-200">
        Save
      </button>
    </div>
  </div>
</nav>
```

---

### 2. Left Sidebar (File Browser)

**Width:** `w-64` (256px)
**Background:** `bg-[#121212]`
**Border:** `border-r border-[#1E1E1E]`
**Padding:** `p-4`

**Features:**
- Collapsible folder tree
- Search/filter input
- File type icons
- Drag handle for each file

**File Item States:**
```css
/* Default */
.file-item {
  @apply px-3 py-2 rounded-lg text-sm text-slate-300
         hover:bg-[#1A1A1A] cursor-pointer
         transition-colors duration-150;
}

/* Selected */
.file-item.selected {
  @apply bg-[#1E293B] text-blue-400 border-l-2 border-blue-500;
}

/* Dragging */
.file-item.dragging {
  @apply opacity-50;
}
```

**Example:**
```html
<aside class="w-64 bg-[#121212] border-r border-[#1E1E1E] p-4 overflow-y-auto">
  <!-- Search -->
  <div class="mb-4">
    <input
      type="text"
      placeholder="Search files..."
      class="w-full px-3 py-2 bg-[#0D0D0D] border border-[#2A2A2A]
             rounded-lg text-sm text-slate-100 placeholder-slate-500
             focus:outline-none focus:ring-2 focus:ring-blue-500"
    />
  </div>

  <!-- File Tree -->
  <div class="space-y-1">
    <div
      class="file-item"
      draggable="true"
      data-file="darts.json"
    >
      <div class="flex items-center gap-2">
        <svg class="w-4 h-4 text-slate-400" fill="none" viewBox="0 0 24 24" stroke="currentColor">
          <!-- File icon -->
        </svg>
        <span class="font-mono text-xs">darts.json</span>
      </div>
    </div>
  </div>
</aside>
```

---

### 3. Canvas (Middle)

**Background:** `bg-[#0D0D0D]`
**Grid Pattern:** Dotted grid (subtle)
**Overflow:** Hidden with pan/zoom controls

**Grid Pattern CSS:**
```css
.canvas-grid {
  background-image:
    radial-gradient(circle, #1A1A1A 1px, transparent 1px);
  background-size: 20px 20px;
}
```

**Node Component:**

**Size:** Min `w-48` (192px), auto height
**Background:** `bg-[#1A1A1A]`
**Border:** `border border-[#2E2E2E]`
**Rounded:** `rounded-xl`
**Shadow:** `shadow-lg`

**Node States:**
```css
/* Default */
.node {
  @apply bg-[#1A1A1A] border border-[#2E2E2E] rounded-xl
         shadow-lg cursor-move transition-all duration-200;
}

/* Hover */
.node:hover {
  @apply bg-[#252525] border-[#3A3A3A];
}

/* Selected */
.node.selected {
  @apply border-2 border-blue-500 shadow-blue-500/20;
}

/* Dragging */
.node.dragging {
  @apply opacity-70 scale-95;
}
```

**Node Structure:**
```html
<div class="node absolute" style="left: 200px; top: 150px;">
  <!-- Header -->
  <div class="px-4 py-3 border-b border-[#2A2A2A]">
    <h3 class="text-sm font-semibold text-slate-100">darts</h3>
    <p class="text-xs text-slate-500 font-mono mt-0.5">2 parameters</p>
  </div>

  <!-- Connection Points -->
  <div class="px-4 py-3 space-y-2">
    <!-- Input Port -->
    <div class="flex items-center gap-2">
      <div class="w-3 h-3 rounded-full border-2 border-slate-500
                  bg-[#0D0D0D] hover:border-blue-400
                  transition-colors duration-150 cursor-crosshair">
      </div>
      <span class="text-xs text-slate-400">Input</span>
    </div>

    <!-- Output Port -->
    <div class="flex items-center justify-end gap-2">
      <span class="text-xs text-slate-400">Output</span>
      <div class="w-3 h-3 rounded-full border-2 border-slate-500
                  bg-[#0D0D0D] hover:border-blue-400
                  transition-colors duration-150 cursor-crosshair">
      </div>
    </div>
  </div>
</div>
```

**Connection Lines (Bezier Curves):**
```html
<svg class="absolute inset-0 pointer-events-none" style="z-index: 5;">
  <path
    d="M 100,50 C 200,50 200,200 300,200"
    stroke="#475569"
    stroke-width="2"
    fill="none"
    class="transition-all duration-200"
  />
</svg>
```

**Connection States:**
```css
/* Default */
.connection {
  @apply stroke-slate-600 stroke-2;
}

/* Hover */
.connection:hover {
  @apply stroke-blue-400 stroke-[3];
}

/* Active (being drawn) */
.connection.active {
  @apply stroke-blue-500 stroke-[3];
}
```

---

### 4. Right Sidebar (Properties Panel)

**Width:** `w-80` (320px)
**Background:** `bg-[#121212]`
**Border:** `border-l border-[#1E1E1E]`
**Visibility:** Hidden when no node selected

**States:**
```css
/* Hidden */
.properties-panel.hidden {
  @apply translate-x-full;
}

/* Visible */
.properties-panel {
  @apply translate-x-0 transition-transform duration-300 ease-out;
}
```

**Content:**
```html
<aside class="properties-panel w-80 bg-[#121212] border-l border-[#1E1E1E]
              p-4 overflow-y-auto transition-transform duration-300">
  <!-- Header -->
  <div class="mb-6">
    <div class="flex items-center justify-between mb-2">
      <h2 class="text-lg font-semibold text-slate-100">Properties</h2>
      <button class="text-slate-400 hover:text-slate-100">
        <svg class="w-5 h-5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
          <!-- Close icon -->
        </svg>
      </button>
    </div>
    <p class="text-sm text-slate-500 font-mono">darts.json</p>
  </div>

  <!-- Parameters -->
  <div class="space-y-4">
    <!-- Parameter Input -->
    <div>
      <label class="block text-xs font-medium text-slate-400 mb-1.5 font-mono">
        x (float)
      </label>
      <input
        type="number"
        step="0.01"
        placeholder="0.0"
        class="w-full px-3 py-2 bg-[#0D0D0D] border border-[#2A2A2A]
               rounded-lg text-sm text-slate-100 font-mono
               focus:outline-none focus:ring-2 focus:ring-blue-500
               transition-all duration-150"
      />
    </div>

    <div>
      <label class="block text-xs font-medium text-slate-400 mb-1.5 font-mono">
        y (float)
      </label>
      <input
        type="number"
        step="0.01"
        placeholder="0.0"
        class="w-full px-3 py-2 bg-[#0D0D0D] border border-[#2A2A2A]
               rounded-lg text-sm text-slate-100 font-mono
               focus:outline-none focus:ring-2 focus:ring-blue-500
               transition-all duration-150"
      />
    </div>
  </div>

  <!-- Save Button -->
  <div class="mt-6 pt-6 border-t border-[#1E1E1E]">
    <button class="w-full px-4 py-2.5 bg-blue-500 hover:bg-blue-600
                   text-white rounded-lg font-medium
                   transition-colors duration-200
                   focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2 focus:ring-offset-[#121212]">
      Save Changes
    </button>
  </div>
</aside>
```

---

## Interaction Patterns

### 1. Drag & Drop from Sidebar to Canvas

**Animation:** Smooth transform with ease-out
**Duration:** 200ms
**Visual Feedback:**
- Source file: `opacity-50` while dragging
- Ghost preview follows cursor
- Drop zone highlights on canvas

**CSS:**
```css
.file-item.dragging {
  @apply opacity-50;
}

.canvas.drag-over {
  @apply ring-2 ring-blue-500/30 ring-inset;
}
```

---

### 2. Node Selection

**Single Click:**
- Deselect all other nodes
- Apply `border-2 border-blue-500`
- Show properties panel (slide in from right)

**Animation:**
```css
transition: all 200ms ease-out;
```

---

### 3. Node Dragging

**Interaction:**
- Click and hold node header
- Cursor changes to `grabbing`
- Node follows cursor with `translate` transform
- Grid snapping optional (15px increments)

**Visual Feedback:**
```css
.node.dragging {
  @apply opacity-70 scale-95 cursor-grabbing;
}
```

---

### 4. Connection Drawing

**Flow:**
1. Click output port → cursor becomes crosshair
2. Draw bezier curve from output to cursor position
3. Hover over valid input port → highlight green
4. Click input port → create connection
5. Click canvas → cancel

**Bezier Curve Calculation:**
```javascript
// Horizontal bezier curve (like Node-RED)
const dx = (x2 - x1) * 0.5;
const path = `M ${x1},${y1} C ${x1 + dx},${y1} ${x2 - dx},${y2} ${x2},${y2}`;
```

**Port States:**
```css
/* Default */
.port {
  @apply w-3 h-3 rounded-full border-2 border-slate-500
         bg-[#0D0D0D] transition-all duration-150;
}

/* Hover */
.port:hover {
  @apply border-blue-400 scale-110;
}

/* Valid drop target */
.port.valid {
  @apply border-green-400 bg-green-500/20;
}

/* Invalid drop target */
.port.invalid {
  @apply border-red-400 bg-red-500/20;
}
```

---

### 5. Properties Panel

**Show:** Slide in from right (300ms ease-out)
**Hide:** Slide out to right (300ms ease-in)
**Trigger:** Click node or press Escape to close

**Animation:**
```css
@keyframes slideInRight {
  from {
    transform: translateX(100%);
  }
  to {
    transform: translateX(0);
  }
}

.properties-panel {
  animation: slideInRight 300ms ease-out;
}
```

---

### 6. Canvas Pan & Zoom

**Pan:**
- Middle mouse button drag
- Space + Left mouse drag
- Touch drag on mobile

**Zoom:**
- Mouse wheel (10% increments)
- Pinch gesture on mobile
- Zoom controls (buttons: +, -, fit)

**Limits:**
- Min zoom: 25%
- Max zoom: 200%
- Smooth transitions: 150ms ease-out

---

## Animation Specifications

### Timing Functions

```css
--ease-out: cubic-bezier(0.16, 1, 0.3, 1);  /* Smooth deceleration */
--ease-in: cubic-bezier(0.4, 0, 1, 1);      /* Smooth acceleration */
--ease-bounce: cubic-bezier(0.68, -0.55, 0.265, 1.55); /* Subtle bounce */
```

### Duration Scale

```css
--duration-instant: 0ms;      /* Immediate feedback */
--duration-fast: 150ms;       /* Micro-interactions */
--duration-normal: 200ms;     /* Default transitions */
--duration-slow: 300ms;       /* Panel slides, complex animations */
--duration-slower: 500ms;     /* Page transitions (avoid for UI) */
```

### Reduced Motion

**Always include:**
```css
@media (prefers-reduced-motion: reduce) {
  * {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
  }
}
```

---

## Accessibility

### Keyboard Navigation

**Tab Order:**
1. Top navbar actions
2. Left sidebar search
3. File items (up/down arrows)
4. Canvas nodes (tab to select, arrow keys to navigate)
5. Right panel inputs (when visible)

**Shortcuts:**
```
Ctrl/Cmd + S     → Save
Ctrl/Cmd + Z     → Undo
Ctrl/Cmd + Y     → Redo
Delete/Backspace → Delete selected node
Escape           → Close properties panel
Space + Drag     → Pan canvas
+/-              → Zoom in/out
```

### Focus States

```css
/* All interactive elements */
*:focus-visible {
  @apply outline-none ring-2 ring-blue-500 ring-offset-2 ring-offset-black;
}

/* Buttons */
button:focus-visible {
  @apply ring-2 ring-blue-500;
}

/* Inputs */
input:focus-visible {
  @apply ring-2 ring-blue-500 border-blue-500;
}
```

### ARIA Labels

```html
<!-- File item -->
<div
  role="button"
  tabindex="0"
  aria-label="Add darts component to canvas"
  draggable="true"
>
  darts.json
</div>

<!-- Node -->
<div
  role="article"
  aria-label="darts node with 2 parameters"
  tabindex="0"
>
  <!-- Node content -->
</div>

<!-- Connection port -->
<button
  role="button"
  aria-label="Connect output to another node"
  class="port"
>
</button>
```

---

## Responsive Behavior

### Breakpoints

```css
/* Mobile: < 768px */
- Hide left sidebar (overlay toggle)
- Hide right sidebar (overlay toggle)
- Canvas full width
- Touch-optimized controls

/* Tablet: 768px - 1024px */
- Show left sidebar (collapsible)
- Right sidebar as overlay
- Larger touch targets

/* Desktop: > 1024px */
- All sidebars visible
- Full feature set
```

### Mobile Adaptations

```html
<!-- Mobile: Show menu button -->
<button class="md:hidden p-2" aria-label="Toggle sidebar">
  <svg class="w-6 h-6"><!-- Menu icon --></svg>
</button>

<!-- Sidebar overlay on mobile -->
<aside class="fixed inset-y-0 left-0 z-40 w-64
              transform -translate-x-full md:translate-x-0
              transition-transform duration-300">
  <!-- Sidebar content -->
</aside>

<!-- Backdrop -->
<div class="fixed inset-0 bg-black/50 md:hidden z-30"></div>
```

---

## Performance Optimizations

### 1. Virtualization
- Render only visible nodes (viewport culling)
- Lazy load file tree (100+ files)

### 2. Debouncing
- Canvas pan/zoom: 16ms (60fps)
- Connection drawing: 16ms
- Search input: 300ms

### 3. CSS Transforms
```css
/* Use transform instead of top/left for animations */
.node {
  transform: translate(var(--x), var(--y));
  will-change: transform; /* Only while dragging */
}
```

### 4. SVG Optimization
- Use `<path>` for connections (not multiple SVG elements)
- Single SVG layer for all connections
- Update `d` attribute only (not entire SVG)

---

## Implementation Checklist

### Before Delivery

- [ ] No emojis as icons (use Heroicons/Lucide SVG icons)
- [ ] All clickable elements have `cursor-pointer`
- [ ] Hover states with smooth transitions (150-300ms)
- [ ] Text contrast 4.5:1 minimum (check with tools)
- [ ] Focus states visible for keyboard navigation
- [ ] `prefers-reduced-motion` media query implemented
- [ ] Responsive at 375px, 768px, 1024px, 1440px
- [ ] Z-index scale system (10, 20, 30, 50)
- [ ] Loading states for async operations (save, file load)
- [ ] ARIA labels on all interactive elements
- [ ] Keyboard shortcuts documented and functional
- [ ] Touch targets minimum 44x44px (mobile)
- [ ] No horizontal scroll on any viewport
- [ ] SVG icons have explicit width/height attributes
- [ ] Grid snapping optional toggle
- [ ] Export/import canvas state (JSON)

---

## Tech Stack Recommendations

### Core
- **HTML5** + **Tailwind CSS 3.4+**
- Vanilla JavaScript or lightweight framework

### Optional Libraries
- **SVG.js** or **D3.js** - Connection line rendering
- **PanZoom.js** - Canvas pan/zoom
- **interact.js** - Drag-drop interactions
- **Monaco Editor** - If adding JSON editor view

### Icons
- **Heroicons** (https://heroicons.com) - UI icons
- **Lucide** (https://lucide.dev) - Alternative icon set

---

## Summary

This design specification provides a complete, professional dark-mode interface for a node-based workflow editor. Key features:

1. **Clean Dark UI** - OLED-optimized colors for eye comfort
2. **Smooth Interactions** - 150-300ms transitions, bezier curves
3. **Accessibility First** - Keyboard nav, ARIA labels, focus states
4. **Performance** - Transform-based animations, viewport culling
5. **Responsive** - Mobile-friendly with touch optimization
6. **Developer-Focused** - JetBrains Mono for data, professional styling

**Next Steps:**
1. Implement HTML structure with Tailwind classes
2. Add drag-drop JavaScript logic
3. Implement SVG connection rendering
4. Add pan/zoom canvas controls
5. Build properties panel reactive updates
6. Test accessibility and responsive behavior

---

**Design Version:** 1.0
**Last Updated:** 2026-01-16
