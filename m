Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866187;
	b=aAcCrFsutx4xwqa2te1ATBiWDM+ohyqG4WRkPayjYEdq/UuwRm6HwI5Mxv2jqtrXjt6F
	 xD1eXzUjQemhmWCXoFFKTy0F7IvWG/B+ACZX/wdzjTIe0NncMYpcDTInh9cmwV11tzEiC
	 DjV/yotp0l3emukaURDqDyg5A0zZuQmrTMEZWjQR9Gfto2eQrp8mAnuoVMb1lPoBAJvkc
	 SAV70NB9m4v3BRfVhgU0jhgw9N7S8lRjHNSo1eAP2y5S/wL82zQQcCR/YZn6Ql9UStr0i
	 6tG1E8/q9NSpZ/4TwiRgjQUyAgzOOJpFhOcAkmeZe/a3OvIEcDpFBDBK964UTmC9DNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=RTGDyK6ecNoDWLO7Psm/ZBucfzH8iu9oYL5GSooY5vE=;
	b=SN869jwQeZcsxr0lOKwqWJbrfp54sLxtEdmdZYP60tp2FPwCG2Zp/RRA5/GZsuLAlqOF
	 39dLLdR97nSOcVziQMMbDA8cn9hg9Cx/yktOqECU35WXL8U0CBMXxrk8apZyFy/oFw3MI
	 UvMeYwGZ6q5EJF4qr4ZDRWRPVeU3XGfN/OCdrnoyR14yHdUZlA4b9bQSLSC5vK16yrAls
	 rEbtx9Y58TB788CJGND1K4IivFN0JtnL7occsE2MuHDvjhV+nxLSIgrnhSEWW/89h4mHb
	 UEWbWA4z7y79dFVoiv0ZSglFBZ75l95z/NUcZFug2e39LLpgR2dNyZGJbFid3aD527g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FPBaCVLP;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BEE606A339
	for <printk@lists.linux.dev>; Mon, 21 Dec 2026 15:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28BEE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FPBaCVLP
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so216591f8f.0
        for <printk@lists.linux.dev>; Mon, 21 Dec 2026 07:16:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866185; x=1798470985; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RTGDyK6ecNoDWLO7Psm/ZBucfzH8iu9oYL5GSooY5vE=;
        b=FPBaCVLPC87AcP9XnXb3GEF6BM8ug5qtcaAQM4dLNyij6JkYMRTsq5zzjlRDSd0t5V
         ZKtNLqpoRWJMpBjQfyu4p/Q42UwSM37uk4Q/cibyB0FxptL1JWqPe3iiw2NUQ+Ra5+sT
         jNsWRxYoYtk1Z6tS0QDrkalaZYvF/7AyhKLQ4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866185; x=1798470985;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RTGDyK6ecNoDWLO7Psm/ZBucfzH8iu9oYL5GSooY5vE=;
        b=KVEo2xDIPBVAqVnO/YhfYqv0Qm9/xD5vgNMCSaeEQDHRlEZLNwNHy0ILJ/mWCuBeQt
         926k/exX6Rpq980fOHcCOrtR4xA/eKXsQoN/0v0BV4VQGYfXgPf6OxYIf/hKPrqqCjCj
         YnOtv59WNdNBNVZxGFyoiqSsgCZPspL491vlERxTeT7ymeCa9F28+LNrMM5hlX/xVEBB
         TKKZqPt8almCsDVyX5jr1IIKhwU+y3x/rPqh72lHN35OPS5wj8JP2Dag24RVU/pEQZmY
         re5jvydh7ittUTdRbqSKFAcoV99p6bz2qxYV5GtCCWDZ9YoHKgAZFzEIPlB3JCqeTm9Y
         tLFg==
X-Forwarded-Encrypted: i=1; AL+hErHZxuvNB6Na8j84DaL2l7InMPL5Ap4YgtwzvCxPAcu0lGyCTojLU0M+MqoAegO20ZKrjDpu3N8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGaZ4XBuRMzRQ6mUKvu7VC85K73as/KBApyHd7WQKyb3MAYgO+E
	Y3wQhQ2W3EIg6WgnEeJ2dsmiGNCS//4ZkszkM6E7b4CZf9SqN+h/m7gsSJzuFeySzgA=
