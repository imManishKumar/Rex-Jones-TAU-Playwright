//created by AI
import { test, expect } from '@playwright/test';
import { LoginPage } from '../../page_objects/LoginPage';
import { RegistrationPage } from '../../page_objects/RegistrationPage';

// RQ-799 Scenario-001 (@P0): Submit with all required data succeeds
test('Submit With All Required Data Succeeds', async ({ page }) => {
  await page.goto('/');
  const loginPage = new LoginPage(page);
  await loginPage.login('Success', 'Success3400');

  const registrationPage = new RegistrationPage(page);
  await registrationPage.clickPracticeForm();

  await registrationPage.setFirstName('Aarav');
  await registrationPage.setLastName('Sharma');
  await registrationPage.selectGender('Male');
  await registrationPage.setEmail('aarav.sharma@example.com');
  await registrationPage.selectJavaLanguage();
  await registrationPage.clickSubmitButton();

  await expect(registrationPage.confirmationDialogTitle).toBeVisible();
});
