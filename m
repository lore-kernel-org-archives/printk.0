Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754705;
	b=l8ceKf4rszMpXsVg30kZZJPji5jD0d9BMa/8lDb4QXOWCpL3Eanc4oMJl5C3QPCWBPF/
	 HQPDMpFD9C3QTDBK6NqwD4VZ3Y3RNWxd8xu1onEsfl5CE6NBKma5PLSbV7GE9URAemKyM
	 eiCnPSGrr3BTXSkF6zuQzOVDWaB1OFUs6NKb7pHz+3v/afA39eSS60kEf5NbYYUNpTnie
	 q1nHtyNJy7pbZu51QRRPf2dYeMNgUm5QN7AC7ypnNVA5aEA820heS42zOqgidb18/T/A5
	 98wUpgDsgQQR79hQT0N1pH2EgXKvwGtyzQuhbXYTOk/vl+DsCSaYCo00/SQu4/YZsCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=4WWx8ukpt8KUMdcqfwTsfMrH10nr/n0VfNdfQcah9Uc=;
	b=ZHnj4jV1KOLoJrGUGF19Yj1d0/RmJT2YPodO6mB5nONID5aNDBT6qedjAaDEjyAlaEXR
	 10GX5H6bTvEp3uWRCy/aHBTw0lXtDqtpF+tQoa9ffRapjHwbSdx9KHDqCHXBqojwI8b/4
	 lpope2FuYTbgiFV09JCZDcDHEvYq8ikp0LmmoN6i7AVriszEfEJrXYJuvQiCVzxta3kGa
	 4tMa0N55h5cIbcRcdKshkjvLg97VeyTID+MFjq5l6wVlyE0fu6mE993ra/1vRyjjy1Jcs
	 RiEvvt7mVtQL3xa72FwMhNb0Lmv5s0+4MTH2nQ1ZOE6DxjKYsb2t6qZmWLPrQiwEGjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=YDQv3yfJ;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 465F4606A334
	for <printk@lists.linux.dev>; Tue,  8 Dec 2026 18:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 465F4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=YDQv3yfJ
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so965015e9.1
        for <printk@lists.linux.dev>; Tue, 08 Dec 2026 10:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796754703; x=1797359503; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4WWx8ukpt8KUMdcqfwTsfMrH10nr/n0VfNdfQcah9Uc=;
        b=YDQv3yfJB7yLleBnBBOmEv66ZO/nMPyh+6BwsB1hdSt11Qim8Z46aG0x2FONwQycd0
         mE2zukY3TxvggIOCraiM9KxV06Q1EDp4uYZYtFw0a0WqG1MH9PuobwagwUkfj0ZBiTO8
         VakJZFyCkSdHSGfQ1C8TPbn3CBqTZQPlbXxKLD9gBTeFD2ZXYI9lQkP6Y4XJvbgxtQh8
         wwBNMkClaIztkCmWWzmFNobmrs2n6EBAGEmMZDjgmTzD9j0uc7HJ96qi+NTOF3DrZwlU
         7lXVjgToDE4muVKx56A/CKGMGW6gn0j3oNAqlwUFPW1wOopuVXDHhwrFSxguBDsOO9n1
         dkPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754703; x=1797359503;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4WWx8ukpt8KUMdcqfwTsfMrH10nr/n0VfNdfQcah9Uc=;
        b=Qz+rlU8DIc0ITsUZOl8Q+g7P3eMyGFhNkUQoQzJYbBEyJoc68IVOCcz1fYsd1mD5JR
         gnAB1F0z7G/Qt0Ycpg/SgYhJ+MXHiz3sDYBTH8TdPsqShsi2AimNkaoTSpo5J30ASm3j
         fs8E5XfP76ul8BA0w41Hlcw4mY8lVEokr+ttko55Qp/SZAdKt7DZj71hjxwozUo5d3IB
         iV//No3tCYVAILiZHiDr2ony/LwwuPMrNOCv32jiuVxV7WooaXnnHInZhoKQnDnBlcmU
         DGryfT64Qe2xiKkX9KoZdIH9QEybR2LuDpPbpfCoCQxqBDqkzPRVW+EBi4ftQee7higt
         Zaxg==
