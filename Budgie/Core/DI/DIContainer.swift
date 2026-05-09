import SwiftUI

// MARK: - Container

/// Lightweight dependency injection container passed through the SwiftUI environment.
@Observable
@MainActor
final class DIContainer {

    // MARK: Registered services (lazy singletons)
    private var _financeService: (any FinanceServiceProtocol)?

    var financeService: any FinanceServiceProtocol {
        if let existing = _financeService { return existing }
        let service: any FinanceServiceProtocol
        if let data = OnboardingService.load() {
            service = UserFinanceService(data: data)
        } else {
            service = MockFinanceService()
        }
        _financeService = service
        return service
    }

    func resetFinanceService() {
        _financeService = nil
    }

    // MARK: Factory methods
    func makeHomeViewModel(coordinator: HomeCoordinatorProtocol? = nil) -> HomeViewModel {
        HomeViewModel(financeService: financeService, coordinator: coordinator)
    }

    func makeProfileViewModel() -> ProfileViewModel {
        ProfileViewModel(financeService: financeService)
    }

    func makeBillsViewModel() -> BillsViewModel {
        BillsViewModel(financeService: financeService)
    }

    func makeInsightViewModel() -> InsightViewModel {
        InsightViewModel(financeService: financeService)
    }

    func makeSettingsViewModel() -> SettingsViewModel {
        SettingsViewModel(financeService: financeService)
    }
}

// MARK: - Environment key

extension EnvironmentValues {
    @Entry var diContainer: DIContainer = DIContainer()
}
