# 01 · Linux বেসিক

সার্ভার পরিচালনার ভিত্তি। এখানে Linux (Ubuntu LTS) সার্ভারে কমান্ড লাইন দিয়ে কাজ করার মৌলিক দক্ষতা ধাপে ধাপে শেখানো হয়েছে।

হাতে-কলমে অনুশীলন: [exercises.md](exercises.md) · দ্রুত রেফারেন্স: [../cheatsheets/linux-commands.md](../cheatsheets/linux-commands.md)

## সেশন তালিকা

| সেশন | টপিক | অবস্থা |
|---|---|---|
| ১ | [ফাইল সিস্টেমে চলাফেরা](#সেশন-১-ফাইল-সিস্টেমে-চলাফেরা) | ✅ |
| ২ | [ফাইল ও ফোল্ডার নিয়ে কাজ](#সেশন-২-ফাইল-ও-ফোল্ডার-নিয়ে-কাজ) | ✅ |
| ৩ | [খোঁজা ও ফিল্টার করা](#সেশন-৩-খোঁজা-ও-ফিল্টার-করা) (`find`, `grep`, pipe) | 📝 |
| ৪ | [ইউজার ও পারমিশন](#সেশন-৪-ইউজার-ও-পারমিশন) | 📝 |
| ৫ | [প্যাকেজ ম্যানেজমেন্ট](#সেশন-৫-প্যাকেজ-ম্যানেজমেন্ট-apt) (`apt`) | 📝 |
| ৬ | [প্রসেস ও রিসোর্স মনিটরিং](#সেশন-৬-প্রসেস-ও-রিসোর্স-মনিটরিং) | 📝 |
| ৭ | [systemd ও সার্ভিস ম্যানেজমেন্ট ⭐](#সেশন-৭-systemd-ও-সার্ভিস-ম্যানেজমেন্ট-) | 📝 |
| ৮ | [SSH বিস্তারিত](#সেশন-৮-ssh-বিস্তারিত) | 📝 |
| ৯ | [রিভিশন ও মিনি প্রজেক্ট ("broken server" ঠিক করা)](#সেশন-৯-রিভিশন-ও-মিনি-প্রজেক্ট) | 📝 |

✅ শেষ · 📝 নোট তৈরি, প্র্যাকটিস বাকি · ⬜ বাকি

---

## সেশন ১: ফাইল সিস্টেমে চলাফেরা

**লক্ষ্য:** সার্ভারে কোথায় কী থাকে তা চেনা, ফাইল পড়া এবং লগ দেখা। এই সেশনে কিছু পরিবর্তন করা হয় না, শুধু দেখা ও পড়া।

### ১.১ Linux ফাইল সিস্টেমের কাঠামো

Linux-এ `C:`, `D:` এর মতো আলাদা ড্রাইভ নেই। সবকিছু একটি মাত্র root `/` থেকে শুরু হয়।

| Windows | Linux | কী থাকে |
|---|---|---|
| `C:\` | `/` | root, সবকিছুর শুরু |
| `C:\Users\<name>` | `/home/<name>` (শর্টকাট `~`) | ইউজারের নিজস্ব ফাইল |
| `C:\Program Files` | `/usr`, `/usr/bin` | ইনস্টল করা প্রোগ্রাম |
| রেজিস্ট্রি / কনফিগ | `/etc` | সিস্টেম ও সার্ভিসের কনফিগ ফাইল |
| Event Viewer | `/var/log`, `journalctl` | লগ |
| `C:\inetpub\wwwroot` | `/var/www` | ওয়েবসাইটের ফাইল (প্রচলিত অবস্থান) |
| `%TEMP%` | `/tmp` | অস্থায়ী ফাইল |

গুরুত্বপূর্ণ কিছু ফাইল:

| ফাইল | কাজ |
|---|---|
| `/etc/os-release` | OS-এর নাম ও ভার্সন |
| `/etc/hostname` | সার্ভারের নাম |
| `/etc/passwd` | সিস্টেমের সব ইউজার (মানুষ ও সার্ভিস, যেমন `www-data`) |
| `/etc/ssh/sshd_config` | SSH সার্ভারের কনফিগ |
| `/etc/ssh/sshd_config.d/` | অতিরিক্ত SSH কনফিগ। মূল ফাইলের সেটিং ওভাররাইড করতে পারে। |
| `/var/log/auth.log` | লগইন ও `sudo` ব্যবহারের লগ |

### ১.২ মৌলিক নিয়ম

- **Case-sensitive:** `File.txt` ও `file.txt` দুটি আলাদা ফাইল।
- **লুকানো ফাইল** `.` দিয়ে শুরু হয়, যেমন `.bashrc`, `.ssh/`। এগুলো দেখতে `ls -a` লাগে।
- **Absolute path** `/` দিয়ে শুরু হয়, যেমন `/var/log`। **Relative path** বর্তমান অবস্থান থেকে ধরা হয়, যেমন `../log`।
- বিশেষ চিহ্ন: `.` মানে বর্তমান ফোল্ডার, `..` মানে উপরের ফোল্ডার, `~` মানে home ফোল্ডার।

### ১.৩ নেভিগেশন

```bash
pwd            # বর্তমান অবস্থান
whoami         # বর্তমান ইউজার
hostname       # সার্ভারের নাম

ls             # ফাইল তালিকা
ls -l          # বিস্তারিত (পারমিশন, মালিক, সাইজ, তারিখ)
ls -la         # লুকানো ফাইলসহ
ls -lah        # সাইজ মানুষের পড়ার উপযোগী (K, M, G)

cd /var/log    # absolute path
cd ..          # এক ধাপ উপরে
cd -           # আগের ফোল্ডারে ফেরা
cd             # home-এ ফেরা (cd ~ এর সমান)
```

`ls -l` আউটপুটের প্রথম অক্ষর: `d` মানে ফোল্ডার, `-` মানে সাধারণ ফাইল, `l` মানে symlink।

### ১.৪ ফাইল পড়া

```bash
cat /etc/os-release         # পুরো ফাইল দেখায়
head -n 5 /etc/passwd       # প্রথম ৫ লাইন
tail -n 3 /etc/passwd       # শেষ ৩ লাইন
wc -l /etc/passwd           # লাইন সংখ্যা
file /usr/bin/ls            # ফাইলের ধরন
less /etc/ssh/sshd_config   # বড় ফাইল পেজ করে পড়া
```

`less`-এর ভেতরের কী-গুলো:

| কী | কাজ |
|---|---|
| `Space` / `b` | পরের / আগের পেজ |
| `/শব্দ` তারপর `Enter` | খোঁজা |
| `n` | পরের মিল |
| `g` / `G` | শুরু / শেষ |
| `q` | বের হওয়া |

### ১.৫ লগ দেখা: ট্রাবলশুটিংয়ের প্রথম ধাপ

```bash
ls -lh /var/log
sudo tail -n 20 /var/log/auth.log
sudo tail -f /var/log/auth.log     # লাইভ দেখা, Ctrl+C দিয়ে থামানো
sudo journalctl -u ssh -n 20       # systemd journal থেকে নির্দিষ্ট সার্ভিসের লগ
```

`tail -f` দিয়ে লগ লাইভ দেখা যায়। অ্যাপ্লিকেশনের এরর সরাসরি দেখার সবচেয়ে প্রচলিত উপায় এটাই।

> **নিরাপত্তা পর্যবেক্ষণ:** ইন্টারনেটে খোলা যেকোনো সার্ভারের `auth.log`-এ অচেনা IP থেকে `Invalid user` বা `Failed password` এন্ট্রি দেখা যায়। এগুলো স্বয়ংক্রিয় বটের brute-force চেষ্টা। এ কারণেই password লগইন বন্ধ রেখে শুধু SSH key ব্যবহার করা উচিত। অনেক ক্লাউড Ubuntu image-এ `/etc/ssh/sshd_config.d/` এর ভেতরের ফাইলে `PasswordAuthentication no` ডিফল্টভাবে সেট থাকে।

### ১.৬ সাহায্য পাওয়া ও শর্টকাট

```bash
ls --help
man ls        # পূর্ণ ম্যানুয়াল, q দিয়ে বের হওয়া
```

| শর্টকাট | কাজ |
|---|---|
| `Tab` | কমান্ড বা পাথ অটো-কমপ্লিট |
| `↑` / `↓` | আগের কমান্ড |
| `Ctrl+C` | চলমান কমান্ড থামানো |
| `Ctrl+L` | স্ক্রিন পরিষ্কার |
| `Ctrl+R` | কমান্ড হিস্ট্রিতে খোঁজা |

---

## সেশন ২: ফাইল ও ফোল্ডার নিয়ে কাজ

**লক্ষ্য:** ফাইল ও ফোল্ডার তৈরি, কপি, সরানো, এডিট ও মুছে ফেলা। শেষে একটি ডিপ্লয় ও রোলব্যাক সিমুলেশন।

### ২.১ মৌলিক কমান্ড

| কাজ | কমান্ড | Windows-এ সমতুল্য |
|---|---|---|
| ফোল্ডার তৈরি | `mkdir dir`, নেস্টেড ফোল্ডারের জন্য `mkdir -p a/b/c` | `md` |
| খালি ফাইল তৈরি | `touch file.txt` | — |
| কপি | `cp a b`, ফোল্ডারের জন্য `cp -r src dst` | `copy`, `xcopy` |
| সরানো / রিনেম | `mv a b` | `move`, `ren` |
| মুছে ফেলা | `rm file`, ফোল্ডারের জন্য `rm -r dir` | `del`, `rmdir /s` |
| খালি ফোল্ডার মোছা | `rmdir dir` | `rmdir` |
| দুই ফাইলের পার্থক্য | `diff a b` | `fc` |

`mkdir -p` প্রয়োজনীয় সব parent ফোল্ডার একসাথে তৈরি করে। এটা ছাড়া parent না থাকলে `No such file or directory` এরর আসে।

### ২.২ Redirection: ফাইলে লেখা

```bash
echo "Version 1" > version.txt         # ওভাররাইট: আগের সব লেখা মুছে যায়
echo "Deployed on $(date)" >> version.txt   # append: শেষে যোগ হয়
```

> ⚠️ ভুল করে `>` ব্যবহার করলে ফাইলের পুরো আগের লেখা হারিয়ে যায়।

`$(...)` হলো command substitution। ভেতরের কমান্ডের আউটপুট ওই জায়গায় বসে যায়।

### ২.৩ Wildcard

| চিহ্ন | মানে | উদাহরণ |
|---|---|---|
| `*` | যেকোনো সংখ্যক অক্ষর | `*.log` |
| `?` | ঠিক একটি অক্ষর | `app?.log` |
| `{a,b}` | তালিকা বিস্তার (brace expansion) | `mkdir -p site/{releases,shared,backups}` |

### ২.৪ nano এডিটর

```bash
nano file.txt
```

| শর্টকাট | কাজ |
|---|---|
| `Ctrl+O` তারপর `Enter` | সেভ |
| `Ctrl+X` | বের হওয়া |
| `Ctrl+W` | খোঁজা |
| `Ctrl+K` / `Ctrl+U` | লাইন কাটা / পেস্ট |

### ২.৫ নিরাপদে মোছা: `rm` এর নিয়ম

- Linux-এ **Recycle Bin নেই।** `rm` দিয়ে মোছা ফাইল ফেরত আনা যায় না।
- মোছার আগে একই প্যাটার্ন দিয়ে `ls` চালিয়ে দেখে নিতে হবে কী মুছতে যাচ্ছ। যেমন `rm app*.log` চালানোর আগে `ls app*.log`।
- নিশ্চিত না হলে `rm -i` ব্যবহার করতে হবে, এটা প্রতিটা ফাইলের আগে নিশ্চিতকরণ চায়।
- `sudo rm -rf` চালানোর আগে পাথ দুবার যাচাই করতে হবে। একটা ভুল স্পেস বা `/` পুরো সিস্টেম মুছে দিতে পারে।

### ২.৬ পরিবর্তনের আগে ব্যাকআপ

কনফিগ ফাইল এডিটের আগে তারিখসহ ব্যাকআপ নেওয়া একটি স্ট্যান্ডার্ড অভ্যাস:

```bash
cp appsettings.json appsettings.json.bak-$(date +%F)    # যেমন .bak-2026-12-09
nano appsettings.json
diff appsettings.json appsettings.json.bak-$(date +%F)  # কী বদলেছে যাচাই
```

### ২.৭ ডিপ্লয় ও রোলব্যাকের মূল ধারণা

একটি প্রচলিত ফোল্ডার কাঠামো:

```
mysite/
├── releases/     # প্রতিটি ভার্সন আলাদা ফোল্ডারে (v1, v2 ...)
├── shared/       # সব ভার্সনে একই থাকে (যেমন appsettings.json, uploads)
├── backups/      # ডিপ্লয়ের আগের লাইভ সাইটের কপি
└── current/      # লাইভ সাইট
```

ডিপ্লয়ের ধাপ:

1. বর্তমান লাইভ সাইটের ব্যাকআপ নেওয়া:
   ```bash
   mv current backups/current-$(date +%F-%H%M)
   ```
2. নতুন ভার্সন লাইভ করা:
   ```bash
   cp -r releases/v2 current
   ```
3. সাইট ঠিকমতো চলছে কি না যাচাই করা।
4. সমস্যা হলে রোলব্যাক:
   ```bash
   rm -r current
   cp -r backups/current-<timestamp> current
   ```

> **খেয়াল রাখো:** `current` ফোল্ডার আগে থেকেই থাকলে `cp -r src current` চালালে নতুন কপিটা `current/src`-এর ভেতরে তৈরি হয়, `current`-কে প্রতিস্থাপন করে না। তাই রোলব্যাকের আগে `current` সরানো বা মুছে ফেলা জরুরি।

পরবর্তী ধাপে এই প্রক্রিয়া symlink ও স্ক্রিপ্ট দিয়ে আরও নিরাপদ ও স্বয়ংক্রিয় করা হবে।

### ২.৮ `sudo` এর প্রাথমিক ধারণা

`/var`, `/etc` এর মতো সিস্টেম ফোল্ডারের মালিক `root`। সাধারণ ইউজার সেখানে কিছু লিখতে গেলে `Permission denied` এরর আসে।

```bash
mkdir /var/www              # Permission denied
sudo mkdir -p /var/www/demo # root অধিকার নিয়ে চালানো
```

`sudo` শুধু প্রয়োজনের সময় ব্যবহার করতে হবে। সব কমান্ড অভ্যাসবশত `sudo` দিয়ে চালানো ঝুঁকিপূর্ণ। পারমিশন ব্যবস্থা সেশন ৪-এ বিস্তারিত আছে।

---

## সেশন ৩: খোঁজা ও ফিল্টার করা

**লক্ষ্য:** সার্ভারে ফাইল খুঁজে বের করা, ফাইলের ভেতরের লেখা খোঁজা, আর কয়েকটি কমান্ড জোড়া দিয়ে কাজ করা।

সহজ করে মনে রাখো: **`find` ফাইল খোঁজে, `grep` ফাইলের ভেতরের লেখা খোঁজে, `|` এক কমান্ডের ফলাফল আরেক কমান্ডে পাঠায়।**

### ৩.১ `find`: ফাইল খোঁজা

গঠন: `find <কোথায়> <কী শর্তে>`

```bash
find /etc -name "*.conf"           # নাম দিয়ে
find /etc -iname "*SSH*"           # বড়-ছোট হাতের অক্ষর না মেনে
find /var/log -type f              # শুধু ফাইল (d দিলে শুধু ফোল্ডার)
find /var/log -type f -size +10M   # ১০ MB-এর বড় ফাইল
find /var/log -type f -mtime -1    # গত ২৪ ঘণ্টায় বদলেছে
find /var/log -type f -mtime +7    # ৮ দিন বা তার বেশি পুরোনো
find /etc -name "*.conf" 2>/dev/null   # "Permission denied" লাইনগুলো লুকানো
```

পাওয়া ফাইলের উপর কাজ চালানো:

```bash
find . -name "*.log" -exec ls -lh {} \;    # {} মানে পাওয়া ফাইলটি
find . -name "*.tmp" -delete               # ⚠️ সাথে সাথে মুছে ফেলে
```

> ⚠️ `-delete` দেওয়ার আগে ঠিক একই কমান্ড `-delete` ছাড়া চালিয়ে তালিকা দেখে নাও।

### ৩.২ `grep`: লেখা খোঁজা

গঠন: `grep <কী খুঁজবে> <কোন ফাইলে>`

```bash
grep "error" app.log          # যেসব লাইনে error আছে
grep -i "error" app.log       # Error, ERROR সবই
grep -n "error" app.log       # লাইন নম্বরসহ
grep -c "error" app.log       # কয়টি লাইনে আছে
grep -v "INFO" app.log        # যেসব লাইনে INFO নেই
grep -r "ConnectionStrings" /var/www    # ফোল্ডারের সব ফাইলে
grep -E "error|warn" app.log  # যেকোনো একটি থাকলেই
grep -A 3 "Exception" app.log # মিল পাওয়া লাইনের পরের ৩ লাইনও (-B দিলে আগের)
```

### ৩.৩ Pipe `|`

```bash
ls /etc | wc -l                    # /etc-তে কয়টি জিনিস
cat /etc/passwd | grep bash        # bash ব্যবহার করা ইউজার
history | grep apt                 # আগে চালানো apt কমান্ড
```

কাজে লাগে এমন কিছু ফিল্টার:

| কমান্ড | কাজ |
|---|---|
| `sort` | সাজানো (`-n` সংখ্যা হিসেবে, `-r` উল্টো, `-h` K/M/G বোঝে) |
| `uniq -c` | পাশাপাশি থাকা একই লাইন গোনা (তাই আগে `sort` লাগে) |
| `cut -d: -f1` | `:` দিয়ে ভাগ করে ১ নম্বর অংশ |
| `awk '{print $1}'` | ফাঁকা দিয়ে ভাগ করে ১ নম্বর কলাম |

বাস্তব উদাহরণ, কোন IP থেকে সবচেয়ে বেশি ভুল লগইন চেষ্টা হচ্ছে:

```bash
sudo grep "Failed password" /var/log/auth.log | grep -oE "from [0-9.]+" | sort | uniq -c | sort -nr | head
```

`-o` মানে পুরো লাইন না দেখিয়ে শুধু মিলে যাওয়া অংশ দেখানো।

### ৩.৪ আউটপুট ফাইলে রাখা

```bash
grep -i error app.log > errors.txt      # ফলাফল ফাইলে
command 2> err.txt                      # শুধু এরর ফাইলে
command > all.txt 2>&1                  # ফলাফল ও এরর দুটোই
```

---

## সেশন ৪: ইউজার ও পারমিশন

**লক্ষ্য:** কে কোন ফাইল পড়তে, লিখতে বা চালাতে পারবে তা বোঝা ও ঠিক করা। ওয়েবসাইটের অনেক সমস্যার কারণ ভুল পারমিশন।

### ৪.১ ইউজার ও গ্রুপ

- **root:** সব কিছু করতে পারে।
- **সাধারণ ইউজার:** নিজের ফাইল নিয়ে কাজ করে, দরকারে `sudo` ব্যবহার করে।
- **সার্ভিস ইউজার:** যেমন `www-data`। ওয়েব অ্যাপ এই ইউজার দিয়ে চালানো হয়, যাতে অ্যাপ হ্যাক হলেও পুরো সার্ভার হাতছাড়া না হয়।
- **গ্রুপ:** কয়েকজন ইউজারকে একসাথে অনুমতি দেওয়ার উপায়।

```bash
id                              # আমি কে, কোন কোন গ্রুপে
sudo adduser devuser            # নতুন ইউজার (প্রশ্ন করে সব সেট করে)
sudo usermod -aG sudo devuser   # sudo গ্রুপে যোগ
groups devuser                  # ইউজারের গ্রুপ
sudo passwd devuser             # পাসওয়ার্ড বদলানো
su - devuser                    # ওই ইউজার হয়ে যাওয়া (exit দিলে ফেরা)
sudo deluser --remove-home devuser   # ইউজার ও তার home মোছা
```

> ⚠️ `usermod -G` লেখার সময় `-a` বাদ দিলে আগের সব গ্রুপ থেকে ইউজার বের হয়ে যায়। সবসময় `-aG`। গ্রুপ বদলানোর পর ইউজারকে আবার লগইন করতে হয়।

সার্ভিস ইউজার বানানো (লগইন করতে পারবে না):

```bash
sudo useradd --system --no-create-home --shell /usr/sbin/nologin mysvc
```

### ৪.২ পারমিশন পড়া

```
-rwxr-x--- 1 devuser www-data 120 Dec 22 10:00 run.sh
│└┬┘└┬┘└┬┘   মালিক    গ্রুপ
│ │  │  └── others: বাকি সবাই
│ │  └───── group: গ্রুপের সদস্য
│ └──────── owner: মালিক
└────────── ধরন (- ফাইল, d ফোল্ডার, l symlink)
```

| অক্ষর | মান | ফাইলে | ফোল্ডারে |
|---|---|---|---|
| `r` | ৪ | পড়া | ভেতরের নাম দেখা |
| `w` | ২ | লেখা | ভেতরে ফাইল তৈরি ও মোছা |
| `x` | ১ | চালানো | ভেতরে ঢোকা (`cd`) |

তিনটি সংখ্যা যোগ করে পারমিশন লেখা হয়। যেমন `rwx` = ৪+২+১ = ৭, `r-x` = ৫।

| সংখ্যা | মানে | কোথায় ব্যবহার |
|---|---|---|
| `755` | মালিক সব, বাকিরা পড়া ও ঢোকা | ফোল্ডার, স্ক্রিপ্ট |
| `644` | মালিক পড়া-লেখা, বাকিরা পড়া | সাধারণ ফাইল |
| `640` | মালিক পড়া-লেখা, গ্রুপ পড়া | গোপন কনফিগ |
| `600` | শুধু মালিক | SSH private key |
| `700` | শুধু মালিক | `~/.ssh` ফোল্ডার |

### ৪.৩ `chmod` ও `chown`

```bash
chmod 640 appsettings.json          # সংখ্যা দিয়ে
chmod +x deploy.sh                  # চালানোর অনুমতি যোগ
chmod o-r secret.txt                # others-এর পড়া বন্ধ

sudo chown www-data:www-data file          # মালিক ও গ্রুপ বদলানো
sudo chown -R www-data:www-data /var/www/mysite   # ফোল্ডারের ভেতরের সবকিছু
```

ওয়েবসাইটে প্রচলিত নিয়ম: অ্যাপ কোড পড়তে পারবে, কিন্তু শুধু যেখানে দরকার (যেমন uploads, logs) সেখানে লিখতে পারবে।

> ⚠️ `chmod -R 777` দিয়ে কখনো সমস্যা "ঠিক" করা যাবে না। এতে সবাই সবকিছু বদলাতে ও চালাতে পারে।

`Permission denied` পেলে দেখো:

```bash
ls -l <file>          # কার ফাইল, কী পারমিশন
namei -l /পুরো/পাথ    # পথের কোন ফোল্ডারে আটকাচ্ছে
```

---

## সেশন ৫: প্যাকেজ ম্যানেজমেন্ট (`apt`)

**লক্ষ্য:** সফটওয়্যার ইনস্টল, আপডেট ও মুছে ফেলা।

`apt` অনেকটা সফটওয়্যারের দোকানের মতো। **repository** থেকে প্যাকেজ এনে ইনস্টল করে, আর প্যাকেজ যা যা চায় (dependency) সেগুলোও সাথে আনে।

### ৫.১ প্রতিদিনের কমান্ড

```bash
sudo apt update              # প্যাকেজের তালিকা রিফ্রেশ (কিছু ইনস্টল হয় না)
apt list --upgradable        # কোনগুলোর নতুন ভার্সন আছে
sudo apt upgrade             # ইনস্টল করা প্যাকেজ আপডেট

apt search nginx             # খোঁজা
apt show nginx               # বিস্তারিত
sudo apt install nginx       # ইনস্টল
sudo apt install -y tree htop   # একসাথে কয়েকটি, প্রশ্ন ছাড়া

sudo apt remove nginx        # মোছা, কনফিগ থেকে যায়
sudo apt purge nginx         # কনফিগসহ মোছা
sudo apt autoremove          # আর দরকার নেই এমন dependency মোছা
```

`update` আর `upgrade` গুলিয়ে ফেলো না: **`update` শুধু খবর আনে, `upgrade` আসলে বদলায়।** তাই ইনস্টলের আগে সাধারণত `update` চালানো হয়।

### ৫.২ খোঁজখবর নেওয়া

```bash
apt list --installed | grep nginx   # ইনস্টল আছে কি না
apt policy nginx                    # কোন ভার্সন, কোন repository থেকে
dpkg -L nginx                       # প্যাকেজের ফাইলগুলো কোথায় গেল
dpkg -S /usr/bin/ls                 # ফাইলটি কোন প্যাকেজের
```

### ৫.৩ সার্ভারে সাবধানতা

- প্রোডাকশনে `upgrade` চালানোর আগে ব্যাকআপ নাও এবং আগে টেস্ট সার্ভারে দেখো।
- নির্দিষ্ট প্যাকেজ আটকে রাখতে: `sudo apt-mark hold nginx` (ছাড়তে `unhold`)।
- আপডেটের পর রিস্টার্ট লাগবে কি না: `ls /var/run/reboot-required` (ফাইল থাকলে লাগবে)।
- `Could not get lock` এরর মানে অন্য কোনো `apt` চলছে (প্রায়ই স্বয়ংক্রিয় আপডেট)। অপেক্ষা করো, lock ফাইল মুছে দিও না।
- repository-গুলোর ঠিকানা থাকে `/etc/apt/sources.list` ও `/etc/apt/sources.list.d/`-এ। অচেনা repository যোগ করো না।
- স্ক্রিপ্টে `apt`-এর বদলে `apt-get` ব্যবহার করা হয়, কারণ তার আচরণ স্থিতিশীল।

---

## সেশন ৬: প্রসেস ও রিসোর্স মনিটরিং

**লক্ষ্য:** সার্ভারে কী চলছে, CPU, মেমরি ও ডিস্ক কতটা ভরা, আর আটকে যাওয়া প্রোগ্রাম বন্ধ করা।

**প্রসেস** মানে চলমান একটি প্রোগ্রাম। প্রতিটির একটি নম্বর আছে, নাম **PID**।

### ৬.১ প্রসেস দেখা

```bash
ps aux                        # সব প্রসেস
ps aux | grep nginx           # নির্দিষ্ট প্রোগ্রাম
pgrep -a nginx                # শুধু PID ও কমান্ড
ps aux --sort=-%cpu | head    # সবচেয়ে বেশি CPU খাচ্ছে
ps aux --sort=-%mem | head    # সবচেয়ে বেশি মেমরি খাচ্ছে
top                           # লাইভ (q বের হওয়া, P CPU, M মেমরি অনুযায়ী সাজানো)
htop                          # আরও সুন্দর (না থাকলে sudo apt install htop)
```

### ৬.২ প্রসেস বন্ধ করা

```bash
kill <PID>        # ভদ্রভাবে বন্ধ হতে বলা (SIGTERM)
kill -9 <PID>     # জোর করে বন্ধ (SIGKILL), শেষ উপায়
pkill nginx       # নাম দিয়ে
```

আগে সাধারণ `kill` দাও, যাতে প্রোগ্রাম ডেটা সেভ করে বন্ধ হতে পারে। সার্ভিস হিসেবে চলা প্রোগ্রাম বন্ধ করতে `systemctl` ব্যবহার করা হয় (সেশন ৭)।

Background-এ চালানো:

```bash
sleep 300 &       # পেছনে চালানো
jobs              # তালিকা
fg %1             # সামনে আনা (তারপর Ctrl+C)
nohup ./run.sh &  # টার্মিনাল বন্ধ করলেও চলবে
```

### ৬.৩ রিসোর্স দেখা

```bash
df -h                      # ডিস্ক কতটা ভরা
du -sh /var/log            # একটি ফোল্ডারের সাইজ
sudo du -h --max-depth=1 /var | sort -hr | head   # কোন ফোল্ডার বেশি জায়গা খাচ্ছে
free -h                    # মেমরি ("available" কলামটি দেখো)
uptime                     # কতক্ষণ চলছে ও load average
nproc                      # CPU core কয়টি
sudo ss -tulpn             # কোন পোর্টে কোন প্রোগ্রাম শুনছে
```

**load average** তিনটি সংখ্যা: গত ১, ৫ ও ১৫ মিনিটের গড়। মোটামুটি হিসেবে সংখ্যাটি core সংখ্যার চেয়ে অনেকক্ষণ বেশি থাকলে সার্ভার চাপে আছে।

Linux খালি মেমরি cache হিসেবে ব্যবহার করে, তাই `free` কম দেখলেই ভয় নেই। `available` কম কি না সেটাই আসল।

### ৬.৪ "সাইট স্লো বা বন্ধ" হলে প্রথমে কী দেখবে

1. `df -h`: ডিস্ক ভরে গেছে?
2. `free -h`: মেমরি শেষ?
3. `uptime` ও `top`: CPU চাপে?
4. `sudo ss -tulpn`: অ্যাপ পোর্টে শুনছে?
5. লগ: `journalctl -u <service> -n 50`
6. মেমরি শেষ হয়ে প্রসেস হঠাৎ বন্ধ হয়েছে কি না: `sudo dmesg | grep -i "out of memory"`

---

## সেশন ৭: systemd ও সার্ভিস ম্যানেজমেন্ট ⭐

**লক্ষ্য:** সার্ভিস চালু, বন্ধ, রিস্টার্ট করা এবং নিজের অ্যাপকে সার্ভিস বানানো।

**সার্ভিস** মানে পেছনে চলতে থাকা প্রোগ্রাম, যেমন nginx বা তোমার ওয়েব অ্যাপ। **systemd** এগুলো চালায়, ক্র্যাশ করলে আবার চালু করে, আর সার্ভার বুট হলে নিজে থেকে শুরু করে। Windows-এর `services.msc`-এর মতো।

### ৭.১ প্রতিদিনের কমান্ড

```bash
systemctl status nginx          # চলছে কি না, সাথে শেষ কিছু লগ
sudo systemctl start nginx      # চালু
sudo systemctl stop nginx       # বন্ধ
sudo systemctl restart nginx    # বন্ধ করে আবার চালু
sudo systemctl reload nginx     # বন্ধ না করে কনফিগ নতুন করে পড়া
sudo systemctl enable nginx     # বুটের সময় নিজে চালু হবে
sudo systemctl disable nginx    # বুটের সময় চালু হবে না
sudo systemctl enable --now nginx   # enable + start একসাথে
systemctl is-active nginx
systemctl is-enabled nginx
systemctl --failed              # কোন কোন সার্ভিস ফেল করে আছে
```

**`start` মানে এখন চালানো, `enable` মানে বুটে চালানো।** দুটো আলাদা।

nginx-এর কনফিগ বদলালে আগে যাচাই, তারপর reload:

```bash
sudo nginx -t && sudo systemctl reload nginx
```

### ৭.২ লগ: `journalctl`

```bash
sudo journalctl -u nginx              # একটি সার্ভিসের সব লগ
sudo journalctl -u nginx -n 50        # শেষ ৫০ লাইন
sudo journalctl -u nginx -f           # লাইভ
sudo journalctl -u nginx --since "10 min ago"
sudo journalctl -p err -b             # এই বুটের সব এরর
```

### ৭.৩ নিজের সার্ভিস বানানো

ফাইল: `/etc/systemd/system/myapp.service`

```ini
[Unit]
Description=My demo web app
After=network.target

[Service]
User=www-data
WorkingDirectory=/opt/myapp
ExecStart=/usr/bin/python3 -m http.server 5000 --bind 127.0.0.1
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
```

| লাইন | মানে |
|---|---|
| `After=` | কোনটির পরে চালু হবে |
| `User=` | কোন ইউজার দিয়ে চলবে (root নয়) |
| `WorkingDirectory=` | কোন ফোল্ডার থেকে চলবে |
| `ExecStart=` | চালানোর কমান্ড, পুরো পাথ দিয়ে লেখাই ভালো |
| `Restart=always` | বন্ধ হয়ে গেলে আবার চালু করবে |
| `WantedBy=` | `enable` করলে বুটের কোন ধাপে চালু হবে |

সার্ভিস ফাইল তৈরি বা বদলানোর পর:

```bash
sudo systemctl daemon-reload     # systemd-কে নতুন ফাইল পড়তে বলা
sudo systemctl enable --now myapp
systemctl status myapp
```

ASP.NET Core অ্যাপের বেলায় মূলত `ExecStart=/usr/bin/dotnet /var/www/mysite/MySite.dll` হবে। বিস্তারিত টপিক ৩-এ।

### ৭.৪ সার্ভিস চালু না হলে

1. `systemctl status myapp`
2. `sudo journalctl -u myapp -n 50`
3. প্রচলিত কারণ:

| দেখা যায় | সম্ভাব্য কারণ |
|---|---|
| `status=203/EXEC` | `ExecStart`-এর পাথ ভুল বা চালানো যায় না |
| `status=200/CHDIR` | `WorkingDirectory` নেই বা অনুমতি নেই |
| `status=217/USER` | `User=` এ দেওয়া ইউজার নেই |
| `Address already in use` | পোর্ট আগে থেকেই ব্যস্ত (`sudo ss -tulpn`) |
| `Permission denied` | ফাইল বা ফোল্ডারের পারমিশন |

---

## সেশন ৮: SSH বিস্তারিত

**লক্ষ্য:** পাসওয়ার্ড ছাড়া key দিয়ে নিরাপদে লগইন, ফাইল আদান-প্রদান, আর SSH সুরক্ষিত করা।

### ৮.১ Key কীভাবে কাজ করে

দুটি ফাইল তৈরি হয়:

- **private key** (`id_ed25519`): তোমার নিজের কম্পিউটারে থাকে, **কাউকে দেবে না।**
- **public key** (`id_ed25519.pub`): সার্ভারে রাখা হয়।

public key হলো তালা, private key হলো চাবি।

### ৮.২ Key বানানো ও সার্ভারে দেওয়া

নিজের কম্পিউটারে (সার্ভারে নয়):

```bash
ssh-keygen -t ed25519 -C "laptop"             # passphrase দেওয়া ভালো
ssh-copy-id user@10.0.0.5                     # public key সার্ভারে পাঠানো
ssh user@10.0.0.5
```

Windows PowerShell-এ `ssh-copy-id` নেই:

```powershell
type $env:USERPROFILE\.ssh\id_ed25519.pub | ssh user@10.0.0.5 "mkdir -p ~/.ssh && cat >> ~/.ssh/authorized_keys"
```

সার্ভারে পারমিশন ঠিক থাকা জরুরি:

```bash
chmod 700 ~/.ssh
chmod 600 ~/.ssh/authorized_keys
```

### ৮.৩ শর্টকাট: `~/.ssh/config`

নিজের কম্পিউটারে:

```
Host lab
    HostName 10.0.0.5
    User devuser
    IdentityFile ~/.ssh/id_ed25519
```

এরপর শুধু `ssh lab`।

### ৮.৪ ফাইল পাঠানো ও আনা

```bash
scp app.zip lab:/tmp/              # পাঠানো
scp lab:/var/log/syslog .          # আনা
scp -r publish/ lab:/tmp/publish   # ফোল্ডার
rsync -avz publish/ lab:/tmp/publish/   # শুধু বদলানো অংশ পাঠায়
ssh lab "df -h"                    # লগইন না করে একটি কমান্ড
ssh -L 8080:localhost:5000 lab     # tunnel: নিজের ব্রাউজারে localhost:8080 = সার্ভারের 5000
```

### ৮.৫ SSH সুরক্ষিত করা

> ⚠️ ভুল করলে সার্ভারে আর ঢুকতে পারবে না। **বর্তমান সেশন খোলা রাখো**, আর নতুন টার্মিনালে key দিয়ে লগইন হচ্ছে নিশ্চিত হওয়ার আগে সেটা বন্ধ করো না।

নতুন ফাইল বানাও:

```bash
sudo nano /etc/ssh/sshd_config.d/00-hardening.conf
```

```
PasswordAuthentication no
PermitRootLogin no
```

নামটি `00-` দিয়ে শুরু, কারণ SSH একটি সেটিং **প্রথমবার যে মান পায়** সেটাই রাখে, আর ফাইলগুলো নামের ক্রমে পড়া হয়।

```bash
sudo sshd -t                        # কনফিগে ভুল আছে কি না
sudo systemctl restart ssh
sudo sshd -T | grep -Ei "passwordauth|permitroot"   # আসলে কোন মান কার্যকর
```

SSH পোর্ট বদলালে আগে ক্লাউডের ও সার্ভারের ফায়ারওয়ালে নতুন পোর্ট খুলতে হবে। Ubuntu 24.04-এ পোর্ট বদলের পর `sudo systemctl daemon-reload && sudo systemctl restart ssh.socket` লাগে।

### ৮.৬ লগইন না হলে

```bash
ssh -v lab                      # কোথায় আটকাচ্ছে দেখায়
sudo journalctl -u ssh -n 30    # সার্ভারের দিকের লগ
```

| এরর | সম্ভাব্য কারণ |
|---|---|
| `Permission denied (publickey)` | ভুল ইউজার বা key, অথবা `~/.ssh`-এর পারমিশন |
| `Connection refused` | SSH চলছে না বা ভুল পোর্ট |
| `Connection timed out` | ফায়ারওয়াল, ক্লাউডের নিয়ম বা ভুল IP |

---

## সেশন ৯: রিভিশন ও মিনি প্রজেক্ট

**লক্ষ্য:** আগের ৮ সেশন কাজে লাগিয়ে একটি ইচ্ছাকৃতভাবে নষ্ট করা সার্ভার ঠিক করা।

### ৯.১ ট্রাবলশুটিংয়ের নিয়ম

1. **লক্ষণ** লেখো: কী হওয়ার কথা, কী হচ্ছে।
2. সার্ভিস চলছে? `systemctl status <service>`
3. পোর্টে শুনছে? `sudo ss -tulpn`
4. ভেতর থেকে সাড়া দেয়? `curl -I http://localhost:8080`
5. লগ কী বলছে? `journalctl -u <service>`, `/var/log/nginx/error.log`
6. কনফিগ ঠিক? `sudo nginx -t`
7. পারমিশন ঠিক? `namei -l <path>`
8. **একবারে একটি** জিনিস বদলাও, তারপর আবার পরীক্ষা করো।
9. কী ভেঙেছিল আর কীভাবে ঠিক করলে, লিখে রাখো।

### ৯.২ দ্রুত রিভিশন

| সমস্যা | প্রথম কমান্ড |
|---|---|
| ফাইল খুঁজে পাচ্ছি না | `find` |
| লগে এরর খুঁজব | `grep -i error` |
| `Permission denied` | `ls -l`, `namei -l` |
| প্রোগ্রাম ইনস্টল নেই | `apt install` |
| সার্ভার স্লো | `df -h`, `free -h`, `top` |
| সার্ভিস বন্ধ | `systemctl status`, `journalctl -u` |
| লগইন হচ্ছে না | `ssh -v` |

মিনি প্রজেক্টের ধাপ আছে [exercises.md](exercises.md)-এর সেশন ৯-এ।
