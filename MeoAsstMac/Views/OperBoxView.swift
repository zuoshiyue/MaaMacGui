//
//  OperBoxView.swift
//  MAA
//
//  Created by hguandl on 22/4/2023.
//

import AppKit
import SwiftUI
import UniformTypeIdentifiers

struct OperBoxView: View {
    @Environment(NewViewModel.self) private var viewModel

    @State private var copyState: Bool?
    @State private var exportState: Bool?

    var body: some View {
        VStack(spacing: 20) {
            Text("特别关注会影响干员识别准确率，如有特别关注干员识别错误请自行判断。").font(.headline)
            List {
                Section {
                    ForEach(ownedOpers, id: \.id) { oper in
                        oper.label
                    }
                } header: {
                    Text("已拥有干员：\(ownedOpers.count)")
                }

                Section {
                    ForEach(unownedOpers, id: \.id) { oper in
                        Text(oper.name)
                    }
                } header: {
                    Text("未拥有干员：\(unownedOpers.count)")
                }
            }
            HStack(spacing: 20) {
                Button {
                    copyJSON()
                } label: {
                    Label {
                        Text("拷贝干员列表JSON")
                    } icon: {
                        switch copyState {
                        case nil:
                            Image(systemName: "doc.on.doc")
                        case true:
                            Image(systemName: "checkmark.circle").foregroundStyle(.green)
                        case false:
                            Image(systemName: "xmark.circle").foregroundStyle(.red)
                        }
                    }
                }
                .animation(.default, value: copyState)

                Menu {
                    Button("导出 JSON…") { export(.json) }
                    Button("导出 Markdown…") { export(.markdown) }
                    Button("导出 CSV…") { export(.csv) }
                } label: {
                    Label {
                        Text("导出")
                    } icon: {
                        switch exportState {
                        case nil:
                            Image(systemName: "square.and.arrow.up")
                        case true:
                            Image(systemName: "checkmark.circle").foregroundStyle(.green)
                        case false:
                            Image(systemName: "xmark.circle").foregroundStyle(.red)
                        }
                    }
                }
                .help("导出干员列表")
                .animation(.default, value: exportState)
            }
            .disabled(viewModel.operBox?.done != true || viewModel.status != .idle)
            .onChange(of: viewModel.operBox?.done) {
                if $1 == false {
                    copyState = nil
                    exportState = nil
                }
            }
        }
        .padding()
        .animation(.default, value: viewModel.operBox)
    }

    var ownedOpers: [MAAOperBox.OwnedOper] {
        viewModel.operBox?.own_opers
            .sorted()
            ?? []
    }

    var unownedOpers: [MAAOperBox.Oper] {
        guard let box = viewModel.operBox else { return [] }
        let ownedNames = Set(box.own_opers.map(\.name))
        return box.all_opers
            .filter { !$0.own }
            .filter { !MAAOperBox.excludedOperIDs.contains($0.id) }
            .filter { !ownedNames.contains($0.name) }
    }

    // MARK: - Export

    private func copyJSON() {
        guard let box = viewModel.operBox,
            !box.own_opers.isEmpty,
            let string = box.exportContent(for: .json)
        else {
            copyState = false
            return
        }
        let pasteboard = NSPasteboard.general
        pasteboard.clearContents()
        copyState = pasteboard.setString(string, forType: .string)
    }

    private func export(_ format: MAAOperBox.ExportFormat) {
        guard let box = viewModel.operBox,
            !box.own_opers.isEmpty,
            let data = box.exportData(for: format)
        else {
            exportState = false
            return
        }
        let panel = NSSavePanel()
        panel.allowedContentTypes = [contentType(for: format)]
        panel.nameFieldStringValue = format.defaultFileName
        panel.canCreateDirectories = true
        guard panel.runModal() == .OK, let url = panel.url else {
            exportState = nil
            return
        }
        do {
            try data.write(to: url, options: .atomic)
            exportState = true
        } catch {
            exportState = false
        }
    }

    private func contentType(for format: MAAOperBox.ExportFormat) -> UTType {
        switch format {
        case .json:
            return .json
        case .markdown:
            return UTType(filenameExtension: "md") ?? .plainText
        case .csv:
            return .commaSeparatedText
        }
    }
}

struct OperBoxView_Previews: PreviewProvider {
    static var previews: some View {
        OperBoxView()
    }
}
