# 📊 Analytics Dashboard

Full-stack web analytics platform with real-time visitor tracking.

## 🚀 Features

- **Real-time Visitor Tracking** - Track visitors, sessions, page views
- **Traffic Sources** - Analyze where visitors come from
- **Visitor Journey** - See complete visitor paths
- **Exit Link Tracking** - Track external link clicks
- **Visitor Map** - Geographic visualization of visitors
- **Pages Analytics** - Detailed page performance metrics

## 🛠️ Tech Stack

**Frontend:**
- React + Vite
- React Router
- Recharts (for charts)
- Leaflet (for maps)

**Backend:**
- Python FastAPI
- SQLite Database
- SQLAlchemy ORM

**Analytics:**
- Custom JavaScript tracking (analytics.js)

## 📦 Installation

### Backend Setup
```bash
cd backend
pip install -r requirements.txt
python -m uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

### Frontend Setup
```bash
cd frontend
npm install
npm run dev
```

## 🌐 Deployment

- **Frontend**: Vercel
- **Backend**: Railway/Render
- **Database**: SQLite (or PostgreSQL for production)

## 📝 Environment Variables

**Backend (.env):**
```
DATABASE_URL=sqlite:///./analytics.db
```

**Frontend (.env):**
```
VITE_API_URL=http://localhost:8000/api
```

## 🔧 Usage

1. Add tracking script to your website:
```html
<script 
  src="YOUR_BACKEND_URL/analytics.js" 
  data-project-id="1" 
  data-api-url="YOUR_BACKEND_URL/api">
</script>
```

2. Access dashboard at `http://localhost:3005`

## 📊 Dashboard Features

- **Overview** - Key metrics and charts
- **Pages** - Page views and performance
- **Traffic Sources** - Source analysis
- **Visitor Activity** - Real-time visitor list
- **Visitor Path** - Journey visualization
- **Visitor Map** - Geographic distribution
- **Exit Links** - External link tracking

## 🤝 Contributing

Pull requests are welcome!

## 📄 License

MIT License

---

Built with ❤️ for better web analytics
