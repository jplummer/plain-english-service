//
//  main.swift
//  PlainEnglishService
//
//  Entry point for the PlainEnglishService application.
//

import Cocoa

print("PlainEnglishService: Starting application...")

// Register the service provider
let serviceProvider = PlainEnglishService()
NSRegisterServicesProvider(serviceProvider, "PlainEnglishService")

print("PlainEnglishService: Service registered with name 'PlainEnglishService'")

// Keep the app running
let app = NSApplication.shared
app.setActivationPolicy(.accessory) // Don't show in dock
print("PlainEnglishService: Application running, waiting for service calls...")
app.run()

