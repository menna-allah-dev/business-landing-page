#!/usr/bin/env bash
set -euo pipefail

mkdir -p src/app/navbar src/app/home src/app/footer
mv -f styles.css src/styles.css

cat > package.json <<'SRC_PACKAGE_JSON'
{
  "name": "businesstask",
  "version": "0.0.0",
  "scripts": {
    "ng": "ng",
    "start": "ng serve",
    "build": "ng build",
    "watch": "ng build --watch --configuration development",
    "test": "ng test"
  },
  "private": true,
  "dependencies": {
    "@angular/animations": "^16.2.0",
    "@angular/common": "^16.2.0",
    "@angular/compiler": "^16.2.0",
    "@angular/core": "^16.2.0",
    "@angular/forms": "^16.2.0",
    "@angular/platform-browser": "^16.2.0",
    "@angular/platform-browser-dynamic": "^16.2.0",
    "@angular/router": "^16.2.0",
    "rxjs": "~7.8.0",
    "tslib": "^2.3.0",
    "zone.js": "~0.13.0"
  },
  "devDependencies": {
    "@angular-devkit/build-angular": "^16.2.0",
    "@angular/cli": "~16.2.0",
    "@angular/compiler-cli": "^16.2.0",
    "@types/jasmine": "~4.3.0",
    "jasmine-core": "~4.6.0",
    "karma": "~6.4.0",
    "karma-chrome-launcher": "~3.2.0",
    "karma-coverage": "~2.2.0",
    "karma-jasmine": "~5.1.0",
    "karma-jasmine-html-reporter": "~2.1.0",
    "typescript": "~5.1.3"
  }
}
SRC_PACKAGE_JSON

cat > angular.json <<'SRC_ANGULAR_JSON'
{
  "$schema": "./node_modules/@angular/cli/lib/config/schema.json",
  "version": 1,
  "newProjectRoot": "projects",
  "projects": {
    "businesstask": {
      "projectType": "application",
      "schematics": {},
      "root": "",
      "sourceRoot": "src",
      "prefix": "app",
      "architect": {
        "build": {
          "builder": "@angular-devkit/build-angular:browser",
          "options": {
            "outputPath": "dist/businesstask",
            "index": "src/index.html",
            "main": "src/main.ts",
            "polyfills": [
              "zone.js"
            ],
            "tsConfig": "tsconfig.app.json",
            "assets": [
              "src/favicon.ico",
              "src/assets"
            ],
            "styles": [
              "src/styles.css"
            ],
            "scripts": []
          },
          "configurations": {
            "production": {
              "budgets": [
                {
                  "type": "initial",
                  "maximumWarning": "500kb",
                  "maximumError": "1mb"
                },
                {
                  "type": "anyComponentStyle",
                  "maximumWarning": "2kb",
                  "maximumError": "4kb"
                }
              ],
              "outputHashing": "all"
            },
            "development": {
              "buildOptimizer": false,
              "optimization": false,
              "vendorChunk": true,
              "extractLicenses": false,
              "sourceMap": true,
              "namedChunks": true
            }
          },
          "defaultConfiguration": "production"
        },
        "serve": {
          "builder": "@angular-devkit/build-angular:dev-server",
          "configurations": {
            "production": {
              "browserTarget": "businesstask:build:production"
            },
            "development": {
              "browserTarget": "businesstask:build:development"
            }
          },
          "defaultConfiguration": "development"
        },
        "extract-i18n": {
          "builder": "@angular-devkit/build-angular:extract-i18n",
          "options": {
            "browserTarget": "businesstask:build"
          }
        },
        "test": {
          "builder": "@angular-devkit/build-angular:karma",
          "options": {
            "polyfills": [
              "zone.js",
              "zone.js/testing"
            ],
            "tsConfig": "tsconfig.spec.json",
            "assets": [
              "src/favicon.ico",
              "src/assets"
            ],
            "styles": [
              "src/styles.css"
            ],
            "scripts": []
          }
        }
      }
    }
  },
  "cli": {
    "analytics": false
  }
}
SRC_ANGULAR_JSON

