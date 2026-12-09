# DevOps লার্নিং গাইডলাইন

> শূন্য থেকে DevOps: ASP.NET Core ভিত্তিক ওয়েব অ্যাপ্লিকেশন হোস্টিং ও পরিচালনার ধাপভিত্তিক রোডম্যাপ

## পরিধি

এই গাইডলাইনের মূল লক্ষ্য বাস্তব সার্ভার পরিচালনার দক্ষতা অর্জন:

- Linux ও Windows সার্ভারে টেস্ট, স্টেজিং ও প্রোডাকশন সাইট পরিচালনা
- **ASP.NET Core** ও **nopCommerce** অ্যাপ্লিকেশন হোস্ট করা
- সার্ভিস তৈরি ও রিস্টার্ট, নতুন সাইট ডিপ্লয় করা
- **Cloudflare**-এর মাধ্যমে সাইট প্রকাশ ও সুরক্ষিত করা

ASP.NET Core অ্যাপ্লিকেশন কীভাবে কাজ করে (`appsettings.json`, connection string, `dotnet publish`) সে বিষয়ে প্রাথমিক ধারণা থাকলে শেখা সহজ হবে।

---

## মূল নীতি

1. **প্রোডাকশনে অনুশীলন নয়।** সব অনুশীলন আলাদা ল্যাব VM-এ করতে হবে।
2. **ডকুমেন্টেশন করা।** প্রতিটি কাজের ধাপে ধাপে runbook লিখে রাখতে হবে, যেমন "নতুন সাইট হোস্ট করা"।
3. **পরিবর্তনের আগে ব্যাকআপ।** কনফিগ ফাইল, ডাটাবেজ ও সাইটের ফোল্ডার।
4. **ক্লাউড খরচ নিয়ন্ত্রণ।** VM-এ Auto-shutdown চালু রাখা এবং অপ্রয়োজনীয় রিসোর্স মুছে ফেলা।

---

## রোডম্যাপ: এক নজরে

| ধাপ | টপিক | আনুমানিক সময় | ব্যবহারিক প্রয়োগ |
|---|---|---|---|
| ১ | Linux বেসিক | ৩–৪ সপ্তাহ | সব কাজের ভিত্তি |
| ২ | নেটওয়ার্কিং ও ওয়েব | ২ সপ্তাহ | DNS, SSL, পোর্ট, ফায়ারওয়াল |
| ৩ | Linux-এ ASP.NET Core ও nopCommerce হোস্টিং | ৩ সপ্তাহ | সাইট হোস্টিং ও সার্ভিস ম্যানেজমেন্ট |
| ৪ | Windows Server ও IIS | ২–৩ সপ্তাহ | Windows-এ সাইট হোস্টিং |
| ৫ | Cloudflare | ১–২ সপ্তাহ | DNS, SSL, Tunnel, নিরাপত্তা |
| ৬ | ডাটাবেজ, ব্যাকআপ, সিকিউরিটি | ২ সপ্তাহ | প্রোডাকশন নিরাপদ রাখা |
| ৭ | স্ক্রিপ্টিং (Bash, PowerShell) ও Git | ২–৩ সপ্তাহ | কাজ অটোমেট করা |
| ৮ | CI/CD | ৩ সপ্তাহ | স্বয়ংক্রিয় ডিপ্লয়মেন্ট |
| ৯ | Docker | ৩ সপ্তাহ | কনটেইনারভিত্তিক ডিপ্লয়মেন্ট |
| ১০ | মনিটরিং ও লগিং | ২ সপ্তাহ | সমস্যা আগেভাগে শনাক্ত করা |
| ১১ | IaC (Terraform/Bicep), Ansible | ৩–৪ সপ্তাহ | অবকাঠামো কোড দিয়ে পরিচালনা |
| ১২ | Kubernetes | পরবর্তী পর্যায় | অপশনাল, উন্নত পর্যায় |

