# Node Flow Editor - Interactive Implementation

A fully functional web-based node editor with drag-drop, connections, and parameter editing.

## Features Implemented ✅

### Core Functionality
- ✅ **Drag & Drop** - Drag component files from sidebar to canvas
- ✅ **Node Creation** - Drop files anywhere on canvas to create nodes
- ✅ **Node Dragging** - Click and drag node headers to reposition
- ✅ **Node Selection** - Click nodes to select and edit properties
- ✅ **Connection Drawing** - Drag from output port to input port to connect
- ✅ **Connection Visualization** - Smooth bezier curves for connections
- ✅ **Parameter Editing** - Live parameter editing in right panel
- ✅ **Delete Nodes** - Delete button or Delete/Backspace key
- ✅ **Delete Connections** - Click connections to delete

### Canvas Controls
- ✅ **Pan Canvas** - Click and drag empty canvas area to pan
- ✅ **Zoom In/Out** - Mouse wheel or zoom buttons
- ✅ **Fit to Screen** - Reset zoom and pan to default
- ✅ **Zoom Level Display** - Shows current zoom percentage

### UI Features
- ✅ **Properties Panel** - Slides in when node selected
- ✅ **Parameter Types** - Support for float, int, boolean, string, dropdown
- ✅ **Search Files** - Filter component list in sidebar
- ✅ **Visual Feedback** - Hover states, port highlighting
- ✅ **Dark Theme** - Professional OLED dark mode

### Data Persistence
- ✅ **Auto-save** - Saves to localStorage on every change
- ✅ **Auto-load** - Loads saved state on page refresh
- ✅ **Export JSON** - Export full canvas to JSON file

### Keyboard Shortcuts
- ✅ `Delete` / `Backspace` - Delete selected node
- ✅ `Escape` - Close properties panel
- ✅ `Ctrl/Cmd + S` - Save canvas state

## How to Use

### 1. Open the Editor
```bash
open node-editor.html
```

Or open `node-editor.html` in your web browser.

### 2. Create Nodes
1. **Drag files** from the left sidebar onto the canvas
2. **Drop** anywhere on the canvas to create a node
3. **Repeat** to add more nodes

### 3. Connect Nodes
1. **Click and drag** from an output port (right side)
2. **Drag to** an input port (left side) of another node
3. **Release** to create the connection
4. Valid ports will highlight in green when hovering

### 4. Edit Parameters
1. **Click a node** to select it
2. **Properties panel** slides in from the right
3. **Edit parameters** in the panel
4. **Click "Save Changes"** to apply

### 5. Move Nodes
1. **Click and drag** the node header
2. Connections automatically update

### 6. Delete Elements
- **Delete Node**: Select node → Press Delete key OR click "Delete Node" button
- **Delete Connection**: Click on connection line → Confirm deletion

### 7. Canvas Navigation
- **Pan**: Click and drag on empty canvas
- **Zoom**: Mouse wheel OR use +/- buttons
- **Reset**: Click fit-to-screen button

### 8. Save & Export
- **Auto-save**: Automatically saves to browser localStorage
- **Manual Save**: Click "Save" button in navbar
- **Export**: Click "Export" to download JSON file

## Sample Components

The editor includes 5 pre-configured component types:

### 1. darts
- **Parameters**: x (float), y (float)
- **Use case**: Coordinate-based processing

### 2. linear_model
- **Parameters**: learning_rate, max_iterations, normalize, optimizer
- **Use case**: Machine learning model configuration

### 3. data_processor
- **Parameters**: batch_size, shuffle, num_workers
- **Use case**: Data pipeline configuration

### 4. evaluator
- **Parameters**: metric, threshold
- **Use case**: Model evaluation

### 5. neural_network
- **Parameters**: hidden_layers, activation, dropout
- **Use case**: Neural network architecture

## Parameter Types

The editor supports multiple parameter types:

### Float
- Decimal input with step control
- Example: `learning_rate: 0.01`

### Integer
- Whole number input
- Example: `max_iterations: 1000`

