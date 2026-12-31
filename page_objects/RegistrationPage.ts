import { type Page, type Locator } from '@playwright/test';

export class RegistrationPage {
  readonly page: Page;
  readonly practiceFormLink: Locator;
  readonly pageHeading: Locator;
  readonly pageSubheading: Locator;
  readonly firstNameField: Locator;
  readonly lastNameField: Locator;
  readonly emailField: Locator;
  readonly submitButton: Locator;
  readonly firstNameError: Locator;
  readonly lastNameError: Locator;
  readonly emailError: Locator;
  readonly confirmationDialog: Locator;
  readonly confirmationDialogTitle: Locator;
  //created by AI
  readonly maleRadio: Locator;
  readonly femaleRadio: Locator;
  readonly otherRadio: Locator;
  readonly javaCheckbox: Locator;

  constructor(page: Page) {
    this.page = page;
    this.practiceFormLink = page.getByRole('link', { name: 'Practice Form' });
    this.pageHeading = page.getByRole('heading', { name: 'Practice Form' });
    this.pageSubheading = page.getByText('Student Registration Form');
    this.firstNameField = page.getByRole('textbox', { name: 'First name' });
    this.lastNameField = page.getByRole('textbox', { name: 'Last name' });
    this.emailField = page.getByRole('textbox', { name: 'Email' });
   
    this.submitButton = page.getByRole('button', { name: 'Submit' });
    this.firstNameError = page.getByText('First Name is a required field');
    this.lastNameError = page.getByText('Last Name is a required field');
    this.emailError = page.getByText('Email is a required field');
    this.confirmationDialog = page.getByRole('dialog');
    this.confirmationDialogTitle = this.confirmationDialog.getByText('Thanks for submitting the form').first();
    this.maleRadio = page.getByRole('radio', { name: 'Male', exact: true });
    this.femaleRadio = page.getByRole('radio', { name: 'Female', exact: true });
    this.otherRadio = page.getByRole('radio', { name: 'Other', exact: true });
    this.javaCheckbox = page.getByRole('checkbox', { name: 'Java', exact: true });
  }

  public async clickPracticeForm(): Promise<void> {
    await this.practiceFormLink.click();
  }

  public async setFirstName(firstName: string): Promise<void> {
    await this.firstNameField.fill(firstName);
  }

  public async setLastName(lastName: string): Promise<void> {
    await this.lastNameField.fill(lastName);
  }

  public async setEmail(email: string): Promise<void> {
    await this.emailField.fill(email);
  }

  public async clickSubmitButton(): Promise<void> {
    await this.submitButton.click();
  }

  //created by AI
  public async selectGender(gender: 'Male' | 'Female' | 'Other'): Promise<void> {
    const radios = { Male: this.maleRadio, Female: this.femaleRadio, Other: this.otherRadio };
    await radios[gender].check();
  }

  //created by AI
  public async selectJavaLanguage(): Promise<void> {
    await this.javaCheckbox.check();
  }
}