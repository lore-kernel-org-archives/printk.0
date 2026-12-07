Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617507;
	b=mP2dQuoky/x+RSL0nF/gCaLJYXVn1euIXqr0N+igGJj4yCIX44J8OdrtNulSfjC5/Ovn
	 j/I6x8axu92rfuZPkdm8ZwOCVXmE9oBHLCpPSkS081mMhHrHrGXtkNaY/lQkp1etbU61T
	 JS8PdSAbrzQy7SN3K/n9qdY+eNgWyYB9x++EGZHwUDW81EUwRdLSurogtloNrRqTIRPMv
	 DpsiuvPTi5k0dP1IZg1B1eF2NCsbILSs8imbJqvD1+7hAjp3IzGb2dSJj9zd2NHYlDDhd
	 op/iRfK8CM/nczcHIyqxTn4bUwgz4FmcUHs5WWkBfPKwy7b/ai8RgI3qOoKoVCM7h9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=VBZ8H9kRCAz9CMw5uZU2I/FxI4bwgqRks3Nn3WMdx2w=;
	b=iPd2wxYc0pPJ06gxEDWA+cUReaEx0iVlBuvxITjPc9N4Qv3TfsPM6iJGlgqQf68M08jW
	 Xhrai53JP7xAu5S/YRhGuM4j6f7ZR3thGTNq4V0Xms1lvwcFrFzb3FAbaMInhPsnGnxM/
	 +VSv/YgL+BZYewwPJbaVSGI2xtVhuWTvV0PFIF/CfLCWWToK5KqrFgq0SPsucBFs/FCjo
	 mHQIlO4p1Arhd+83L/Jx6UJZv+Qg24Qleb+j3uYYqJxdAexcK6fszW5WUSuwDsPxA/euK
	 B7a5Eo2JllW+vJIdmJ0K5K/3BeOkURyNNY8zTkpzgfO/vx1JMy/oMKHJOJWHVfsVwwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FNCOWUGa;
	arc=none smtp.remote-ip=74.125.224.137
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FD8606A333
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3FD8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FNCOWUGa
Received: by mail-yx2-f9.google.com with SMTP id 00721157ae682-8b343763c6eso4463347b3.0
        for <printk@lists.linux.dev>; Sun, 06 Dec 2026 20:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617506; x=1797222306; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VBZ8H9kRCAz9CMw5uZU2I/FxI4bwgqRks3Nn3WMdx2w=;
        b=FNCOWUGaKz8XkGSh4CEVpwdEm/pUUoci7HEE7eoZd15lhXnB6vi5inUEnzQjRQNTY0
         3wU0x6CYnTC54vWkUVd6ZMwQ2sr3ROBoR4LnVJRENuak0eN/oRe8VPZ9A5YV0fj69xp6
         uv05N5mpMzPSoiJj0sVSwBfxd7vjC3cokbdEY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617506; x=1797222306;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VBZ8H9kRCAz9CMw5uZU2I/FxI4bwgqRks3Nn3WMdx2w=;
        b=nzdvawdfBibGAdbo/qwy1rzlYRNB/BqIOPsbp7x78/r/6AgaL7fPBm0FRsadLSL2FA
         6VplIT5e9uuvOOYRGtYLDK/vokR4RECs0k5aQg8AZlRidHlawZGwUIFG5NeCRbFsVKlZ
         VdaxA+xtVa4XM37buCsgEtNKw5UM/XhaMmCXwn/KfH4Kny8yI9A+h8zAtEbwhUiW6H16
         6hEPDwDaS6t4vJ/qrFIclKjKCIkll3RjBo10sV0V+55/tiUZ4eW/S3ldg/91S3XDQ5EL
         5RgcqJfMwq4Jo6mau88NmQbTgYkwem1Ga18HOmMOgOmtLApdtacrnOEt5/CAOXZFa45W
         xxjw==
X-Forwarded-Encrypted: i=1; AL+hErE+3X37jFZGDAWJzUGKF65pVwhg7Iaj2SnINUnE+BS/gAq/84TyWo0gM/gxxbtxmdozVOKnN7I=@lists.linux.dev
X-Gm-Message-State: AB4q+uGTk+bBWguLgPsUKbngjl7HgZ98m+vwCHVvUFqG3q7mUVk8jEp6
	EYcPqIGfGPhq5wV0wOzWWkfGpGr0ux9VXKGKpUcBwkgxeGc2AyaF7ETZR45K8/kkbp0=
