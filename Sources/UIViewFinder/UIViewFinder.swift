import SwiftUI

public extension View {
    
    func findUIView<T: UIView>(_ type: T.Type, handler: @escaping (T) -> ()) -> some View {
        return background(_UIViewFinder(find: type, handler: handler))
    }
    
}

private struct _UIViewFinder<T: UIView>: UIViewRepresentable {
    
    let handler: (T) -> ()
    
    init(find type: T.Type, handler: @escaping (T) -> ()) {
        self.handler = handler
    }
    
    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        view.isUserInteractionEnabled = false
        view.isHidden = true
        return view
    }
    
    func updateUIView(_ uiView: UIView, context: Context) {
        DispatchQueue.main.async {
            guard let target = findTargetView(startingFrom: uiView) else { return }
            handler(target)
        }
    }
    
    private func findTargetView(startingFrom source: UIView) -> T? {
        var currentParent = source.superview
        let sourceFrame = source.convert(source.bounds, to: nil)
        while let parent = currentParent {
            if let found = findDownwards(from: parent, skipping: source, sourceFrame: sourceFrame) {
                return found
            }
            currentParent = parent.superview
        }
        
        return nil
    }
    
    private func findDownwards(from root: UIView, skipping source: UIView, sourceFrame: CGRect) -> T? {
        if let target = root as? T {
            let frame = target.convert(target.bounds, to: nil)
            if frame.intersects(sourceFrame) {
                return target
            }
        }
        
        for subview in root.subviews {
            if subview === source { continue }
            
            if let target = subview as? T {
                return target
            }
            
            if let found = findDownwards(from: subview, skipping: source, sourceFrame: sourceFrame) {
                return found
            }
        }
        
        return nil
    }
    
}
