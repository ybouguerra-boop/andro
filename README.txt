LOCAT ONLINE SERVER
===================
This is the small server your drivers' phones connect to over the internet.
Your PC (locat.exe) sends accounts and paths to it. It is a Linux x86-64 program.

You need: a host that gives you an https:// address (https is required for GPS).

SETTINGS (environment variables)
  LOCAT_MODE=server        (required)
  ADMIN_KEY=<long secret>  (required; you type the same key in locat.exe)
  PORT=8080                (the host usually sets this itself)
  DATA_DIR=/data           (where accounts are saved; use a persistent disk if you can)

OPTION A - any Docker host (Render, Fly.io, Railway, Koyeb, ...)
  1. Create a new "Docker" web service from this folder (it contains the Dockerfile).
  2. Add the environment variable ADMIN_KEY (and LOCAT_MODE is already set in the Dockerfile).
  3. Optional: attach a persistent disk mounted at /data.
  4. Deploy. The host gives you an address like https://locat-xyz.example.com

OPTION B - your own Linux server
  1. Copy locat-server to the server, then run:
       LOCAT_MODE=server ADMIN_KEY=your-secret PORT=8080 DATA_DIR=/var/lib/locat ./locat-server
  2. Put it behind https, for example with Caddy:
       your-domain.com { reverse_proxy localhost:8080 }

THEN, IN locat.exe (step 4, Delivery app)
  - Online server address: your https address
  - Admin key: the ADMIN_KEY you chose
  - Click "Connect online server". Existing accounts are sent to the server.
  In the Android app, type the same https address on first launch.

NOTES
  - Without a persistent disk, the server forgets its data when it restarts. locat.exe sends
    the accounts again the next time it starts.
  - Free plans may "sleep" when unused; the first request can then take about a minute.
  - Drivers get locked out for 5 minutes after 5 wrong PIN attempts.

QUICK STEPS FOR RENDER (free plan)
  1. Create a free GitHub account and a new repository. Upload the two files "Dockerfile" and "locat-server".
  2. On render.com create an account, choose New > Web Service, connect that repository.
  3. Language: Docker. Instance type: Free. Add the environment variable ADMIN_KEY with your secret.
  4. Create the service. When it is live, copy its https://....onrender.com address.
  Render's free service sleeps after about 15 minutes without visits and forgets its data when it does.
  While locat.exe is open on your PC it checks the server every 45 seconds, wakes it up and sends the
  accounts and paths again if the server is empty, so drivers can keep working during your day.

IF THE DEPLOY FAILS
  1. Open your service on render.com, click "Logs", and read the last lines.
  2. "ADMIN_KEY is required"  -> add the environment variable ADMIN_KEY (Environment tab), then deploy again.
  3. "permission denied" or "exec format error" -> make sure you uploaded the file "locat-server" itself
     (not the zip) and that you use the Dockerfile from this folder (it sets the file permission).
  4. "file not found" / "COPY failed" -> the repository must contain "Dockerfile" and "locat-server"
     in its main folder (not inside another folder).
  5. In Render's settings, "Language" must be Docker and "Dockerfile Path" must be ./Dockerfile.
