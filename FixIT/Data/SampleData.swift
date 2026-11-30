import Foundation

enum SampleData {
    static let entries: [TroubleshootingEntry] = [
        TroubleshootingEntry(
            id: "docker-port-allocated",
            title: "Docker: Bind/Port already allocated",
            category: "Container",
            platform: "Docker",
            errorMessage: "Error response from daemon: port is already allocated",
            keywords: ["docker", "port", "container", "bind", "allocated"],
            cause: "Ein anderer Prozess oder Container verwendet bereits den angeforderten Host-Port.",
            diagnosis: "Prüfe zuerst, welcher Prozess den Port belegt. Kontrolliere anschließend die aktiven Container und deren Port-Mappings.",
            solution: "Beende den nicht benötigten Prozess oder Container und starte den betroffenen Container danach erneut. Alternativ kann ein freier Host-Port konfiguriert werden.",
            commands: ["docker ps", "docker compose down"]
        ),
        TroubleshootingEntry(
            id: "linux-permission-denied",
            title: "Linux: Permission denied",
            category: "Berechtigungen",
            platform: "Linux",
            errorMessage: "Permission denied",
            keywords: ["linux", "permission", "rechte", "zugriff", "datei"],
            cause: "Der aktuelle Benutzer besitzt nicht die erforderlichen Lese-, Schreib- oder Ausführungsrechte.",
            diagnosis: "Prüfe Besitzer, Gruppe und Dateirechte. Achte darauf, ob der Pfad auf ein geschütztes Verzeichnis zeigt.",
            solution: "Verwende den passenden Benutzer oder passe die Berechtigungen gezielt an. Änderungen sollten nur nach Prüfung der Sicherheitsauswirkungen erfolgen.",
            commands: ["ls -l <pfad>", "id"]
        ),
        TroubleshootingEntry(
            id: "linux-no-space",
            title: "Linux: No space left on device",
            category: "Speicher",
            platform: "Linux",
            errorMessage: "No space left on device",
            keywords: ["linux", "disk", "speicher", "platz", "voll"],
            cause: "Das betroffene Dateisystem hat keinen freien Speicher mehr oder es sind keine Inodes verfügbar.",
            diagnosis: "Prüfe freien Speicher und Inodes. Suche anschließend nach großen oder nicht mehr benötigten Dateien.",
            solution: "Entferne nur sicher identifizierte temporäre Dateien oder erweitere das betroffene Dateisystem. Vorher sollten wichtige Daten gesichert werden.",
            commands: ["df -h", "df -i"]
        ),
        TroubleshootingEntry(
            id: "windows-dns",
            title: "Windows: DNS server not responding",
            category: "Netzwerk",
            platform: "Windows",
            errorMessage: "DNS server isn't responding",
            keywords: ["windows", "dns", "internet", "auflösung", "netzwerk"],
            cause: "Der konfigurierte DNS-Server ist nicht erreichbar oder beantwortet die Anfrage nicht.",
            diagnosis: "Teste die Netzwerkverbindung und vergleiche die DNS-Auflösung mit einem alternativen Resolver.",
            solution: "Prüfe Router, DNS-Konfiguration und lokale Netzwerkadapter. Eine Änderung des DNS-Servers sollte bewusst und dokumentiert erfolgen.",
            commands: ["ipconfig /all", "nslookup example.com"]
        ),
        TroubleshootingEntry(
            id: "network-timeout",
            title: "Netzwerk: Connection timed out",
            category: "Netzwerk",
            platform: "Netzwerk",
            errorMessage: "Connection timed out",
            keywords: ["timeout", "verbindung", "firewall", "netzwerk", "erreichbarkeit"],
            cause: "Das Ziel antwortet innerhalb des erwarteten Zeitfensters nicht.",
            diagnosis: "Prüfe Zieladresse, Routing, Firewall-Regeln und ob der Zielservice überhaupt erreichbar ist.",
            solution: "Behebe die Netzwerk- oder Firewall-Ursache und teste die Verbindung anschließend erneut.",
            commands: ["ping <ziel>", "traceroute <ziel>"]
        ),
        TroubleshootingEntry(
            id: "linux-service-failed",
            title: "Linux: Service failed to start",
            category: "Systemdienst",
            platform: "Linux",
            errorMessage: "Failed to start service",
            keywords: ["linux", "service", "systemd", "start", "dienst"],
            cause: "Die Service-Konfiguration ist fehlerhaft oder eine Abhängigkeit beziehungsweise Ressource fehlt.",
            diagnosis: "Lies den Service-Status und die zugehörigen Journal-Einträge, bevor du Änderungen vornimmst.",
            solution: "Korrigiere die gemeldete Konfiguration oder stelle die fehlende Abhängigkeit bereit. Starte den Dienst erst danach erneut.",
            commands: ["systemctl status <dienst>", "journalctl -u <dienst>"]
        ),
        TroubleshootingEntry(
            id: "windows-access-denied",
            title: "Windows: Access denied",
            category: "Berechtigungen",
            platform: "Windows",
            errorMessage: "Access is denied",
            keywords: ["windows", "access", "denied", "rechte", "administrator"],
            cause: "Der Zugriff wird durch NTFS-Berechtigungen, Richtlinien oder eine erhöhte Sicherheitsstufe blockiert.",
            diagnosis: "Prüfe Benutzerkonto, effektive Berechtigungen und die Sicherheitsrichtlinien des Zielobjekts.",
            solution: "Verwende ein dafür vorgesehenes Konto oder beantrage die benötigte Berechtigung. Sicherheitsmechanismen sollten nicht pauschal deaktiviert werden.",
            commands: ["whoami", "icacls <pfad>"]
        ),
        TroubleshootingEntry(
            id: "proxmox-storage",
            title: "Proxmox: Storage unavailable",
            category: "Virtualisierung",
            platform: "Proxmox",
            errorMessage: "storage is not available",
            keywords: ["proxmox", "storage", "virtualisierung", "vm", "speicher"],
            cause: "Der konfigurierte Speicher ist nicht eingebunden, nicht erreichbar oder falsch konfiguriert.",
            diagnosis: "Prüfe Storage-Status, Mountpoint und die Verbindung zum zugrunde liegenden Speichersystem.",
            solution: "Stelle die Speicherverbindung wieder her und verifiziere die Konfiguration, bevor VMs oder Container gestartet werden.",
            commands: ["pvesm status", "mount"]
        )
    ]

    static let history: [AnalysisHistoryItem] = [
        AnalysisHistoryItem(
            id: "history-docker",
            inputText: "port is already allocated",
            matchedEntryTitle: "Docker: Bind/Port already allocated",
            createdAt: Date().addingTimeInterval(-3600)
        ),
        AnalysisHistoryItem(
            id: "history-dns",
            inputText: "DNS server not responding",
            matchedEntryTitle: "Windows: DNS server not responding",
            createdAt: Date().addingTimeInterval(-86_400)
        )
    ]
}