X-Gm-Gg: AZFdTZcraBCBG7nGCde30ET6xx/x3XgFpZA8+i3SrDBaarBBo+jBp4fJMjPh3tfWsN9
	QwZlAeop1kEnjOok6LXa8FZDI4ffUEwALIejOZHm4y64aT54YzAyTdoF+E5kD8RiyOQgAttM0wD
	JyItHsQRS9vg6qNBsbYsoSOnPHIza1cPAO1X4Jnl1Shl38JvcVcGVxc+MJD+5vJ+/hCTrIxPIXB
	DRCEC/fuAUNHx5jPhvdMEvHEunPgdfdeF8gkB/Xi1R8SthPoElDH5Kc3mYOPfWYses7v5SqVtry
	b3vSi52MHiYWPlH4nqTseIIU6VcjJX1UyOAyTGpVT4uIi4Z0KCaZHPHQxrgeIqoV3Ish6hIt+ae
	NkY54meavmESuc+9lSF+xJs7nrD7vzHc/GSN14CV76gV1hPd5l5vh86ne8+P7xN9pZ6W7gouuHZ
	6VO+Gzri3XHaKEWq2xEzgAnrhLB5CWhKfE7Oc4LYcBN/2gzZP0evwRFBsYzne8+AvwGkxJS8NPh
	QVeUlQyqJY5LNMfDE7MfHLBU0BnRpviDYpE10eA9VBWa3mjHnzsJl614svKCM1BdZu9ofvyAFHt
	Lh6AVBUtd4P5+eJ0/8OQAStDUUY5svU0CtzVFS2EseHuNn3B5j8f5RDl55ctbBP4vOmBFgsWnb8
	q/yw/vaZr0NloJDH/eLV+1X9XH2nQ5JwvAXzUNDA28UZX/spFHnB0sJcCiVAH+ejXee3Z5YTSLU
	MYo+jmWkWaGAvp6flf3TESB0NEXD5e10aj9OSYAwispY5mkFMRDAkQDGWvoonTxXhNzQOSOFylE
	X6VBczomw==
X-Received: by 2002:a05:6000:4606:b0:4ef:f2c6:e434 with SMTP id ffacd0b85a97d-4eff7a2d78dmr645853f8f.11.1797866185572;
        Mon, 21 Dec 2026 07:16:25 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15324sm18145040f8f.8.2026.12.21.07.16.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:24 -0800 (PST)
Date: Mon, 21 Dec 2026 15:16:22 +0000
From: Chris Down <chris@chrisdown.name>
To: Petr Mladek <pmladek@suse.com>
Cc: sashiko-reviews@lists.linux.dev,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 10/18] printk: Don't filter sysrq output below the
 global loglevel
Message-ID: <aylCxmcIEoGDbpRw@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <2a96c255bb6d8f7faf326e03f4c258dc829bde45.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253289@kernel.org>
 <axtvtO-0BtVRlwSM@chrisdown.name>
 <ayFl_q1Qxtd0Kpni@pathway.suse.cz>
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
In-Reply-To: <ayFl_q1Qxtd0Kpni@pathway.suse.cz>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>Feel free to ignore this for now. It is an existing problem and we
>could handle it separately.

Ok, I'll leave that out of v10 and send it separately.

>It would be nice to do have one function which will give the answer
>whether the message will be emitted or not so that we could all it
>in both printk_get_next_message() and printk_delay().
>
>suppress_message_printing() is a good candidate

Sounds good, and passing the console for patch 4 gets us most of the way
there.

>By other words, I do not resist on this. Feel free to ignore
>r.info->flags in printk_delay() in this patchset. printk_delay()
>is rarely used. We could fix it later.

With the above it's only a few lines for printk_delay() to pass
LOG_IGNORE_PER_CON while a sysrq handler runs, so I'll keep that much if
that sounds ok with you.

Thanks!

Chris
