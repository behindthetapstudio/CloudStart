# Ep 3 – How Azure Is Organised: Subscriptions, Resource Groups, Entra ID & RBAC

**Target length:** 22–26 min · **Git tag:** `ep03`
**Viewer ends with:** a tagged resource group, a "Junior Developers" group with a test user, and Reader access on that one resource group, proven by signing in as the junior.

## Chapters
```
00:00 The Azure hierarchy in one picture
03:30 Management groups and subscriptions
06:00 Resource groups and tags
09:00 Microsoft Entra ID: users and groups
13:00 RBAC: who can do what, where
16:00 Hands-on in the portal
20:00 The same thing with a script
22:30 Proof: signing in as the junior
```

---

## Script

**[SCREEN: Diagram – Management group > Subscription > Resource group > Resource]**
VOICE: Before we deploy anything, you need one picture in your head. Azure is organised in four levels. At the bottom are resources — a web app, a database, a storage account. Resources live in resource groups. Resource groups live in a subscription. And subscriptions can be grouped into management groups. Permissions and policies set at a higher level flow down to everything below.

**[SCREEN: Company example – Finance subscription, Dev subscription]**
VOICE: In a company, you might see a management group called "Production" with a subscription per product, and another called "Sandbox" for developers to experiment. Each subscription has its own bill. As a learner, you have one subscription — that's perfectly fine.

**[SCREEN: Portal → Resource groups → Create]**
VOICE: Resource groups are the level you'll use every day. Think of one as a folder for everything one app needs in one environment. Our rule from last episode: one project, one resource group, delete it when done. Create → subscription → name: rg-cloudstart-dev → region: Central India.
VOICE: Now tags. Tags are labels: name and value. project = cloudstart, env = dev, owner = behindthetap. Why bother? Because in Cost Management you can filter the bill by tag — "how much did CloudStart cost this month?" — and in a company with thousands of resources, tags are how you find the owner of anything. Review + create.

**[SCREEN: Portal → Microsoft Entra ID → Overview]**
VOICE: Next, identity. Microsoft Entra ID — you may know it by its old name, Azure Active Directory — is the directory of users, groups and applications that can sign in. Your account already created one for you, called a tenant. See the primary domain: something.onmicrosoft.com.

**[SCREEN: Entra ID → Groups → New group]**
VOICE: Golden rule of access: give permissions to groups, never to individual people. People join and leave teams; you just change group membership. Let's create a security group called "Junior Developers".

**[SCREEN: Entra ID → Users → New user]**
VOICE: Now a test user: Junior Dev, user name junior.dev at our domain. Auto-generate a password, copy it, and add the user to the Junior Developers group.

**[SCREEN: Diagram – WHO + WHAT + WHERE]**
VOICE: Now RBAC — role-based access control. Every permission in Azure answers three questions. Who? A user, group or app. What? A role — like Reader, which can only look; Contributor, which can create and change but not give access to others; or Owner, which can do everything. And where? The scope — a management group, subscription, resource group or a single resource. "Junior Developers can READ only rg-cloudstart-dev." That sentence is a role assignment.

**[SCREEN: rg-cloudstart-dev → Access control (IAM) → Add role assignment]**
VOICE: Open the resource group, Access control (IAM), Add role assignment. Role: Reader. Members: the Junior Developers group. Review + assign. This idea — give the smallest access needed — is called least privilege, and interviewers love asking about it.

**[SCREEN: VS Code – scripts/ep03-rbac.sh, then Cloud Shell running it]**
VOICE: Everything we just clicked is also in scripts/ep03-rbac.sh: create the resource group with tags, create the group, create the user, add them, assign Reader on the resource group. You'll learn the CLI properly in Episode 5 — for now, just see that clicks and commands do the same thing.

**[SCREEN: Private browser window – sign in as junior.dev]**
VOICE: Now the proof. A private browser window, sign in as junior.dev — it asks for a new password the first time. Go to resource groups: they see rg-cloudstart-dev and nothing else. Try to create a resource inside it… denied. "Does not have authorization to perform action." That error message is RBAC doing its job. You'll see this exact error a lot in your career — now you know what it means: wrong role or wrong scope.

**[SCREEN: Recap card]**
VOICE: Recap: resources live in resource groups, inside subscriptions, inside management groups. Entra ID holds the identities. RBAC answers who, what and where. Next episode, the fun part: our app goes live on Azure. See you there.

**[SCREEN: Cleanup]**
VOICE: Before you go: nothing we made today costs money — resource groups, users, groups and role assignments are free — so you can keep them for Episode 4.

---

## Short cut from this episode
"Why you got 'AuthorizationFailed' in Azure (RBAC in 60 seconds)".
