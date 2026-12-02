import VersoBlog
import Theme
import Home
import Publications
import Talks
import Software
import Service
import Defense

open Verso Genre Blog Site Syntax

def blog : Site := site Home /
  static "assets" ← "assets"
  "Publications" Publications
  "Software" Software
  "Talks" Talks
  "Service" Service
  "Defense" Defense

def main := blogMain Site.theme blog