X-Gm-Gg: AZFdTZeilq1gvid+tYgRnowivnw1DBrVELkZQ5Q6S+d3kwF7hQ3cMD2k8T9DP5aPFnF
	bmYwimKxkeqPrwo5WmLens10Oqxv28q6tWOgE4ld6XBFGfT3DSsl6icSSn3Vi6lyvO6uUwrr3q5
	C8M068PJD+SV1HPu/QoReiFaszED3oiYZeWPTonmw4H1VHEyFFVLuyM4/KjxdMVJhvhKXrKazCz
	LSsXFy4YetbZZFKRWpmyvzFBOVbERdJLTzGc7WzpI0PnCFFRR1SLMbpI+Eafktf8keB9kNqB4Nn
	oOXJv/dbNBfjUIJjofhUigQ2h31KldHHehtBLUh/YWIdAJV6Z44HrxfjoxrZgzLcXmEi9LPPtD2
	Nl/gpdsgk/kEGS8QOVwG6EAtv1qCzZyJhEZ1PUzvdBRQIYNprEiAlTLUAWQ/MdssK6/WfztWrVC
	mUznSFB7oAkBlgVMOyhgb11mxjxK5YKd/LXXCumIGDLzPF2Z8gxGkeLkU8F377lZSyeXoPJqJns
	ZvD20wvw/f4psugKHbdYu8QkOdn130GRiZHyZjihbtBrJdCljp9h7J5FUSK35J/6IQCZ6EqnFEv
	NXhMJxwF0mHCWlsb4bmD0pCO+zMTOTPZygadCs/34CS5eYtZ3mPr1zA5cojcFNo4jFHAAun/tWO
	Nz7TDodCf3HOKW/Pz3BJZcx5P2UYDL52AXzOw3h8pTC0jXOzXeAW6cBlRt6BY4AcARz+i+LDDEW
	MJd4tYNCkFlblUNnQHmb9hmU3EHZRLlpM96zvdt8gTfW6p4gW/Vy14RLIRY7sGAj6biY9rE+oKq
	o4lwYDFYkGQ6qUDrmvstGIE/vUAhbiltJ0QqZsopwJm
X-Received: by 2002:a05:690c:31c:b0:8b4:dcac:39b4 with SMTP id 00721157ae682-8b660dca378mr47639017b3.38.1796617505957;
        Sun, 06 Dec 2026 20:25:05 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d5c3d3sm41858297b3.22.2026.12.06.20.25.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:04 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:01 -0800
Message-ID: <057b33aed03e41ebb561bd35edf482705d43147e.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 02/18] printk: Avoid spuriously delaying messages not
 solicited by any console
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

printk_delay() may introduce delays even when no console wants to emit
the message, which is unnecessary and may hold back messages we actually
care about. boot_delay_msec() already checks whether the message would
be suppressed, but the printk_delay_msec delay has no such check. Hoist
the check out of boot_delay_msec() into printk_delay(), so that it gates
both delays.

The check only works for callers which pass the loglevel to
vprintk_emit(), such as dev_printk() and writes to /dev/kmsg. printk()
and the pr_*() helpers carry their level in the format string, so
vprintk_emit() gets LOGLEVEL_DEFAULT for them. That is never treated as
suppressed, so they are delayed as before, which was already the case
for boot_delay. Fixing that means moving printk_delay() into the console
flush paths [0], where the level stored with the record is known, and
that is left for a separate series.

Link: https://lore.kernel.org/all/aTrjHxZN_RpSw9lK@pathway/ [0]
Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/printk/printk.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 284c1824db22..05f8ffe11975 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -1312,14 +1312,12 @@ static int __init boot_delay_setup(char *str)
 }
 early_param("boot_delay", boot_delay_setup);
 
-static void boot_delay_msec(int level)
+static void boot_delay_msec(void)
 {
 	unsigned long long k;
 	unsigned long timeout;
-	bool suppress = !is_printk_force_console() &&
-			suppress_message_printing(level);
 
-	if ((boot_delay == 0 || system_state >= SYSTEM_RUNNING) || suppress)
+	if (boot_delay == 0 || system_state >= SYSTEM_RUNNING)
 		return;
 
 	k = (unsigned long long)loops_per_msec * boot_delay;
@@ -1339,7 +1337,7 @@ static void boot_delay_msec(int level)
 	}
 }
 #else
-static inline void boot_delay_msec(int level)
+static inline void boot_delay_msec(void)
 {
 }
 #endif
@@ -2121,7 +2119,14 @@ int printk_delay_msec __read_mostly;
 
 static inline void printk_delay(int level)
 {
-	boot_delay_msec(level);
+	/*
+	 * A forced message, such as the sysrq header, is always printed, so
+	 * it must be delayed.
+	 */
+	if (!is_printk_force_console() && suppress_message_printing(level))
+		return;
+
+	boot_delay_msec();
 
 	if (unlikely(printk_delay_msec)) {
 		int m = printk_delay_msec;
-- 
2.56.1