cat > tsconfig.json <<'SRC_TSCONFIG_JSON'
/* To learn more about this file see: https://angular.io/config/tsconfig. */
{
  "compileOnSave": false,
  "compilerOptions": {
    "baseUrl": "./",
    "outDir": "./dist/out-tsc",
    "forceConsistentCasingInFileNames": true,
    "strict": true,
    "noImplicitOverride": true,
    "noPropertyAccessFromIndexSignature": true,
    "noImplicitReturns": true,
    "noFallthroughCasesInSwitch": true,
    "sourceMap": true,
    "declaration": false,
    "downlevelIteration": true,
    "experimentalDecorators": true,
    "moduleResolution": "node",
    "importHelpers": true,
    "target": "ES2022",
    "module": "ES2022",
    "useDefineForClassFields": false,
    "lib": [
      "ES2022",
      "dom"
    ]
  },
  "angularCompilerOptions": {
    "enableI18nLegacyMessageIdFormat": false,
    "strictInjectionParameters": true,
    "strictInputAccessModifiers": true,
    "strictTemplates": true
  }
}
SRC_TSCONFIG_JSON

cat > tsconfig.app.json <<'SRC_TSCONFIG_APP_JSON'
/* To learn more about this file see: https://angular.io/config/tsconfig. */
{
  "extends": "./tsconfig.json",
  "compilerOptions": {
    "outDir": "./out-tsc/app",
    "types": []
  },
  "files": [
    "src/main.ts"
  ],
  "include": [
    "src/**/*.d.ts"
  ]
}
SRC_TSCONFIG_APP_JSON

cat > src/index.html <<'SRC_SRC_INDEX_HTML'
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Nile &amp; Ink Studio | Branding and design in Cairo</title>
  <base href="/">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="description" content="Nile & Ink Studio: brand identity, social media design and print for small businesses in Cairo. A demo project built with Angular and Bootstrap.">
  <link rel="icon" type="image/x-icon" href="favicon.ico">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>
<body>
  <app-root></app-root>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
SRC_SRC_INDEX_HTML

cat > src/main.ts <<'SRC_SRC_MAIN_TS'
import { platformBrowserDynamic } from '@angular/platform-browser-dynamic';

import { AppModule } from './app/app.module';


platformBrowserDynamic().bootstrapModule(AppModule)
  .catch(err => console.error(err));
SRC_SRC_MAIN_TS

cat > src/app/app.module.ts <<'SRC_SRC_APP_APP_MODULE_TS'
import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';

import { AppRoutingModule } from './app-routing.module';
import { AppComponent } from './app.component';
import { HomeComponent } from './home/home.component';
import { NavbarComponent } from './navbar/navbar.component';
import { FooterComponent } from './footer/footer.component';

@NgModule({
  declarations: [
    AppComponent,
    HomeComponent,
    NavbarComponent,
    FooterComponent,
    
  ],
  imports: [
    BrowserModule,
    AppRoutingModule
  ],
  providers: [],
  bootstrap: [AppComponent]
})
export class AppModule { }
SRC_SRC_APP_APP_MODULE_TS

cat > src/app/app-routing.module.ts <<'SRC_SRC_APP_APP-ROUTING_MODULE_TS'
import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';
import { HomeComponent } from './home/home.component';

const routes: Routes = [
  {path:"",component:HomeComponent}
];

@NgModule({
  imports: [RouterModule.forRoot(routes)],
  exports: [RouterModule]
})
export class AppRoutingModule { }
SRC_SRC_APP_APP-ROUTING_MODULE_TS

cat > src/app/app.component.ts <<'SRC_SRC_APP_APP_COMPONENT_TS'
import { Component } from '@angular/core';

@Component({
  selector: 'app-root',
  templateUrl: './app.component.html',
  styleUrls: ['./app.component.css']
})
export class AppComponent {
  title = 'Business';
}
SRC_SRC_APP_APP_COMPONENT_TS

cat > src/app/app.component.html <<'SRC_SRC_APP_APP_COMPONENT_HTML'
<app-navbar></app-navbar>
<router-outlet></router-outlet>
<app-footer></app-footer>
SRC_SRC_APP_APP_COMPONENT_HTML

cat > src/app/navbar/navbar.component.ts <<'SRC_SRC_APP_NAVBAR_NAVBAR_COMPONENT_TS'
import { Component } from '@angular/core';

