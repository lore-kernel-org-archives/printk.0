Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418796;
	b=veBM5IsIHvHhfPdxbwdeQeRVLLI7RF8hSQx9iSL6UH/tnJblL9oQymJ59tBeveN5FUWB
	 LpKnHrjv2SaTb2DpUvQXadERvnwUUBve8+rB+GObO7FiWQMhH574w1bBGTRCuIVgbTimF
	 rFSUiraXXxN/tAWOz1cFMG47yGVPKLAZkriiMT4CIcISuXch2veLC/CBmdvSJE7gmUAAC
	 kJwFqTqzuuj1dZj77PYCU3rRC0FEpKEyvuI+1E9UH9lqa0GV1MMbGCObE07eXezLaF8EW
	 crmdbPhPn7vceDWxatxvC3P7o5gWEx6ebQvHBxdd4FIpTsMz6uFeB692VD05fN5aEFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6exmdErWg68f2BBR7qd0vyxxf/cMltqTG7vIQPLtaBI=;
	b=Se2kgD/jHSUPu/LdGz28YELRHP1ftw9T/8QSpa72OoNlJ0W/3ibiejGtnfBUlURct1I4
	 f0n/qnfCEZ5ZyqbkiJF3cdze83sOr4tlNcp4w/aQF2knV5b9Du3LCRup5W0Uomg/upaEc
	 qhzhm5DWK0srxlIV78wbal8pjwaRgSW3TDu7L8d6svz/OoiSxvA0UFVp/cBkREDldQs3w
	 tF7tWuPK5pm07d9VKXn3HrbS1fsyRgHFzYzSkDtaN5Xi4Ue2fwWoXmr44NLrvL0Nj83LJ
	 74p3A+M57ILW4Kt5kqvXuCHu9UScTXTi3CUagZ5AMVmdcs7vQ4006OMicujp/9GUsHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UbfLXuWn;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9565606A33A
	for <printk@lists.linux.dev>; Wed, 16 Dec 2026 10:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9565606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UbfLXuWn
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-49d05d51553so13290415e9.2
        for <printk@lists.linux.dev>; Wed, 16 Dec 2026 02:59:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797418794; x=1798023594; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6exmdErWg68f2BBR7qd0vyxxf/cMltqTG7vIQPLtaBI=;
        b=UbfLXuWnxl4/bcPXSC6qYm+wMP1C0sDfwVf9gxYoF4YKUNlPCYMvj+fs64mQZ1Ettd
         StuwloPvdiJDCuqbfAT5hVlcw9wyBt6aqE3YNWHUzqEACvzNJQCYDjGMjeKub+M8Uxze
         en/5zffshfCghsrPIt+0LQ1Q4wvxn3JqxtoAXK3n0uk/+viBrc18sLJmk0VtGh4Z9cvK
         pN3YU1u7MQwrRrySoIlY0Y9glgDsav5ucFBlVaxtdCMvQ6dY06hwNbBcZCJCSP9Bajei
         LvYn5/FD2dcnU3QcBT3XiNLQ3hv+zGOh7AU1mD8I1N/0oTv4N7CPhfM8+9S9Q6MUGD6G
         uYuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418794; x=1798023594;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6exmdErWg68f2BBR7qd0vyxxf/cMltqTG7vIQPLtaBI=;
        b=qL2j9/k6fXVgIWtcDYU5R6RW/iGgiDy0+KmIInrUaNDXkMAuriUi9pBlmRmk4ssvVd
         zxOsOfeQvO4pHeu7eKGMc5v3u5Cnx1BJXkubUJgiCSDsQHL/Hw67MJ/U+VABaJDGk/5a
         DJO1oGCw93rqj9x4owpKoYOIgiyDHk5W7j/UouvB51bklOQLkze2IQbQf9FC0uRJ/08v
         oF02tAP0Ez9AxAJm64zmt6CIFoHEIY+hLMyHgAa+tsjr25H3RN3goEinBa8ZVa74nFgQ
         K4tT08b0Nfqq11LKQt19MSs96s9stoMGhHkepebQbjq+oxlC1x9BwDs56bTLX0A6UFAc
         68Ew==
X-Forwarded-Encrypted: i=1; AL+hErGgpKTcD8wURg3ctRYgHEhnWpAAUOWq5ktp3mwEdfbJew8Pdw0H/ZoI25lCkf9M8GzIhiwA6kk=@lists.linux.dev
X-Gm-Message-State: AB4q+uFvCPp71W+RGJr34j67+pqfxy90SgICcYUNAt2bauWJ83IPM2CP
	JBkUqMV0IZWf0wYl9PQMR+M9qUmzH3/KWuY+kNrW2pGVTageS/VdVT7cUTKPeM3Gksps/KgE0wp
	yXoY/Fag=
