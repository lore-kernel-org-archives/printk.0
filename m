Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617516;
	b=UH5dy+jfbgDIcMu5Zdqcgpe/EjXZ82wzJGg4aLSMi0ZQee2lI87eMDrArvxGsQC+2hA4
	 nNJdAKxSMo4XBDZp4KYpU3ADRcmT4Ldp2p/icFPD/0KaZbyjov458Fq+6uo6DWpo02Kjq
	 EfAeCS3a0oJvGuZ0eK33BptSY/mDSBh4UkeHdE9hNtLfORkTeBtDcwt72EgWwPIF2kqTS
	 on+9yB2cTrBMfUIym7rvlXgPa+bcHurjx2zDKLp6Y4+hW1D+Z6TTEeUh5TpuLEmjU2tno
	 g8xjSOZSvw/xbI2mXtkX28LHKMhhuRPCK7ROEySeCIaR8BOXG4LI1EC/67+fqmDl05A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=oJ4GszOEjaQQHRxuhPoMqoTErq8uk5+3BaOmzTnSbQI=;
	b=f2Zn21igovIzTk7oIo5ybHaA41Vy7b8TdtYDyRR55THsjBjs+YEqzDVilmuwLL66nf1l
	 6ML+CZf8xqOHS2BNmMu7MFsAFP1MoCGWcXos+YqGmMD5X0YgpLcULml/OOQE2tu9xbA+H
	 3Q3edwuE6nRUmBWx4+lmJhXSZBn+58A7bsb13W6IwG0JEBEPgBgA7VOpCtsjxSdOtDtfH
	 BGP/7uBEHoHsQHDCQa6XgvGOw/wWGAFP9Nt/E+PUxqOuJ7vAjjNTZrE/A8YQ86BEFL/Y7
	 W0Bwljtu3Kiq0U47cDzx7OB4eWlyuAJ/QHocw4UkuH+nHYWFnuQpeCT1pSO9wEMg5cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Q12LDyVZ;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6C1606A31F
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E6C1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Q12LDyVZ
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso2919339d50.0
        for <printk@lists.linux.dev>; Sun, 06 Dec 2026 20:25:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617515; x=1797222315; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oJ4GszOEjaQQHRxuhPoMqoTErq8uk5+3BaOmzTnSbQI=;
        b=Q12LDyVZj/jbZ9JCjszGy4E/dQzLVByivMg1Vh6D9aAhlk6mJMP2fpqIkFWpO7Ugxb
         k45ZA19negakYbqhAT1JF/usI0R60CE3x0dO9mByRW59vS0eTX6H27/7QS+Q6AMQQ9hH
         uTp+VUa065vsDxJ6rBVT58ZpDpHOEHeATTFAI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617515; x=1797222315;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oJ4GszOEjaQQHRxuhPoMqoTErq8uk5+3BaOmzTnSbQI=;
        b=U2+jt6lnGUdQKs7yariRwwvPNCOKjXG75PScSRt6/f83WJwmDC6n/5eP46oIIekqkj
         3urpe/fbW8XjoA7PlDwtxSBOlqPTgwkhRtqfmqnKmRkD7J2CXavr4XfQ5ZxZgtOrxHwt
         WWMlUYqN8RDW6ZjC/SiX1sSwnU1BynvPuzcPsYofGaO6KrdxV/euzAG6JzjCJfeKePa7
         KVYZYVpt0uBgsizK9xB3e8o9PldwlAJHLcjTB4wrSJ8JKlh03oEnHzlX7sra6c2Ds0N/
         jE0vk0fRQXS12umXZPWfNf5mKqAW5DPuJbfurTzBr1UnDU/Y+/UJm5LQSxsCn72eVS4+
         kIbw==
X-Forwarded-Encrypted: i=1; AL+hErE7ri5dhNNVdATT4ibcjiWurN7sL6k9qRPv3AE101MkK+zYp3hy2/atZNF6Av7PD/vAP0lPdk4=@lists.linux.dev
X-Gm-Message-State: AB4q+uGZNZySR3nHYELomhgbjaxbd3ADQ0tDonQXP5njPGwOx0/8puNk
	ZN7TN61Q/a7rI+82CQPt0/KLRNnsY13MdfA6Zme4ds0JxyRpCTjm8GAif4N6365pZP4=
X-Gm-Gg: AZFdTZcaYQOZyAvyzB3OaD8+DFkLHYOKyQEKyRufcQG5trEaFn3bgqc8RBVBtp65+Kf
	q3lXQGT8GR+BLaKRWssSLs+s6ita/vt2ic/BrwpM9gg0rF2MPQLXF+tFRDLdP0w0qWIN0RAy7Dq
	w/LSVDUlPFZeNK/e5dhsmYOfwjsSD1oATNIWtEgU2qyrXHlW4vaLwlhV28SK/wnfL2uBZ76r+VK
	lNPtiXXN06ugKwAXEpqAnHFosKP1MXC8WWRZIDzWmeVt60vpJdcDAgSwZdaWTRJxN1qO2R/CM2s
	wyaCzrj+Wz6f0xfcomogPeFFi4GQ6Gd5DCV7V8yBSDb4idcm1zl4BcBA6VVzsxCQcnqECaVDip2
	bXvWPF8q1yajbt9YqiQGRNq806NYiJmOk+qvRIpNdW8Adz+GBm5/zN9gIBPPKmRkHRaFYZ2RIcI
	amDphs4Ttmxh1G5Zv+8sVGvGDRVPDZq4B896jN9LMgDmoY3WLzUNYZkyeZ3e5FGPN8m8fxX+/79
	9LUR/7TC7DnGIoDDapjabA+1IvMiqh8Tq+JOYTiuZTl78JMAvnJAF6yHCwRJdT+o2V+mnkIEH34
	6Ee1elD6GVUxAVpZvR3T9Ep6TiF4tzf3l509sHCwbczaAj6aB2JmEXW1yh8qrGchtCn7ZqDTDQ2
	mahD7TIqevOxwapH9wvrnXTQYkXvLEJSnGkXO5Y91Vim6xmF8HH+Wag1WFQRinMbMd6G+bPbTTb
	eMtQDqDUSvO+tsGoM2r0Tuh5imic4o+RHv0BVt/HLjVRZ1h/PEzwg73JhXZB1HLm6QemwJletdb
	7I2TVInc7o3VI2m5AMdqMU=
