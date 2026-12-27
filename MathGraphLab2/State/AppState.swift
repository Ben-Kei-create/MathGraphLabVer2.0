//
//  AppState.swift
//  MathGraph Lab
//

import SwiftUI
import Combine
import PencilKit

enum AppLinks {
    static let marketing = URL(string: "https://www.givetex.org/apps/mathgraphlab/")!
    static let support = URL(string: "https://www.givetex.org/apps/mathgraphlab/support/")!
    static let privacy = URL(string: "https://www.givetex.org/apps/mathgraphlab/privacy/")!
}

// MARK: - App State
final class AppState: ObservableObject {
    static let maxMarkedPoints: Int = 4
    static let minZoomScale: CGFloat = 0.5
    static let maxZoomScale: CGFloat = 5.0
    
    // MARK: - Enums (クラス内で定義して管理を楽にする)
    
    enum AppTheme: String, CaseIterable, Identifiable {
        case light = "ライト"
        case dark = "ダーク"
        case blackboard = "黒板"
        var id: String { self.rawValue }
    }

    enum InputMode: String, CaseIterable, Identifiable {
        case decimal = "小数"
        case fraction = "分数"
        var id: String { self.rawValue }
    }

    // MARK: - User Settings (プロパティラッパーは必ずクラス内で定義)
    
    @AppStorage("appTheme") var appTheme: AppTheme = .light
    @AppStorage("isGridSnapEnabled") var isGridSnapEnabled: Bool = true
    @AppStorage("isHapticsEnabled") var isHapticsEnabled: Bool = true
    @AppStorage("isProEnabled") var isProEnabled: Bool = false
    @AppStorage("isAdRemoved") var isAdRemoved: Bool = false
    
    // MARK: - Core Parameters
    
    @Published var parabola = Parabola()
    @Published var line = Line()
    @Published var showParabolaGraph: Bool = true
    @Published var showLinearGraph: Bool = true
    @Published var showAdvancedParabola: Bool = false
    @Published var coefficientInputMode: InputMode = .decimal
    
    // 式ラベルの移動量
    @Published var parabolaLabelOffset: CGSize = .zero
    @Published var lineLabelOffset: CGSize = .zero
    
    @Published var previousParabola: Parabola?
    @Published var previousLine: Line?
    @Published var intersectionPoints: [IntersectionPoint] = []
    
    // UI State
    @Published var isAreaModeEnabled: Bool = false
    @Published var isAreaFromOrigin: Bool = false
    @Published var showIntersectionHighlights: Bool = true
    @Published var isGeometryModeEnabled: Bool = false
    @Published var geometryElements: [GeometryElement] = []
    @Published var markedPoints: [MarkedPoint] = []
    @Published var zoomScale: CGFloat = 1.0 {
        didSet {
            if !zoomScale.isFinite {
                zoomScale = 1.0
            } else {
                let clamped = min(max(zoomScale, Self.minZoomScale), Self.maxZoomScale)
                if clamped != zoomScale {
                    zoomScale = clamped
                }
            }
        }
    }
    @Published var panOffset: CGSize = .zero {
        didSet {
            if !panOffset.width.isFinite || !panOffset.height.isFinite {
                panOffset = .zero
            }
        }
    }
    @Published var showDistances: Bool = false
    @Published var isLineFromPoints: Bool = false
    @Published var movingPointT: Double = 0.0
    @Published var isMotionModeActive: Bool = false
    @Published var isLocusModeActive: Bool = false
    @Published var locusPointA: CGPoint = CGPoint(x: 2.0, y: 0.0)
    @Published var isDrawingMode: Bool = false
    var canvasView = PKCanvasView()
    
    private var cancellables = Set<AnyCancellable>()
    private var pointLabelIndex: Int = 0

    // MARK: - Initialization
    
    init() {
        // AppStorageを使っているので、initでの手動読み込みやUserDefaultsの監視は不要になりました。
        // これでコードがさらにシンプルになります。
    }
    
    // --- 以下、計算プロパティやメソッド ---

