Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617522;
	b=beigx1m7MxTP+6kp3nA0bBpJAxcPeuMzg5WF0AJwI4eNgHMgi6+RJPMqRtvC9q2oB5+R
	 xcIFG7ASOJl7h6ipkMQWKngGSO8gbmXa/1wfJ7H8qk1udnCJ5bUWxdVXnVRBNldZGF5vN
	 gpDMrJAVLk3lVJRozlSQJ1K7tu5Wr0ZHeefiMRC08+Thw3alDoXxJzrQQemsOea+kV3OC
	 fc0Q/NoqsCRBhnlvEpH2k2rMXzE3a4c6wvUYgOM6Eh3geGWhjICvbf5fKmPW8WQPvfQTn
	 C/b8MwfhokgzChTbMMSwHOOwD77MnQOMFP0vLQlkkpBQdDdljouVW8npnA9IGn35NgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=kTYR6VyJd4vImVok0XpaT77PP29iNyagkCXVODz01gE=;
	b=PsHPvHdO7g7tnOwAxcYdMMbbHzmA1FNK590diA4Lh8whI9B0LNih0uanMIza8BqiyJHO
	 guSpY30zAF232dbfBAi7Y5ETSNEDm8ybQ/T7wzdOs/nDhhKiF0l67FhZbNDGIvNzzemup
	 tmplFXv868XyxGbiCzEv28VE2ELhNWA4Sx8mkFUREmUKsqjuJurdEy2/17m68dntNObyJ
	 t5gdJlbiqi1F2JvErFhNAVQkmDltoQaZ/7McisYt9g6N3RvLcoVhGtCzGmgxptNOorkkT
	 isV4RjUxho9bMRjgsYNsah7kN2gX1Yh3b1irSJ9v8tDgcJ7ggVSMEbGxsPPUK+8rP0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Zts8ibYd;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15633606A683
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15633606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Zts8ibYd
Received: by mail-yx2-f2.google.com with SMTP id 956f58d0204a3-67ec6215f4bso1236192d50.0
        for <printk@lists.linux.dev>; Sun, 06 Dec 2026 20:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617520; x=1797222320; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kTYR6VyJd4vImVok0XpaT77PP29iNyagkCXVODz01gE=;
        b=Zts8ibYd4u5TQJQPj7lrF93Xc0Zpu+5pH9TT4xQGRRpy9jRxX94v3tJRoC1X9fuXhr
         Bz9u3+QjbOQxyLiKyPCmbdpx3H1baiYfh/NaNLtpuaEjw9PxcnJA24rr7limqF77ZUJS
         beKjOucAwNTIJLo1iuqeet1mt8cUSXnUB85wc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617520; x=1797222320;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kTYR6VyJd4vImVok0XpaT77PP29iNyagkCXVODz01gE=;
        b=CLonMLla4GVJLHBvkY+RnlZs4OLeV/odnUKz4oN6xEoI+2jHVL74gmYuM6zW3vpt1E
         fL2fVMJRlB/53QOwyVsmr3hMAFsyQdJVqk+UwL3R3B6zLBoGjOzjstgeRhKBjmNQEguH
         cLJGwg8nXJ9TCd/qkyRt1XvKXkO8aTh5/MZr67Yv4I75JroZ2gv0RsG4qjx/Nabc9+yM
         wf7yslEuOOaTb1CHwBje2Mn/y83ZEk2ByCHymZGwJBB1oKd62aMrEAme5whNWna4Tnms
         Xf3UO4KdnMyhI57pdUWUTh1JnBoU/tM/wWyU0k81UDgypeYCz3urHHqTEMAKfM/BAWB7
         Br6g==
X-Forwarded-Encrypted: i=1; AL+hErGsgr9S8MUaSmomGEHka4G9XUFuFPGQpckbZ/1aB52jlyFIhl3LhkPk15yq/sr2kXj4f+9cDMU=@lists.linux.dev
X-Gm-Message-State: AB4q+uEa5cUiqxPCCiRU51xdOZedJg5e1JvnBjn9tJzL5Et3ZC97NmCQ
	fIoAoCWF23m08ysgo+4zMwL9ju4xVvff3nzxS/efa2I7N/vaQikZHtqLACW/nXYXRiI=