দৈনিক ১.৫–২ ঘণ্টা সময় দিলে ধাপ ১ থেকে ৬ শেষ হতে প্রায় ৩ মাস লাগে। এই ছয়টি ধাপ দৈনন্দিন সার্ভার পরিচালনার জন্য যথেষ্ট। পুরো রোডম্যাপ শেষ হতে আনুমানিক ৭–৯ মাস লাগে।

---

## ধাপ ১: Linux বেসিক

**শেখার বিষয়:**

- ফাইল সিস্টেম: `/etc`, `/var/www`, `/var/log`, `/home`। `ls`, `cd`, `cp`, `mv`, `rm`, `find`, `grep`
- ফাইল এডিট: শুরুতে `nano`, পরে বেসিক `vim`
- ইউজার ও পারমিশন: `chmod`, `chown`, `sudo`, ইউজার ও গ্রুপ (nopCommerce-এ পারমিশনজনিত সমস্যা বেশ সাধারণ)
- প্যাকেজ ম্যানেজমেন্ট: `apt update`, `apt install`
- প্রসেস: `ps`, `top`/`htop`, `kill`
- **systemd (সবচেয়ে গুরুত্বপূর্ণ):** `systemctl start/stop/restart/status/enable`, `journalctl -u <service> -f`
- ডিস্ক ও মেমরি: `df -h`, `du -sh`, `free -h`
- SSH: key-based লগইন, `scp`/`rsync` দিয়ে ফাইল আদান-প্রদান

**রিসোর্স:**