X-Gm-Gg: AZFdTZfQyxY5fpNbuFEyrY7LFgaYudtoafyQUCTOBXsqu3RukCBIL9TqjC3qhxhQhaU
	irKqN6vBJSZhQ0zbjq3ux7HfU6gzT5qDKHGVG4jFrTRG/s8PMvB011nvjybMq+Beu30JN01D5eJ
	58+yuFh8ZD1+3G39JpOY9ZCQc96ZwaZzr2KzRvfGKEtXOH1Lo4tEd2/53NVLbVFAERimYe5kZHw
	Ek1ylVebCoxYa5pgcTDKY5U3K4nbgGszl86kpwpLpvmWe0FErLYfMrCGFL9YUlcU6uU4sOaeauP
	iYDnT3Wi6kA+0PdDXDMHj0LQhefRjtQ8kzeeMRtmUvE2XBR7gboMeCWkYcvXRiR15MvWu4khp+a
	ApOiFb7ixGQMVDiukjGKnLrEVrdg1jww8B59IeUHg9Z9t6r4W0hlipPnxAt1ZJ7LULgp01feyxF
	0+XUQKrRCl++HrXxcSyMj+y3NZTcTS4ZDs4jtJgCp6TgUv23B4jg5DtQ6YsRKfwL7NOPfi+uuoV
	1bxqj/aeLefvXLo7NkeYPL7HmZhSSXqW3YrLflcDiNzMor+HyaP8+oM2i3f6NXvwnsAhiWLCZ0o
	qmcbEg9cIo891VFAqwpK3lLop9H6PH+QLl2ISgm/ab39NSA6Hnte
X-Received: by 2002:a05:600c:474a:b0:4bc:2433:520c with SMTP id 5b1f17b1804b1-4bd936cc65fmr33365015e9.25.1797418794205;
        Wed, 16 Dec 2026 02:59:54 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm182648105e9.4.2026.12.16.02.59.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:59:53 -0800 (PST)
Date: Wed, 16 Dec 2026 11:59:51 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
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
Subject: Re: [PATCH v9 14/18] printk: Support setting initial console
 loglevel via console= on cmdline
Message-ID: <ayJvJ51_WsJ769ZF@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <dc21472046df808e1897c1042ea1379816537df5.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253313@kernel.org>
 <axt0IsJAYH38hv8E@chrisdown.name>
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
In-Reply-To: <axt0IsJAYH38hv8E@chrisdown.name>

On Thu 2026-12-10 22:55:14, Chris Down wrote:
> sashiko-bot@kernel.org writes:
> >Does adding loglevel:<N> to the ttyS console= options format break the
> >earlycon console=uart[8250] alias?
> 
> Yes, it looks like it. earlycon gets the string before console_setup()
> strips the option.
> 
> Let me rethink this for v10.

It seems to be a rabbit hole:

There seems to be two main code paths:

A. earlycon= command line parameter with some value is
   handled by:

    + param_setup_earlycon()
      + setup_earlycon()
	+ register_earlycon()
	  + parse_options()
	    + uart_parse_earlycon()

  I think that we could call find_and_remove_loglevel_option() either
  in parse_options() or in uart_parse_earlycon():

     + The value can be stored in struct earlycon_device *device,
       similar to device->baud.

     + The option should get removed because the "buf" is later
       passed to to match->setup(&early_console_dev, buf) in
       register_earlycon(). Where match->setup() is newcon->setup().


B. "earlycon" parameter without any value might by handled via:

     + early_init_dt_scan_chosen_stdout()
       + of_setup_earlycon()

   We might want to call find_and_remove_loglevel_option() in
   of_setup_earlycon() and store the value in early_console_dev.level
   similar to early_console_dev.baud.

   My concern is that the "options" buffer, in
   early_init_dt_scan_chosen_stdout() commes from the DT framework.
   I am not sure if we are allowed to modify it. I guess that the same
   entry might later be need also by console= parameter.

   A solution might be to copy the *options string into some static
   buffer, e.g. add "char options[128]" into
   struct earlycon_device early_console_dev.

   Note that there might be only one early console registeted, see
   the "if (console_is_registered(&early_con))" check at the beginning
   of of_setup_earlycon().

Alternatively, we might ignore "earlycon" until anyone is really
interested into this feature. I hope that "earlycon" is used only
for debugging problems during boot and nobody uses it in production.
The per-console loglevel feature is less important here.

> >Can resetting found = false here leave an overlong loglevel option
> >unstripped in options?
> 
> Yes, also needs fixing for v10.

Great catch!

> >What happens if a single console= stanza specifies loglevel more than
> >once, such as console=ttyS0,9600,loglevel:3,loglevel:5?
> 
> In v10 I'll strip every loglevel option whether or not its value is usable,
> and the last valid one will win.

Sounds good.

Best Regards,
Petr
