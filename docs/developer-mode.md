# Developer mode and root access

The first milestone should use the standard sudo + polkit model. A GUI toggle must never silently make the whole desktop root.

Recommended behavior:
- Developer Mode OFF: no administrative GUI actions without authentication.
- Developer Mode ON: expose developer tools and show a persistent indicator.
- Each privileged operation still asks for the user's password through polkit/sudo.
- Never enable passwordless sudo, root autologin, or a root graphical session.

The final Shrine Settings panel can call a small, audited helper to change a clearly defined developer-mode setting. Do not implement a generic arbitrary-command root daemon.
