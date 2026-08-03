import cors from 'cors';
import express from 'express';

const app = express();

const port = Number(process.env.PORT ?? 3000);

app.use(cors());
app.use(express.json());

app.get('/health', (_request, response) => {
  response.json({
    status: 'ok',
    service: 'IRYA backend',
  });
});

app.get('/products', (request, response) => {
  const query = String(request.query.query ?? '').trim();
  const pinCode = String(request.query.pinCode ?? '').trim();

  if (!query) {
    return response.status(400).json({
      message: 'query is required',
    });
  }

  if (!pinCode) {
    return response.status(400).json({
      message: 'pinCode is required',
    });
  }

  return response.json({
    products: [],
    meta: {
      query,
      pinCode,
    },
  });
});

app.listen(port, () => {
  console.log(`IRYA backend running on port ${port}`);
});