    var pointDistances: [(MarkedPoint, MarkedPoint, Double)] {
        var result: [(MarkedPoint, MarkedPoint, Double)] = []
        guard markedPoints.count >= 2 else { return result }
        for i in 0..<markedPoints.count - 1 {
            let pA = markedPoints[i]
            let pB = markedPoints[i + 1]
            let dx = pB.x - pA.x
            let dy = pB.y - pA.y
            let distance = sqrt(dx * dx + dy * dy)
            result.append((pA, pB, distance))
        }
        return result
    }

    func updateParabolaA(_ value: Double, snap: Bool = false) {
        var newValue = max(-5.0, min(5.0, value))
        if snap { newValue = round(newValue) }
        parabola.a = newValue
    }
    
    func updateParabolaP(_ value: Double, snap: Bool = false) {
        var newValue = max(-5.0, min(5.0, value))
        if snap { newValue = round(newValue) }
        parabola.p = newValue
    }
    
    func updateParabolaQ(_ value: Double, snap: Bool = false) {
        var newValue = max(-5.0, min(5.0, value))
        if snap { newValue = round(newValue) }
        parabola.q = newValue
    }
    
    func updateLineM(_ value: Double) {
        line.m = max(-5.0, min(5.0, value))
    }
    
    func updateLineN(_ value: Double) {
        line.n = max(-10.0, min(10.0, value))
    }

    func updateLocusPointAX(_ value: Double, snap: Bool = false) {
        var newValue = max(-5.0, min(5.0, value))
        if snap { newValue = round(newValue) }
        locusPointA = CGPoint(x: newValue, y: locusPointA.y)
    }

    func updateLocusPointAY(_ value: Double, snap: Bool = false) {
        var newValue = max(-5.0, min(5.0, value))
        if snap { newValue = round(newValue) }
        locusPointA = CGPoint(x: locusPointA.x, y: newValue)
    }
    
    func addMarkedPoint(x: Double, y: Double) {
        guard markedPoints.count < Self.maxMarkedPoints else { return }
        let labels = ["A", "B", "C", "D"]
        markedPoints.append(MarkedPoint(label: labels[markedPoints.count], x: x, y: y))
    }
    
    func removeMarkedPoint(at index: Int) {
        guard markedPoints.indices.contains(index) else { return }
        markedPoints.remove(at: index)
        relabelPoints()
    }
    
    private func relabelPoints() {
        let labels = ["A", "B", "C", "D"]
        for i in 0..<markedPoints.count {
            markedPoints[i].label = labels[i]
        }
    }
    
    func clearMarkedPoints() {
        markedPoints.removeAll()
    }
    
    func clearGeometry() {
        geometryElements.removeAll()
    }
    
    func resetZoomAndPan() {
        zoomScale = 1.0
        panOffset = .zero
    }
    
    func createLineFromPoints() {
        guard markedPoints.count >= 2 else { return }
        let p1 = markedPoints[0], p2 = markedPoints[1]
        guard abs(p2.x - p1.x) > 1e-10 else { return }
        let m = (p2.y - p1.y) / (p2.x - p1.x)
        guard m.isFinite else { return }
        let n = p1.y - m * p1.x
        updateLineM(m)
        updateLineN(n)
        isLineFromPoints = true
    }
    
    func resetLabelPositions() {
        parabolaLabelOffset = .zero
        lineLabelOffset = .zero
        if isHapticsEnabled { UIImpactFeedbackGenerator(style: .medium).impactOccurred() }
    }
    
    func reset() {
        parabola = Parabola()
        line = Line()
        isAreaModeEnabled = false
        isAreaFromOrigin = false
        showIntersectionHighlights = true
        isGeometryModeEnabled = false
        movingPointT = 0.0
        isMotionModeActive = false
        isLocusModeActive = false
        locusPointA = CGPoint(x: 2.0, y: 0.0)
        isDrawingMode = false
        canvasView.drawing = PKDrawing()
        clearMarkedPoints()
        resetZoomAndPan()
        showAdvancedParabola = false
        resetLabelPositions()
    }
}