@Component({
  selector: 'app-navbar',
  templateUrl: './navbar.component.html',
  styleUrls: ['./navbar.component.css']
})
export class NavbarComponent {

}
SRC_SRC_APP_NAVBAR_NAVBAR_COMPONENT_TS

cat > src/app/navbar/navbar.component.html <<'SRC_SRC_APP_NAVBAR_NAVBAR_COMPONENT_HTML'
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container px-5">
        <a class="navbar-brand" href="#top">Nile &amp; Ink</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation"><span class="navbar-toggler-icon"></span></button>
        <div class="collapse navbar-collapse" id="navbarSupportedContent">
            <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                <li class="nav-item"><a class="nav-link active" aria-current="page" href="#top">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="#features">Services</a></li>
                <li class="nav-item"><a class="nav-link" href="#pricing">Packages</a></li>
                <li class="nav-item"><a class="nav-link" href="#contact">Contact</a></li>
            </ul>
        </div>
    </div>
</nav>
SRC_SRC_APP_NAVBAR_NAVBAR_COMPONENT_HTML

cat > src/app/home/home.component.ts <<'SRC_SRC_APP_HOME_HOME_COMPONENT_TS'
import { Component } from '@angular/core';

@Component({
  selector: 'app-home',
  templateUrl: './home.component.html',
  styleUrls: ['./home.component.css']
})
export class HomeComponent {
  readonly demoEmail = 'hello@nileandink.example';
  status = '';

  sendMessage(name: string, email: string, phone: string, message: string): void {
    if (!name.trim() || !email.trim() || !message.trim()) {
      this.status = 'Please fill in your name, email address and message first.';
      return;
    }

    const subject = 'Project enquiry from ' + name.trim();
    const body = [
      'Name: ' + name.trim(),
      'Email: ' + email.trim(),
      'Phone: ' + (phone.trim() || '-'),
      '',
      message.trim()
    ].join('\n');

    this.status = 'Opening your email app with these details filled in. If nothing opens, write to ' + this.demoEmail + '.';
    window.location.href = 'mailto:' + this.demoEmail + '?subject=' + encodeURIComponent(subject) + '&body=' + encodeURIComponent(body);
  }
}
SRC_SRC_APP_HOME_HOME_COMPONENT_TS

cat > src/app/home/home.component.html <<'SRC_SRC_APP_HOME_HOME_COMPONENT_HTML'
<header class="bg-dark py-5" id="top">
    <div class="container px-5">
        <div class="row gx-5 justify-content-center">
            <div class="col-lg-6">
                <div class="text-center my-5">
                    <h1 class="display-5 fw-bolder text-white mb-2">Branding and design that make a small business look established</h1>
                    <p class="lead text-white-50 mb-4">Nile &amp; Ink is a small design studio in Cairo. We build identities, menus, packaging and social templates for shops, cafés and studios that need to look sharp without a big agency budget.</p>
                    <div class="d-grid gap-3 d-sm-flex justify-content-sm-center">
                        <a class="btn btn-primary btn-lg px-4 me-sm-3" href="#features">See what we do</a>
                        <a class="btn btn-outline-light btn-lg px-4" href="#contact">Ask for a quote</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</header>
<!-- Services section-->
<section class="py-5 border-bottom" id="features">
    <div class="container px-5 my-5">
        <div class="row gx-5">
            <div class="col-lg-4 mb-5 mb-lg-0">
                <div class="feature bg-primary bg-gradient text-white rounded-3 mb-3"><i class="bi bi-palette"></i></div>
                <h2 class="h4 fw-bolder">Brand identity</h2>
                <p>A logo in light and dark versions, a colour palette and a type pairing that work together on a sign, a bag and a phone screen. You get the editable files and a one-page guide your printer can follow.</p>
                <a class="text-decoration-none" href="#pricing">
                    See what is included
                    <i class="bi bi-arrow-right"></i>
                </a>
            </div>
            <div class="col-lg-4 mb-5 mb-lg-0">
                <div class="feature bg-primary bg-gradient text-white rounded-3 mb-3"><i class="bi bi-phone"></i></div>
                <h2 class="h4 fw-bolder">Social media design</h2>
                <p>Templates for posts and stories built on your identity, sized for Instagram and Facebook. You fill in the photo and the price, and the page keeps looking consistent without a designer on call every week.</p>
                <a class="text-decoration-none" href="#pricing">
                    See what is included
                    <i class="bi bi-arrow-right"></i>
                </a>
            </div>
            <div class="col-lg-4">
                <div class="feature bg-primary bg-gradient text-white rounded-3 mb-3"><i class="bi bi-printer"></i></div>
                <h2 class="h4 fw-bolder">Print and packaging</h2>
                <p>Menus, flyers, stickers, labels and boxes. We set the artwork up in the size and resolution the printer asks for, then check the proof with you before anything goes on press.</p>
                <a class="text-decoration-none" href="#pricing">
                    See what is included
                    <i class="bi bi-arrow-right"></i>
                </a>
            </div>
        </div>
    </div>