- [Linux Journey](https://linuxjourney.com): ফ্রি, শুরুর জন্য উপযোগী
- [OverTheWire: Bandit](https://overthewire.org/wargames/bandit/): গেমভিত্তিক কমান্ড অনুশীলন
- *The Linux Command Line* (William Shotts): ফ্রি বই
- KodeKloud / Udemy Linux কোর্স (পেইড, হ্যান্ডস-অন ল্যাবসহ)

**ল্যাব টাস্ক:** নতুন ইউজার তৈরি, SSH key দিয়ে লগইন সেটআপ, তারপর password লগইন নিষ্ক্রিয় করা।

---

## ধাপ ২: নেটওয়ার্কিং ও ওয়েবের ভিত্তি

**শেখার বিষয়:**

- IP, পোর্ট, TCP। কোন সার্ভিস কোন পোর্টে চলছে তা দেখার জন্য `ss -tulpn`
- **DNS:** A, CNAME, TXT, MX রেকর্ড। যাচাইয়ের জন্য `dig`, `nslookup`
- HTTP/HTTPS, স্ট্যাটাস কোড (502/503/504-এর অর্থ), SSL/TLS সার্টিফিকেট
- ফায়ারওয়াল: Linux-এ `ufw`, ক্লাউডে Security Group (যেমন Azure NSG)
- **রিভার্স প্রক্সি**: কী এবং কেন প্রয়োজন

**রিসোর্স:** [Cloudflare Learning Center](https://www.cloudflare.com/learning/): DNS, SSL, CDN সহজ ভাষায়

---

## ধাপ ৩: Linux-এ ASP.NET Core ও nopCommerce হোস্টিং

**ফ্লো:**

```
dotnet publish → সার্ভারে ফাইল পাঠানো → Kestrel অ্যাপ চালায়
→ systemd সার্ভিস অ্যাপকে সবসময় চালু রাখে → Nginx (রিভার্স প্রক্সি) → ইন্টারনেট / Cloudflare
```

**শেখার বিষয়:**

- সার্ভারে .NET runtime ইনস্টল করা
- systemd সার্ভিস ফাইল লেখা:

```ini
# /etc/systemd/system/mysite.service
[Unit]
Description=My ASP.NET Core Site

[Service]
WorkingDirectory=/var/www/mysite
ExecStart=/usr/bin/dotnet /var/www/mysite/MySite.dll
Restart=always
RestartSec=10
User=www-data
Environment=ASPNETCORE_ENVIRONMENT=Production
Environment=ASPNETCORE_URLS=http://localhost:5000

[Install]
WantedBy=multi-user.target
```

```bash
sudo systemctl daemon-reload
sudo systemctl enable --now mysite
sudo systemctl restart mysite
journalctl -u mysite -f
```

- Nginx server block: একই সার্ভারে একাধিক সাইট (ডোমেইন অনুযায়ী আলাদা পোর্টে)
- ASP.NET Core-এ `ForwardedHeaders` middleware (প্রক্সির পেছনে HTTPS সঠিকভাবে কাজ করার জন্য)
- nopCommerce: ডাটাবেজ সেটআপ (MySQL/PostgreSQL/SQL Server), `App_Data` ও `wwwroot`-এ রাইট পারমিশন, প্লাগইন ফোল্ডার

**রিসোর্স:**

- Microsoft Learn: *Host ASP.NET Core on Linux with Nginx*
- nopCommerce Docs: *Installing on Linux*

**ল্যাব টাস্ক:** একটি ডেমো ASP.NET Core অ্যাপ ও nopCommerce একই VM-এ আলাদা সাবডোমেইনে হোস্ট করা।

---

## ধাপ ৪: Windows Server ও IIS

**শেখার বিষয়:**

- IIS ইনস্টল, **ASP.NET Core Hosting Bundle**
- Site, **Application Pool** (".NET CLR: No Managed Code"), Bindings (হোস্টনেম, পোর্ট, SSL)
- `web.config` ও ANCM (in-process বনাম out-of-process)
- App Pool recycle ও সাইট রিস্টার্ট
- Windows Service: `sc.exe create`, `New-Service`, `services.msc`
- Event Viewer, stdout লগ চালু করা
- PowerShell বেসিক, RDP

**রিসোর্স:** Microsoft Learn: *Host ASP.NET Core on Windows with IIS*

**টিপ:** ক্লাউডে Windows VM-এর খরচ বেশি, ব্যবহার শেষে বন্ধ রাখা উচিত। লোকাল Windows মেশিনে IIS ফিচার চালু করেও অনুশীলন করা যায়।

---

## ধাপ ৫: Cloudflare

**পদ্ধতি A: DNS + Proxy (সবচেয়ে প্রচলিত)**

- ডোমেইন Cloudflare-এ যোগ করা, nameserver পরিবর্তন
- A রেকর্ডে সার্ভারের IP, **Proxied (কমলা মেঘ)** চালু
- SSL mode **Full (strict)**, সার্ভারে **Cloudflare Origin Certificate**
- সার্ভারের ফায়ারওয়ালে শুধু Cloudflare-এর IP রেঞ্জ থেকে 80/443 খোলা রাখা

**পদ্ধতি B: Cloudflare Tunnel (`cloudflared`)**

- সার্ভারে কোনো inbound পোর্ট খোলার প্রয়োজন নেই। সার্ভার নিজেই Cloudflare-এর সাথে সংযোগ তৈরি করে।
- `cloudflared` সার্ভিস হিসেবে চলে, কনফিগে hostname থেকে `localhost:5000` ম্যাপ করা থাকে
- Linux ও Windows উভয় প্ল্যাটফর্মে চলে

**আরও:** WAF রুল, ক্যাশিং রুল, Redirect Rules, ডিপ্লয়মেন্টের পর Cache Purge

**রিসোর্স:** [Cloudflare Docs](https://developers.cloudflare.com): SSL/TLS ও Cloudflare Tunnel সেকশন

---

## ধাপ ৬: ডাটাবেজ, ব্যাকআপ ও সিকিউরিটি

- SQL Server/MySQL বেসিক অ্যাডমিনিস্ট্রেশন: ইউজার, ব্যাকআপ, রিস্টোর
- `cron` (Linux) / Task Scheduler (Windows) দিয়ে স্বয়ংক্রিয় ব্যাকআপ
- হার্ডেনিং: SSH root লগইন বন্ধ, `fail2ban`, নিয়মিত আপডেট, unattended-upgrades
- Secrets (connection string, API key) কখনো Git-এ রাখা যাবে না

---

## ধাপ ৭: স্ক্রিপ্টিং ও Git

- **Bash:** ডিপ্লয় স্ক্রিপ্ট (ব্যাকআপ, নতুন ফাইল কপি, সার্ভিস রিস্টার্ট, হেলথ চেক)
- **PowerShell:** IIS সাইট ও App Pool স্ক্রিপ্টের মাধ্যমে তৈরি
- **Git:** branching, merge, Pull Request

---

## ধাপ ৮: CI/CD

- **GitHub Actions** অথবা **Azure DevOps Pipelines**
- Pipeline: build → test → publish → artifact → deploy (Linux-এ SSH/rsync, Windows-এ Web Deploy বা self-hosted agent)
- আলাদা Environment: Test → Staging → Production (approval সহ)

**রিসোর্স:** Microsoft Learn: AZ-400 লার্নিং পাথ, GitHub Actions Docs

---

## ধাপ ৯: Docker

- Image, container, volume, network
- ASP.NET Core অ্যাপের `Dockerfile`
- `docker compose` দিয়ে nopCommerce ও ডাটাবেজ একসাথে চালানো

**রিসোর্স:** TechWorld with Nana (YouTube), Docker অফিসিয়াল *Get Started*

---

## ধাপ ১০: মনিটরিং ও লগিং

- **Uptime Kuma**: সাইট ডাউন হলে অ্যালার্ট (শুরুর জন্য সহজ)
- Prometheus + Grafana, অথবা ক্লাউড মনিটরিং (যেমন Azure Monitor)
- logrotate। ডিস্ক পূর্ণ হয়ে যাওয়া প্রোডাকশন ডাউনটাইমের একটি সাধারণ কারণ।

---

## ধাপ ১১–১২: উন্নত পর্যায়

- **Terraform** / **Bicep**: ক্লাউড রিসোর্স কোডের মাধ্যমে তৈরি
- **Ansible**: একাধিক সার্ভার একসাথে কনফিগার করা
- **Kubernetes**: মৌলিক বিষয়গুলো দৃঢ় হওয়ার পরে

---

## সার্টিফিকেশন (অপশনাল)

1. **AZ-900**: Azure Fundamentals
2. **AZ-104**: Azure Administrator
3. **AZ-400**: DevOps Engineer Expert
4. Linux: **LFCS** অথবা **RHCSA**

---

## রেফারেন্স তালিকা

- [roadmap.sh/devops](https://roadmap.sh/devops): পূর্ণাঙ্গ DevOps রোডম্যাপ
- [Microsoft Learn](https://learn.microsoft.com): ASP.NET Core হোস্টিং, IIS, Azure
- [Linux Journey](https://linuxjourney.com), [OverTheWire Bandit](https://overthewire.org/wargames/bandit/)
- [Cloudflare Docs](https://developers.cloudflare.com), [Cloudflare Learning Center](https://www.cloudflare.com/learning/)
- [nopCommerce Documentation](https://docs.nopcommerce.com)
- KodeKloud: হ্যান্ডস-অন ল্যাব
- TechWorld with Nana: Docker, CI/CD, Kubernetes

---

## শুরু করার চেকলিস্ট

- [ ] ল্যাব VM তৈরি এবং Auto-shutdown চালু করা
- [ ] SSH key দিয়ে লগইন সেটআপ করা
- [ ] Linux Journey-র "Grasshopper" ও "Command Line" সেকশন সম্পন্ন করা
- [ ] `systemctl status ssh` ও `journalctl -u ssh` চালিয়ে আউটপুট বিশ্লেষণ করা
- [ ] শেখা বিষয়ের নোট লেখা শুরু করা
