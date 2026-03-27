import SwiftUI
import UIKit

struct SwipeBackGestureModifier: ViewModifier {
    func body(content: Content) -> some View {
        content.background(SwipeBackEnabler())
    }
}

private struct SwipeBackEnabler: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UIViewController {
        Controller()
    }

    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {
        guard let navigationController = uiViewController.navigationController else {
            return
        }

        navigationController.interactivePopGestureRecognizer?.isEnabled = true
        navigationController.interactivePopGestureRecognizer?.delegate = nil
    }

    private final class Controller: UIViewController {}
}

extension View {
    func enableSwipeBackGesture() -> some View {
        modifier(SwipeBackGestureModifier())
    }
}
