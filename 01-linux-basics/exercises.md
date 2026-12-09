# 01 · Linux বেসিক: হ্যান্ডস-অন অনুশীলন

সব অনুশীলন একটি **ল্যাব VM**-এ করতে হবে, প্রোডাকশন সার্ভারে নয়। ফাইল তৈরি ও মোছার অনুশীলন `~/lab` ফোল্ডারের ভেতরে করলে সিস্টেম নিরাপদ থাকে।

ধারণা ও ব্যাখ্যা: [README.md](README.md)

---

## সেশন ১: ফাইল সিস্টেমে চলাফেরা

এই সেশনে কোনো কিছু পরিবর্তন করা হয় না।

### টাস্ক ১: অবস্থান যাচাই

```bash
pwd
whoami
hostname
ls
ls -l
ls -la
ls -lah
```

### টাস্ক ২: ফাইল সিস্টেম ঘুরে দেখা

```bash
cd /
ls -l
cd /etc && ls | head -20
cd /var/log && ls -lh
cd /home && ls
cd ~ && pwd
```

Path অনুশীলন:

```bash
cd /var/log
cd ..
pwd
cd log
cd -
cd ../www    # এরর দিলে কারণ খুঁজে বের করো
cd
```

### টাস্ক ৩: ফাইল পড়া

```bash
cat /etc/os-release
cat /etc/hostname
head -n 5 /etc/passwd
tail -n 3 /etc/passwd
wc -l /etc/passwd
file /etc/passwd
file /usr/bin/ls
less /etc/ssh/sshd_config    # ভেতরে /PasswordAuthentication লিখে খোঁজো
ls /etc/ssh/sshd_config.d/
cat /etc/ssh/sshd_config.d/*
```

### টাস্ক ৪: লগ দেখা

```bash
ls -lh /var/log
sudo tail -n 20 /var/log/auth.log
```

লাইভ লগ:

1. প্রথম টার্মিনালে চালাও: `sudo tail -f /var/log/auth.log`
2. দ্বিতীয় একটি টার্মিনাল থেকে আবার SSH দিয়ে লগইন করো।
3. প্রথম টার্মিনালে নতুন এন্ট্রি দেখো, তারপর `Ctrl+C` দিয়ে থামাও।

`auth.log` না থাকলে চালাও: `sudo journalctl -u ssh -n 20`

### টাস্ক ৫: সাহায্য

```bash
ls --help | head -30
man ls
```

### চেকপয়েন্ট প্রশ্ন

1. home ফোল্ডারের absolute path কী?
2. home-এ কোন কোন লুকানো ফাইল আছে?
3. `/etc/passwd`-এর প্রতিটি লাইন কী নির্দেশ করে?
4. `cd ../www` (`/var/log` থেকে) এরর দেয় কেন?
5. `PasswordAuthentication`-এর মান কী, এবং কোন ফাইলে সেট করা আছে?
6. `auth.log`-এ কি অচেনা IP থেকে লগইনের চেষ্টা দেখা যাচ্ছে?

<details>
<summary><b>উত্তর</b></summary>

1. `/home/<username>`
2. সাধারণত `.bashrc`, `.profile`, `.bash_logout`, `.bash_history`, `.cache/`, `.ssh/`। এর মধ্যে `.ssh/authorized_keys`-এ লগইনের অনুমতিপ্রাপ্ত public key-গুলো থাকে।
3. প্রতিটি লাইন একজন ইউজার। বেশিরভাগই সার্ভিস ইউজার (যেমন `www-data`, `syslog`), আসল মানুষ নয়।
4. `/var/www` ফোল্ডারটি ডিফল্টভাবে থাকে না। ওয়েব সার্ভার ইনস্টল করলে বা নিজে বানালে তৈরি হয়।
5. অনেক ক্লাউড image-এ মান `no`, এবং সেটা সেট করা থাকে `/etc/ssh/sshd_config.d/`-এর কোনো ফাইলে (যেমন `50-cloudimg-settings.conf`)। এই ফোল্ডারের সেটিং মূল ফাইলের সেটিংকে ওভাররাইড করে।
6. সাধারণত হ্যাঁ। ইন্টারনেটে খোলা সার্ভারে `Invalid user` বা `Failed` এন্ট্রি স্বাভাবিক, এগুলো বটের brute-force চেষ্টা।

