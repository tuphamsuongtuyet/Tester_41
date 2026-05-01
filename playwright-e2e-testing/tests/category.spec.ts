import { test, expect } from '@playwright/test';

test('Login + CRUD Category (os-admin)', async ({ page }) => {

  // =========================
  // 1. LOGIN (ĐÚNG DOMAIN)
  // =========================
  await page.goto("https://os-admin.vercel.app/login");

  await page.locator('input[name="email"]').fill('tungnt@softech.vn');
  await page.locator('input[name="password"]').fill('123456789');

  await page.locator('button:has-text("Log In")').click();

  // chờ login xong
  await page.waitForURL('**/dashboard');

  // =========================
  // 2. VÀO CATEGORIES
  // =========================
  await page.goto("https://os-admin.vercel.app/online-shop/data-management/categories");

  // đảm bảo không bị đá về login
  await expect(page).not.toHaveURL(/login/);

  // =========================
  // 3. CREATE
  // =========================
  const name = 'Rau củ ';
  const description = 'Mô tả rau củ';

  await page.locator('#create-form_name').fill(name);
  await page.locator('#create-form_description').fill(description);

  await page.locator('#create-form button:has-text("Save")').click();

  const firstRow = page.locator('.ant-table-tbody > tr').first();

  await expect(firstRow).toBeVisible({ timeout: 10000 });
  await expect(firstRow).toContainText(name);
  await expect(firstRow).toContainText(description);

  // =========================
  // 4. UPDATE
  // =========================
  await firstRow.locator('button').first().click();

  const updatedName = name + ' updated';
  const updatedDescription = 'Mô tả rau củ updated';

  await page.locator('#update-form_name').fill(updatedName);
  await page.locator('#update-form_description').fill(updatedDescription);
  
  await page.locator('.ant-modal-footer button:has-text("Save")').click();
  
  await expect(page.locator('.ant-modal')).toBeHidden();
  const updatedRow = page.locator(`.ant-table-tbody tr:has-text("${updatedName}")`);
  await expect(updatedRow).toBeVisible();
  await expect(updatedRow).toContainText(updatedDescription);

  // =========================
  // 5. DELETE
  // =========================
  const rowToDelete = page.locator(`.ant-table-tbody tr:has-text("${updatedName}")`);
  await rowToDelete.locator('button').nth(1).click();

  await expect(page.locator('.ant-popconfirm')).toBeVisible();
  await page.locator('.ant-popconfirm-buttons button:has-text("Confirm")').click();
  await page.waitForLoadState('networkidle');
  await expect(page.locator('.ant-table-tbody'))
  .not.toContainText(updatedName);
});