# Distribution Guide

This guide explains how to distribute PlainEnglishService to end users.

## Distribution Methods

### 1. DMG (Disk Image) - Recommended

The most common and user-friendly method for distributing macOS applications.

**Pros:**
- Familiar to macOS users
- Professional appearance
- Easy installation (drag and drop)
- Can include instructions

**Cons:**
- No automatic updates
- Requires manual distribution

**Steps:**

1. **Build and create DMG:**
   ```bash
   cd scripts
   ./create_dmg.sh 1.0.0
   ```

2. **Code Sign (if you have a Developer ID):**
   ```bash
   codesign --sign "Developer ID Application: Your Name" \
     --options runtime \
     --timestamp \
     PlainEnglishService-1.0.0.dmg
   ```

3. **Notarize with Apple (required for macOS Catalina+):**
   ```bash
   xcrun notarytool submit PlainEnglishService-1.0.0.dmg \
     --keychain-profile "AC_PASSWORD" \
     --wait
   ```

4. **Staple the notarization ticket:**
   ```bash
   xcrun stapler staple PlainEnglishService-1.0.0.dmg
   ```

5. **Host the DMG:**
   - Upload to GitHub Releases
   - Host on your website
   - Share via direct download link

### 2. PKG (Installer Package)

Useful if you need to install to system directories or run installation scripts.

**When to use:**
- Need to install files to system locations
- Require pre/post-install scripts
- Want a more "professional" installer experience

**Tools:**
- `pkgbuild` and `productbuild` (command line)
- Packages.app (GUI tool)

### 3. Mac App Store

For broader distribution and automatic updates.

**Requirements:**
- Apple Developer Program membership ($99/year)
- App must be sandboxed
- Must pass App Store review
- Apple takes 30% of revenue (15% after first year for small businesses)

**Pros:**
- Automatic updates
- Built-in payment processing
- User trust and discovery
- No notarization needed (handled by Apple)

**Cons:**
- Sandboxing restrictions
- Review process
- Revenue share
- Less control over distribution

### 4. Homebrew

Good for developer-focused tools.

**Pros:**
- Easy installation for developers
- Automatic updates via `brew upgrade`
- Good for command-line tools

**Cons:**
- Requires Homebrew
- Less suitable for general users
- More setup required

## Code Signing and Notarization

### Why It's Important

- **Code Signing**: Verifies the app comes from a trusted developer
- **Notarization**: Apple scans for malware (required on macOS Catalina+)
- **Gatekeeper**: macOS blocks unsigned/unnotarized apps by default

### Requirements

1. **Apple Developer Account** ($99/year)
   - Sign up at https://developer.apple.com
   - Get a Developer ID certificate

2. **Developer ID Certificate**
   - Download from Apple Developer portal
   - Install in Keychain

3. **App-Specific Password** (for notarization)
   - Create at https://appleid.apple.com
   - Store in keychain: `xcrun notarytool store-credentials AC_PASSWORD`

### Signing the App

In Xcode:
1. Select the project
2. Go to "Signing & Capabilities"
3. Select your Developer ID team
4. Enable "Hardened Runtime"
5. Build in Release mode

Or via command line:
```bash
codesign --sign "Developer ID Application: Your Name" \
  --options runtime \
  --timestamp \
  --deep \
  PlainEnglishService.app
```

### Notarization Process

1. **Submit for notarization:**
   ```bash
   xcrun notarytool submit PlainEnglishService.dmg \
     --keychain-profile "AC_PASSWORD" \
     --wait
   ```

2. **Check status:**
   ```bash
   xcrun notarytool history --keychain-profile "AC_PASSWORD"
   ```

3. **Staple the ticket:**
   ```bash
   xcrun stapler staple PlainEnglishService.dmg
   ```

## Distribution Checklist

- [ ] Build Release version in Xcode
- [ ] Test the app thoroughly
- [ ] Create DMG using `create_dmg.sh`
- [ ] Code sign the app and DMG
- [ ] Notarize with Apple
- [ ] Staple notarization ticket
- [ ] Test installation on clean macOS system
- [ ] Upload to distribution platform
- [ ] Update version numbers
- [ ] Create release notes
- [ ] Announce release

## Version Management

Update version numbers in:
- `Info.plist` - `CFBundleShortVersionString` and `CFBundleVersion`
- Xcode project settings
- DMG filename
- Release notes

## Testing Distribution

Before releasing:
1. Test on a clean macOS system (or VM)
2. Verify the service appears in Services menu
3. Test with various text samples
4. Check that Gatekeeper accepts the app
5. Verify notarization status

## Resources

- [Apple Distribution Documentation](https://developer.apple.com/macos/distribution/)
- [Code Signing Guide](https://developer.apple.com/library/archive/documentation/Security/Conceptual/CodeSigningGuide/)
- [Notarization Guide](https://developer.apple.com/documentation/security/notarizing_macos_software_before_distribution)
- [DMG Creation Guide](https://developer.apple.com/library/archive/documentation/DeveloperTools/Conceptual/DistributingApplications/Contents/DistributingApplications.html)