</details>

---

## সেশন ২: ফাইল ও ফোল্ডার নিয়ে কাজ

### টাস্ক ১: ফোল্ডার কাঠামো তৈরি

```bash
cd ~
mkdir lab && cd lab
mkdir -p mysite/{releases,shared,backups}
ls -R mysite
mkdir test1/test2    # -p ছাড়া চালালে কী হয়?
```

### টাস্ক ২: ফাইল তৈরি ও redirection

```bash
cd ~/lab/mysite/releases
mkdir v1 && cd v1
touch MySite.dll web.config
echo "Version 1" > version.txt
echo "Deployed on $(date)" >> version.txt
cat version.txt
echo "Overwritten!" > version.txt
cat version.txt
```

### টাস্ক ৩: কনফিগ এডিট ও ব্যাকআপ

```bash
nano ~/lab/mysite/shared/appsettings.json
```

নিচের লেখাটি ফাইলে রেখে সেভ করো:

```json
{
  "ConnectionStrings": {
    "Default": "Server=localhost;Database=demo;User=demo;Password=CHANGE_ME"
  },
  "Logging": { "LogLevel": { "Default": "Information" } }
}
```

ব্যাকআপ নিয়ে `Information` বদলে `Warning` করো, তারপর পার্থক্য দেখো:

```bash
cd ~/lab/mysite/shared
cp appsettings.json appsettings.json.bak-$(date +%F)
nano appsettings.json
diff appsettings.json appsettings.json.bak-$(date +%F)
```

### টাস্ক ৪: ডিপ্লয় ও রোলব্যাক সিমুলেশন

প্রথম ডিপ্লয়:

```bash
cd ~/lab/mysite
cp -r releases/v1 current
cat current/version.txt
```

নতুন ভার্সন তৈরি:

```bash
cp -r releases/v1 releases/v2
echo "Version 2" > releases/v2/version.txt
```

ব্যাকআপ নিয়ে v2 ডিপ্লয়:

```bash
mv current backups/current-$(date +%F-%H%M)
cp -r releases/v2 current
cat current/version.txt
```

রোলব্যাক:

```bash
ls backups/
rm -r current
cp -r backups/current-* current
cat current/version.txt
```

### টাস্ক ৫: Wildcard ও নিরাপদে মোছা

```bash
cd ~/lab
touch app1.log app2.log app3.log error.log notes.txt
ls *.log
ls app?.log
rm -i app*.log
ls
```

### টাস্ক ৬: `sudo` দিয়ে সিস্টেম ফোল্ডার তৈরি

```bash
mkdir /var/www              # কেন ফেল করে?
sudo mkdir -p /var/www/demo
ls -l /var/www
```

### চেকপয়েন্ট প্রশ্ন

1. `-p` ছাড়া `mkdir test1/test2` চালালে কী এরর আসে?
2. `>` ও `>>` এর পার্থক্য কী?
3. টাস্ক ৩-এ `diff` কী দেখায়?
4. রোলব্যাকের পর `current/version.txt`-এ কী লেখা থাকে?
5. `sudo` ছাড়া `mkdir /var/www` কেন ফেল করে?
6. রোলব্যাকে `rm -r current` বাদ দিয়ে সরাসরি `cp -r backups/current-* current` চালালে কী হয়?

<details>
<summary><b>উত্তর</b></summary>

1. `mkdir: cannot create directory 'test1/test2': No such file or directory`। কারণ parent ফোল্ডার `test1` নেই।
2. `>` ফাইলের আগের লেখা মুছে নতুন করে লেখে। `>>` আগের লেখা রেখে শেষে যোগ করে।
3. যে লাইন বদলেছে সেটা দেখায়: একদিকে `"Warning"`, অন্যদিকে `"Information"`।
4. `Version 1`।
5. `/var`-এর মালিক `root`, তাই সাধারণ ইউজারের সেখানে লেখার অনুমতি নেই (`Permission denied`)।
6. `current` আগে থেকে থাকায় ব্যাকআপটা `current/current-<timestamp>/` হিসেবে ভেতরে কপি হয়। লাইভ সাইট তখনও v2-ই থেকে যায়, অর্থাৎ রোলব্যাক আসলে হয় না।

</details>