X-Gm-Gg: AZFdTZelj8aTQjYiSDgg3ltf8/wTl5VqStG0UlaNXHarfYKc1UaAPAYTEvjwBzKbIm3
	LEt3MoePaMtNUnRgu0dWGl7mAWHVhyoOwCNlSaCSzZz+1C0NETFTTaFFnrEE9SHx9a1xCXjtrt9
	bH2WnCTI8lb7Ms+JTKM9B1/fgFsV26DuITK67VIiABve+MUUA4rXhsLt6RBHGOcg4d6z6lXAYdq
	dWCfHCdR840cg20H+No3a74R+73elMN+QaBDAnss/IQG6PjxpdBoT6cQPQFes2/aFxOhWrp/sjv
	o5HVSJnd7JPuHbIcR/UfUQicYgCwd3UBRCn1bHf+1IlCsBicW4QJoKaQYX+JsxGjYMKp9tZnawA
	SRWrlQ74zgzn+SgbdVfw41odv0GIj+0iX0XmbHpsxQnQARcxLQEgGNswH7KVJpgRsBPfGecALSI
	IdayKxPzaWbuYmnOA9VlQ4UrVUttCvFRIq7ga/EpJVI85JPa6YWJ8nv6+6eT6qwF9D89JqLfh/B
	Bgo0Bbnja6iRfmn4Ed+0ZmPvo5cWXJe71bJx/v030+uj5EvHqZdhLlxOtBX+PDJXb0mZ33XMhAk
	QoBW3z+mP0+5vsUuFQckLm2r679+ZH/ViKTewCocPjyOEX7ENH4Dy5DSIoGcTz8DvaBOd8ZHtmw
	a/Veg5uwWmQfsrpFc+BI1afTwi9JAHNPG2QnhAmeHaQ6rqT7MT0UvZEmZjSM3iUk/tZhUaWi+46
	coSc8ZkOD850MgDcibxZ8FHrlYh6acI9NGoUfX4IqBpHGzMYeV6HvGyZ/QHzw0QqaQF2G2RYaS4
	ZtFF9xWJEjWZsDfwQtOjvM=
X-Received: by 2002:a05:690e:4146:b0:67b:e544:7adf with SMTP id 956f58d0204a3-67f724426abmr3103636d50.104.1796617520032;
        Sun, 06 Dec 2026 20:25:20 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67efe960420sm4061264d50.0.2026.12.06.20.25.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:18 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:15 -0800
Message-ID: <1d31d23ffb33cc05170d84dcc2d688233f86b2d4.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 07/18] printk: Iterate registered consoles for delay
 suppression decisions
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

The printk_delay() function applies boot_delay and printk_delay_msec
delays when messages are printed. Currently it decides whether to skip
the delay by checking if the message would be suppressed based on the
global console_loglevel only.

With per-console loglevels, different consoles can have different
filtering thresholds, so the global loglevel alone gets this wrong in
both directions. A message which the global loglevel suppresses is not
delayed even when a console with a higher loglevel of its own prints it.
A message which the global loglevel lets through is delayed even when
every console filters it out. We should delay if and only if at least
one console will actually print the message.

Introduce suppress_message_printing_everywhere() which iterates over all
registered consoles and checks whether the message would be suppressed
on all of them. The delay is now skipped only if the message would not
be printed anywhere.

As with the check it replaces, this only takes effect for callers which
pass the loglevel to vprintk_emit(). printk() and pr_*() pass
LOGLEVEL_DEFAULT, which no console's loglevel suppresses, so they are
still delayed whatever the consoles would print.

This has two side effects. The check comes before we look at whether any
delay is configured, so every message now takes the console SRCU read
lock and checks consoles until it finds one which would print it. For
printk() and pr_*() that is the first console. The whole list is only
walked for a message with an explicit level which every console
suppresses, or which only a console late in the list prints. I have a
plan to move printk_delay() into the console flush paths separately [0],
which would make the walk unnecessary and cover printk() as well. Also,
a message is suppressed everywhere while no console is registered, so
messages which are stored before the first console registers are no
longer delayed.

Link: https://lore.kernel.org/all/aTrjHxZN_RpSw9lK@pathway/ [0]
Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/printk/printk.c | 38 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 98d1a0e36606..b2cbbbe5fa43 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -1374,6 +1374,41 @@ static bool suppress_message_printing(int level, int con_eff_level)
 	return (level >= con_eff_level && !ignore_loglevel);
 }
 
+/**
+ * suppress_message_printing_everywhere - Check if message is suppressed on all consoles
+ *
+ * @level:	The loglevel of the message to check
+ *
+ * Iterates over all registered consoles and determines whether the message
+ * would be suppressed on every one of them based on their effective loglevels.
+ *
+ * This is used by printk_delay() to avoid applying delays for messages that
+ * no console will actually print.
+ *
+ * Return: true if the message would be suppressed on all consoles, false if
+ * at least one console would print it
+ */
+static bool suppress_message_printing_everywhere(int level)
+{
+	bool suppress_everywhere = true;
+	struct console *con;
+	int cookie;
+
+	cookie = console_srcu_read_lock();
+
+	for_each_console_srcu(con) {
+		int con_level = console_srcu_read_loglevel(con);
+
+		if (!suppress_message_printing(level, console_effective_loglevel(con_level))) {
+			suppress_everywhere = false;
+			break;
+		}
+	}
+	console_srcu_read_unlock(cookie);
+
+	return suppress_everywhere;
+}
+
 #ifdef CONFIG_BOOT_PRINTK_DELAY
 
 static int boot_delay; /* msecs delay after each printk during bootup */
@@ -2208,7 +2243,8 @@ static inline void printk_delay(int level)
 	 * A forced message, such as the sysrq header, is always printed, so
 	 * it must be delayed.
 	 */
-	if (!is_printk_force_console() && suppress_message_printing(level, console_loglevel))
+	if (!is_printk_force_console() &&
+	    suppress_message_printing_everywhere(level))
 		return;
 
 	boot_delay_msec();
-- 
2.56.1

