# Mêléeton 2019

The website of **Mêléeton 2019**, a creative hackathon that I organised for [The Mêlée](https://themelee.org). It took place from 26 to 28 April 2019 in the castle of Grisel, Zaragoza (Spain).

**Live archive: https://meleeton2019.themelee.org**

![The Mêléeton 2019 website](docs/screenshot.jpg)

## The event

- 25 people who love technology, art and creativity, together for a weekend in a 14th-century Gothic castle at the foot of the Moncayo.
- Theme: *Arte y tecnología para dar amor al mundo* (art and technology to give love to the world). Projects could be websites, mobile apps, games, drawings, songs, infographics, social campaigns or videos. Where possible, they followed the open source philosophy.
- Programme: four development sprints, retrospectives, talks and pizzas, a beer tasting and a Mêlée jam session on Saturday night.
- Half of the tickets were "diversity" tickets for women, people with disabilities and diverse creative roles. Two tickets were free for students or people with financial difficulties.
- A code of conduct: a safe, inclusive and horizontal event, with no harassment and no disrespectful, sexist or demeaning behaviour.
- The page could be read with feminine, masculine or neutral word endings (*Quiero leer la web en…*), an idea from our friends at [TheAntiEvent](http://theantievent.org/index_es.html).

Tickets cost 85 € (two nights, breakfast, gifts and prizes) and were sold on Eventbrite. The site is in Spanish.

### Video summary

The song in the video was one of the projects of the weekend.

https://user-images.githubusercontent.com/772734/156933298-5d6a363e-554b-4ab2-b462-713314ad23e3.mp4

The website shows the video in the *Así fue* section, below the header. The file is `video/meleeton2019.mp4` (H.264, 720p, 2 min 20 s), and `video/meleeton2019.jpg` is its poster image.

More: [#meleeton2019 on Twitter](https://twitter.com/hashtag/meleeton2019). The 2017 edition is in [ojoven/meleeton2017](https://github.com/ojoven/meleeton2017).

## Technology

A static one-page site, built on the [Start Bootstrap Creative](https://startbootstrap.com/) template (MIT licence, see `LICENSE`):

- Bootstrap 3, jQuery, ScrollReveal, Magnific Popup and Font Awesome 4.7
- Styles in LESS
- No server code, no database

```
index.html        the page
.htaccess         browser cache rules (mod_expires)
css/style.css     compiled styles
less/             style sources
js/app.min.js     all scripts in one file: the vendor libraries + js/src/app.js
js/src/           script sources
img/              photos, logos and the social media card
vendor/           Bootstrap, Font Awesome, jQuery, Magnific Popup, ScrollReveal
video/            video summary of the weekend and its poster image
docs/             screenshot for this README (not published)
deploy.sh         publishes the site
```

The compiled files (`css/style.css` and `js/app.min.js`) are in the repository. You do not need to build anything to view or publish the site.

To change the styles or the scripts, edit `less/` or `js/src/` and rebuild with Grunt (`Gruntfile.js`). The Grunt setup is from 2018. `gulpfile.js` comes from the original template and is not used.

## View locally

```sh
python3 -m http.server 8000
```

Open http://localhost:8000. Serve the folder over HTTP: the favicon uses an absolute path (`/img/favicon.png`).

## Publish

```sh
./deploy.sh
```

The script sends only the files that the page uses (`index.html`, `.htaccess`, `css/`, `img/`, `js/app.min.js`, `vendor/` and `video/`) with `rsync --delete`.

- Server: `secondary` (51.38.49.66), the same server as the other themelee.org subdomains. The script uses the SSH host alias `secondary`.
- Folder: `/var/www/html/Meleeton2019`
- Apache: `/etc/apache2/sites-available/Meleeton2019.conf`
- DNS: themelee.org is at DonDominio. A wildcard A record, `*.themelee.org`, points to `51.38.49.66`.
- HTTPS: a Let's Encrypt certificate, made with `sudo certbot --apache -d meleeton2019.themelee.org`. Certbot also added the redirect from HTTP to HTTPS (`Meleeton2019-le-ssl.conf`) and renews the certificate automatically.

To publish somewhere else, set `DEPLOY_TARGET`, for example `DEPLOY_TARGET=user@host:/var/www/meleeton/ ./deploy.sh`.

## Archive notes

The event is over. In December 2026, the booking parts of the page were replaced:

- The header button (*85€ | Reservar plaza*, to Eventbrite) and its notes became *Mira cómo fue*, which scrolls to the new *Así fue* section with the video.
- The closing call to action (*¡Me animo!*) also goes to the video, without the text about the last places.
- The *Y yo quiero ir* button under the ticket policy was removed.

The rest of the page is as it was in 2019.
