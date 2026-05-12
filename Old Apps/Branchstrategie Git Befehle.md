<div style="display: flex; flex-direction: column; align-items: center; justify-content: center; text-align: center; padding: 200px 0 20px 0;">

<div style="font-size: 24px; margin-bottom: 12px;"><strong>Amazon Q</strong></div>
<div style="background: rgba(128, 128, 128, 0.15); border: 1px solid rgba(128, 128, 128, 0.25); border-radius: 8px; padding: 8px; margin: 4px 0; text-align: center;">
<div style="font-size: 14px; margin-bottom: 4px;"><strong>Did you know?</strong></div>
<div>Compact your conversation with /compact</div>
</div>

Select code & ask me to explain, debug or optimize it, or type `/` for quick actions

</div>

---

Kannst du mir bitte eine Übersicht der git Befehle erstellen für folgenden Deployment Workflow:
- Erstellen eines Development branches
- Erstellen eines Feature branches
- Merge des Features in den Development branch
- Erstellen einer testversion auch mit Hinblick auf die Versionierung, um diese in die Testumgebung zu deployen
- Merge von Development nach Main, um ein Release zuerstellen

---


Gerne erstelle ich dir eine Übersicht der Git-Befehle für deinen Deployment-Workflow:

## Git Deployment Workflow

### 1. Development Branch erstellen
```bash
git checkout main
git pull origin main
git checkout -b development
git push -u origin development
```

### 2. Feature Branch erstellen
```bash
git checkout development
git pull origin development
git checkout -b feature/feature-name
```

### 3. Feature in Development mergen
```bash
# Änderungen im Feature Branch committen
git add .
git commit -m "Feature: Beschreibung"
git push origin feature/feature-name

# Zu Development wechseln und mergen
git checkout development
git pull origin development
git merge feature/feature-name
git push origin development

# Optional: Feature Branch löschen
git branch -d feature/feature-name
git push origin --delete feature/feature-name
```

### 4. Testversion erstellen (mit Versionierung)
```bash
git checkout development
git pull origin development

# Tag für Testversion erstellen (z.B. v1.2.0-test.1)
git tag -a v1.2.0-test.1 -m "Testversion 1.2.0-test.1"
git push origin v1.2.0-test.1

# Oder Release Branch für Test erstellen
git checkout -b release/v1.2.0-test
git push -u origin release/v1.2.0-test
```

### 5. Development in Main mergen (Release)
```bash
git checkout main
git pull origin main
git merge development
git push origin main

# Release Tag erstellen
git tag -a v1.2.0 -m "Release Version 1.2.0"
git push origin v1.2.0
```

### Versionierungsschema
- **Development/Test**: `v1.2.0-test.1`, `v1.2.0-test.2`, etc.
- **Production Release**: `v1.2.0`, `v1.3.0`, `v2.0.0`

### Nützliche Zusatzbefehle
```bash
# Alle Tags anzeigen
git tag -l

# Bestimmte Version auschecken
git checkout v1.2.0-test.1

# Tag löschen (lokal und remote)
git tag -d v1.2.0-test.1
git push origin --delete v1.2.0-test.1
```