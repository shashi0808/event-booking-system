import express from 'express';
import { getAllEvents } from '../controllers/eventController.js';

const router = express.Router();

// GET /events - Retrieve all events
router.get('/', getAllEvents);

export default router;
