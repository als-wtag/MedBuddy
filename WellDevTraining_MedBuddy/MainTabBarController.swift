import UIKit

class MainTabBarController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()
        setupTabs()
    }
    
    private func setupTabs() {
        let appearance = UITabBarAppearance()
        appearance.configureWithDefaultBackground()
        appearance.backgroundEffect = UIBlurEffect(style: .systemThinMaterial)
        appearance.backgroundColor = UIColor.systemBackground.withAlphaComponent(Constants.Opacity.op20)
        tabBar.standardAppearance = appearance
        tabBar.scrollEdgeAppearance = appearance
        tabBar.isTranslucent = true

        let dashboardViewController = DashboardViewController()
        let medicinesViewController = MedicinesViewController()
        let medicationPlansViewController = MedicationPlansViewController()
        let calendarViewController = CalendarViewController()
        let profileViewController = ProfileViewController()
        
        let dashboardNav = UINavigationController(rootViewController: dashboardViewController)
        dashboardNav.tabBarItem = UITabBarItem(
            title: String(localized: "Home"),
            image: UIImage(systemName: "house"),
            selectedImage: UIImage(systemName: "house.fill")
        )
        
        let medicinesNav = UINavigationController(rootViewController: medicinesViewController)
        medicinesNav.tabBarItem = UITabBarItem(
            title: String(localized:  "Medicines"),
            image: UIImage(systemName: "pills"),
            selectedImage: UIImage(systemName: "pills.fill")
        )
        
        let calendarNav = UINavigationController(rootViewController: calendarViewController)
        calendarNav.tabBarItem = UITabBarItem(
            title: String(localized: "Calendar"),
            image: UIImage(systemName: "calendar"),
            selectedImage: UIImage(systemName: "calendar")
        )
        
        let medicationPlansNav = UINavigationController(rootViewController: medicationPlansViewController)
        medicationPlansNav.tabBarItem = UITabBarItem(
            title: String(localized: "Plans"),
            image: UIImage(systemName: "checklist"),
            selectedImage: UIImage(systemName: "checklist")
        )
        
        let profileNav = UINavigationController(rootViewController: profileViewController)
        profileNav.tabBarItem = UITabBarItem(
            title: String(localized: "Profile"),
            image: UIImage(systemName: "person"),
            selectedImage: UIImage(systemName: "person.fill")
        )
        setViewControllers([dashboardNav, medicinesNav, medicationPlansNav, calendarNav, profileNav], animated: true)
    }
}
