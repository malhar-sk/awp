// HOW TO RUN (cmd / terminal, from inside this folder; needs Node.js 20 or newer):
// npm install                 (one time)
// npm start                   (then open http://localhost:4200)
//
// P10 - Entry point: starts the Angular app from app.ts and turns on the router.
import { bootstrapApplication } from '@angular/platform-browser';
import { provideRouter } from '@angular/router';
import { App, routes } from './app';

bootstrapApplication(App, { providers: [provideRouter(routes)] });
