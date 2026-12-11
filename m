Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960187;
	b=GtOAtVZlfP1OprngpNB0VFubwatIHTAxLyvugTqhJQWiaP8KKnQ3PNHrbpgjzH+Ryfii
	 xGTtg6K1NbVueFA+6fhKnf0Hepqfrtlskj7ywIpKot3Q/GuMVibspsk16Lug2g2XgWyHd
	 KtQjRXNkNkbHya56761lNEjoc+9aSb1MB9TUpqR60MfRA1VXuuVNAD/Jyjyb56ZMOcoK0
	 68jhMz6/fwHegXdIeKBYBCEwSS2VkdFsbz9RquKjBOnMPA7yGmVlHbqYVPvm3JXAk25qv
	 gH8NM/Qb1TjxuNMBPyPMQQ02onnCiTGg917JnUyD+7dioc1xSCCMdY2lT7BqogUrZ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=gu6B27ytSraSTqnnpCwQ9Q6tFRlLk94KEtIDx8ZwW00=;
	b=NGVj93wf17xbHcLNt0/5p3r8u368jXj6uxWgmUd2XahUBbrhnTZvrgNXrelJkOxncSow
	 8dYmmek0PFEShekKdhgGTi1e3jXpEwiRLvAmsEvrGyTCdVNwH13nK3Sc/uQnBBRY8o3vM
	 FNoL09Y2fOKZnDtwFMvKX/1IxaH2tNTb1STlauS0Vn0OUsoX4bOBlYoRsxtiMS0amUSqL
	 8BkhMxBpTb+MABnEwofwDwWuijHV2waCsXuyigYYYNyq+4oif/C2nIMoLGkr6gXLcfwFa
	 G3iV4oSrs02sldnqzVty4Ae1hT7NAm0qPUIMqD1motiybWzZVautSmNT1vXfV9snrRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rBiLbO4U;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3098606A325
	for <printk@lists.linux.dev>; Fri, 11 Dec 2026 03:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3098606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rBiLbO4U
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4d86f5328so4024877b3.0
        for <printk@lists.linux.dev>; Thu, 10 Dec 2026 19:36:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796960186; x=1797564986; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gu6B27ytSraSTqnnpCwQ9Q6tFRlLk94KEtIDx8ZwW00=;
        b=rBiLbO4UxuSjhARBrvCrGqupAi776lSRgG5wEWT3/L3wu6Hv30sxgaALZO9SUgkdPy
         spiGEE1v7L8enJj9DIccpKFaDAa76y8YHn4EYW77u59b4nzAYUEknYpakpNWrCNw+yWF
         hClJJqolM+6OZG/sqIFHInWuHMqA6Y4YB81Rk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796960186; x=1797564986;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gu6B27ytSraSTqnnpCwQ9Q6tFRlLk94KEtIDx8ZwW00=;
        b=y5mwE29EuS1LibN9CNaOYhSQh3LfJDUo/Dj1IEbV7J+DFnikBbOmUSdLInGA8wsG48
         kySX1m8Z+YaEmBrin9YFe2SOLLG7DkQtkMnkXb+cO54tCeQnz3KwqBtvEkmiv9l0VUzP
         Ifr5s5YTHJPvM1Qmn0sxKPVqoCFzStBTf1VxeypnmTn1iEyI595hpCmA5yL9+g6ZiqLe
         NWgMl4BoLwXGWEQ3M3LjFRdj6f8c5il5c+AUpMNCaH8JqXgO4OKtPJf50QR5EIPBqtcv
         RJ6msZqErdFwKzZjtO1nhywOiw+RrOaFvs73dnNqy5RPH/9qJrv11Y2TJB21cpchaDUg
         2tpg==
X-Forwarded-Encrypted: i=1; AL+hErHNm2VoXli/0I+22MsSbnkZwsMigu4Lm4H/bsG2tR49AgRp30GiVxWB1gpUleV51M2XdPy4ll0=@lists.linux.dev
X-Gm-Message-State: APuU4Z8mydbBgq2bxkGInOP0tE1//YoieV7GJiLefSVMRPcx+lkvMgk1
	ytd3ArtxITLSKk4qi3vH7lqsZQ/oQ0C+v5NLFhZz6bFpEBa64xPt7BiUzi6ndqL0XYQ=
X-Gm-Gg: AZFdTZdYYspUuY9u69fL5Q9jbbTByjze5KRJfejiNwNsBEPDhLwWnitN6ar7shd9LBn
	rZI8PnlTKkGOqwvV+CoB/rOS/NL22Ob7yf+OBcmtNJL6iyCS3F2BQMPq7NQUIXIgu1XCYNJUCpm
	sjiz9wrBgQ1YpfZnVEFo7Ua0Ilj13t7tvE19zvic/4LClZMZftVtr1GL5wuvXUNYynW1Cwvb+Fk
	up3TyyuydbdOyjR7WjpxD3uCMZnHdwlRao0JOQywcC6xBwP49pEFyherE+loD5VD077dkxdxihi
	RTqWpGF9zUZOLy6KIsSepIIdOXklWb9EzSXLIMcF89R8XqWU3XY0uXti0Xq6vVVB+kh0rMKfBVg
	PKXThFcBfOmVgZeo+Y6RP3QZ+gMIkADDXDNXw1POi3r/K9I97SgcJ1zDqlkXXFxfI30zpsA/rPK
	vhSSmFKWnYD+86bDQSgtpYENyzSemb2EoTt1Us5Pr5DOg32iZX9RCnadyDXJ4vRH2Ndk+O2itBG
	yscDrP7Q9j2EVh3+kIIAi7LOENS4HkiDxZNSDSqKPDhIXPG0nD9kru6SqS3K7C8JmxBqTp+RvOF
	YNjCuDVs9ljR3KAvTUo2aPw8ooiC1IEoAD2PQqWVwENz8dSyKm9iyEwus6AdXjkdYDWlt6WM25D
	wvISFb/+c8TBEZ5YlbmXGhvl4xqucS7OA/bAkX0qpJHCEjwSxWhTtLDJPAJwvyr4XHMMHv2qxVE
	S1ajghxSCH5v7Ui9ZFNFOoItdv7AjtStO4lGHEZFA1tqUFNg2alYeYF3DzM+6Qwg5XVwMAvwad4
	+cNNVKE3qHVspz4VUaaf10z6Z+AA7AWBYfikRrk
X-Received: by 2002:a05:690c:385:b0:8b4:d882:49d6 with SMTP id 00721157ae682-8b75e88cc8amr7989357b3.0.1796960185850;
        Thu, 10 Dec 2026 19:36:25 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec1a4a0sm5126917b3.43.2026.12.10.19.36.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:36:25 -0800 (PST)
Date: Thu, 10 Dec 2026 22:36:23 -0500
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
Subject: Re: [PATCH v9 12/18] printk: console: Introduce sysfs interface for
 per-console loglevels
In-Reply-To: <sashiko-outbox-253297@kernel.org>
References: <cover.1796617059.git.chris@chrisdown.name>
 <4fcacd1943ad43804431241c50d816f1596fc8c6.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253297@kernel.org>
Message-ID: <axtvt-AUb5sdy8Zl@chrisdown.name>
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
>Does each netconsole target actually register its own console and sysfs
>directory?

Any changes there are net-next stuff, so let's leave it for now given it's
not in this tree.

>Can these plain reads of minimum_console_loglevel race with concurrent
>updates through /proc/sys/kernel/printk?

Yes. I'll read it with READ_ONCE() in v10.
