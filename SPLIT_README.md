# 🔀 Repository Split Notice

## Current Status: Monorepo → Preparing for Split

This repository currently contains **two separate systems** that should be in separate repositories:

### 1. 🏗️ Infrastructure Platform
Platform services for development and production (Traefik, PostgreSQL, MongoDB, Kafka, Prometheus, Grafana, etc.)

### 2. 🏆 Sports Management System  
Business application with microservices and frontend for managing sports clubs

---

## 🎯 Goal

Split this repository into:
- **Infrastructure Repository** - Platform/infrastructure services only
- **Sports Management Repository** - Application code only

---

## 📖 Documentation Available

We've prepared comprehensive guides to help you perform the split:

### For Quick Start
👉 **[QUICK_REFERENCE_SPLIT.md](QUICK_REFERENCE_SPLIT.md)**
- Quick commands to split the repository
- What goes where
- Testing instructions

### For Step-by-Step Instructions
👉 **[MIGRATION_GUIDE.md](MIGRATION_GUIDE.md)**
- Complete migration procedures
- Multiple methods (automated, manual, preserve history)
- Troubleshooting guide
- Validation checklists

### For Planning & Details
👉 **[REPOSITORY_SPLIT_PLAN.md](REPOSITORY_SPLIT_PLAN.md)**
- Detailed file categorization
- Architecture considerations
- Integration strategies
- Post-split connectivity

---

## 🚀 Quick Start

### Option 1: Use Automated Scripts (Recommended)

#### Create Infrastructure Repository:
```bash
git clone <this-repo-url> infrastructure
cd infrastructure
./scripts/prepare-infrastructure-repo.sh
git remote set-url origin <new-infrastructure-repo-url>
git push -u origin main
```

#### Create Sports Management Repository:
```bash
cd <this-repo>
./scripts/prepare-sportsmanagement-repo.sh
# Follow prompts to create new repo
```

### Option 2: Manual Step-by-Step

See **[MIGRATION_GUIDE.md](MIGRATION_GUIDE.md)** for detailed instructions.

---

## 📦 Scripts Provided

Located in `scripts/` directory:

- **`prepare-infrastructure-repo.sh`**  
  Removes application code, keeps infrastructure only

- **`prepare-sportsmanagement-repo.sh`**  
  Extracts application code to new repository

Both scripts are safe and will prompt for confirmation before making changes.

---

## ⚠️ Before You Start

1. **Backup**: Keep this repository safe until both new repos are verified
2. **Test**: Test both new repositories thoroughly
3. **Plan**: Decide on repository names and locations
4. **Time**: Set aside 2-4 hours for the split and testing
5. **Team**: Notify your team about the upcoming changes

---

## 🔗 After Split - How They Connect

The Sports Management System will need to connect to Infrastructure services:

### Same Host (Recommended for Development)
```yaml
# In sports management docker-compose.yml
networks:
  infrastructure-network:
    external: true
    name: infrastructure_common-network
```

### Different Hosts (Production)
```bash
# Environment variables point to infrastructure host
POSTGRES_HOST=infrastructure.example.com
KAFKA_BOOTSTRAP_SERVERS=infrastructure.example.com:9092
```

---

## 📋 Checklist

Use this checklist when performing the split:

### Preparation
- [ ] Read QUICK_REFERENCE_SPLIT.md
- [ ] Read MIGRATION_GUIDE.md
- [ ] Backup current repository
- [ ] Create new repositories on GitHub/GitLab
- [ ] Plan repository names

### Infrastructure Repository
- [ ] Run prepare-infrastructure-repo.sh
- [ ] Review changes
- [ ] Update documentation references
- [ ] Test infrastructure services
- [ ] Push to new repository

### Sports Management Repository
- [ ] Run prepare-sportsmanagement-repo.sh
- [ ] Review generated structure
- [ ] Update documentation references
- [ ] Test application with infrastructure
- [ ] Push to new repository

### Integration Testing
- [ ] Start infrastructure services
- [ ] Start application services
- [ ] Test database connectivity
- [ ] Test service discovery
- [ ] Test frontend to backend communication
- [ ] Verify all endpoints work

### Finalization
- [ ] Update CI/CD pipelines
- [ ] Update team access/permissions
- [ ] Archive or deprecate this repository
- [ ] Update wikis and external documentation
- [ ] Notify team of new repository structure

---

## 🆘 Need Help?

1. **Quick help**: See [QUICK_REFERENCE_SPLIT.md](QUICK_REFERENCE_SPLIT.md)
2. **Detailed help**: See [MIGRATION_GUIDE.md](MIGRATION_GUIDE.md)
3. **Planning help**: See [REPOSITORY_SPLIT_PLAN.md](REPOSITORY_SPLIT_PLAN.md)
4. **Script issues**: Check scripts in `scripts/` directory
5. **Troubleshooting**: See Troubleshooting section in MIGRATION_GUIDE.md

---

## 📞 Support

If you encounter issues:
- Check the troubleshooting section in MIGRATION_GUIDE.md
- Review script contents for understanding
- Test each repository independently first
- Verify network connectivity between systems

---

## ⏭️ Next Steps

1. **Read** QUICK_REFERENCE_SPLIT.md (5 min)
2. **Review** MIGRATION_GUIDE.md (15 min)
3. **Plan** repository names and hosting (10 min)
4. **Execute** the split using scripts (30-60 min)
5. **Test** both repositories (30-60 min)
6. **Deploy** and verify in your environment (30-60 min)

**Total estimated time: 2-4 hours**

---

## 💡 Benefits After Split

### Infrastructure Repository
- ✅ Reusable across multiple projects
- ✅ Independent versioning
- ✅ Focused documentation
- ✅ Easier to maintain and update
- ✅ Can be shared across teams

### Sports Management Repository
- ✅ Focused on business logic
- ✅ Independent deployment
- ✅ Clearer architecture
- ✅ Easier to onboard new developers
- ✅ Application-specific CI/CD

### Overall
- ✅ Better separation of concerns
- ✅ Independent scaling
- ✅ Reduced cognitive load
- ✅ Parallel development
- ✅ Cleaner codebase

---

**Ready to start?** 👉 Go to [QUICK_REFERENCE_SPLIT.md](QUICK_REFERENCE_SPLIT.md)
