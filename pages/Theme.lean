import VersoBlog
open Verso Genre Blog

def siteCSS : String := include_str "theme.css"
def siteUrl : String := "https://hra687261.github.io/"
def ogImageUrl : String := siteUrl ++ "assets/og/og-image.png"

def footerLink (url label svg : String) : Verso.Output.Html :=
  .tag "a" #[("href", url)] (.seq #[.text false svg, .text true label])

def orcidIcon : String := include_str "icons/orcid.svg"
def linkedinIcon : String := include_str "icons/linkedin.svg"
def scholarIcon : String := include_str "icons/googlescholar.svg"
def githubIcon : String := include_str "icons/github.svg"

namespace Site

open Output Html Template Theme in
def theme : Theme := { Theme.default with
  primaryTemplate := do
    let path ← currentPath
    let current := path.getD 0 "Home"
    let title ← param (α := String) "title"
    let navClass (name : String) : String := if name == current then "nav current" else "nav"
    let aboutMe (suffix : String) : String := "Hichem Rami Ait-El-Hara — " ++ suffix
    let pageDescription : String :=
      match current with
      | "Publications" => aboutMe "Publications."
      | "Talks" => aboutMe "Talks."
      | "Service" => aboutMe "Service."
      | "Defense" => aboutMe "PhD defense."
      | _ => aboutMe "Formal Methods R&D Engineer at OCamlPro."
    let pageUrl : String := siteUrl ++ path.foldl (init := "") fun acc p => acc ++ p ++ "/"
    let fullTitle : String := title ++ " — Hichem Rami Ait-El-Hara"
    let postList :=
      match (← param? "posts") with
      | none => Html.empty
      | some html => html
    return {{
      <html lang="en">
        <head>
          <meta charset="utf-8"/>
          <meta name="viewport" content="width=device-width, initial-scale=1"/>
          <title>{{fullTitle}}</title>
          <meta name="author" content="Hichem Rami Ait-El-Hara"/>
          <meta name="description" content={{pageDescription}}/>
          <meta property="og:type" content="website"/>
          <meta property="og:site_name" content="Hichem Rami Ait-El-Hara"/>
          <meta property="og:url" content={{pageUrl}}/>
          <meta property="og:title" content={{fullTitle}}/>
          <meta property="og:description" content={{pageDescription}}/>
          <meta property="og:image" content={{ogImageUrl}}/>
          <meta property="og:image:width" content="1200"/>
          <meta property="og:image:height" content="630"/>
          <link rel="icon" type="image/svg+xml" href="/assets/favicon.svg"/>
          {{← builtinHeader}}
          <style>{{siteCSS}}</style>
        </head>
        <body>
          <div id="outer">
            <div class="site">
              <div class="title">
                <a class="name" href="/">"Hichem Rami AIT EL HARA"</a>
                <nav class="nav-links">
                  <a class = {{navClass "Home"}} href="/">"Home"</a>
                  <a class = {{navClass "Publications"}} href="/Publications/">"Publications"</a>
                  <a class = {{navClass "Software"}} href="/Software/">"Software"</a>
                  <a class = {{navClass "Talks"}} href="/Talks/">"Talks"</a>
                  <a class = {{navClass "Service"}} href="/Service/">"Service"</a>
                </nav>
              </div>
              {{← param "content"}}
              {{postList}}
              <div class="footer">
                <div class="footer-links">
                  {{footerLink "https://orcid.org/0000-0001-7909-0413" "ORCID" orcidIcon}}
                  {{footerLink "https://www.linkedin.com/in/hra687261/" "LinkedIn" linkedinIcon}}
                  {{footerLink "https://scholar.google.com/citations?user=_u9Ed_UAAAAJ" "Google Scholar" scholarIcon}}
                  {{footerLink "https://github.com/hra687261/" "GitHub" githubIcon}}
                </div>
              </div>
            </div>
          </div>
        </body>
      </html>
    }}
  pageTemplate := do
    let path ← currentPath
    let pageClass := "page-" ++ path.getD 0 "Home"
    return {{
      <article class = {{pageClass}}>
        {{← param "content"}}
      </article>
    }}
  cssFiles := #[("site.css", siteCSS)]
}

end Site
