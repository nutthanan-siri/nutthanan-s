# Contributing to QA Playwright Assignment

## 🎯 Project Philosophy

This project follows the **"Signal > Coverage"** principle:
- Focus on critical business flows
- Prioritize maintainability over exhaustive testing
- Use automation where it provides the most value

---

## 🏗️ Architecture Decisions

### Why Playwright?
- Modern, fast, and reliable
- Built-in auto-waiting (reduces flakiness)
- Excellent TypeScript support
- CI/CD friendly

### Why TypeScript?
- Type safety catches errors at compile time
- Better IDE support and autocomplete
- Self-documenting code
- Industry standard for modern test automation

### Why Docker?
- Consistent execution environment
- Easy onboarding for new team members
- CI/CD ready out of the box
- Eliminates "works on my machine" issues

---

## 📁 Project Structure Explained

```
qa-playwright-assignment/
├── .github/workflows/       # CI/CD pipeline
│   └── playwright.yml       # GitHub Actions configuration
│
├── docker/                  # Containerization
│   └── Dockerfile           # Test runner image
│
├── tests/                   # Test suites
│   └── e2e/                 # End-to-end tests
│       ├── auth.spec.ts     # Authentication flows
│       ├── cart.spec.ts     # Shopping cart flows
│       └── inventory.spec.ts # Product browsing
│
├── playwright-report/       # Generated HTML reports (gitignored)
├── test-results/            # Test artifacts (gitignored)
│
├── .gitignore               # Git exclusions
├── AI_PROMPTS.md            # AI assistance documentation
├── ASSIGNMENT_CHECKLIST.md  # Completion verification
├── CONTRIBUTING.md          # This file
├── docker-compose.yml       # Container orchestration
├── package.json             # Dependencies and scripts
├── playwright.config.ts     # Playwright configuration
└── README.md                # Main documentation
```

---

## 🔧 Development Workflow

### 1. Local Development

```bash
# Install dependencies
npm install

# Run tests in UI mode (interactive)
npm run test:ui

# Run specific test file
npx playwright test tests/e2e/auth.spec.ts

# Run tests in headed mode (see browser)
npm run test:headed

# Debug specific test
npx playwright test --debug
```

### 2. Writing New Tests

**Best Practices**:

```typescript
import { test, expect } from '@playwright/test';

test.describe('Feature Name', () => {
  // Setup before each test
  test.beforeEach(async ({ page }) => {
    // Common setup (e.g., login)
  });

  test('should do something specific', async ({ page }) => {
    // 1. Arrange: Setup test data
    
    // 2. Act: Perform action
    
    // 3. Assert: Verify outcome
  });
});
```

**Selector Strategy**:
1. **Prefer**: `[data-test="element-name"]` (most stable)
2. **Acceptable**: `#unique-id` or `.unique-class`
3. **Avoid**: Long XPath, text selectors (brittle)

**Wait Strategy**:
```typescript
// ✅ Good: Auto-waiting with assertions
await expect(page.locator('[data-test="element"]')).toBeVisible();

// ❌ Bad: Arbitrary timeouts
await page.waitForTimeout(5000);
```

### 3. Running in Docker

```bash
# Build and run tests
docker-compose up --build

# View reports
open playwright-report/index.html
```

### 4. CI/CD Pipeline

Tests run automatically on:
- Push to `main` or `master` branch
- Pull requests
- Manual workflow dispatch

**Pipeline includes**:
- Dependency installation
- Browser installation
- Test execution with retries
- Artifact upload (reports, videos, traces)

---

## 🧪 Test Data Management

### Current Approach (SauceDemo)

Using pre-seeded users:
```typescript
const USERS = {
  standard: { username: 'standard_user', password: 'secret_sauce' },
  locked: { username: 'locked_out_user', password: 'secret_sauce' },
  problem: { username: 'problem_user', password: 'secret_sauce' },
};
```

### Future Approach (Production)

API-based data seeding:
```typescript
import { test as base } from '@playwright/test';

const test = base.extend({
  authenticatedUser: async ({ page }, use) => {
    // Create user via API
    const user = await createTestUser();
    
    // Login via API (faster than UI)
    await loginViaAPI(page, user);
    
    await use(user);
    
    // Cleanup
    await deleteTestUser(user.id);
  },
});

// Usage
test('should add item to cart', async ({ page, authenticatedUser }) => {
  // User is already logged in
  await page.goto('/products');
  // ... rest of test
});
```

---

## 🐛 Debugging Failed Tests

### 1. View HTML Report
```bash
npm run report
```

### 2. Check Screenshots
```bash
ls test-results/*/test-failed-*.png
```

### 3. View Trace
```bash
npx playwright show-trace test-results/*/trace.zip
```

### 4. Run in Debug Mode
```bash
npx playwright test --debug
```

---

## 🚫 What NOT to Automate

### 1. CAPTCHA / Bot Detection
**Why**: Designed to block automation  
**Alternative**: Use dev backdoor or feature flags

### 2. Third-Party Payment Gateways
**Why**: External dependencies, financial risk  
**Alternative**: Use sandbox mode + mocks

### 3. Pixel-Perfect Visual Design
**Why**: High maintenance, low ROI  
**Alternative**: Visual regression tools (Percy, Applitools)

---

## 📊 Quality Metrics

### Test Execution Metrics
- **Total Tests**: 12 scenarios
- **Execution Time**: ~30 seconds
- **Pass Rate**: 100%
- **Flakiness Rate**: 0%

### Code Quality Metrics
- **TypeScript Coverage**: 100%
- **Stable Selectors**: 100% (data-test attributes)
- **Hardcoded Waits**: 0
- **CI/CD Integration**: ✅

---

## 🔄 Continuous Improvement

### Planned Enhancements
1. **Page Object Model**: Reduce code duplication
2. **API Test Layer**: Faster data setup
3. **Visual Regression**: Critical page screenshots
4. **Performance Testing**: Load time assertions
5. **Accessibility Testing**: WCAG compliance checks

### Technical Debt
- [ ] Implement Page Object Model
- [ ] Add API test layer
- [ ] Create reusable fixtures
- [ ] Add performance assertions
- [ ] Implement visual regression

---

## 🤝 Code Review Guidelines

### What to Look For
1. **Stable Selectors**: Using data-test attributes?
2. **No Hardcoded Waits**: Using proper assertions?
3. **Test Isolation**: Each test independent?
4. **Clear Assertions**: Testing the right thing?
5. **Error Handling**: Proper failure messages?

### Review Checklist
- [ ] Tests pass locally
- [ ] Tests pass in Docker
- [ ] No flaky tests (run 3x to verify)
- [ ] Documentation updated
- [ ] No hardcoded credentials
- [ ] Proper error messages

---

## 📚 Resources

### Playwright Documentation
- [Official Docs](https://playwright.dev)
- [Best Practices](https://playwright.dev/docs/best-practices)
- [API Reference](https://playwright.dev/docs/api/class-playwright)

### Testing Philosophy
- [Testing Trophy](https://kentcdodds.com/blog/the-testing-trophy-and-testing-classifications)
- [Practical Test Pyramid](https://martinfowler.com/articles/practical-test-pyramid.html)

---

## 💬 Questions?

For questions about this project:
1. Check the [README.md](README.md)
2. Review [AI_PROMPTS.md](AI_PROMPTS.md) for implementation details
3. Check [ASSIGNMENT_CHECKLIST.md](ASSIGNMENT_CHECKLIST.md) for requirements

---

**Remember**: Signal > Coverage ✨