</section>
<!-- Pricing section-->
<section class="bg-light py-5 border-bottom" id="pricing">
    <div class="container px-5 my-5">
        <div class="text-center mb-5">
            <h2 class="fw-bolder">Three ways to start</h2>
            <p class="lead mb-0">One-off prices in Egyptian pounds, quoted before any work begins</p>
        </div>
        <div class="row gx-5 justify-content-center">
            <!-- Pricing card starter-->
            <div class="col-lg-6 col-xl-4">
                <div class="card mb-5 mb-xl-0">
                    <div class="card-body p-5">
                        <div class="small text-uppercase fw-bold text-muted">Starter</div>
                        <div class="mb-3">
                            <span class="display-4 fw-bold">2,500 EGP</span>
                            <span class="text-muted">one-off</span>
                        </div>
                        <ul class="list-unstyled mb-4">
                            <li class="mb-2">
                                <i class="bi bi-check text-primary"></i>
                                <strong>Logo</strong>
                                in light and dark versions
                            </li>
                            <li class="mb-2">
                                <i class="bi bi-check text-primary"></i>
                                Colour palette and type pairing
                            </li>
                            <li class="mb-2">
                                <i class="bi bi-check text-primary"></i>
                                One-page brand sheet as a PDF
                            </li>
                            <li class="mb-2">
                                <i class="bi bi-check text-primary"></i>
                                Two rounds of changes
                            </li>
                            <li class="mb-2 text-muted">
                                <i class="bi bi-x"></i>
                                Social media templates
                            </li>
                            <li class="mb-2 text-muted">
                                <i class="bi bi-x"></i>
                                Menu or flyer design
                            </li>
                            <li class="text-muted">
                                <i class="bi bi-x"></i>
                                Packaging or signage
                            </li>
                        </ul>
                        <div class="d-grid"><a class="btn btn-outline-primary" href="#contact">Start with Starter</a></div>
                    </div>
                </div>
            </div>
            <!-- Pricing card studio-->
            <div class="col-lg-6 col-xl-4">
                <div class="card mb-5 mb-xl-0">
                    <div class="card-body p-5">
                        <div class="small text-uppercase fw-bold">
                            <i class="bi bi-star-fill text-warning"></i>
                            Studio
                        </div>
                        <div class="mb-3">
                            <span class="display-4 fw-bold">6,500 EGP</span>
                            <span class="text-muted">one-off</span>
                        </div>
                        <ul class="list-unstyled mb-4">
                            <li class="mb-2">
                                <i class="bi bi-check text-primary"></i>
                                <strong>Everything in Starter</strong>
                            </li>
                            <li class="mb-2">
                                <i class="bi bi-check text-primary"></i>
                                Six post and three story templates
                            </li>
                            <li class="mb-2">
                                <i class="bi bi-check text-primary"></i>
                                One menu, flyer or price list
                            </li>
                            <li class="mb-2">
                                <i class="bi bi-check text-primary"></i>
                                Print-ready files for your printer
                            </li>
                            <li class="mb-2">
                                <i class="bi bi-check text-primary"></i>
                                Three rounds of changes
                            </li>
                            <li class="mb-2 text-muted">
                                <i class="bi bi-x"></i>
                                Packaging or signage
                            </li>
                            <li class="text-muted">
                                <i class="bi bi-x"></i>
                                Multi-page brand guide
                            </li>
                        </ul>
                        <div class="d-grid"><a class="btn btn-primary" href="#contact">Start with Studio</a></div>
                    </div>
                </div>
            </div>
            <!-- Pricing card launch-->
            <div class="col-lg-6 col-xl-4">
                <div class="card">
                    <div class="card-body p-5">
                        <div class="small text-uppercase fw-bold text-muted">Launch</div>
                        <div class="mb-3">
                            <span class="display-4 fw-bold">12,000 EGP</span>
                            <span class="text-muted">one-off</span>
                        </div>
                        <ul class="list-unstyled mb-4">
                            <li class="mb-2">
                                <i class="bi bi-check text-primary"></i>
                                <strong>Everything in Studio</strong>
                            </li>
                            <li class="mb-2">
                                <i class="bi bi-check text-primary"></i>
                                Packaging or shop signage design
                            </li>
                            <li class="mb-2">
                                <i class="bi bi-check text-primary"></i>
                                Twelve-page brand guide
                            </li>
                            <li class="mb-2">
                                <i class="bi bi-check text-primary"></i>
                                Photo direction sheet for your own shots
                            </li>
                            <li class="text-muted">
                                <i class="bi bi-check text-primary"></i>
                                Two-week turnaround, agreed in writing
                            </li>
                        </ul>
                        <div class="d-grid"><a class="btn btn-outline-primary" href="#contact">Start with Launch</a></div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
