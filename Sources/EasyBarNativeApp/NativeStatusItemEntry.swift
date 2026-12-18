import AppKit
import SwiftUI

/// AppKit objects owned by one EasyBar Native widget surface.
@MainActor
final class NativeStatusItemEntry {
  /// System status item allocated for the widget surface.
  let statusItem: NSStatusItem

  /// SwiftUI host embedded in the status item's button.
  let hostingView: NSHostingView<AnyView>

  /// Couples one system status item with the SwiftUI view hosted inside its button.
  init(statusItem: NSStatusItem, hostingView: NSHostingView<AnyView>) {
    self.statusItem = statusItem
    self.hostingView = hostingView
  }

  /// Measures the current SwiftUI content including the button's horizontal insets.
  func updateLength() {
    hostingView.invalidateIntrinsicContentSize()
    hostingView.needsLayout = true
    hostingView.layoutSubtreeIfNeeded()

    let minimumWidth = max(18, NSStatusBar.system.thickness)
    statusItem.length = max(minimumWidth, ceil(hostingView.fittingSize.width) + 4)
  }
}
