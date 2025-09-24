//
//  EnvManager.swift
//  velibo Watch App
//
//  Created on September 24, 2025.
//

import Foundation

class EnvManager {
    static let shared = EnvManager()
    
    private var envVars: [String: String] = [:]
    
    private init() {
        loadEnvFile()
    }
    
    private func loadEnvFile() {
        guard let path = Bundle.main.path(forResource: ".env", ofType: nil) else {
            print("⚠️ No .env file found in bundle")
            return
        }
        
        do {
            let content = try String(contentsOfFile: path, encoding: .utf8)
            parseEnvContent(content)
        } catch {
            print("❌ Error reading .env: \(error)")
        }
    }
    
    private func parseEnvContent(_ content: String) {
        let lines = content.components(separatedBy: .newlines)
        
        for line in lines {
            let trimmedLine = line.trimmingCharacters(in: .whitespacesAndNewlines)
            
            if trimmedLine.isEmpty || trimmedLine.hasPrefix("#") {
                continue
            }
            
            if let equalIndex = trimmedLine.firstIndex(of: "=") {
                let key = String(trimmedLine[..<equalIndex]).trimmingCharacters(in: .whitespaces)
                let value = String(trimmedLine[trimmedLine.index(after: equalIndex)...]).trimmingCharacters(in: .whitespaces)
                envVars[key] = value
            }
        }
    }
    
    func get(_ key: String) -> String? {
        return envVars[key]
    }
    
    func getBearerToken() -> String {
        return get("BEARER_TOKEN") ?? "eyJ0eXAiOi..."
    }
    
    func getCookie(_ key: String) -> String? {
        return get(key)
    }
}