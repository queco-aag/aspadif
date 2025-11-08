# TODO: Repository Split

Use this checklist to track your progress through the repository split process.

---

## 📖 Step 1: Read Documentation

- [ ] Read [SPLIT_README.md](SPLIT_README.md) - Understand what the split is about
- [ ] Read [QUICK_REFERENCE_SPLIT.md](QUICK_REFERENCE_SPLIT.md) - Quick overview
- [ ] Read [MIGRATION_GUIDE.md](MIGRATION_GUIDE.md) - Choose your migration method
- [ ] Review [DOCUMENTATION_INDEX.md](DOCUMENTATION_INDEX.md) - Understand all available docs

**Estimated time: 30-45 minutes**

---

## 🎯 Step 2: Make Decisions

- [ ] Decide which migration method to use:
  - [ ] Method 1: Automated scripts (recommended)
  - [ ] Method 2: Manual step-by-step
  - [ ] Method 3: Preserve Git history (advanced)

- [ ] Plan repository names and locations:
  - Infrastructure repo: ____________________
  - Sports Management repo: ____________________

- [ ] Choose deployment scenario (from EXAMPLE_CONNECTIONS.md):
  - [ ] Scenario 1: Same Docker host
  - [ ] Scenario 2: Different Docker hosts
  - [ ] Scenario 3: Kubernetes
  - [ ] Scenario 4: Cloud managed services
  - [ ] Scenario 5: Hybrid (dev/prod)

**Estimated time: 15-30 minutes**

---

## 💾 Step 3: Backup

- [ ] Backup current repository to safe location
- [ ] Verify backup is complete
- [ ] Note backup location: ____________________

**Estimated time: 5-10 minutes**

---

## 🏗️ Step 4: Create Infrastructure Repository

### Using Automated Script (Method 1)

- [ ] Clone current repo to new location for infrastructure
  ```bash
  git clone <current-repo-url> infrastructure
  cd infrastructure
  ```

- [ ] Run preparation script
  ```bash
  ./scripts/prepare-infrastructure-repo.sh
  ```

- [ ] Review changes
  ```bash
  git status
  git diff
  ```

- [ ] Test infrastructure services
  ```bash
  make up
  make ps
  make health
  make down
  ```

- [ ] Create new repository on GitHub/GitLab
  - Repository name: ____________________
  - URL: ____________________

- [ ] Push to new repository
  ```bash
  git remote set-url origin <new-infrastructure-repo-url>
  git push -u origin main
  ```

**Estimated time: 30-45 minutes**

---

## 🏆 Step 5: Create Sports Management Repository

### Using Automated Script (Method 1)

- [ ] Navigate to original repository
  ```bash
  cd <original-repo-path>
  ```

- [ ] Run extraction script
  ```bash
  ./scripts/prepare-sportsmanagement-repo.sh
  ```

- [ ] Enter target directory when prompted: ____________________

- [ ] Review generated structure
  ```bash
  cd <target-directory>
  ls -la
  ```

- [ ] Create new repository on GitHub/GitLab
  - Repository name: ____________________
  - URL: ____________________

- [ ] Push to new repository
  ```bash
  git remote add origin <new-sportsmanagement-repo-url>
  git branch -M main
  git push -u origin main
  ```

**Estimated time: 20-30 minutes**

---

## 🔗 Step 6: Configure Connectivity

Based on your chosen scenario from EXAMPLE_CONNECTIONS.md:

### For Scenario 1 (Same Docker Host):

- [ ] Update sports management docker-compose.yml with external network
- [ ] Update service environment variables
- [ ] Create/update .env file

### For Other Scenarios:

- [ ] Update connection configurations per EXAMPLE_CONNECTIONS.md
- [ ] Configure network settings
- [ ] Set up secrets management
- [ ] Update environment variables

**Estimated time: 15-30 minutes**

---

## ✅ Step 7: Test Infrastructure Repository

Follow TESTING_SPLIT.md procedures:

- [ ] Verify file structure
  ```bash
  ls backend/  # Should fail
  ls frontend/  # Should fail
  ls docker-compose.yml  # Should exist
  ```

- [ ] Start infrastructure services
  ```bash
  make up
  ```

