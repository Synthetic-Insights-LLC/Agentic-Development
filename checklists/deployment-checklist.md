# Deployment Checklist

Production deployments are when theory meets reality. Mistakes here affect users. This checklist provides a systematic process that ensures nothing gets forgotten in the pressure of shipping.

**Severity:** Critical—use for every production deployment without exception.

**When to use:** Before, during, and after every deployment to production (or any environment with real users).

**Customization:** Fill in the rollback command, emergency contacts, and add environment-specific checks. Adjust monitoring thresholds to match your application's normal behavior.

Use before every production deployment.

---

## Pre-Deployment

### Code Readiness
- [ ] All tests passing
- [ ] Build succeeds
- [ ] Code reviewed and approved
- [ ] No unresolved merge conflicts
- [ ] All dependencies up to date (or intentionally pinned)

### Documentation
- [ ] Release notes prepared
- [ ] CHANGELOG updated
- [ ] API documentation current
- [ ] Runbook updated if needed

### Configuration
- [ ] Environment variables verified
- [ ] Secrets/credentials in place
- [ ] Feature flags configured
- [ ] Database migrations ready

---

## Deployment

### Before Deploying
- [ ] Notify team of deployment
- [ ] Verify staging environment working
- [ ] Confirm rollback procedure
- [ ] Check monitoring dashboards

### During Deployment
- [ ] Deploy to staging first
- [ ] Verify staging works
- [ ] Deploy to production
- [ ] Watch for errors in logs

### Immediately After
- [ ] Verify health checks pass
- [ ] Test critical user flows
- [ ] Check error rates
- [ ] Monitor performance metrics

---

## Post-Deployment

### Verification (15 minutes)
- [ ] No increase in error rates
- [ ] Response times normal
- [ ] No customer complaints
- [ ] Logs look healthy

### Documentation (30 minutes)
- [ ] Tag release in git
- [ ] Update deployment log
- [ ] Notify stakeholders
- [ ] Close related tickets

### Monitoring (1 hour)
- [ ] Continue watching metrics
- [ ] Check for delayed issues
- [ ] Confirm no memory leaks
- [ ] Database performing normally

---

## Rollback Triggers

Roll back immediately if:
- [ ] Error rate increases > 1%
- [ ] Response time increases > 50%
- [ ] Health checks failing
- [ ] Critical functionality broken
- [ ] Data corruption detected

---

## Rollback Procedure

1. [ ] Announce rollback to team
2. [ ] Execute rollback command: `_______________`
3. [ ] Verify rollback succeeded
4. [ ] Notify stakeholders
5. [ ] Create incident ticket
6. [ ] Schedule post-mortem

---

## Emergency Contacts

| Role | Name | Contact |
|------|------|---------|
| On-call | _______________ | _______________ |
| Tech Lead | _______________ | _______________ |
| Manager | _______________ | _______________ |

---

*Deployer: _______________*

*Version: _______________*

*Date/Time: _______________*
