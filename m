Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960183;
	b=0RTzEQvvxVJ+EsnI4b6ymJA8yFi6y9uqoCbwpMUVPnDe42poyUo72U2V+rci6XgZsyFL
	 28wRHTOVGrcScMSP/0XwRizwtXZtBX59jsJYYaXwwb2tQ3vHFNFBuN6GtcLFI57wHkJ0k
	 Oa2kHX6m0sHfOkjz5yZBkz+Zi9UOwuWT07bUkVTUt8ev9oJZrCxbi8l3t0WcJF5yyqjml
	 JEPBKia3caiB56rDDEuE88gaMK64LGXM2a2AUmaPt1b+K8srXDjg80ZU8zjscdE5Egr6b
	 HBmgpE+yqJ8B1ClH/a2iDOh7PNcw2ifkZP8RLTcDUVjahvXoimaaD9aK+fH/LMuHbng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Rvd0yoDWc7roIUrgy2Sit+gEGGyZc4tH9VKAWcj8+K0=;
	b=Upq996ZBf7JF3y37PLLYc0NyhteCnCXjw92tdr/X1Lp5k97Jvn0K9A3a1HmOdDHG5mah
	 TDsnbBphNTigkT8KD0ADzJUw+XX9bWT7mlnpxcbC5glERRUauMKDBFUUtNyJ2yofbHeX/
	 uP8I9JVuJMYYj3L+nVIL8AEuhX73Z0lcsZi5x/Jux82dNf1wOPm1i43dgnX+FyadI7nIX
	 IKXHhJJsgk00ctljsZdQ4dlg++mFDLaYDF3IxGVjXjte45MXU5bbKlSiuRafjMurqM//N
	 hrLHSanSX9PAYia1LclgofbuvSZk8NwBw4AOpxAyGYW5s5x4sUAjreb3yHyezHwjJWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tUf3HTaY;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC6B0606A327
	for <printk@lists.linux.dev>; Fri, 11 Dec 2026 03:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC6B0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tUf3HTaY
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-6804a308d57so383686d50.3
        for <printk@lists.linux.dev>; Thu, 10 Dec 2026 19:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960182; x=1797564982; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rvd0yoDWc7roIUrgy2Sit+gEGGyZc4tH9VKAWcj8+K0=;
        b=tUf3HTaYp3KGuCroESBOGeY6OWyMvsBdN6Gc/pSfn6a10/bS6b2n+Fx+78TRhW3mzu
         y5vcRVOoEQIrtgTwn8d3hAg9/kK/cg68R6tkxioi3fC37RoWKp6pqrNsiJQUQrsr+Te1
         hy+U81hJ2nloNNSIpqzn9KSdX9G9lvQwsaPzg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960182; x=1797564982;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rvd0yoDWc7roIUrgy2Sit+gEGGyZc4tH9VKAWcj8+K0=;
        b=xrD3KIGyCF2zFAku9Iafh0kNjvC5n/NzQTz9SeSUSLfHr1apCpZUjxWirH8gXGUVTg
         Df+n2r6ta+Z8oC6u1ZsrKWcTedBeno1931SZKhe8VGBFLcSm4WuKkzvd1ghIVjZQlQIC
         Vhpk+kGD/XRxZo9bzPKkWahRkPdgzoHnoOeFZIOpZmbCAKeJI0mtIagUXLFPxD7Ce50+
         DoZ13lkPwTapsSD3FPvKX/n2aHk7JokLCSj/JB5Pn4LEVRBh+Gwb1yFn1Qxa/SPn9bfO
         jw1/ugqZJGZK3UcpdaBhPVYW2wee7Zbfe+Z0A4bzit3szhtShmQ6MBxfhOUo40797rk3
         8EAg==
