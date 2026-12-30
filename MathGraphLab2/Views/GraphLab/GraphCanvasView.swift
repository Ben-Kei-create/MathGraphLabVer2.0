//
//  GraphCanvasView.swift
//  MathGraph Lab
//
//  Layer 1: Graph rendering
//  Fixed: Axis labels and scope error
//

import SwiftUI

struct GraphCanvasView: View {
    
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        GeometryReader { geometry in
            Canvas { context, size in
                guard size.width > 0, size.height > 0 else { return }
                let system = CoordinateSystem(
                    size: size,
                    zoomScale: appState.zoomScale,
                    panOffset: appState.panOffset
                )
                
                // 1. 軸と数字の描画（整理したメソッドを呼び出す）
                drawAxes(context: context, system: system, size: size)
                
                // 2. グラフの色と太さを決定
                let parabolaColor = getParabolaColor()
                let lineColor = getLineColor()
                let lineWidth: CGFloat = appState.appTheme == .blackboard ? 3.5 : 3.0
                
                // 3. 放物線の描画
                if appState.showParabolaGraph {
                    drawParabola(context: context, system: system, parabola: appState.parabola, color: parabolaColor, style: StrokeStyle(lineWidth: lineWidth))
                }
                
                // 4. 直線の描画
                if appState.showLinearGraph {
                    drawLine(context: context, system: system, line: appState.line, color: lineColor, style: StrokeStyle(lineWidth: lineWidth))
                }
            }
        }
        .drawingGroup()
    }
    
    // MARK: - Drawing Logic (bodyの外側に配置)
    
    private func drawAxes(context: GraphicsContext, system: CoordinateSystem, size: CGSize) {
        let center = system.screenPosition(mathX: 0, mathY: 0)
        guard center.x.isFinite, center.y.isFinite else { return }
        
        // 背景テーマに合わせた色（黒板なら白、ライトなら黒）
        let axisColor: Color = (appState.appTheme == .light) ? .black : .white
        
        // 軸線の描画
        let xAxisPath = Path { p in
            p.move(to: CGPoint(x: 0, y: center.y))
            p.addLine(to: CGPoint(x: size.width, y: center.y))
        }
        context.stroke(xAxisPath, with: .color(axisColor), lineWidth: 2)
        
        let yAxisPath = Path { p in
            p.move(to: CGPoint(x: center.x, y: 0))
            p.addLine(to: CGPoint(x: center.x, y: size.height))
        }
        context.stroke(yAxisPath, with: .color(axisColor), lineWidth: 2)
        
        // 現在の表示範囲
        let topLeft = system.mathPosition(from: CGPoint(x: 0, y: 0))
        let bottomRight = system.mathPosition(from: CGPoint(x: size.width, y: size.height))

        // --- X軸: 目盛りと数字を一箇所で描画 ---
        if let xTicks = system.integerTickRange(minValue: topLeft.x, maxValue: bottomRight.x) {
            for i in xTicks {
                if i == 0 { continue }
                let pos = system.screenPosition(mathX: Double(i), mathY: 0)
                guard system.isFiniteScreenPoint(pos) else { continue }
                
                let tickPath = Path { p in
                    p.move(to: CGPoint(x: pos.x, y: center.y - 5))
                    p.addLine(to: CGPoint(x: pos.x, y: center.y + 5))
                }
                context.stroke(tickPath, with: .color(axisColor), lineWidth: 1)
                
                let text = Text("\(i)").font(.system(size: 10)).foregroundColor(axisColor)
                context.draw(text, at: CGPoint(x: pos.x, y: center.y + 15))
            }
        }
        
        // --- Y軸: 目盛りと数字を一箇所（軸の左側）で描画 ---
        if let yTicks = system.integerTickRange(minValue: bottomRight.y, maxValue: topLeft.y) {
            for i in yTicks {
                if i == 0 { continue }
                let pos = system.screenPosition(mathX: 0, mathY: Double(i))
                guard system.isFiniteScreenPoint(pos) else { continue }
                
                let tickPath = Path { p in
                    p.move(to: CGPoint(x: center.x - 5, y: pos.y))
                    p.addLine(to: CGPoint(x: center.x + 5, y: pos.y))
                }
                context.stroke(tickPath, with: .color(axisColor), lineWidth: 1)
                
                // 数字を軸のすぐ左側に配置
                let text = Text("\(i)").font(.system(size: 10)).foregroundColor(axisColor)
                context.draw(text, at: CGPoint(x: center.x - 15, y: pos.y))
            }
        }
        
        // 原点 0
        context.draw(Text("0").font(.system(size: 10)).foregroundColor(axisColor),
                     at: CGPoint(x: center.x - 10, y: center.y + 10))
        
        // ラベル
        context.draw(Text("x").font(.system(size: 14, weight: .bold)).foregroundColor(axisColor),
                     at: CGPoint(x: size.width - 15, y: center.y + 15))
        context.draw(Text("y").font(.system(size: 14, weight: .bold)).foregroundColor(axisColor),
                     at: CGPoint(x: center.x + 15, y: 15))
    }
    
    private func drawParabola(context: GraphicsContext, system: CoordinateSystem, parabola: Parabola, color: Color, style: StrokeStyle) {
        var path = Path()
        let zoom = (system.zoomScale.isFinite && system.zoomScale > 0) ? system.zoomScale : 1.0
        let step = max(1.0, 2.0 / zoom)
        let width = system.size.width
        var firstPoint = true
        guard width.isFinite, width > 0, step.isFinite, step > 0 else { return }
        
        for screenX in stride(from: 0, to: width, by: step) {
            let mathPos = system.mathPosition(from: CGPoint(x: screenX, y: 0))
            guard mathPos.x.isFinite else { continue }
            let mathY = parabola.evaluate(at: mathPos.x)
            guard mathY.isFinite else {
                firstPoint = true
                continue
            }
            let screenPos = system.screenPosition(mathX: mathPos.x, mathY: mathY)
            guard system.isFiniteScreenPoint(screenPos) else {
                firstPoint = true
                continue
            }
            
            if screenPos.y > -1000 && screenPos.y < system.size.height + 1000 {
                if firstPoint {
                    path.move(to: screenPos)
                    firstPoint = false
                } else {
                    path.addLine(to: screenPos)
                }
            } else {
                firstPoint = true
            }
        }
        context.stroke(path, with: .color(color), style: style)
    }
    
    private func drawLine(context: GraphicsContext, system: CoordinateSystem, line: Line, color: Color, style: StrokeStyle) {
        let topLeft = system.mathPosition(from: CGPoint(x: 0, y: 0))
        let bottomRight = system.mathPosition(from: CGPoint(x: system.size.width, y: system.size.height))
        
        let startX = topLeft.x
        let endX = bottomRight.x
        let startY = line.m * startX + line.n
        let endY = line.m * endX + line.n
        
        let p1 = system.screenPosition(mathX: startX, mathY: startY)
        let p2 = system.screenPosition(mathX: endX, mathY: endY)
        guard system.isFiniteScreenPoint(p1), system.isFiniteScreenPoint(p2) else { return }
        
        let path = Path { p in
            p.move(to: p1)
            p.addLine(to: p2)
        }
        context.stroke(path, with: .color(color), style: style)
    }
    
    private func getParabolaColor() -> Color {
        switch appState.appTheme {
        case .light: return .blue
        case .dark: return Color(red: 0.4, green: 0.7, blue: 1.0)
        case .blackboard: return Color(red: 0.5, green: 0.9, blue: 0.5)
        }
    }
    
    private func getLineColor() -> Color {
        switch appState.appTheme {
        case .light: return .red
        case .dark: return Color(red: 1.0, green: 0.5, blue: 0.5)
        case .blackboard: return Color(red: 1.0, green: 0.9, blue: 0.5)
        }
    }
}
