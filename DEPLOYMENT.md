# 🚀 Quick Deploy to Render

## 1. Push to GitHub
```bash
cd BotswanaTrade-Backend
git init
git add .
git commit -m "Initial backend commit for Render"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git
git push -u origin main
```

## 2. Deploy on Render
1. Go to [render.com](https://render.com)
2. Click "New +" → "Web Service"
3. Connect your GitHub repository
4. Configure:
   - **Name**: `botswana-trade-backend`
   - **Environment**: `Node`
   - **Build Command**: `npm install && npm run build`
   - **Start Command**: `npm start`

## 3. Environment Variables
Add these in Render dashboard:
```
DATABASE_URL=postgresql://neondb_owner:npg_8Xqa0JNDEfVR@ep-bold-cake-abo42d5w-pooler.eu-west-2.aws.neon.tech/neondb?sslmode=require&channel_binding=require
SESSION_SECRET=your-super-secret-session-key-here
NODE_ENV=production
```

## 4. Deploy
- Render will auto-deploy
- Monitor at `/api/health`
- Get your backend URL (e.g., `https://your-app.onrender.com`)

## 5. Update Frontend
Update your frontend's `vercel.json` with your Render backend URL!
