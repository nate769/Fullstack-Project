# 🚀 Movie App Deployment Guide

This guide will help you deploy your Movie App to production using **Vercel** (frontend) and **Railway** (backend).

## 📋 Prerequisites

- GitHub account
- Vercel account (free)
- Railway account (free)
- MongoDB Atlas account (already configured)

## 🎯 Deployment Steps

### Step 1: Prepare Your Repository

1. **Push your code to GitHub** (if not already done):
   ```bash
   git add .
   git commit -m "Prepare for deployment"
   git push origin master
   ```

### Step 2: Deploy Backend to Railway

1. **Go to [Railway.app](https://railway.app)** and sign up/login
2. **Click "New Project"** → **"Deploy from GitHub repo"**
3. **Select your Movie-App repository**
4. **Choose the `server` folder** as the root directory
5. **Add Environment Variables**:
   - `DB_CONNECTION_STRING`: `mongodb+srv://MO-ZWAM:ITI_Movie_App@movie-app-dbs.wgp2djt.mongodb.net/Movie-App-Collections?retryWrites=true&w=majority&appName=Movie-App-DBs`
   - `SECRET_KEY`: `1e5082d4e959f093eb94f6026d4eff143db29f84290206786494b67d35e2d6f7`
   - `PORT`: `3000` (Railway will set this automatically)
6. **Deploy** - Railway will automatically build and deploy your backend
7. **Copy the deployed URL** (e.g., `https://your-app-name.railway.app`)

### Step 3: Update Frontend Configuration

1. **Update the production environment**:
   - Edit `client/src/environments/environment.prod.ts`
   - Replace `https://your-backend-url.railway.app` with your actual Railway URL

2. **Update the server CORS configuration**:
   - Edit `server/app.js`
   - Replace `process.env.FRONTEND_URL` with your Vercel URL (you'll get this in the next step)

### Step 4: Deploy Frontend to Vercel

1. **Go to [Vercel.com](https://vercel.com)** and sign up/login
2. **Click "New Project"** → **"Import Git Repository"**
3. **Select your Movie-App repository**
4. **Configure the project**:
   - **Root Directory**: `client`
   - **Build Command**: `npm run build`
   - **Output Directory**: `dist`
   - **Install Command**: `npm install`
5. **Deploy** - Vercel will automatically build and deploy your frontend
6. **Copy the deployed URL** (e.g., `https://your-app-name.vercel.app`)

### Step 5: Update Backend CORS

1. **Go back to Railway dashboard**
2. **Update Environment Variables**:
   - Add `FRONTEND_URL`: `https://your-app-name.vercel.app` (your actual Vercel URL)
3. **Redeploy** the backend

### Step 6: Test Your Deployment

1. **Visit your Vercel URL** to test the frontend
2. **Check if the API calls work** by trying to:
   - Register a new user
   - Login
   - Browse movies
   - Add movies to watchlist

## 🔧 Troubleshooting

### Common Issues:

1. **CORS Errors**:
   - Make sure `FRONTEND_URL` is set correctly in Railway
   - Check that the URL doesn't have trailing slashes

2. **API Not Found**:
   - Verify the Railway URL is correct in `environment.prod.ts`
   - Check Railway logs for any deployment errors

3. **Database Connection Issues**:
   - Verify MongoDB Atlas connection string is correct
   - Check if your IP is whitelisted in MongoDB Atlas

4. **Build Failures**:
   - Check Vercel build logs for Angular build errors
   - Ensure all dependencies are in `package.json`

## 📊 Monitoring

- **Railway**: Monitor backend logs and performance
- **Vercel**: Monitor frontend builds and analytics
- **MongoDB Atlas**: Monitor database performance

## 🔄 Updates

To update your deployed app:
1. **Make changes** to your code
2. **Commit and push** to GitHub
3. **Railway and Vercel** will automatically redeploy

## 💰 Costs

- **Vercel**: Free tier includes 100GB bandwidth/month
- **Railway**: Free tier includes $5 credit/month
- **MongoDB Atlas**: Free tier includes 512MB storage

## 🎉 Success!

Your Movie App should now be live and accessible to users worldwide!

**Frontend**: `https://your-app-name.vercel.app`
**Backend**: `https://your-app-name.railway.app`