X-Gm-Message-State: APuU4Z874CrX0u7ZNT071cAUzj/q58hEn3xcDFN3cwc2lG02+lASLU5J
	pp1kcGHuPT2c37AwRPu7FAcUQF793tL5LA1bUSROMzPb10xV81qjJsVZKLnwDngzCJE=
X-Gm-Gg: AZFdTZfRIi9KHtskyYU8pbDoDpvfBI3Dns48BRSmlHvtkQWDqio5XnjwhmAQkJ9+Tn8
	bUvyUD3+f36yovNFR6bby7Nu/fmTsuKP0eyow1D/7CCkDcWpEApzHorXvnAZ7PKNkAj9RWWBEsH
	VgY68VTS/eDXvF7NLYdhbW5H9xHmhxLmKSgl6Ym4x5e8lYUJjLizTdQRhclbChc7197ANdeE4Nj
	0ll/D6dRkQTvF7lQHywM33heBbiLPNgW6XzP8Xb/KsVIOPRs+BboeVi9DJQ3RowqjAfbXuWt5G+
	2HPU/Q5aNZ0dP35kPiuOoN59olaMsart+U6z//H9W4P9FArAMSVFfyuvUMqvbWYnkxLxnRw5tL2
	qWHwkPNjg6oXAHN+xzpVghCQlnAmaycLNJOmKItwLRP6+6s3vd1xMeP2EzbmX6QXGgf7ygyQPku
	Ug48BtfATlLRWblD7WhR9twm4attuo8Ug7vNIaJv9YbbCb20PW3321CPBwLz1f8ylvcsCoAOvYF
	FxD/pG+fc7Q0xgenwp+MPS+4LbNuCFyWJG9uXuJXhjD1lfLWhlYUDUuqmhIJaLfgzxCAPCR65Io
	sIJZA71xWJLYib+17qUM+nhsS/tgC9tAp+O68xpvs2G+m9AhSwU=
X-Received: by 2002:a05:600c:5022:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bc0ed33184mr4581185e9.15.1796754702588;
        Tue, 08 Dec 2026 10:31:42 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb0116sm4280075e9.9.2026.12.08.10.31.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:31:41 -0800 (PST)
Date: Tue, 8 Dec 2026 19:31:39 +0100
From: Petr Mladek <pmladek@suse.com>
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>
Cc: printk@lists.linux.dev, John Ogness <john.ogness@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	linux-kernel@vger.kernel.org,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>, stable@vger.kernel.org
Subject: Re: [PATCH v1] printk: clear saved_console_loglevel on
 /proc/sys/kernel/printk writes
Message-ID: <axhNCyVB6UzOxJe9@pathway.suse.cz>
References: <20261127071548.333115-1-xuanqiang.luo@linux.dev>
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
In-Reply-To: <20261127071548.333115-1-xuanqiang.luo@linux.dev>