### Boolean
- Radio buttons (True/False)
- Example: `normalize: true`

### String (Dropdown)
- Select from predefined options
- Example: `optimizer: "adam"` (options: sgd, adam, rmsprop)

### String (Text)
- Free text input
- Example: Custom string values

## Data Format

### Node Structure
```json
{
  "id": 1,
  "name": "darts",
  "x": 200,
  "y": 180,
  "parameters": [
    {
      "name": "x",
      "datatype": "float",
      "defaultValue": 0.0,
      "value": 0.0,
      "description": "X coordinate"
    }
  ]
}
```

### Connection Structure
```json
{
  "id": 1,
  "from": 1,
  "to": 2
}
```

### Exported Canvas
```json
{
  "nodes": [...],
  "connections": [...]
}
```

## Customization

### Adding New Component Types

Edit the `componentTemplates` array in the JavaScript:

```javascript
const componentTemplates = [
  {
    name: "my_component",
    parameters: [
      {
        name: "param_name",
        datatype: "float",  // float, int, boolean, string
        defaultValue: 0.0,
        description: "Parameter description",
        options: ["opt1", "opt2"]  // Optional: for dropdown
      }
    ]
  }
];
```

### Parameter Datatypes

- `float` - Decimal numbers
- `int` - Whole numbers
- `boolean` - True/False
- `string` - Text (add `options` array for dropdown)

### Styling

All colors are defined in Tailwind classes. Key colors:

```css
--bg-primary: #000000      /* Deep black */
--bg-secondary: #121212    /* Panels */
--accent-blue: #3B82F6     /* Interactive elements */
--text-primary: #F1F5F9    /* Primary text */
```

## Browser Compatibility

Tested on:
- ✅ Chrome 90+
- ✅ Firefox 88+
- ✅ Safari 14+
- ✅ Edge 90+

## Performance

- **Optimized rendering** - Only updates changed elements
- **Smooth animations** - 150-300ms transitions
- **Efficient connections** - Single SVG layer
- **LocalStorage** - Fast save/load

## Tips & Tricks

1. **Quick Pan**: Click and drag on empty canvas areas
2. **Precise Zoom**: Use zoom buttons for 10% increments
3. **Fast Delete**: Select node and press Delete key
4. **Visual Check**: Connections turn blue when hovering
5. **Parameter Preview**: Node shows parameter count in header
6. **Search**: Use search box to filter large component lists
7. **Export Workflow**: Export button downloads JSON for backup

## Keyboard Reference

| Key | Action |
|-----|--------|
| `Delete` / `Backspace` | Delete selected node |
| `Escape` | Close properties panel |
| `Ctrl/Cmd + S` | Save canvas |
| `Mouse Wheel` | Zoom in/out |
| `Click + Drag` | Pan canvas or move node |

## Known Limitations

1. **No multi-select** - Can only select one node at a time
2. **No undo/redo** - Buttons present but not implemented
3. **Simple validation** - No type checking on connections
4. **No grid snapping** - Free positioning only
5. **No zoom to node** - Manual navigation only

## Future Enhancements

Potential additions:
- [ ] Undo/redo functionality
- [ ] Multi-node selection
- [ ] Connection type validation
- [ ] Grid snapping toggle
- [ ] Minimap for large canvases
- [ ] Node grouping
- [ ] Copy/paste nodes
- [ ] Import JSON files
- [ ] Export to image
- [ ] Touch gestures for mobile

## Troubleshooting

### Nodes not appearing
- Check browser console for errors
- Ensure JavaScript is enabled
- Clear localStorage: `localStorage.clear()`

### Connections not rendering
- Refresh the page
- Check if nodes exist
- Ensure SVG layer is visible

### Properties panel stuck
- Press Escape key
- Reload the page

### Canvas won't pan/zoom
- Check if browser supports transform
- Disable browser extensions that modify page

## License

Free to use and modify for any purpose.

---

**Version**: 1.0
**Last Updated**: 2026-01-16
**Author**: Node Flow Editor
