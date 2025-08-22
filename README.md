# Botswana Trade Platform - Backend

This is the backend API for the Botswana Stock Exchange Trading Platform, optimized for Railway deployment.

## Features

- **Authentication System**: Session-based auth with 2FA support
- **Database Integration**: PostgreSQL with Drizzle ORM
- **Real-time Data**: WebSocket support for live market data
- **Trading API**: Order management, portfolio tracking
- **Security**: CORS, session management, input validation

## Railway Deployment

### Prerequisites

1. **Railway Account**: Sign up at [railway.app](https://railway.app)
2. **GitHub Account**: Your code must be on GitHub
3. **Neon Database**: PostgreSQL database (already set up)

### Quick Deploy

1. **Push to GitHub**:
   ```bash
   cd BotswanaTrade-Backend
   git init
   git add .
   git commit -m "Initial backend commit"
   git branch -M main
   git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git
   git push -u origin main
   ```

2. **Connect to Railway**:
   - Go to [railway.app](https://railway.app)
   - Click "New Project"
   - Select "Deploy from GitHub repo"
   - Choose your backend repository

3. **Configure Environment Variables**:
   - In Railway dashboard, go to your project
   - Click "Variables" tab
   - Add these variables:
     ```
     DATABASE_URL=postgresql://neondb_owner:npg_8Xqa0JNDEfVR@ep-bold-cake-abo42d5w-pooler.eu-west-2.aws.neon.tech/neondb?sslmode=require&channel_binding=require
     SESSION_SECRET=your-super-secret-session-key-here
     NODE_ENV=production
     ```

4. **Deploy**:
   - Railway will automatically build and deploy
   - Each push to GitHub triggers a new deployment

### Environment Variables

| Variable | Description | Required |
|----------|-------------|----------|
| `DATABASE_URL` | Neon PostgreSQL connection string | ✅ |
| `SESSION_SECRET` | Secret for session encryption | ✅ |
| `NODE_ENV` | Environment (production/development) | ✅ |
| `PORT` | Server port (Railway sets this) | ❌ |

### Build & Deploy Process

Railway automatically:
1. **Installs Dependencies**: `npm install`
2. **Builds TypeScript**: `npm run build`
3. **Starts Server**: `npm start`
4. **Health Check**: Monitors `/api/health` endpoint

## API Endpoints

### Authentication
- `POST /api/login` - User login/signup
- `GET /api/logout` - User logout
- `GET /api/me` - Get current user

### 2FA (Two-Factor Authentication)
- `POST /api/2fa/enroll` - Enable 2FA
- `POST /api/2fa/verify` - Verify 2FA setup
- `POST /api/2fa/challenge` - Verify 2FA during login
- `POST /api/2fa/disable` - Disable 2FA

### Trading
- `GET /api/portfolio` - Get user portfolio
- `POST /api/orders` - Place trading order
- `GET /api/orders` - Get order history

### Health
- `GET /api/health` - Health check (Railway monitoring)

## Database

The backend uses:
- **PostgreSQL** (Neon)
- **Drizzle ORM** for type-safe queries
- **Automatic migrations** via Drizzle Kit

### Database Commands

```bash
# Generate migration files
npm run db:generate

# Push schema changes
npm run db:push

# Run migrations
npm run db:migrate

# Open database studio
npm run db:studio
```

## Development

```bash
# Install dependencies
npm install

# Start development server
npm run dev

# Build for production
npm run build

# Start production server
npm start
```

## Railway Configuration

The `railway.toml` file configures:
- **Builder**: Uses Nixpacks for automatic dependency detection
- **Start Command**: `npm start`
- **Health Check**: `/api/health` endpoint
- **Restart Policy**: Automatic restart on failure

## CORS Configuration

The backend is configured to accept requests from:
- **Development**: `http://localhost:5173` (Vite dev server)
- **Production**: Your Vercel frontend domain

Update the CORS origin in `index.ts` when you deploy your frontend.

## Monitoring

Railway provides:
- **Automatic scaling** based on traffic
- **Health monitoring** via `/api/health`
- **Logs** in real-time
- **Metrics** and performance data

## Troubleshooting

### Common Issues

1. **Build Failures**:
   - Check TypeScript compilation errors
   - Verify all dependencies are in `package.json`

2. **Database Connection**:
   - Verify `DATABASE_URL` is correct
   - Check Neon database is accessible

3. **CORS Errors**:
   - Update CORS origin in `index.ts`
   - Ensure frontend URL is correct

### Logs

View logs in Railway dashboard:
- Go to your project
- Click "Deployments"
- Select latest deployment
- View logs in real-time

## Next Steps

After deploying:
1. **Update Frontend**: Point API calls to your Railway URL
2. **Test Endpoints**: Verify all API endpoints work
3. **Monitor Performance**: Check Railway metrics
4. **Set Up Custom Domain**: Optional custom domain setup

## Support

- **Railway Docs**: [docs.railway.app](https://docs.railway.app)
- **Drizzle Docs**: [orm.drizzle.team](https://orm.drizzle.team)
- **Express Docs**: [expressjs.com](https://expressjs.com)
