# Linux কমান্ড চিটশিট

দ্রুত রেফারেন্স। বিস্তারিত ব্যাখ্যা: [01-linux-basics](../01-linux-basics/README.md)

> নতুন সেশন শেষ হলে এই তালিকা আপডেট করা হয়।

## নেভিগেশন

| কমান্ড | কাজ |
|---|---|
| `pwd` | বর্তমান অবস্থান |
| `ls -lah` | লুকানো ফাইলসহ বিস্তারিত তালিকা |
| `cd <path>` | ফোল্ডারে যাওয়া |
| `cd ..` / `cd -` / `cd` | উপরে / আগের ফোল্ডার / home |
| `whoami`, `hostname` | বর্তমান ইউজার / সার্ভারের নাম |

## ফাইল পড়া

| কমান্ড | কাজ |
|---|---|
| `cat file` | পুরো ফাইল |
| `less file` | পেজ করে পড়া (`/` খোঁজা, `q` বের হওয়া) |
| `head -n N file` | প্রথম N লাইন |
| `tail -n N file` | শেষ N লাইন |
| `tail -f file` | লাইভ ফলো (লগের জন্য) |
| `wc -l file` | লাইন সংখ্যা |
| `file path` | ফাইলের ধরন |
| `diff a b` | দুই ফাইলের পার্থক্য |

## ফাইল ও ফোল্ডার

| কমান্ড | কাজ |
|---|---|
| `mkdir -p a/b/c` | নেস্টেড ফোল্ডার তৈরি |
| `touch file` | খালি ফাইল তৈরি |
| `cp a b` / `cp -r src dst` | কপি / ফোল্ডার কপি |
| `mv a b` | সরানো বা রিনেম |
| `rm -i file` | নিশ্চিতকরণসহ মোছা |
| `rm -r dir` | ফোল্ডার মোছা (⚠️ ফেরত আনা যায় না) |
| `nano file` | এডিট (`Ctrl+O` সেভ, `Ctrl+X` বের হওয়া) |
| `cp f f.bak-$(date +%F)` | তারিখসহ ব্যাকআপ |

## Redirection ও Wildcard

| চিহ্ন | কাজ |
|---|---|
| `>` | ফাইলে ওভাররাইট |
| `>>` | ফাইলের শেষে যোগ |
| `$(cmd)` | কমান্ডের আউটপুট বসানো |
| `*`, `?`, `{a,b}` | Wildcard ও brace expansion |

## খোঁজা ও ফিল্টার

| কমান্ড | কাজ |
|---|---|
| `find <dir> -name "*.log"` | নাম দিয়ে ফাইল খোঁজা |
| `find <dir> -type f -mtime +7` | পুরোনো ফাইল |
| `find <dir> -type f -size +10M` | বড় ফাইল |
| `grep -in "text" file` | লেখা খোঁজা (লাইন নম্বরসহ) |
| `grep -r "text" <dir>` | ফোল্ডারের সব ফাইলে খোঁজা |
| `grep -v "text" file` | যে লাইনে নেই |
| `a \| b` | a-এর ফলাফল b-তে পাঠানো |
| `sort \| uniq -c \| sort -nr` | একই লাইন গুনে সাজানো |
| `cmd > f 2>&1` | ফলাফল ও এরর ফাইলে |

## ইউজার ও পারমিশন

| কমান্ড | কাজ |
|---|---|
| `id` | ইউজার ও গ্রুপ |
| `sudo adduser <u>` | নতুন ইউজার |
| `sudo usermod -aG <group> <u>` | গ্রুপে যোগ |
| `chmod 640 file` / `chmod +x file` | পারমিশন বদলানো |
| `sudo chown -R user:group <dir>` | মালিক বদলানো |
| `namei -l <path>` | পথের প্রতিটি ধাপের পারমিশন |

## প্যাকেজ (`apt`)

| কমান্ড | কাজ |
|---|---|
| `sudo apt update` | তালিকা রিফ্রেশ |
| `sudo apt upgrade` | প্যাকেজ আপডেট |
| `sudo apt install <pkg>` | ইনস্টল |
| `sudo apt remove` / `purge <pkg>` | মোছা / কনফিগসহ মোছা |
| `apt search`, `apt show`, `apt policy` | খোঁজ ও তথ্য |
| `dpkg -L <pkg>` / `dpkg -S <file>` | প্যাকেজের ফাইল / ফাইলের প্যাকেজ |

## প্রসেস ও রিসোর্স

| কমান্ড | কাজ |
|---|---|
| `ps aux`, `pgrep -a <name>`, `top` | প্রসেস দেখা |
| `kill <PID>` / `kill -9 <PID>` | বন্ধ / জোর করে বন্ধ |
| `df -h` / `du -sh <dir>` | ডিস্ক / ফোল্ডারের সাইজ |
| `free -h` | মেমরি |
| `uptime`, `nproc` | load / CPU core |
| `sudo ss -tulpn` | কোন পোর্টে কে শুনছে |

## সার্ভিস (systemd)

| কমান্ড | কাজ |
|---|---|
| `systemctl status <s>` | অবস্থা |
| `sudo systemctl start` / `stop` / `restart` / `reload <s>` | চালু / বন্ধ / রিস্টার্ট / কনফিগ রিলোড |
| `sudo systemctl enable --now <s>` | এখন ও বুটে চালু |
| `systemctl --failed` | ফেল করা সার্ভিস |
| `sudo systemctl daemon-reload` | সার্ভিস ফাইল বদলের পর |

## SSH

| কমান্ড | কাজ |
|---|---|
| `ssh-keygen -t ed25519` | key তৈরি |
| `ssh-copy-id user@host` | public key সার্ভারে দেওয়া |
| `scp file host:/path` / `rsync -avz` | ফাইল পাঠানো |
| `ssh -v host` | সমস্যা খোঁজা |
| `sudo sshd -t` | কনফিগ যাচাই |

## লগ

| কমান্ড | কাজ |
|---|---|
| `sudo tail -f /var/log/auth.log` | লগইন লগ লাইভ দেখা |
| `sudo journalctl -u <service> -n 50` | নির্দিষ্ট সার্ভিসের শেষ ৫০ লাইন |

## সাহায্য ও শর্টকাট

| কমান্ড / কী | কাজ |
|---|---|
| `<cmd> --help`, `man <cmd>` | সাহায্য |
| `Tab` | অটো-কমপ্লিট |
| `Ctrl+C` | কমান্ড থামানো |
| `Ctrl+R` | হিস্ট্রিতে খোঁজা |
| `Ctrl+L` | স্ক্রিন পরিষ্কার |
