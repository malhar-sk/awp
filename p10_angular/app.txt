// HOW TO RUN (cmd / terminal, from inside this folder; needs Node.js 20 or newer):
// npm install                 (one time: downloads Angular, takes a minute or two)
// npm start                   (same as: npx ng serve - wait for "Local: http://localhost:4200/")
// Then open http://localhost:4200 in a browser. Stop with Ctrl+C.
// Try: Register -> Login -> Profile. Opening /profile while logged out sends you to /login.
//
// P10 - Angular app: Register, Login, Profile with a service, a route guard and Local Storage.
import { Component, Injectable, inject } from '@angular/core';
import { FormsModule } from '@angular/forms';
import { Router, RouterOutlet, RouterLink, Routes, CanActivateFn } from '@angular/router';

// ---- service: registered users and the logged-in user live in localStorage ----
@Injectable({ providedIn: 'root' })
export class Auth {
  register(user: any) { localStorage.setItem('users', JSON.stringify([...this.users(), user])); }
  login(email: string, password: string): boolean {
    const user = this.users().find(u => u.email === email && u.password === password);
    if (user) localStorage.setItem('me', JSON.stringify(user));
    return !!user;
  }
  logout() { localStorage.removeItem('me'); }
  me() { return JSON.parse(localStorage.getItem('me') || 'null'); }
  private users(): any[] { return JSON.parse(localStorage.getItem('users') || '[]'); }
}

// ---- guard: only logged-in users may open /profile ----
export const guard: CanActivateFn = () => inject(Auth).me() ? true : inject(Router).createUrlTree(['/login']);

// ---- components ----
@Component({
  selector: 'app-register', imports: [FormsModule],
  template: `
    <h3>Register</h3>
    <form (ngSubmit)="go()">
      <input [(ngModel)]="name" name="name" placeholder="Name" required>
      <input [(ngModel)]="email" name="email" type="email" placeholder="Email" required>
      <input [(ngModel)]="password" name="password" type="password" placeholder="Password" required>
      <button>Register</button>
    </form>`
})
export class Register {
  auth = inject(Auth); router = inject(Router);
  name = ''; email = ''; password = '';
  go() {
    this.auth.register({ name: this.name, email: this.email, password: this.password });
    this.router.navigate(['/login']);
  }
}

@Component({
  selector: 'app-login', imports: [FormsModule],
  template: `
    <h3>Login</h3>
    <form (ngSubmit)="go()">
      <input [(ngModel)]="email" name="email" type="email" placeholder="Email" required>
      <input [(ngModel)]="password" name="password" type="password" placeholder="Password" required>
      <button>Login</button>
    </form>
    @if (error) { <p class="error">{{ error }}</p> }`
})
export class Login {
  auth = inject(Auth); router = inject(Router);
  email = ''; password = ''; error = '';
  go() {
    if (this.auth.login(this.email, this.password)) this.router.navigate(['/profile']);
    else this.error = 'Invalid email or password.';
  }
}

@Component({
  selector: 'app-profile',
  template: `
    <h3>Profile</h3>
    <p>Name: <b>{{ me.name }}</b></p>
    <p>Email: <b>{{ me.email }}</b></p>
    <button (click)="logout()">Logout</button>`
})
export class Profile {
  auth = inject(Auth); router = inject(Router);
  me = this.auth.me();
  logout() { this.auth.logout(); this.router.navigate(['/login']); }
}

@Component({
  selector: 'app-root', imports: [RouterOutlet, RouterLink],
  template: `
    <nav><a routerLink="/register">Register</a> | <a routerLink="/login">Login</a> | <a routerLink="/profile">Profile</a></nav>
    <router-outlet />`
})
export class App {}

export const routes: Routes = [
  { path: '', redirectTo: 'login', pathMatch: 'full' },
  { path: 'register', component: Register },
  { path: 'login', component: Login },
  { path: 'profile', component: Profile, canActivate: [guard] }
];
