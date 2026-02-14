# 🚀 คำสั่ง Push ขึ้น GitHub

## วิธีที่ 1: ใช้สคริปต์อัตโนมัติ (แนะนำ)

```bash
cd /Users/nb/Downloads/nutthanan-siri-main
./push-to-github.sh
```

สคริปต์จะถามชื่อ GitHub username ของคุณ แล้วทำทุกอย่างให้อัตโนมัติ

---

## วิธีที่ 2: รันคำสั่งทีละขั้นตอน

### ขั้นตอนที่ 1: สร้าง Repository บน GitHub

1. ไปที่ https://github.com/new
2. ตั้งค่า:
   - **Repository name**: `qa-playwright-assignment`
   - **Visibility**: **Public** ✅
   - **ไม่ต้องเลือก** README, .gitignore, license
3. คลิก **"Create repository"**

### ขั้นตอนที่ 2: รันคำสั่งเหล่านี้

```bash
cd /Users/nb/Downloads/nutthanan-siri-main

# Initialize git (ถ้ายังไม่มี)
git init

# Add all files
git add .

# Commit
git commit -m "Complete Senior QA Engineer Assignment

- 12 automated tests (auth, cart, inventory)
- Comprehensive documentation (10 files)
- Docker + CI/CD ready
- AI-assisted with full transparency
- Production-ready code quality"

# Set branch to main
git branch -M main

# Add remote (แทน YOUR_USERNAME ด้วยชื่อจริง)
git remote add origin https://github.com/YOUR_USERNAME/qa-playwright-assignment.git

# Push to GitHub
git push -u origin main
```

---

## 🔐 การ Login GitHub

เมื่อ push จะถาม username และ password:

- **Username**: ชื่อ GitHub ของคุณ
- **Password**: ใช้ **Personal Access Token** (ไม่ใช่ password ปกติ)

### สร้าง Personal Access Token:

1. ไปที่ https://github.com/settings/tokens
2. คลิก **"Generate new token"** → **"Generate new token (classic)"**
3. ตั้งชื่อ: `QA Assignment`
4. เลือก scope: **repo** (full control) ✅
5. คลิก **"Generate token"**
6. **คัดลอก token** (จะแสดงครั้งเดียว!)
7. ใช้ token นี้แทน password เมื่อ push

---

## ✅ ตรวจสอบหลัง Push

1. ไปที่ `https://github.com/YOUR_USERNAME/qa-playwright-assignment`
2. ตรวจสอบว่าไฟล์ทั้งหมดขึ้นแล้ว
3. ตรวจสอบว่า README.md แสดงผลสวยงาม
4. ตรวจสอบ GitHub Actions (tab "Actions")

---

## 🔧 แก้ปัญหา

### ❌ "remote origin already exists"
```bash
git remote remove origin
git remote add origin https://github.com/YOUR_USERNAME/qa-playwright-assignment.git
git push -u origin main
```

### ❌ "repository not found"
- ตรวจสอบว่าสร้าง repository บน GitHub แล้ว
- ตรวจสอบว่าชื่อ repository ถูกต้อง
- ตรวจสอบว่าตั้งเป็น Public

### ❌ "authentication failed"
- ใช้ Personal Access Token แทน password
- ตรวจสอบว่า token มี scope "repo"

---

## 📤 ส่งงาน

หลัง push สำเร็จ ส่งลิงก์นี้ให้ผู้ประเมิน:

```
https://github.com/YOUR_USERNAME/qa-playwright-assignment
```

---

**หมายเหตุ**: แทน `YOUR_USERNAME` ด้วยชื่อ GitHub จริงของคุณ