X-Received: by 2002:a05:690e:1486:b0:679:b8fe:a6ef with SMTP id 956f58d0204a3-67f6a3b7e9fmr3515140d50.14.1796617515062;
        Sun, 06 Dec 2026 20:25:15 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2c6fcsm4280559d50.22.2026.12.06.20.25.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:13 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:10 -0800
Message-ID: <3ad60534ef1d4c0db419ea68fb4ce07a7cbcce74.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 05/18] printk: console: Add per-console loglevel support to
 struct console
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

The printk subsystem currently uses a single global console_loglevel
to control which messages are emitted to all consoles. This works well
when all consoles have similar characteristics, but consoles can have
vastly different latencies and throughputs.

For example, writing a message to the serial console can take on the
order of tens of milliseconds to get the UART to successfully write a
message. While this is fine for a single, one-off message, this can
cause significant application-level stalls when the kernel writes large
amounts of information to the console.

In preparation for allowing each console to filter messages at its own
loglevel, this commit adds the basic infrastructure to support that.
Each struct console now has a level field, and a new
console_srcu_read_loglevel() helper is added to safely read it under
SRCU. A level which is not positive means that the console uses the
global console_loglevel.

Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 include/linux/console.h | 37 +++++++++++++++++++++++++++++++++++++
 kernel/printk/printk.c  |  3 +++
 2 files changed, 40 insertions(+)

diff --git a/include/linux/console.h b/include/linux/console.h
index 20b431e66cdd..b0a8e58b0a91 100644
--- a/include/linux/console.h
+++ b/include/linux/console.h
@@ -319,6 +319,8 @@ struct nbcon_write_context {
  * @match:		Callback for matching a console (Optional)
  * @flags:		Console flags. See enum cons_flags
  * @index:		Console index, e.g. port number
+ * @level:		Per-console loglevel. Values > 0 specify a
+ *			console-specific filtering level
  * @cflag:		TTY control mode flags
  * @ispeed:		TTY input speed
  * @ospeed:		TTY output speed
@@ -350,6 +352,7 @@ struct console {
 	int			(*match)(struct console *co, char *name, int idx, char *options);
 	short			flags;
 	short			index;
+	int			level;
 	int			cflag;
 	uint			ispeed;
 	uint			ospeed;
@@ -553,6 +556,40 @@ static inline void console_srcu_write_flags(struct console *con, short flags)
 	WRITE_ONCE(con->flags, flags);
 }
 
+/**
+ * console_srcu_read_loglevel - Locklessly read the console specific loglevel
+ *				of a possibly registered console
+ * @con:	struct console pointer of console to read loglevel from
+ *
+ * Locklessly reading @con->level provides a consistent read value because
+ * the level is read and written as a whole int, with READ_ONCE() and
+ * WRITE_ONCE(). A reader therefore sees either the old or the new value,
+ * even if a writer races with it.
+ *
+ * Requires console_srcu_read_lock to be held, which implies that @con might
+ * be a registered console. The purpose of holding console_srcu_read_lock is
+ * to guarantee that no exit/cleanup routines will run if the console is
+ * currently undergoing unregistration.
+ *
+ * The level of a registered console may be written without the
+ * console_list_lock, so holding that lock does not make a plain read of
+ * @con->level safe. Only if it is _certain_ that @con is not and will not
+ * become registered may the caller read @con->level directly instead.
+ *
+ * Context: Any context.
+ * Return: The current value of the @con->level field.
+ */
+static inline int console_srcu_read_loglevel(const struct console *con)
+{
+	WARN_ON_ONCE(!console_srcu_read_lock_is_held());
+
+	/*
+	 * The READ_ONCE() matches the WRITE_ONCE() when @level is modified
+	 * for registered consoles.
+	 */
+	return data_race(READ_ONCE(con->level));
+}
+
 /* Variant of console_is_registered() when the console_list_lock is held. */
 static inline bool console_is_registered_locked(const struct console *con)
 {
diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 55cbff58cd62..87c1962ae8ba 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -3954,6 +3954,9 @@ static int try_enable_preferred_console(struct console *newcon,
 			if (newcon->index < 0)
 				newcon->index = c->index;
 
+			/* TODO: will be configurable in a later patch */
+			newcon->level = LOGLEVEL_DEFAULT;
+
 			if (_braille_register_console(newcon, c))
 				return 0;
 
-- 
2.56.1