X-Forwarded-Encrypted: i=1; AL+hErET9CZj00jCJncuZQ2sJSzeRYyd7cuYkSF7VX7UDYNRm7b3/zeEmvfAKSz80E8lwk6cVqdfpRQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z+SqTwvySso60DPZr13zIbKIscBtoFfHxm2b2sSQpdU2uHa1AVH
	KeU5h4FYQJNmmMU0Wzld4QAaAb7XTRZTjLxPwGOyVPcHo+2TPIPdG1ma/yvqiHpx87a1V04KeIz
	byQDZN5cEso0R
X-Gm-Gg: AZFdTZeQ6ykWAYDA5vfibfMAWtoRtn02oQlY/qDUP/rbcpVLqj7Q61H0NGZQIF9WRkf
	p2qDebUoBYx3UsK4uA9qkor4LT5esedlbL+xy/rcsNrZwE4ZL/nffshLwJky5zo7zKQb2hRS3jS
	zuOGQHkzWv6/TSnpoXib15E77nDCOBTMo7FX6jJLoIK+UXD+1+geFVvuhCClA6rvZY6sOAlVIGU
	aWGtBW4IGDC/iOKtbBDaikxcDTCKdHaA5cXyicO3guknBtYkaVi6zMXPUMwfxoB15LKtFvgB4MY
	dItJhCeCnoV49VloIlfolhUw3C2+elSIC3n+3284DSQ4HWR49d4LUeOisE39N6397dD4pc0D22i
	OUdeklMcAwr0stpLXooCLaHI49rKMGQug5dzQd6miHx51oGzuvh8fJYwcDuRiUll8fGKj7PAF20
	BBy6q7hi/hjuCwU+hnetSRr6OaA4rE3NqnfA2oadzExXT+eHoFh+iVd0BJY2q9Y5QLZQrcXw2WH
	jFV1oE8215vh4JnC8rVvvQC7xOwo1mzXwtoFkQNL0WWjf7H07tWs3ncSq19XiKaEHWY3fX92F71
	G+dvV2/yvRWp+adVDswTsnJNqUZCWAqYyciQtkQb0kVCrO3qg9ET8zSBobYpipr9H5OaE0xulYA
	h3ZNhPdT6v+rnacCoDq/nQo+UrMveNCc7H4B7ElEF1m7ax3tkH2dZZwJn/6kUwW7CMhdL4d+H3V
	PyPK7ppva0gvACTHzg34O74/Rl941bIZ3DJcDZeSj72MZWn14L6k07gzXXUOn5CkiI1q2fEEyYk
	j6hzjSrFpC5fRRqtUs=
X-Received: by 2002:a05:690e:1687:b0:67c:1e14:4fbc with SMTP id 956f58d0204a3-6804feab9acmr1008752d50.11.1796960181780;
        Thu, 10 Dec 2026 19:36:21 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050b93c83sm641066d50.20.2026.12.10.19.36.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:21 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:19 -0500
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Petr Mladek <pmladek@suse.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>,
 Steven Rostedt <rostedt@goodmis.org>,
 John Ogness <john.ogness@linutronix.de>,
 Geert Uytterhoeven <geert@linux-m68k.org>,
 Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
 Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
 Breno Leitao <leitao@debian.org>, Xuanqiang Luo <xuanqiang.luo@linux.dev>,
 kernel-team@meta.com
Subject: Re: [PATCH v9 08/18] printk: Add synchronisation for concurrent
 console state changes
In-Reply-To: <sashiko-outbox-253273@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <94ea2351bc9fef9ac069d6b842f14af4597b627c.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253273@kernel.org>
Message-ID: <axtvsw9sndrDXGGg@chrisdown.name>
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

sashiko-bot@kernel.org writes:
>This fixes a concurrency bug in do_syslog() where saved_console_loglevel
>can be lost.  Should this include:
>
>  Fixes: 1aaad49e856c ("printk: Restore previous console_loglevel when re-enabling logging")

Sure, I can add that for v10, but I don't think it's terrible important to
backport.

>Should the comment above syslog_lock in kernel/printk/printk.c be updated
>now that it also protects saved_console_loglevel and console loglevel
>state transitions?  It currently reads:

Yes, the comment is stale with this patch, I'll update it.
