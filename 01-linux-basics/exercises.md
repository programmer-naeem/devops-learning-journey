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

---

## সেশন ৩: খোঁজা ও ফিল্টার করা

### টাস্ক ১: প্র্যাকটিসের ডেটা বানানো

নিচের পুরো অংশ একবারে কপি করে চালাও:

```bash
mkdir -p ~/lab/search/logs && cd ~/lab/search
cat > logs/app.log <<'LOG'
10:00 INFO  10.0.0.5 Application started
10:01 ERROR 10.0.0.7 Database connection failed
10:02 WARN  10.0.0.5 Slow response
10:03 error 10.0.0.7 Timeout
10:04 INFO  10.0.0.9 Request completed
10:05 ERROR 10.0.0.7 Database connection failed
LOG
touch logs/old.log logs/temp.tmp
touch -d "10 days ago" logs/old.log
```

### টাস্ক ২: `find`

```bash
find . -name "*.log"
find . -type d
find . -type f -mtime +7
find . -name "*.tmp"            # আগে দেখো
find . -name "*.tmp" -delete    # তারপর মোছো
```

### টাস্ক ৩: `grep`

```bash
grep "ERROR" logs/app.log
grep -i "error" logs/app.log
grep -ic "error" logs/app.log
grep -v "INFO" logs/app.log
grep -rn "Timeout" .
grep -E "ERROR|WARN" logs/app.log
```

### টাস্ক ৪: Pipe

```bash
grep -i "error" logs/app.log | awk '{print $3}' | sort | uniq -c | sort -nr
cut -d: -f1 /etc/passwd | sort | head
grep -i "error" logs/app.log > errors.txt && wc -l errors.txt
```

### চেকপয়েন্ট প্রশ্ন

1. `grep "ERROR"` আর `grep -i "error"`-এ লাইন সংখ্যা আলাদা কেন?
2. কোন IP থেকে সবচেয়ে বেশি error এসেছে, কয়টি?
3. `uniq -c`-এর আগে `sort` কেন লাগে?

<details>
<summary><b>উত্তর</b></summary>

1. প্রথমটি শুধু বড় হাতের `ERROR` খোঁজে (২টি), `-i` দিলে `error`-ও ধরে (৩টি)।
2. `10.0.0.7`, ৩টি।
3. `uniq` শুধু পাশাপাশি থাকা একই লাইন মেলায়।

</details>

---

## সেশন ৪: ইউজার ও পারমিশন

### টাস্ক ১: ইউজার

```bash
id
sudo adduser devuser          # একটি শক্ত পাসওয়ার্ড দাও
id devuser
sudo groupadd webteam
sudo usermod -aG webteam devuser
groups devuser
```

### টাস্ক ২: পারমিশন

```bash
mkdir -p ~/lab/perm && cd ~/lab/perm
echo 'echo "Hello from script"' > hello.sh
ls -l hello.sh
./hello.sh                # কী হয়?
chmod +x hello.sh
./hello.sh
echo "secret" > secret.txt
chmod 600 secret.txt
ls -l
```

### টাস্ক ৩: অন্য ইউজার পড়তে পারে কি না

```bash
sudo mkdir -p /srv/permlab
echo "db-password" | sudo tee /srv/permlab/config.txt
sudo chown root:webteam /srv/permlab/config.txt
sudo chmod 640 /srv/permlab/config.txt
cat /srv/permlab/config.txt                    # কী হয়?
sudo -u devuser cat /srv/permlab/config.txt    # কী হয়?
namei -l /srv/permlab/config.txt
```

### টাস্ক ৪: পরিষ্কার করা

```bash
sudo rm -r /srv/permlab
sudo deluser --remove-home devuser
sudo groupdel webteam
```

### চেকপয়েন্ট প্রশ্ন

1. প্রথমবার `./hello.sh` কেন চলে না?
2. `640` মানে কে কী পারে?
3. টাস্ক ৩-এ তুমি পড়তে পারলে না, অথচ `devuser` পারল কেন?

<details>
<summary><b>উত্তর</b></summary>

1. `x` (চালানোর) অনুমতি নেই।
2. মালিক পড়া ও লেখা, গ্রুপ শুধু পড়া, বাকিরা কিছুই না।
3. ফাইলের গ্রুপ `webteam`, আর `devuser` সেই গ্রুপে আছে। তোমার ইউজার ওই গ্রুপে নেই।

</details>

---

## সেশন ৫: প্যাকেজ ম্যানেজমেন্ট

### টাস্ক ১: ইনস্টল ও যাচাই

```bash
sudo apt update
apt list --upgradable
apt show tree
sudo apt install -y tree
tree ~/lab
dpkg -L tree
dpkg -S /usr/bin/ls
```

### টাস্ক ২: সার্ভিসসহ প্যাকেজ

```bash
sudo apt install -y nginx
apt policy nginx
curl -I http://localhost          # HTTP/1.1 200 OK আসা উচিত
ls /etc/nginx
```

### টাস্ক ৩: মোছা

```bash
sudo apt remove -y nginx
ls /etc/nginx             # কনফিগ আছে?
sudo apt purge -y nginx nginx-common
ls /etc/nginx             # এখন?
sudo apt autoremove -y
sudo apt remove -y tree
```

### চেকপয়েন্ট প্রশ্ন

1. `apt update` আর `apt upgrade`-এর পার্থক্য কী?
2. `remove` আর `purge`-এর পার্থক্য কী?

<details>
<summary><b>উত্তর</b></summary>

1. `update` তালিকা রিফ্রেশ করে, `upgrade` প্যাকেজ আপডেট করে।
2. `remove` কনফিগ রেখে দেয়, `purge` কনফিগও মোছে।

</details>

---

## সেশন ৬: প্রসেস ও রিসোর্স মনিটরিং

### টাস্ক ১: প্রসেস খোঁজা ও বন্ধ করা

```bash
sleep 600 &
jobs
pgrep -a sleep
kill %1               # অথবা kill <PID>
pgrep -a sleep
```

### টাস্ক ২: CPU চাপ তৈরি

```bash
yes > /dev/null &
top                   # yes কত % CPU খাচ্ছে? q দিয়ে বের হও
ps aux --sort=-%cpu | head -5
pkill -x yes          # অবশ্যই বন্ধ করো
```

### টাস্ক ৩: রিসোর্স

```bash
df -h
free -h
uptime
nproc
sudo du -h --max-depth=1 /var | sort -hr | head
sudo ss -tulpn
```

### চেকপয়েন্ট প্রশ্ন

1. `kill` আর `kill -9`-এর পার্থক্য কী?
2. তোমার সার্ভারে core কয়টি, আর load average কত?
3. কোন পোর্টে SSH শুনছে?

<details>
<summary><b>উত্তর</b></summary>

1. `kill` প্রোগ্রামকে গুছিয়ে বন্ধ হওয়ার সুযোগ দেয়, `-9` সাথে সাথে জোর করে বন্ধ করে।
2. `nproc` ও `uptime` থেকে দেখো।
3. সাধারণত `22`।

</details>
