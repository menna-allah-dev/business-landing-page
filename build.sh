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
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Raleway:100,100i,200,200i,300,300i,400,400i,500,500i,600,600i,700,700i,800,800i,900,900i">
  <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Lora:400,400i,700,700i">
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

    this.status = 'Opening your email app with these details filled in.';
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
                            <span class="display-4 fw-bold">2,500</span>
                            <span class="text-muted">EGP, one-off</span>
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
                            <span class="display-4 fw-bold">6,500</span>
                            <span class="text-muted">EGP, one-off</span>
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
                            <span class="display-4 fw-bold">12,000</span>
                            <span class="text-muted">EGP, one-off</span>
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
                            <li class="mb-2">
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
echo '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' | base64 -d > src/favicon.ico
