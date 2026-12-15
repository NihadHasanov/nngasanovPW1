//
//  SceneDelegate.swift
//  nngasanovPW1
//
//  Created by Nihad on 13.12.2026.
//

import UIKit

// Отвечает за создание окна и жизненный цикл сцены приложения
class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    // Окно, в котором отображается интерфейс приложения
    var window: UIWindow?

    // Вызывается при подключении сцены приложения
    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {

        // Проверяем, что сцена поддерживает отображение окна.
        // Если нет, выходим из метода
        guard let windowScene = (scene as? UIWindowScene) else { return }

        // Создаём окно приложения
        let window = UIWindow(windowScene: windowScene)

        // Устанавливаем WishMaker в качестве главного экрана
        window.rootViewController = WishMakerViewController()

        // Сохраняем созданное окно в свойстве класса
        self.window = window

        // Делаем окно главным и отображаем его на экране
        window.makeKeyAndVisible()
    }

    
    
    
    
    // Вызывается, когда система отключает сцену
    func sceneDidDisconnect(_ scene: UIScene) {
        // Called as the scene is being released by the system.
        // This occurs shortly after the scene enters the background, or when its session is discarded.
        // Release any resources associated with this scene that can be re-created the next time the scene connects.
        // The scene may re-connect later, as its session was not necessarily discarded (see `application:didDiscardSceneSessions` instead).
    }

    
    
    // Вызывается, когда сцена становится активной
    func sceneDidBecomeActive(_ scene: UIScene) {
        // Called when the scene has moved from an inactive state to an active state.
        // Use this method to restart any tasks that were paused (or not yet started) when the scene was inactive.
    }

    
    
    // Вызывается, когда сцена перестаёт быть активной (например при входящем звонке)
    func sceneWillResignActive(_ scene: UIScene) {
        // Called when the scene will move from an active state to an inactive state.
        // This may occur due to temporary interruptions (ex. an incoming phone call).
    }

    
    
    // Вызывается, когда сцена возвращается из фонового режима
    func sceneWillEnterForeground(_ scene: UIScene) {
        // Called as the scene transitions from the background to the foreground.
        // Use this method to undo the changes made on entering the background.
    }

    
    
    // Вызывается, когда сцена переходит в фоновый режим (например когда пользователь сворачивает приложение)
    func sceneDidEnterBackground(_ scene: UIScene) {
        // Called as the scene transitions from the foreground to the background.
        // Use this method to save data, release shared resources, and store enough scene-specific state information
        // to restore the scene back to its current state.
    }


}