On Fri 2026-11-27 16:15:48, Xuanqiang Luo wrote:
> From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> 
> When console logging is temporarily disabled via syslog(2)
> SYSLOG_ACTION_CONSOLE_OFF (e.g., "dmesg -D" or Plymouth during boot),
> do_syslog() stores console_loglevel in saved_console_loglevel and later
> restores it on SYSLOG_ACTION_CONSOLE_ON (e.g., "dmesg -E" or
> plymouth-quit).
>
> Commit 1aaad49e856c ("printk: Restore previous console_loglevel when
> re-enabling logging") clears saved_console_loglevel on
> SYSLOG_ACTION_CONSOLE_LEVEL ("dmesg -n") so an explicit loglevel update
> implicitly re-enables console logging. However, /proc/sys/kernel/printk
> uses proc_dointvec() directly and leaves saved_console_loglevel stale.
> If systemd-sysctl sets kernel.printk (e.g., "4 4 1 7") while console
> logging is disabled during boot, a later SYSLOG_ACTION_CONSOLE_ON
> silently overwrites console_loglevel back to the old saved value (e.g.,
> 7), flooding slow serial consoles with notice/info messages.
>
> Move saved_console_loglevel to file scope and wrap proc_dointvec() in
> printk_sysctl_set_loglvl() to reset saved_console_loglevel to
> LOGLEVEL_DEFAULT on successful writes

This is good.

> , while leaving it intact on reads,
> empty/invalid writes, and non-zero-offset writes ignored under
> SYSCTL_WRITES_STRICT. Because /proc/sys/kernel/printk always writes
> starting at console_loglevel, valid offset-0 writes clear
> saved_console_loglevel even when re-writing the current loglevel (e.g.,
> kernel.printk = "1 4 1 7"), matching SYSLOG_ACTION_CONSOLE_LEVEL
> semantics (at the cost of also clearing it if a caller rewrites
> console_loglevel solely to adjust later fields).

This is a lot of words which are hard to follow. It might be enough to
say that the saved value is cleared only when a new one is set.

> Serialize saved_console_loglevel and console_printk[] updates across
> do_syslog() and /proc/sys/kernel/printk with a dedicated
> console_loglevel_lock mutex

Using mutex for synchronizing few assigments look like an overkill.
Sleeping locks are typically used to synchronize non-trivial
operations.

Simple spink_lock would be better.

> (using READ_ONCE/WRITE_ONCE for console_loglevel to match proc_dointvec())

This does not explain why READ_ONCE/WRITE_ONCE is there. On the 1st
look, using READ_ONCE/WRITE_ONCE in a code synchronized by mutex
does not make much sense.

On the 2nd look, the READ_ONCE/WRITE_ONCE actualy make sense
because console_loglevel is read without taking any
locks in several other code paths, especially in
suppress_message_printing(). So, this is the reason and this is
also why proc_dointvec() uses the READ_ONCE/WRITE_ONCE.

> , keeping syslog_lock scoped
> to ringbuffer reader state and avoiding contention or lock-ordering
> dependencies with syslog readers and console registration.

> --- a/kernel/printk/printk.c
> +++ b/kernel/printk/printk.c
> @@ -1737,11 +1737,17 @@ static void syslog_clear(void)
>  	mutex_unlock(&syslog_lock);
>  }
>  
> +/*
> + * Protects @saved_console_loglevel and serializes syslog(2) and
> + * /proc/sys/kernel/printk updates to console_printk[].
> + */
> +static DEFINE_MUTEX(console_loglevel_lock);
> +static int saved_console_loglevel = LOGLEVEL_DEFAULT;
> +
>  int do_syslog(int type, char __user *buf, int len, int source)
>  {
>  	struct printk_info info;
>  	bool clear = false;
> -	static int saved_console_loglevel = LOGLEVEL_DEFAULT;
>  	int error;
>  
>  	error = check_syslog_permissions(type, source);
> @@ -1782,26 +1788,32 @@ int do_syslog(int type, char __user *buf, int len, int source)
>  		break;
>  	/* Disable logging to console */
>  	case SYSLOG_ACTION_CONSOLE_OFF:
> +		mutex_lock(&console_loglevel_lock);
>  		if (saved_console_loglevel == LOGLEVEL_DEFAULT)
> -			saved_console_loglevel = console_loglevel;
> -		console_loglevel = minimum_console_loglevel;
> +			saved_console_loglevel = READ_ONCE(console_loglevel);
> +		WRITE_ONCE(console_loglevel, minimum_console_loglevel);
> +		mutex_unlock(&console_loglevel_lock);

Sigh, this is rather complicated. An easier solution might be to
introduce a variable similar to "ignore_loglevel", e.g.

static bool __read_mostly force_minimum_loglevel;

Then this code can be as simple as:

	case SYSLOG_ACTION_CONSOLE_OFF:
		force_minimum_loglevel = true;
		break;


>  		break;
>  	/* Enable logging to console */
>  	case SYSLOG_ACTION_CONSOLE_ON:
> +		mutex_lock(&console_loglevel_lock);
>  		if (saved_console_loglevel != LOGLEVEL_DEFAULT) {
> -			console_loglevel = saved_console_loglevel;
> +			WRITE_ONCE(console_loglevel, saved_console_loglevel);
>  			saved_console_loglevel = LOGLEVEL_DEFAULT;
>  		}
> +		mutex_unlock(&console_loglevel_lock);
>  		break;

This could be:

	case SYSLOG_ACTION_CONSOLE_ON:
		force_minimum_loglevel = false;
		break;


>  	/* Set level of messages printed to console */
>  	case SYSLOG_ACTION_CONSOLE_LEVEL:
>  		if (len < 1 || len > 8)
>  			return -EINVAL;
> +		mutex_lock(&console_loglevel_lock);
>  		if (len < minimum_console_loglevel)
>  			len = minimum_console_loglevel;
> -		console_loglevel = len;
> +		WRITE_ONCE(console_loglevel, len);

The WRITE_ONCE is good. But it is should be added in a separate patch.

>  		/* Implicitly re-enable logging to console */
>  		saved_console_loglevel = LOGLEVEL_DEFAULT;

The variable saved_console_loglevel won't be needed anymore.

> +		mutex_unlock(&console_loglevel_lock);
>  		break;
>  	/* Number of chars in the log buffer */
>  	case SYSLOG_ACTION_SIZE_UNREAD:

Then we could update

static bool suppress_message_printing(int level)
{
	int check_console_loglevel;

	/* ignore_loglevel has historically the highest priority */
	if ((unlikely)ignore_loglevel)
		return false;

	if ((unlikely)force_minimum_loglevel)
		check_console_loglevel = minimum_console_loglevel;
	else
		check_console_loglevel = READ_ONCE(console_loglevel);

	return level >= use_console_loglevel;
}

> @@ -1855,6 +1867,34 @@ SYSCALL_DEFINE3(syslog, int, type, char __user *, buf, int, len)
>  	return do_syslog(type, buf, len, SYSLOG_FROM_READER);
>  }
>  
> +#ifdef CONFIG_SYSCTL
> +int printk_sysctl_set_loglvl(const struct ctl_table *table, int write,
> +			     void *buffer, size_t *lenp, loff_t *ppos)
> +{
> +	loff_t pos = *ppos;
> +	int old_loglevel;
> +	int err;
> +
> +	if (!write)
> +		return proc_dointvec(table, write, buffer, lenp, ppos);
> +
> +	mutex_lock(&console_loglevel_lock);
> +	old_loglevel = READ_ONCE(console_loglevel);
> +	err = proc_dointvec(table, write, buffer, lenp, ppos);
> +	/*
> +	 * Implicitly re-enable logging to console. Under SYSCTL_WRITES_STRICT,
> +	 * non-zero-offset writes return 0 without updating table->data, so
> +	 * require either offset 0 or an observed console_loglevel change.
> +	 */
> +	if (!err && *lenp &&
> +	    (!pos || READ_ONCE(console_loglevel) != old_loglevel))

Why "!pos"? IMHO, the handler is allowed to skip spaces when
SYSCTL_WRITES_LEGACY is used. I think that ("!err" && "*lenp") check
should be enough to make sure that some values were updated.

Also I would skip the comparison of old_loglevel value.
I would assume that a successful write disables the forced minimum_loglevel.

> +		saved_console_loglevel = LOGLEVEL_DEFAULT;
> +	mutex_unlock(&console_loglevel_lock);

We will still need this helper function. But I would just do something like:

	err = proc_dointvec(table, write, buffer, lenp, ppos);

	/*
	 * Successful write implicitly re-enables logging to the console.
	 * Under SYSCTL_WRITES_STRICT, non-zero-offset writes return 0
	 * without updating table->data, so require some read lenght.
	 */
	if (!err && *lenp)
		force_minimum_loglevel = false;

> +
> +	return err;
> +}
> +#endif /* CONFIG_SYSCTL */

Best Regards,
Petr
