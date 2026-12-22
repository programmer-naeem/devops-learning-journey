# DevOps Learning Journey 🚀

শূন্য থেকে DevOps শেখার একটি হাতে-কলমে, ধাপভিত্তিক গাইড। এখানে বিশেষ গুরুত্ব দেওয়া হয়েছে Linux ও Windows সার্ভারে **ASP.NET Core** ভিত্তিক ওয়েব অ্যাপ্লিকেশন (যেমন **nopCommerce**) হোস্ট ও পরিচালনা করার উপর।

## এই গাইড কাদের জন্য

- যেসব ডেভেলপার DevOps বা সার্ভার ম্যানেজমেন্ট শিখতে চান
- যাদের Linux বা Windows সার্ভারে ওয়েব অ্যাপ্লিকেশন হোস্ট, রিস্টার্ট ও ট্রাবলশুট করতে হয়
- যারা Cloudflare, CI/CD, Docker ও মনিটরিং পর্যায়ক্রমে শিখতে চান

## শেখা শেষে যা পারা যাবে

- Linux ও Windows Server পরিচালনা করা
- ASP.NET Core ও nopCommerce সাইট হোস্ট করা (টেস্ট, স্টেজিং, প্রোডাকশন)
- সার্ভিস তৈরি, রিস্টার্ট ও ট্রাবলশুট করা
- Cloudflare (DNS, SSL, Tunnel) এর সাথে সাইট যুক্ত করা
- CI/CD, Docker, মনিটরিং ও Infrastructure as Code (IaC) প্রয়োগ করা

## প্রস্তাবিত ল্যাব সেটআপ

- একটি ক্লাউড Linux VM (যেমন Azure, AWS, DigitalOcean)। Ubuntu LTS সুপারিশকৃত।
- Windows অংশের জন্য একটি Windows Server VM, অথবা লোকাল মেশিনে IIS
- খরচ নিয়ন্ত্রণে VM-এ **Auto-shutdown** চালু রাখা

## রোডম্যাপ ও অগ্রগতি

বিস্তারিত গাইডলাইন: [00-guideline.md](00-guideline.md)

| # | টপিক | অবস্থা |
|---|---|---|
| 01 | [Linux বেসিক](01-linux-basics/) | ⏳ চলছে (নোট ৬/৯ সেশন, প্র্যাকটিস চলবে) |
| 02 | নেটওয়ার্কিং ও ওয়েবের ভিত্তি | ⬜ বাকি |
| 03 | Linux-এ ASP.NET Core ও nopCommerce হোস্টিং | ⬜ বাকি |
| 04 | Windows Server ও IIS | ⬜ বাকি |
| 05 | Cloudflare | ⬜ বাকি |
| 06 | ডাটাবেজ, ব্যাকআপ ও সিকিউরিটি | ⬜ বাকি |
| 07 | স্ক্রিপ্টিং (Bash, PowerShell) ও Git | ⬜ বাকি |
| 08 | CI/CD | ⬜ বাকি |
| 09 | Docker | ⬜ বাকি |
| 10 | মনিটরিং ও লগিং | ⬜ বাকি |
| 11 | IaC (Terraform/Bicep) ও Ansible | ⬜ বাকি |
| 12 | Kubernetes (অপশনাল) | ⬜ বাকি |

অবস্থা: ⬜ বাকি · ⏳ চলছে · ✅ শেষ

## রিপোজিটরির কাঠামো

```
devops-learning-journey/
├── README.md              # পরিচিতি, রোডম্যাপ, অগ্রগতি
├── 00-guideline.md        # বিস্তারিত লার্নিং গাইডলাইন
├── 01-linux-basics/       # প্রতিটি টপিকের নিজস্ব ফোল্ডার
│   ├── README.md          #   ধারণা, কমান্ড ও ব্যাখ্যা
│   ├── exercises.md       #   হ্যান্ডস-অন অনুশীলন
│   └── configs/           #   উদাহরণ কনফিগ ফাইল (প্রয়োজনে)
├── ...
├── runbooks/              # ধাপে ধাপে কাজের নির্দেশনা (যেমন: নতুন সাইট হোস্ট করা)
└── cheatsheets/           # দ্রুত রেফারেন্স (linux, systemctl, powershell ...)
```

প্রতিটি টপিক সম্পন্ন হলে তার ফোল্ডার যুক্ত করা হয়।

## শেখার পদ্ধতি

1. একটি টপিকের মূল ধারণা বোঝা
2. ল্যাব VM-এ হ্যান্ডস-অন অনুশীলন
3. কমান্ড প্র্যাকটিস, ইচ্ছাকৃতভাবে কিছু ভাঙা এবং ট্রাবলশুট করা
4. শেখা বিষয় নোট ও runbook আকারে লিখে রাখা

## ⚠️ নিরাপত্তা নোট

এই রিপোজিটরিতে কোনো আসল সার্ভারের IP, ডোমেইন, পাসওয়ার্ড, API key বা connection string রাখা হয় না। সব উদাহরণে `example.com`, `10.0.0.x` এর মতো ডামি মান ব্যবহৃত হয়েছে।

## চিটশিট

- [Linux কমান্ড](cheatsheets/linux-commands.md)

## মূল রেফারেন্স

- [roadmap.sh/devops](https://roadmap.sh/devops)
- [Microsoft Learn](https://learn.microsoft.com)
- [Linux Journey](https://linuxjourney.com)
- [Cloudflare Docs](https://developers.cloudflare.com)
- [nopCommerce Documentation](https://docs.nopcommerce.com)

## অবদান

ভুল সংশোধন বা উন্নতির পরামর্শ থাকলে Issue বা Pull Request স্বাগত।
