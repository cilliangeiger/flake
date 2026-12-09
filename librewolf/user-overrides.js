
/*** enable userChrome ***/
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);

/*** disable redesigns ***/
user_pref("sidebar.revamp", false);
user_pref("browser.nova.enabled", false);

/*** [SECTION 0100]: STARTUP ***/
user_pref("_user.js.parrot", "0100 syntax error: the parrot's dead!");

/* 0102: set startup page [SETUP-CHROME]
 * 0=blank, 1=home, 2=last visited page, 3=resume previous session ***/
user_pref("browser.startup.page", 3);

/* 0103: set HOME+NEWWINDOW page
 * about:home=Firefox Home, custom URLs..., Blank Page ***/
user_pref("browser.startup.homepage", "about:home");

/* 0104: set NEWTAB page
 * true=Firefox Home, false=blank page ***/
user_pref("browser.newtabpage.enabled", true);
