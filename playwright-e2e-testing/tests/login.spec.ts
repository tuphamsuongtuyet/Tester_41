import { test, expect } from "@playwright/test";

test("Login thành công", async ({ page }) => {
  await page.goto("https://aptech-tester.web.app/login");
  //đi tìm 1 element
  await page.locator("#login-form_username").fill("admin");
  await page.locator("#login-form_password").fill("Tester@123");

  // cliclk button
  await page
    .locator("#login-form > div:nth-child(4) > div > div > div > div > button")
    .click();
  // Expect a title "to contain" a substring.
  await expect(page).toHaveURL("https://aptech-tester.web.app/home");

  await page.screenshot({
    path: "./tests/screem-shots/login-success.png",
    fullPage: true,
  });
});

test("Login: username theo yêu cầu", async ({ page }) => {
  await page.goto("https://aptech-tester.web.app/login");
  //đi tìm 1 element
  await page.locator("#login-form_username").fill("");
  await page.locator("#login-form_password").fill("Tester@123");

  // cliclk button
  await page
    .locator("#login-form > div:nth-child(4) > div > div > div > div > button")
    .click();
  // Expect a title "to contain" a substring.
  const actualResult = await page.locator("#login-form_username_help");
  await expect(actualResult).toHaveText("Tên đăng nhập không được để trống");
});

test("Login: min max ký tự username", async ({ page }) => {
  await page.goto("https://aptech-tester.web.app/login");
  //đi tìm 1 element
  await page.locator("#login-form_username").fill("admin");
  await page.locator("#login-form_password").fill("Tester@123");

  // cliclk button
  await page
    .locator("#login-form > div:nth-child(4) > div > div > div > div > button")
    .click();
  // Expect a title "to contain" a substring.
  const actualResult = await page.locator("#login-form_username_help");
  await expect(actualResult).toHaveText("Username không được để trống");
});
