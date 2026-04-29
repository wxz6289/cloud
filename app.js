import express from 'express';

const app = express();

app.get('/', (req, res) => {
  res.send("云托管")
});

const port = process.env.PORT || 80;
app.listen(port, () => {
  console.log(`Server is running at port: ${port} `);
});

