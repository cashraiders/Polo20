import Combine
import Foundation
import StoreKit
import SwiftUI
import UserNotifications

struct DraftGatePrefsRegistry {
    static let shared = DraftGatePrefsRegistry()

    @AppStorage("APP_STRUCT_TEXT") var text = ""
    @AppStorage("FIRST_LAUNCH") var isFirstLaunch = true
}

final class DraftGateStoreScoreBroker: ObservableObject {
    static let shared = DraftGateStoreScoreBroker()
    @AppStorage("APP_LAUNCH_COUNT") private var appLaunchCount = 0
    @AppStorage("LAST_RATING_REQUEST") private var lastRatingRequest = Date.distantPast.timeIntervalSince1970
    @AppStorage("RATING_REQUEST_COUNT") private var ratingRequestCount = 0

    private var ratingEnabled = true
    private var minLaunchesBeforeRating = 2
    private var minDaysBetweenRequests = 1.0
    private let maxRatingRequests = 5
    private var hasShowedRating = false

    private init() {}

    func draftGateApplyRemotePolicy(enabled: Bool, minLaunches: Int, minDays: Double) {
        ratingEnabled = enabled
        minLaunchesBeforeRating = max(1, minLaunches)
        minDaysBetweenRequests = max(0, minDays)
    }

    func draftGateIncrementInAppReviewAppLaunchCount() {
        appLaunchCount += 1
    }

    func draftGateCanPresentInAppRatingRequest() -> Bool {
        guard ratingEnabled else { return false }
        let daysSinceLastRequest = Date().timeIntervalSince1970 - lastRatingRequest
        return appLaunchCount >= minLaunchesBeforeRating &&
            (daysSinceLastRequest / 86400) >= minDaysBetweenRequests &&
            ratingRequestCount < maxRatingRequests &&
            !hasShowedRating
    }

    func draftGatePresentInAppStoreReviewIfPossible() {
        guard let scene = UIApplication.shared.connectedScenes.first(where: {
            $0.activationState == .foregroundActive || $0.activationState == .foregroundInactive
        }) as? UIWindowScene else { return }

        SKStoreReviewController.requestReview(in: scene)
        lastRatingRequest = Date().timeIntervalSince1970
        ratingRequestCount += 1
    }

    func draftGateRequestInAppReviewAfterEligibilityDelay() {
        guard draftGateCanPresentInAppRatingRequest() else { return }
        hasShowedRating = true

        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [weak self] in
            self?.draftGatePresentInAppStoreReviewIfPossible()
        }
    }
}

class DraftGatePairedBellRouter {
    typealias DraftGatePairedBellTiming = (first: (hour: Int, minute: Int), second: (hour: Int, minute: Int))

    static let shared = DraftGatePairedBellRouter()

    private init() {}

    private let notificationCenter = UNUserNotificationCenter.current()

    private func draftGateEnqueueNotificationRequest(_ request: UNNotificationRequest) {
        notificationCenter.add(request) { error in
            if let error = error {
                debugPrint("Failed to add notification: \(error.localizedDescription)")
            }
        }
    }

    func draftGateScheduleDailyPairedRecurringNotifications(
        title: String,
        body: String,
        identifierPrefix: String,
        startFromDays: Int = 1,
        time: DraftGatePairedBellTiming? = nil
    ) {
        draftGateRemovePendingNotificationsWithPrefix(identifierPrefix)

        let (firstTime, secondTime): DraftGatePairedBellTiming = time ?? draftGateRandomPairedNotificationSchedule()

        guard let startDate = Calendar.current.date(byAdding: .day, value: startFromDays, to: Date()) else {
            return
        }

        var firstDateComponents = Calendar.current.dateComponents([.year, .month, .day], from: startDate)
        firstDateComponents.hour = firstTime.hour
        firstDateComponents.minute = firstTime.minute

        let firstContent = draftGateMakeMutableNotificationContent(title: title, body: body)
        draftGateEnqueueNotificationRequest(
            UNNotificationRequest(
                identifier: "\(identifierPrefix)_first",
                content: firstContent,
                trigger: UNCalendarNotificationTrigger(dateMatching: firstDateComponents, repeats: true)
            )
        )

        var secondDateComponents = Calendar.current.dateComponents([.year, .month, .day], from: startDate)
        secondDateComponents.hour = secondTime.hour
        secondDateComponents.minute = secondTime.minute

        let secondContent = draftGateMakeMutableNotificationContent(title: title, body: body)
        draftGateEnqueueNotificationRequest(
            UNNotificationRequest(
                identifier: "\(identifierPrefix)_second",
                content: secondContent,
                trigger: UNCalendarNotificationTrigger(dateMatching: secondDateComponents, repeats: true)
            )
        )
    }

    private func draftGateMakeMutableNotificationContent(title: String, body: String) -> UNMutableNotificationContent {
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default
        return content
    }

    private func draftGateRandomPairedNotificationSchedule(minIntervalHours: Int = 4) -> DraftGatePairedBellTiming {
        let firstHour = Int.random(in: 10..<(22 - minIntervalHours))
        let secondHour = Int.random(in: (firstHour + minIntervalHours)..<22)
        return ((firstHour, Int.random(in: 0..<60)), (secondHour, Int.random(in: 0..<60)))
    }

    private func draftGateRemovePendingNotificationsWithPrefix(_ prefix: String) {
        notificationCenter.getPendingNotificationRequests { requests in
            let idsToRemove = requests
                .filter { $0.identifier.hasPrefix(prefix) }
                .map(\.identifier)
            self.notificationCenter.removePendingNotificationRequests(withIdentifiers: idsToRemove)
        }
    }
}
