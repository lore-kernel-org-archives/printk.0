Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617524;
	b=uZhF2SpS872Z9fHkloQdIV4PZSdxBrIPMY4o+Sb6W5M7VARZcVH6tXty7nqj5lhM3vmh
	 eUuSGqG4/k0VEsPXireFUWVdM+ON6YXRjpUzrahNlJAwgOaW1pYfVDYM6+AiXYUbb551G
	 qIpJzxeIQdkB0Wsog6nCQc0mZqUZojAZaIEP7OmdxMCnQ/pVtHFZeuWmapsH62kBe5HZw
	 enSP8kfgzXN8ol5EUV5LeziY4qBz/AL3qrrCCTQ5uDyhIs1ewtuxbu+6feSh25e7A4yzH
	 kuq/9mJlg++C0hltNsmHWu9G+Dq7xumImEGBehQghDxZTqS9fq6nD2Yc724DJmN4XKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=VxVYl2lTLJonmtOYQ2mAx3jKVtoKQbnC7VSuCOZpyWA=;
	b=FE6/Us4LsBg+SRawl92b88dmyhc9UUfiRG3CbsDENxroIPlqOQc8rl40Io9RWQgUJU0l
	 /ujhjx11vTs8jC3p8wO9lXCRxpqGu/SFJvcsZJtPEp7dLWw5WlXE55ka+MnU26SCChgHg
	 81G8BN7KiqfZvdRy12cMHNSUZHy82rW++IO8ujUUoljQooN5N3p+Wbo1Esd/U86AJ/gpn
	 tz7X+Qmc8WWakqsKwrkWo5y+qT0G/cV0jjr66jbF6xTumRc4XUlxPr3z8AlPuxp20adyK
	 X8OCWcLHm16oZEK8KAUshLj56pEdoDbp3ewVSwgeq9PImjMrNokBXPEULSAgGCx11Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=JCO3mdlt;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A834606A339
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A834606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=JCO3mdlt
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4d26094beso22059197b3.1
        for <printk@lists.linux.dev>; Sun, 06 Dec 2026 20:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617523; x=1797222323; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VxVYl2lTLJonmtOYQ2mAx3jKVtoKQbnC7VSuCOZpyWA=;
        b=JCO3mdltzLWgoCbq+xUR3OktDW1yPa+EkcVkAvirNqMnmjy2NnK369uU3NWPYlox48
         4SSh4I8QMZXEFKoIe2vHM55dwSDC0cUDbmN5hBy3gkpSBb74i7ceVK59ExUY+cwE+k+e
         5q8Xq00ueuuyzke8RL0ZzFgoZclYdP1IkuA8o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617523; x=1797222323;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VxVYl2lTLJonmtOYQ2mAx3jKVtoKQbnC7VSuCOZpyWA=;
        b=hMzQsLLKoI2I4dN797gZLdrCdeaNsRsC3Ulf9IfYwiizG57yypC+IJ7IWiNp73zpfv
         YAEoZJJZn+hJrA2XkVhzw5TCUgrn/kcAFrDviZNsNzq5CSv3OT1m398FP7PkFz7Fd9xE
         IKS8Mxyomdzo2kgn9i8lA+RTBonA9SlTYWBGR7Clk2txu7qagj1afhbni3d3tuVJ83ai
         9BEvzGPkZDzKNNylKzDV8eHnly9z76mR2u7rMMqUcMzWdatMD2XxLRblZyaRNlBsII32
         azNrwZ+nA6I+CGJ0BSWoQPwySVLl2BE/AH1pQHTu6E9FpG6yZ7MJAQ8bTA/N3aikfsHD
         VXyQ==
X-Forwarded-Encrypted: i=1; AL+hErF1rlDwmPHmRbCBZHs/gh7GsUbl2b/LaTazgkkJwY+oNOeg6MgPInfhzb//4N4JYs6Wo6keTeE=@lists.linux.dev
X-Gm-Message-State: AB4q+uFvVZ5mX9xYDGOUXdsQia42vUiLi+A9doeXO0PW9a33fk8K7S9M
	w3g89YAfltvCNcozr8fRWZ3nXRnQfIwZmXd6X40VjGnX0xrUHcCdwcZFYm4Gtuz9vLY=
X-Gm-Gg: AZFdTZc9gBJdknmpQXZR9fUst7ef2acBCSFbczw8yaaVorFTIi+jQyGaqQO2MaB5ztM
	t+RPeVCqQ1LATu7JmnGs85Oz7EwngrG300cZ8tmz5TyFVU111NXd9FGNicMtDXDYEkuuahsWbJG
	cjm/95C7+96StnvpHdWQWG3qr7msmSbmTmWqpft7d/OO91ZiaVG1hKLV/C062bCDxtZiY+jTpi7
	OHrztPqki0OwBr/4oz5FCaCN/4Ar7R2pCWAIDSsHrBcY9sxPoLrsbrJIiM2SstkWJRfPQl7mEbH
	AiybOYNeyQY1ctUv45uHESKFTSAXyoly58Pzu+dVeCzTMYP1dcqdcQGM/BnDUuUNzXpM+tQozyd
	6RFV24ePDrUBVG5vOGCcYu1YJKo2oSkFxh2dMFTzxpGzo2E5d3HmMqzAuLAfgh5NsOm/y/9NUOW
	ZCRGwM38t5sdwwlMgrw91jOa+r4EPWBWo1jd7EPTXcFT6cWqZhI46WTVbHNbE4c1swJRZr2G+EJ
	mo8cXHx3fS/z73zNl5FGBDg5O1yLm/7dp4efU62ff8p3lY5SRnnAxryKTYwDXhnQ2MEVtMO8G9r
	CRqK5yAC8ea1lcploBHCej0vRjv7hl4cTCo7et9uIHpGqHD3yNZWlybCkiKQVXk+rklClEWablt
	nx91uAIYwe50mJv/90bzIic3NxO1qGs/sNEcTAXORr1vb3x/TsErDXjzqFoNnufXreBWOX+fxOY
	tt74VX1LxS6RnAhIqFc5YZAX28VBDwRbRZtfkybm7P+Jpw4pOnWKGyvPc7Phv8XWv+shET6r02e
	ggx80Vz//tb25cGnpN02W8juRotoYicxHRRCJoH/kl5
