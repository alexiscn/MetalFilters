//
//  SceneDelegate.swift
//  MetalFilters
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        // The window and its root view controller are created from the
        // Main storyboard declared in the scene manifest (Info.plist).
        guard let _ = (scene as? UIWindowScene) else { return }
    }
}