- [ ] Test each service:
  - [ ] Traefik (http://localhost:8080)
  - [ ] Prometheus (http://localhost:9090)
  - [ ] Grafana (http://localhost:3000)
  - [ ] PostgreSQL
  - [ ] MongoDB
  - [ ] RabbitMQ (http://localhost:15672)
  - [ ] Kafka
  - [ ] Elasticsearch (http://localhost:9200)
  - [ ] Vault (http://localhost:8200)
  - [ ] Jenkins
  - [ ] Jira

- [ ] Run health checks
  ```bash
  make health
  ```

- [ ] Stop services
  ```bash
  make down
  ```

**Estimated time: 20-30 minutes**

---

## ✅ Step 8: Test Sports Management Repository

Follow TESTING_SPLIT.md procedures:

- [ ] Verify file structure
  ```bash
  ls backend/  # Should exist
  ls frontend/  # Should exist
  ls docker-compose.yml  # Should exist (renamed)
  ```

- [ ] Build backend
  ```bash
  cd backend
  mvn clean package -DskipTests
  ```

- [ ] Build frontend
  ```bash
  cd frontend/sportsclub-frontend
  npm install
  npm run build
  ```

- [ ] Start infrastructure (in separate terminal)
  ```bash
  cd ../infrastructure
  make up
  ```

- [ ] Start application
  ```bash
  cd ../sportsmanagement
  docker-compose up -d
  ```

- [ ] Test services:
  - [ ] Eureka Dashboard (http://localhost:8761)
  - [ ] API Gateway (http://localhost:8080)
  - [ ] Frontend (http://localhost:3000)

- [ ] Verify all services registered in Eureka

**Estimated time: 30-45 minutes**

---

## 🔄 Step 9: Integration Testing

- [ ] Both systems running simultaneously
- [ ] Database connectivity works
- [ ] Service discovery works
- [ ] API Gateway routing works
- [ ] Frontend to backend communication works
- [ ] Can perform CRUD operations
- [ ] Cross-service communication works

**Estimated time: 20-30 minutes**

---

## 📝 Step 10: Documentation Updates

### Infrastructure Repository:

- [ ] Update README with link to sports management repo
- [ ] Update documentation references
- [ ] Add application usage examples
- [ ] Update repository description on GitHub/GitLab

### Sports Management Repository:

- [ ] Update README with link to infrastructure repo
- [ ] Add infrastructure requirements section
- [ ] Update setup instructions
- [ ] Update repository description on GitHub/GitLab

**Estimated time: 15-30 minutes**

---

## 🚀 Step 11: Deployment

- [ ] Set up CI/CD for infrastructure repository
- [ ] Set up CI/CD for sports management repository
- [ ] Configure production environment
- [ ] Deploy infrastructure to production
- [ ] Deploy application to production
- [ ] Set up monitoring and alerts

**Estimated time: Varies (1-4 hours depending on infrastructure)**

---

## 👥 Step 12: Team Communication

- [ ] Notify team about repository split
- [ ] Share new repository URLs
- [ ] Update team documentation/wiki
- [ ] Update project management tools (Jira, etc.)
- [ ] Conduct walkthrough/training if needed
- [ ] Update access permissions for both repos

**Estimated time: 30-60 minutes**

---

## 🗄️ Step 13: Cleanup

- [ ] Verify both new repositories work correctly
- [ ] Run full test suite on both repositories
- [ ] Confirm team has access to both repositories
- [ ] Archive or deprecate original repository:
  - [ ] Add deprecation notice to README
  - [ ] Add redirect to new repositories
  - [ ] Optionally archive repository
  - [ ] Update any external references

**Estimated time: 15-30 minutes**

---

## 📊 Progress Summary

Track your overall progress:

- [ ] Documentation Read (Step 1)
- [ ] Decisions Made (Step 2)
- [ ] Backup Created (Step 3)
- [ ] Infrastructure Repository Created (Step 4)
- [ ] Sports Management Repository Created (Step 5)
- [ ] Connectivity Configured (Step 6)
- [ ] Infrastructure Tested (Step 7)
- [ ] Sports Management Tested (Step 8)
- [ ] Integration Tested (Step 9)
- [ ] Documentation Updated (Step 10)
- [ ] Deployed (Step 11)
- [ ] Team Notified (Step 12)
- [ ] Cleanup Done (Step 13)

---

## ⏱️ Time Estimates

| Phase | Estimated Time |
|-------|----------------|
| Documentation & Planning | 1-2 hours |
| Execution (Steps 4-6) | 1-2 hours |
| Testing (Steps 7-9) | 1-2 hours |
| Documentation & Deployment | 1-3 hours |
| **Total** | **4-9 hours** |

---

## 🆘 If Something Goes Wrong

1. **Don't panic** - You have a backup
2. **Check the logs**: `docker logs <container-name>`
3. **Review troubleshooting** in MIGRATION_GUIDE.md
4. **Check connectivity** examples in EXAMPLE_CONNECTIONS.md
5. **Test independently** - Infrastructure first, then application
6. **Restore from backup** if needed
7. **Try again** - Many issues are configuration-related

---

## 📞 Resources

When you need help, refer to:

- **Understanding**: [SPLIT_README.md](SPLIT_README.md)
- **Quick Commands**: [QUICK_REFERENCE_SPLIT.md](QUICK_REFERENCE_SPLIT.md)
- **Detailed Guide**: [MIGRATION_GUIDE.md](MIGRATION_GUIDE.md)
- **Connections**: [EXAMPLE_CONNECTIONS.md](EXAMPLE_CONNECTIONS.md)
- **Testing**: [TESTING_SPLIT.md](TESTING_SPLIT.md)
- **All Docs**: [DOCUMENTATION_INDEX.md](DOCUMENTATION_INDEX.md)

---

## ✅ Success Criteria

You'll know you're successful when:

- [ ] Infrastructure repository starts all services independently
- [ ] Sports management repository builds completely
- [ ] Application connects to infrastructure successfully
- [ ] All features work as expected
- [ ] Frontend loads and functions correctly
- [ ] Team can access and work with both repositories
- [ ] Documentation is clear and accurate
- [ ] No errors in production
- [ ] You feel confident in the split

---

## 🎉 Completion

Once all steps are checked off:

- [ ] Take a moment to celebrate! 🎊
- [ ] Document any lessons learned
- [ ] Share feedback about the process
- [ ] Help team members understand the new structure

---

**Start Date**: ____________
**Target Completion Date**: ____________
**Actual Completion Date**: ____________

**Notes**: 
_Use this space to track issues, decisions, or important information during the split process._

---

**Good luck with your repository split!** 🚀

If you complete this checklist, you will have successfully split your monorepo into two well-organized, independently maintainable repositories.
