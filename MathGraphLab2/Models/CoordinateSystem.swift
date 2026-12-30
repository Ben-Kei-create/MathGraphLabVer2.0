//
//  CoordinateSystem.swift
//  MathGraph Lab
//
//  Shared coordinate conversion logic
//  Ensures consistent mapping between mathematical and screen coordinates across all layers
//

import Foundation
import CoreGraphics

// MARK: - Coordinate System
/// Shared coordinate conversion utilities
/// IDD Specification: Center of screen is (0, 0) in math coordinates
struct CoordinateSystem {
    let size: CGSize
    let zoomScale: CGFloat
    let panOffset: CGSize
    
    // Scale factor with zoom. Zero-size layouts and non-finite zoom fall back to a safe value.
    var scale: CGFloat {
        let minSide = min(size.width, size.height)
        let safeZoom = (zoomScale.isFinite && zoomScale > 0) ? zoomScale : 1.0
        let raw = (minSide / 12.0) * safeZoom
        if !raw.isFinite || raw < 0.0001 {
            return 1.0
        }
        return raw
    }

    var hasValidSize: Bool {
        size.width.isFinite && size.height.isFinite && size.width > 0 && size.height > 0
    }
    
    var centerX: CGFloat {
        return size.width / 2.0 + panOffset.width
    }
    
    var centerY: CGFloat {
        return size.height / 2.0 + panOffset.height
    }
    
    // 初期化時にズームとパンをデフォルト値で受け取る
    init(size: CGSize, zoomScale: CGFloat = 1.0, panOffset: CGSize = .zero) {
        self.size = size
        self.zoomScale = zoomScale
        self.panOffset = panOffset
    }
    

    
    // MARK: - Coordinate Conversion
    
    /// Convert mathematical coordinates to screen coordinates
    /// - Parameters:
    ///   - mathX: X-coordinate in mathematical space
    ///   - mathY: Y-coordinate in mathematical space
    /// - Returns: Screen position as CGPoint
    func screenPosition(mathX: Double, mathY: Double) -> CGPoint {
        let screenX = centerX + mathX * scale
        let screenY = centerY - mathY * scale  // Invert Y-axis
        return CGPoint(x: screenX, y: screenY)
    }

    func isFiniteScreenPoint(_ point: CGPoint) -> Bool {
        point.x.isFinite && point.y.isFinite
    }
    
    /// Convert screen coordinates to mathematical coordinates
    /// - Parameters:
    ///   - screenX: X-coordinate in screen space
    ///   - screenY: Y-coordinate in screen space
    /// - Returns: Mathematical position as tuple (x, y)
    func mathPosition(screenX: Double, screenY: Double) -> (x: Double, y: Double) {
        let mathX = (screenX - centerX) / scale
        let mathY = (centerY - screenY) / scale  // Invert Y-axis
        return (mathX, mathY)
    }

    /// Integer tick range that stays finite even when the canvas size is still zero.
    func integerTickRange(minValue: Double, maxValue: Double, limit: Int = 400) -> ClosedRange<Int>? {
        guard minValue.isFinite, maxValue.isFinite else { return nil }
        let lower = min(minValue, maxValue)
        let upper = max(minValue, maxValue)
        var start = Int(floor(lower))
        var end = Int(ceil(upper))
        if start > end { swap(&start, &end) }
        if end - start > limit {
            let mid = (start + end) / 2
            start = mid - limit / 2
            end = start + limit
        }
        return start...end
    }
    
    /// Convert CGPoint to mathematical coordinates
    func mathPosition(from point: CGPoint) -> (x: Double, y: Double) {
        return mathPosition(screenX: point.x, screenY: point.y)
    }
    
    /// Get visible mathematical bounds for current canvas
    func mathBounds() -> (minX: Double, maxX: Double, minY: Double, maxY: Double) {
        let rangeX = size.width / scale / 2.0
        let rangeY = size.height / scale / 2.0
        
        return (
            minX: -rangeX,
            maxX: rangeX,
            minY: -rangeY,
            maxY: rangeY
        )
    }
    
    /// Check if a mathematical point is within visible bounds
    func isVisible(mathX: Double, mathY: Double, margin: Double = 2.0) -> Bool {
        let bounds = mathBounds()
        return mathX >= bounds.minX - margin &&
               mathX <= bounds.maxX + margin &&
               mathY >= bounds.minY - margin &&
               mathY <= bounds.maxY + margin
    }
}
