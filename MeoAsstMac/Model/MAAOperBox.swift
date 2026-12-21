//
//  MAAOperBox.swift
//  MAA
//
//  Created by hguandl on 22/4/2023.
//

import JBird
import SwiftUI

@JSONRepresentable struct MAAOperBox: Hashable {
    let done: Bool
    let all_opers: [Oper]
    let own_opers: [OwnedOper]

    @JSONRepresentable struct Oper: Identifiable, Hashable {
        let id: String
        let own: Bool
        let name: String
        let rarity: Int
    }

    @JSONRepresentable struct OwnedOper: Identifiable, Hashable {
        let id: String
        let own: Bool
        let name: String
        let rarity: Int

        let elite: Int
        let level: Int
        let potential: Int
    }
}

extension MAAOperBox.OwnedOper: Comparable {
    static func < (lhs: MAAOperBox.OwnedOper, rhs: MAAOperBox.OwnedOper) -> Bool {
        for predicate in sortPredicates {
            switch (predicate(lhs, rhs), predicate(rhs, lhs)) {
            case (true, _):
                return true
            case (_, true):
                return false
            case (false, false):
                break
            }
        }
        return false
    }

    private static let sortPredicates: [@Sendable (Self, Self) -> Bool] = [
        { $0.elite > $1.elite },
        { $0.level > $1.level },
        { $0.rarity > $1.rarity },
        { $0.id < $1.id },
    ]
}

extension MAAOperBox.OwnedOper {
    @ViewBuilder var label: some View {
        HStack(spacing: 20) {
            Text(name)
            Text("精英\(elite) Lv\(level) 潜能\(potential)")
                .foregroundStyle(.secondary)
        }
    }
}

// MARK: - Export

extension MAAOperBox {
    /// 与 WPF「干员列表导出」单条记录字段一致。
    struct ExportItem: Codable, Hashable {
        let id: String
        let name: String
        let elite: Int
        let level: Int
        let own: Bool
        let potential: Int
        let rarity: Int
    }

    enum ExportFormat {
        case json
        case markdown
        case csv

        var fileExtension: String {
            switch self {
            case .json: "json"
            case .markdown: "md"
            case .csv: "csv"
            }
        }

        var defaultFileName: String {
            "Arknights_OperBox_Export.\(fileExtension)"
        }
    }

    /// 未实装/试用干员 charId，与 WPF `DataHelper._virtualOperators` 对齐（30 项），不进入导出。
    static let excludedOperIDs: Set<String> = [
        "char_504_rguard", "char_505_rcast", "char_506_rmedic", "char_507_rsnipe",
        "char_508_aguard", "char_509_acast", "char_510_amedic", "char_511_asnipe",
        "char_512_aprot", "char_513_apionr", "char_514_rdfend",
        "char_600_cpione", "char_601_cguard", "char_602_cdfend", "char_603_csnipe",
        "char_604_ccast", "char_605_cmedic", "char_606_csuppo", "char_607_cspec",
        "char_608_acpion", "char_609_acguad", "char_610_acfend", "char_611_acnipe",
        "char_612_accast", "char_613_acmedc", "char_614_acsupo", "char_615_acspec",
        "char_616_pithst", "char_617_sharp2", "char_618_acrbot",
    ]

    /// 以 `all_opers` 为全量（保持其顺序），按 `id` 合并 `own_opers` 的精英化/等级/潜能。
    /// 拥有判定按 id 精确匹配；同名的未拥有条目（升变形态）跳过，避免同一干员重复导出。
    /// 未拥有的干员按 `elite/level/potential = 0`、`own = false` 导出。
    var exportItems: [ExportItem] {
        guard !own_opers.isEmpty else { return [] }
        let ownByID = Dictionary(own_opers.map { ($0.id, $0) }, uniquingKeysWith: { first, _ in first })
        let ownedNames = Set(own_opers.map(\.name))
        return
            all_opers
            .filter { !Self.excludedOperIDs.contains($0.id) }
            .filter { oper in
                guard ownByID[oper.id] == nil else {
                    return true
                }
                return !ownedNames.contains(oper.name)
            }
            .map { oper in
                let owned = ownByID[oper.id]
                return ExportItem(
                    id: oper.id,
                    name: oper.name,
                    elite: owned?.elite ?? 0,
                    level: owned?.level ?? 0,
                    own: owned?.own ?? false,
                    potential: owned?.potential ?? 0,
                    rarity: oper.rarity)
            }
    }

    /// 导出文本内容（不含 BOM），剪贴板与文件正文共用。
    func exportContent(for format: ExportFormat) -> String? {
        switch format {
        case .json:
            return exportJSONContent
        case .markdown:
            return exportMarkdownContent
        case .csv:
            return exportCSVContent
        }
    }

    /// 导出文件数据：UTF-8 BOM + 正文，与 WPF `UTF8Encoding(true)` 一致。
    func exportData(for format: ExportFormat) -> Data? {
        guard let content = exportContent(for: format) else { return nil }
        var data = Data([0xEF, 0xBB, 0xBF])
        data.append(contentsOf: content.utf8)
        return data
    }

    private var exportJSONContent: String? {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .withoutEscapingSlashes]
        guard let data = try? encoder.encode(exportItems) else { return nil }
        return String(data: data, encoding: .utf8)
    }

    private var exportHeaders: [String] {
        [
            String(localized: "干员"),
            "ID",
            String(localized: "星级"),
            String(localized: "精英化等级"),
            String(localized: "等级"),
            String(localized: "是否拥有"),
            String(localized: "潜能"),
        ]
    }

    private func exportRow(for item: ExportItem) -> [String] {
        [
            item.name,
            item.id,
            String(item.rarity),
            String(item.elite),
            String(item.level),
            item.own ? String(localized: "是") : String(localized: "否"),
            String(item.potential),
        ]
    }

    private var exportMarkdownContent: String {
        let header = "| " + exportHeaders.joined(separator: " | ") + " |"
        let separator = "| " + exportHeaders.map { _ in ":--" }.joined(separator: " | ") + " |"
        let rows = exportItems.map { item in
            "| " + exportRow(for: item).joined(separator: " | ") + " |"
        }
        return ([header, separator] + rows).joined(separator: "\n")
    }

    private var exportCSVContent: String {
        let rows =
            [exportHeaders.map(csvEscape).joined(separator: ",")]
            + exportItems.map { item in
                exportRow(for: item).map(csvEscape).joined(separator: ",")
            }
        return rows.joined(separator: "\n")
    }

    private func csvEscape(_ value: String) -> String {
        guard value.contains(",") || value.contains("\"") || value.contains("\n") || value.contains("\r") else {
            return value
        }
        return "\"" + value.replacingOccurrences(of: "\"", with: "\"\"") + "\""
    }
}
