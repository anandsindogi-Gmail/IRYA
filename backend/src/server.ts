import cors from 'cors';
import express from 'express';

import { products } from './data/products.js';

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

  const normalizedQuery = query.toLowerCase();

  const matchedProducts = products.filter((product) => {
    const searchableText = [
      product.category,
      product.brand,
      product.name,
      product.quantity,
    ]
      .join(' ')
      .toLowerCase();

    return searchableText.includes(normalizedQuery);
  });

  return response.json({
    products: matchedProducts,
    meta: {
      query,
      pinCode,
      count: matchedProducts.length,
    },
  });
});

app.listen(port, () => {
  console.log(`IRYA backend running on port ${port}`);
});