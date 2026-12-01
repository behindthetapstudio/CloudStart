# Ep 2 – Create Your Azure Free Account (and Never Get a Surprise Bill)

**Target length:** 20–24 min · **Git tag:** `ep02`
**Viewer ends with:** an Azure free account, a ₹100 monthly budget with email alerts, and a tour of the portal and Cost Management.

**Record this on sprint day 0** — the 30-day credit window starts at signup.

## Chapters
```
00:00 Why most people are scared of cloud bills
01:30 The three kinds of "free" in Azure
05:00 Signing up step by step
10:00 First look at the Azure portal
13:00 Cost Management: where money shows up
15:00 Create a budget with email alerts
19:00 Same budget as code (Bicep)
21:00 Azure Advisor + the rules we'll follow
```

---

## Script

**[SCREEN: Scary "₹40,000 Azure bill" headline mock-up]**
VOICE: Every few months someone posts a screenshot of a huge cloud bill. Today we make sure that never happens to you. We'll create an Azure account and, before we build anything, put up a safety net.

**[SCREEN: azure.microsoft.com free account page]**
VOICE: Azure has three kinds of free. One: a free-account credit — two hundred US dollars to use within thirty days. Two: twelve-months-free services — around twenty popular services with free monthly amounts for your first year, like small virtual machines and storage. Three: always-free services — more than sixty-five services with free monthly amounts forever, like the App Service free tier we'll use in Episode 4, Azure DevOps for up to five users, and a serverless SQL database allowance.
VOICE: Always check the official page linked in the description — offers change, and I'll show you what it says today.

**[SCREEN: Text overlay: "Free account = spending limit"]**
VOICE: One very important detail. On the free account, when your credit runs out or the thirty days end, your services are simply turned off. You are not charged unless you choose to upgrade. That's our protection during the first month.

**[SCREEN: Signup flow – blur personal details in editing]**
VOICE: Let's sign up. Click "Try Azure for free". Sign in with a Microsoft account — I recommend a fresh one just for learning. Next, your profile: choose the country that matches your card's billing address. Then phone verification. Then the card. Azure uses it only to verify you're a real person; you may see a temporary one-dollar hold, which is reversed. Accept the agreement, and… we're in.
VOICE: If you're a full-time university student, look at Azure for Students instead — no card needed. Link below.

**[SCREEN: Azure portal home]**
VOICE: This is the Azure portal, portal.azure.com — the website where you manage everything. Top: the search bar. Learn to love it; it's the fastest way to find any service. Left: the menu. The icon here opens Cloud Shell, a terminal in your browser — we'll use it in Episode 5. And this bell shows notifications, like "deployment succeeded".

**[SCREEN: Search "Subscriptions"]**
VOICE: Search "Subscriptions". You'll see one, called something like "Azure subscription 1". A subscription is the billing container — everything you create lives inside one, and its costs go on one bill. More on that next episode.

**[SCREEN: Cost Management + Billing → Cost analysis]**
VOICE: Now the most important page for a beginner: Cost Management. Cost analysis shows what you've spent — by day, by service, by resource group. Right now: zero. Our goal is to keep this page boring for the whole course.

**[SCREEN: Cost Management → Budgets → Add]**
VOICE: Let's create a budget. Budgets → Add. Scope: our subscription. Name: budget-learning-monthly. Reset period: monthly. Amount: one hundred rupees. Next: alert conditions. Actual at 50 percent. Actual at 90 percent. And forecasted at 100 percent — that one warns you before you actually hit the limit, based on the spending trend. Add your email. Create.
VOICE: Important: a budget only sends emails. It doesn't stop anything. That's why we'll also follow three rules, which I'll show at the end.

**[SCREEN: VS Code – infra/budget.bicep]**
VOICE: Here's the same budget as code, in a file called budget.bicep. Don't worry about Bicep syntax yet — Episode 6 is all about it. Just notice it's readable: amount, monthly, three notifications, your email. One command creates it, so you can recreate it in any new account in seconds.
```bash
az deployment sub create --location centralindia \
  --template-file infra/budget.bicep --parameters contactEmail=you@example.com
```

**[SCREEN: Azure Advisor → Cost]**
VOICE: One more free helper: Azure Advisor. It scans your resources and recommends ways to save money, improve security and reliability. Empty now — we'll come back when we have things running.

**[SCREEN: Three rules card]**
VOICE: So, the three rules of this channel. Rule one: every project lives in one resource group, and at the end of every session we delete that group — everything inside goes with it. Rule two: always pick the free tier when creating something, and I'll point it out every time. Rule three: check Cost Management once a week. Follow these and your bill stays at zero.

**[SCREEN: Next episode card]**
VOICE: Next episode we look at how Azure is organised — subscriptions, resource groups, Entra ID — and give a "junior developer" read-only access, the way real companies do it. See you there.

---

## Short cut from this episode
"The 3 kinds of FREE in Azure (most people only know one)".