<!-- Testimonials section-->
<section class="py-5 border-bottom" id="testimonials">
    <div class="container px-5 my-5 px-5">
        <div class="text-center mb-5">
            <h2 class="fw-bolder">Sample feedback</h2>
            <p class="lead mb-0">Written for this demo, not collected from real clients</p>
        </div>
        <div class="row gx-5 justify-content-center">
            <div class="col-lg-6">
                <!-- Testimonial 1-->
                <div class="card mb-4">
                    <div class="card-body p-4">
                        <div class="d-flex">
                            <div class="flex-shrink-0"><i class="bi bi-chat-right-quote-fill text-primary fs-1"></i></div>
                            <div class="ms-4">
                                <p class="mb-1">We wanted something simple that still looked like us. The logo and the menu arrived together and we have not had to change a thing since.</p>
                                <div class="small text-muted">Sample feedback written for this demo, not a real client</div>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- Testimonial 2-->
                <div class="card">
                    <div class="card-body p-4">
                        <div class="d-flex">
                            <div class="flex-shrink-0"><i class="bi bi-chat-right-quote-fill text-primary fs-1"></i></div>
                            <div class="ms-4">
                                <p class="mb-1">The post templates had us looking consistent in a week. It is the first time our page has matched the shop.</p>
                                <div class="small text-muted">Sample feedback written for this demo, not a real client</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
<!-- Contact section-->
<section class="bg-light py-5" id="contact">
    <div class="container px-5 my-5 px-5">
        <div class="text-center mb-5">
            <div class="feature bg-primary bg-gradient text-white rounded-3 mb-3"><i class="bi bi-envelope"></i></div>
            <h2 class="fw-bolder">Tell us about your project</h2>
            <p class="lead mb-0">A few lines about what you sell and what you need is enough. We reply within two working days.</p>
        </div>
        <div class="row gx-5 justify-content-center">
            <div class="col-lg-6">
                <div class="form-floating mb-3">
                    <input class="form-control" id="name" type="text" placeholder="Enter your name..." #name />
                    <label for="name">Full name</label>
                </div>
                <div class="form-floating mb-3">
                    <input class="form-control" id="email" type="email" placeholder="name@example.com" #email />
                    <label for="email">Email address</label>
                </div>
                <div class="form-floating mb-3">
                    <input class="form-control" id="phone" type="tel" placeholder="(123) 456-7890" #phone />
                    <label for="phone">Phone number</label>
                </div>
                <div class="form-floating mb-3">
                    <textarea class="form-control" id="message" placeholder="Enter your message here..." style="height: 10rem" #message></textarea>
                    <label for="message">Message</label>
                </div>
                <div class="d-grid"><button class="btn btn-primary btn-lg" id="submitButton" type="button" (click)="sendMessage(name.value, email.value, phone.value, message.value)">Send enquiry</button></div>
                <p class="small text-muted mt-3 mb-0" *ngIf="status">{{ status }}</p>
                <p class="small text-muted mt-2 mb-0">This form opens your email app with the details filled in. You can also write to hello&#64;nileandink.example.</p>
            </div>
        </div>
    </div>
