# 🌐 Production Deployment Guide

## ✅ Current Setup

### Backend (Ngrok)
**URL:** `https://grover-transpersonal-arvilla.ngrok-free.dev`
- Publicly accessible from anywhere
- Free tier (India region)
- Auto HTTPS enabled

### Frontend (Vercel)
**Status:** Ready to deploy
- Build configured
- Environment variables ready
- CORS enabled

### Local Servers
- **Backend:** http://127.0.0.1:8000
- **Frontend:** http://localhost:3000

## 🚀 How to Use

### 1. Test Locally
Open in browser:
```
test-live.html
```

This file connects to the ngrok backend and tests session tracking.

### 2. Add to Your Website

#### Option A: Direct Script Tag
```html
<script 
  src="https://grover-transpersonal-arvilla.ngrok-free.dev/analytics.js" 
  data-project-id="1">
</script>
```

#### Option B: With Custom API URL
```html
<script 
  src="analytics.js" 
  data-project-id="1"
  data-api-url="https://grover-transpersonal-arvilla.ngrok-free.dev/api">
</script>
```

## 🧪 Testing Session Tracking

### Test 1: Same Session (No Duplicate)
1. Open `test-live.html`
2. Click "Send Track Request" 5 times
3. Result: Only 1 visit tracked ✅

### Test 2: New Session
1. Click "Clear Session"
2. Click "Send Track Request"
3. Result: New visit tracked ✅

### Test 3: New Visitor
1. Click "Clear All Data"
2. Click "Send Track Request"
3. Result: New unique visitor ✅

## 📱 Mobile Testing

Share this URL with your phone:
```
https://grover-transpersonal-arvilla.ngrok-free.dev/analytics.js
```

Or host `test-live.html` on any server and access from mobile.

## 🔧 Ngrok Commands

### Start Ngrok
```bash
ngrok http 8000
```

### View Dashboard
```
http://127.0.0.1:4040
```

### Stop Ngrok
Press `Ctrl+C` in ngrok terminal

## ⚠️ Important Notes

### Free Tier Limitations
- URL changes on restart
- 40 connections/minute limit
- Session expires after 2 hours

### For Production
Consider:
- **Ngrok Paid Plan** - Static domain
- **Deploy to Cloud** - AWS, Heroku, Railway
- **VPS** - DigitalOcean, Linode

## 🎯 Session Tracking Behavior

| Scenario | Result |
|----------|--------|
| Page refresh (same session) | ❌ Not tracked (deduplicated) |
| After 30 minutes | ✅ New session tracked |
| Browser close & reopen | ✅ New session tracked |
| Different browser | ✅ New visitor tracked |
| Incognito mode | ✅ New visitor tracked |

## � Viercel Deployment Steps

### 1. Push Frontend to GitHub
```bash
cd frontend
git add .
git commit -m "Ready for Vercel deployment"
git push origin main
```

### 2. Deploy on Vercel
1. Go to [vercel.com](https://vercel.com)
2. Click "Add New Project"
3. Import your frontend GitHub repository
4. Configure:
   - **Framework Preset:** Vite
   - **Root Directory:** `./` (or `frontend` if deploying from root)
   - **Build Command:** `npm run build`
   - **Output Directory:** `dist`

### 3. Add Environment Variable
In Vercel project settings:
- Go to **Settings → Environment Variables**
- Add:
  - **Name:** `VITE_API_URL`
  - **Value:** `https://grover-transpersonal-arvilla.ngrok-free.dev/api`
  - **Environment:** Production, Preview, Development (select all)

### 4. Deploy!
Click "Deploy" and wait for build to complete.

### 5. Update Ngrok URL (When It Changes)
1. Go to Vercel project settings
2. Environment Variables → Edit `VITE_API_URL`
3. Update with new ngrok URL
4. Redeploy (Deployments → Click "..." → Redeploy)

## 📊 View Analytics

### Dashboard (Local)
```
http://localhost:3000
```

### Dashboard (Production)
```
https://your-app.vercel.app
```

### API Docs
```
https://grover-transpersonal-arvilla.ngrok-free.dev/docs
```

## 🔄 Update Ngrok URL

If ngrok restarts and URL changes:

1. Update `test-live.html`:
```javascript
const NGROK_URL = 'YOUR_NEW_NGROK_URL';
```

2. Update any websites using the script

## 🎉 Benefits

✅ Test from any device
✅ Share with clients/team
✅ Real-world testing
✅ Mobile device testing
✅ No deployment needed
✅ HTTPS enabled

## 🛠️ Troubleshooting

### Issue: "Failed to fetch"
- Check if ngrok is running
- Check if backend is running
- Verify ngrok URL is correct

### Issue: "CORS error"
- Already configured in backend
- Should work automatically

### Issue: "Session not tracking"
- Clear browser cache
- Check console for errors
- Verify session_id is being sent

## 📞 Support

Check logs:
```bash
# Backend logs
Check process ID 4

# Ngrok logs
Check process ID 6
```

---

**Current Status:** ✅ Live and Running!
