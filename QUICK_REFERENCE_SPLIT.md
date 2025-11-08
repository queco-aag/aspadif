# Quick Reference: Repository Split

## 🎯 What This Is About

This repository currently contains TWO separate systems:
1. **Infrastructure** - Platform services (databases, monitoring, messaging)
2. **Sports Management System** - Business application (microservices + frontend)

**Goal**: Split into TWO separate repositories.

---

## ⚡ Quick Start (Use Scripts)

### Create Infrastructure Repository

```bash
# 1. Clone and prepare
git clone <current-repo-url> infrastructure
cd infrastructure

# 2. Run script
./scripts/prepare-infrastructure-repo.sh
# Type 'yes' when prompted

# 3. Push to new repo
git remote set-url origin <new-infrastructure-repo-url>
git push -u origin main
```

### Create Sports Management Repository

```bash
# 1. Run extraction script from original repo
cd <original-repo>
./scripts/prepare-sportsmanagement-repo.sh
# Enter target directory when prompted: ../sportsmanagement

# 2. Push to new repo
cd ../sportsmanagement
git remote add origin <new-sportsmanagement-repo-url>
git push -u origin main
```

---

## 📂 File Distribution

### Infrastructure Repository Keeps

```
infrastructure/
├── docker-compose.yml (infrastructure services)
├── Makefile (infrastructure commands)
├── config/ (Traefik, Prometheus, Grafana, Hazelcast)
├── k8s/ (Kubernetes manifests for infrastructure)
├── *.sh scripts (backup, deploy, diagnostics)
├── README.md (infrastructure focused)
└── docs (infrastructure documentation)
```

### Sports Management Repository Gets

```
sportsmanagement/
├── backend/ (all microservices)
├── frontend/ (React application)
├── docker-compose.yml (from docker-compose-app.yml)
├── Makefile (from Makefile.sportsclub)
├── init-databases.sql
├── setup-sportsclub.sh
├── README.md (from SPORTS_MANAGEMENT_SYSTEM.md)
└── docs (application documentation)
```

---

## 🔗 Connecting After Split

The Sports Management System needs to connect to Infrastructure services.

### Same Docker Host

Add to sports management `docker-compose.yml`:

```yaml
networks:
  sportsclub-network:
    driver: bridge
  infrastructure-network:
    external: true
    name: infrastructure_common-network
```

### Different Hosts

Update environment variables in sports management:

```bash
POSTGRES_HOST=infrastructure-host.example.com
KAFKA_BOOTSTRAP_SERVERS=infrastructure-host.example.com:9092
```

---

## ✅ Testing

### Test Infrastructure

```bash
cd infrastructure
make up      # Start services
make ps      # Check status
make health  # Health check
curl http://localhost:9090  # Prometheus
curl http://localhost:3000  # Grafana
make down    # Stop services
```

### Test Sports Management

```bash
# Start infrastructure first!
cd infrastructure && make up

# Then start application
cd ../sportsmanagement
make up
curl http://localhost:8761  # Eureka
open http://localhost:3000  # Frontend
```

---

## 📚 Documentation

- **MIGRATION_GUIDE.md** - Complete step-by-step instructions
- **REPOSITORY_SPLIT_PLAN.md** - Detailed planning document
- **scripts/prepare-infrastructure-repo.sh** - Infrastructure extraction script
- **scripts/prepare-sportsmanagement-repo.sh** - Application extraction script

---

## ❓ FAQ

**Q: Which repository should this become?**  
A: This repository is named "Common" which suggests infrastructure. However, you can choose either path using the provided scripts.

**Q: Will I lose Git history?**  
A: Using the provided scripts creates a fresh start. See MIGRATION_GUIDE.md Method 3 for preserving history.

**Q: Can I undo this?**  
A: Yes! Keep the original repository as backup until you verify both new repos work correctly.

**Q: Do I need both repositories running?**  
A: The Sports Management System requires infrastructure services. You can either:
- Run infrastructure separately (recommended)
- Include minimal infrastructure in sports management repo
- Point to external infrastructure host

**Q: What about CI/CD pipelines?**  
A: You'll need to set up CI/CD for both repositories independently after the split.

---

## 🚨 Important Notes

1. **Backup first** - Don't delete anything until both repos are verified
2. **Test thoroughly** - Run full test suites on both repos
3. **Update documentation** - Both repos should reference each other
4. **Notify team** - Make sure everyone knows about the new structure
5. **Update access** - Configure permissions for both repositories

---

## 🎯 Decision Tree

```
Do you want to split the repository?
│
├─ YES
│  │
│  ├─ Want automated split?
│  │  └─> Use scripts (this guide)
│  │
│  └─ Want manual control?
│     └─> See MIGRATION_GUIDE.md Method 2
│
└─ NO
   └─> Keep current structure
```

---

## 📞 Need Help?

1. Read MIGRATION_GUIDE.md for detailed instructions
2. Check REPOSITORY_SPLIT_PLAN.md for architecture details
3. Review script contents in `scripts/` directory
4. Check troubleshooting section in MIGRATION_GUIDE.md

---

## ⏱️ Estimated Time

- **Using scripts**: ~30-45 minutes
- **Manual split**: ~2-3 hours
- **With history preservation**: ~3-4 hours
- **Testing and validation**: ~1-2 hours

**Total**: Plan for a half-day to do this properly with testing.
