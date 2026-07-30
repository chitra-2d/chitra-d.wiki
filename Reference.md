## Canvas
[size](#size) &nbsp;&nbsp;
[width](#width) &nbsp;&nbsp;
[height](#height) &nbsp;&nbsp;
[background](#background)
[newDrawing](#newDrawing) &nbsp;&nbsp;
[newPage](#newPage) &nbsp;&nbsp;

## Export
[saveAs](#saveAs) &nbsp;&nbsp;

## Units
[px](#px) &nbsp;&nbsp;
[pt](#pt) &nbsp;&nbsp;
[cm](#cm) &nbsp;&nbsp;
[inch](#inch) &nbsp;&nbsp;
[mm](#mm) &nbsp;&nbsp;
[degrees](#degrees) &nbsp;&nbsp;
[radians](#radians) &nbsp;&nbsp;

## Colors
[fill](#fill) &nbsp;&nbsp;
[stroke](#stroke) &nbsp;&nbsp;
[fillOpacity](#fillOpacity) &nbsp;&nbsp;
[strokeOpacity](#strokeOpacity) &nbsp;&nbsp;
[noFill](#noFill) &nbsp;&nbsp;
[noStroke](#noStroke) &nbsp;&nbsp;
[tint](#tint) &nbsp;&nbsp;
[background](#background) &nbsp;&nbsp;

## Primitives
[point](#point) &nbsp;&nbsp;
[line](#line) &nbsp;&nbsp;
[rect](#rect) &nbsp;&nbsp;
[square](#square) &nbsp;&nbsp;
[oval](#oval) &nbsp;&nbsp;
[circle](#circle) &nbsp;&nbsp;
[polygon](#polygon) &nbsp;&nbsp;
[triangle](#triangle) &nbsp;&nbsp;

## State
[saveState](#saveState) &nbsp;&nbsp;
[restoreState](#restoreState) &nbsp;&nbsp;
[savedState](#savedState) &nbsp;&nbsp;

## Drawing
[newPath](#newPath) &nbsp;&nbsp;
[curveTo](#curveTo) &nbsp;&nbsp;
[moveTo](#moveTo) &nbsp;&nbsp;
[lineTo](#lineTo) &nbsp;&nbsp;
[arcTo](#arcTo) &nbsp;&nbsp;
[drawPath](#drawPath) &nbsp;&nbsp;

## Text
[text](#text) &nbsp;&nbsp;
[textSize](#textSize) &nbsp;&nbsp;
[font](#font) &nbsp;&nbsp;

## Transform
[translate](#translate) &nbsp;&nbsp;
[rotate](#rotate) &nbsp;&nbsp;
[scale](#scale) &nbsp;&nbsp;

## Grid
[grid](#grid) &nbsp;&nbsp;
[gridCell](#gridCell) &nbsp;&nbsp;
[gridArea](#gridArea) &nbsp;&nbsp;
[nextGridCell](#nextGridCell) &nbsp;&nbsp;
[prevGridCell](#prevGridCell) &nbsp;&nbsp;

## Image
[image](#image) &nbsp;&nbsp;
[imageSize](#imageSize) &nbsp;&nbsp;
[imageWidth](#imageWidth) &nbsp;&nbsp;
[imageHeight](#imageHeight) &nbsp;&nbsp;
[background](#background) &nbsp;&nbsp;
[tint](#tint) &nbsp;&nbsp;
[noTint](#noTint) &nbsp;&nbsp;

### size

```
ctx.size(PAPER);
ctx.size(double width);
ctx.size(double width, double height);
Size ctx.size;
```

Set or get the size of the Paper.

Get the size of the Paper

```
auto s = ctx.size;
writefln("Width: %s  Height: %s", s.width, s.height);
```

Example:

```d
auto s = ctx.size;

// Draw a rectangle that fits half of the paper
//       X  Y  W            H
ctx.rect(0, 0, s.width / 2, s.height);

// Draw horizontal line
//       X1   Y1   X2             Y2
ctx.line(100, 100, s.width - 200, 100); 
```

Set the paper size while initializing the Chitra context. Alternatively, set the size dynamically.

```d
auto ctx = new Chitra; // Default paper size is 700x700
ctx.size(1600, 900);
```

A4 Paper

```d
auto ctx = new Chitra("a4");
// OR
auto ctx = new Chitra;
ctx.size("a4");
```

Example (Set the Paper size same as image size)

```
auto ctx = new Chitra;

auto img = ctx.imageSize("tiger.png");
ctx.size(img.width, img.height);
```
### width


```
ctx.width;
```

Returns width of the Paper.

Example:

```d
// Draw a rectangle that fits half of the paper
//       X  Y  W              H
ctx.rect(0, 0, ctx.width / 2, 200);

// Draw horizontal line
//       X1   Y1   X2               Y2
ctx.line(100, 100, ctx.width - 200, 100); 
```

### height


```
ctx.height;
```

Returns height of the Paper.

Example:

```d
// Draw a rectangle that fits half of the paper
//       X  Y  W    H
ctx.rect(0, 0, 400, ctx.height / 2);

// Draw vertical line
//       X1   Y1   X2   Y2
ctx.line(100, 100, 100, ctx.height - 200); 
```

### point

```
ctx.point(x, y);
```

Draw a point on the Paper. Default width of the point is `1pt`. Customize the width and color using `strokeWeight` and `stroke` commands.

Drawing a point is same as drawing a zero width line with `strokeCap` set to `ROUND`. `point(x, y)` is same as

```d
ctx.strokeCap(ROUND);
ctx.line(x, y, x, y); // zero width line
```

Example:

```d
ctx.strokeWeight(10);
ctx.stroke("red");
ctx.point(100, 100);
```

![Red Dot](images/point-red-dot.png)