</section>
SRC_SRC_APP_HOME_HOME_COMPONENT_HTML

cat > src/app/footer/footer.component.ts <<'SRC_SRC_APP_FOOTER_FOOTER_COMPONENT_TS'
import { Component } from '@angular/core';

@Component({
  selector: 'app-footer',
  templateUrl: './footer.component.html',
  styleUrls: ['./footer.component.css']
})
export class FooterComponent {

}
SRC_SRC_APP_FOOTER_FOOTER_COMPONENT_TS

cat > src/app/footer/footer.component.html <<'SRC_SRC_APP_FOOTER_FOOTER_COMPONENT_HTML'
 <footer class="py-5 bg-dark">
            <div class="container px-5">
                <p class="m-0 text-center text-white">Nile &amp; Ink Studio &copy; 2026</p>
                <p class="m-0 mt-2 text-center text-white-50 small">Demo project built with Angular and Bootstrap. The studio, the prices and the feedback on this page are illustrative, not a real business.</p>
            </div>
        </footer>
SRC_SRC_APP_FOOTER_FOOTER_COMPONENT_HTML

: > src/app/app.component.css
: > src/app/navbar/navbar.component.css
: > src/app/home/home.component.css
: > src/app/footer/footer.component.css
echo 'iVBORw0KGgoAAAANSUhEUgAAABwAAAAeCAYAAAA/xX6fAAAACXBIWXMAAAsSAAALEgHS3X78AAADZklEQVRIiZVXS0wTURS98+nMlNIWdUeRlgllow5ujC4MNnFjYgSCbBQ/hbjRRGCpRiPGDUt140YNMVFjjAoYjKIhhYif+Am48UMEplCkfEI/JIKa1NyxM7wOnc7MSSZ9895978y9c++ZWyqTyYBViEGpHgCUS56OeXiOG2dZ9kFqceqs1TNMCcWgtB0AwtnLq85PRKc0G5qmMwLPjzpYtjOxEL1vm1AMSgGCxJ9vI0lIgmGYvwLPD7Msez4xL78yJBSDUglBUl3oKXft3AE/43MQGVp3Xg4cDvYXz3HPWYZtX5qXZYWwonJbOPte6gruJnDvzi2Yjc9BfWOT1S0g8Pysw8H2IaH1rAGAMl8pDEWeKeOKqmqYlKN2tgNtyxoA2lpPaeOOC2fsblcIB60aezxuONhQq93X1+6HkhJvwT0kOI5L2PKwOXwk597r9UD76ZN2jlA8HLFq3BI+um4ufOywZTKWYSaRMGHFuLGhDtzuYmUci82AnK1Df/lmy6QURSUte9jWuha6q9euQ8flTu3ealhpmn5jyUMsdJ+vVBmn08vQ/3IAunv7IJlMKXPV0lYI1ew2JaQoiCPhpJkh6V3/iwFIpdKQSCQVUhXtreZeUhT9QZE2MSgZFj9Z6Iia0D6Yjs0oWhrwl8PE91FtzUwIMqtLlFoWSWPv1godk6WszKeEGEOIhDIh4oWEAL8ooIq3GJQiALBHb4SFPvJx2PAQPfCdBqokJdx6YNGvpuMbVA/zJo6+0M1QSAhoilohPewAgIt6o9FPr7Xa+/L1m5IsKlZWVrUxyhtmKgJDHAhK6whdRUWDy0uxEGv00GShIw41teQQkh9gMnlUIei6fTe/p9nfiH6BLIWHj3pzyPTAzOx58lSbzRdWhqG7wejzRBb6f8IeQzIVpEeFhEAlzJE3MlmwFN6+e29KiCJAloheCGiKfgy6nmbErJchYdRE5QP2Nr+X54tID2F87DO2g80AIFs+yQTYwbmLXTdVMtC/w/Gxz10AgMSXCqmPGVBVsAzcLldlanH6BGlu2Ahn28YrAHA837pRSJ2C8IPnuL1qW6iHlc4bm+IuvfTpCVG6nIJwIF/zS8LyfwsxKIWyHiuJpRJiQjgF4VxyYQrXzIGEdi5snP3ilijj3PTHvdF3w9b+TAb+Afl3jDi6Q4zhAAAAAElFTkSuQmCC' | base64 -d > src/favicon.ico