X-Received: by 2002:a05:690e:1449:b0:67d:e499:b2ab with SMTP id 956f58d0204a3-67f6f35d82bmr4428241d50.71.1796617523147;
        Sun, 06 Dec 2026 20:25:23 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2da22sm4336202d50.23.2026.12.06.20.25.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:21 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:18 -0800
Message-ID: <94ea2351bc9fef9ac069d6b842f14af4597b627c.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 08/18] printk: Add synchronisation for concurrent console
 state changes
To: Petr Mladek <pmladek@suse.com>
Cc: linux-kernel@vger.kernel.org,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Sergey Senozhatsky <senozhatsky@chromium.org>,
    Steven Rostedt <rostedt@goodmis.org>,
    John Ogness <john.ogness@linutronix.de>,
    Geert Uytterhoeven <geert@linux-m68k.org>,
    Tony Lindgren <tony.lindgren@linux.intel.com>,
    kernel-team@fb.com,
    Joel Granados <joel.granados@kernel.org>,
    printk@lists.linux.dev,
    Breno Leitao <leitao@debian.org>,
    Xuanqiang Luo <xuanqiang.luo@linux.dev>,
    kernel-team@meta.com
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

The syslog actions SYSLOG_ACTION_CONSOLE_OFF and
SYSLOG_ACTION_CONSOLE_ON currently run without any locking. This creates
a race condition if two processes attempt to toggle the console state
simultaneously.

This race has existed for donkey's years, and it can already lose the
saved loglevel, as shown below. Upcoming changes will introduce a second
piece of state (saved_ignore_per_console_loglevel) to be saved and
restored, which would be lost in the same way.

Here is a demonstration:

 CPU 0 (SYSLOG_ACTION_CONSOLE_OFF)        CPU 1 (SYSLOG_ACTION_CONSOLE_ON)
 ---------------------------------        --------------------------------
 // saved_console_loglevel is DEFAULT
 if (saved == DEFAULT) (True)
   saved = console_loglevel (7)
                                          // Race triggers here
                                          if (saved != DEFAULT) (True)
                                            loglevel = saved (7)
                                            saved = DEFAULT
   // CPU 0 continues, unaware saved
   // was just reset by CPU 1
   loglevel = minimum_console_loglevel (1)

The result is that the console is now set to the minimum loglevel, but
saved_console_loglevel is LOGLEVEL_DEFAULT. A subsequent CONSOLE_ON call
will see saved == LOGLEVEL_DEFAULT and thus refuse to restore the
original loglevel. The console is effectively stuck in quiet mode until
manually reset via sysctl. Oh dear.

SYSLOG_ACTION_CONSOLE_LEVEL also writes console_loglevel and resets
saved_console_loglevel without the lock, so it can still interleave with
CONSOLE_OFF in the same way. It gets the lock in a later patch, which
reworks that case to restore ignore_per_console_loglevel as well.

SYSLOG_ACTION_CONSOLE_OFF and SYSLOG_ACTION_CONSOLE_ON are only reached
through the syslog() syscall, so they run in user context. That context
is allowed to sleep, so acquiring a mutex there is safe. We also already
make use of syslog_lock in SYSLOG_ACTION_SIZE_UNREAD and
SYSLOG_ACTION_READ, so this is consistent.

Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/printk/printk.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index b2cbbbe5fa43..df51a4fbf9c4 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -1900,16 +1900,20 @@ int do_syslog(int type, char __user *buf, int len, int source)
 		break;
 	/* Disable logging to console */
 	case SYSLOG_ACTION_CONSOLE_OFF:
+		mutex_lock(&syslog_lock);
 		if (saved_console_loglevel == LOGLEVEL_DEFAULT)
 			saved_console_loglevel = console_loglevel;
 		console_loglevel = minimum_console_loglevel;
+		mutex_unlock(&syslog_lock);
 		break;
 	/* Enable logging to console */
 	case SYSLOG_ACTION_CONSOLE_ON:
+		mutex_lock(&syslog_lock);
 		if (saved_console_loglevel != LOGLEVEL_DEFAULT) {
 			console_loglevel = saved_console_loglevel;
 			saved_console_loglevel = LOGLEVEL_DEFAULT;
 		}
+		mutex_unlock(&syslog_lock);
 		break;
 	/* Set level of messages printed to console */
 	case SYSLOG_ACTION_CONSOLE_LEVEL:
-- 
2.56.1

