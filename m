Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952365;
	b=Bc5Dxte5U7e+0JmvRtCuSTZYJD3m3R1PE1Yhxt/QS4Rii9sd3k6CRL9YY3Vzi+ko/v7S
	 A4EU7Ipdn6hHqcgStpUIVS36QTSXjvJx31w7EfulmHcQ0jYymuHj0NRQbe+frRXNwYXQu
	 IF2kyn3tG4UcrGlkKsdFxXDHWNjX4KjbgIiIeN8mPc8CuSMSzTGeZk8lZemaSgF2T52l1
	 YLU9cFzgOyg2B+Xl0NFK62fj10Urfv/jqbf6jC43F593vw9roOLkJnDSvNrBNUrtKDS0i
	 B9OPBm19rOqrOnoyRCSQV9Rtw8tM0EiZ3CXt0BQhb8OZ4MAYkib52+fv3eQvHHIwM8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=oUjPUL9jUMOpnfB6tPa8ILlaEVFvE+cFA/U/yGOU/P8=;
	b=cmknth6sSjkqp9O0bqnx77GvwKOTRU6QXS932SxPdajlpn6z+1zDziQU1uZI7UUJLvFE
	 aPvAoHxw4n/dF2Odlu83dPRtqPXeFJ/1m5y8KVQyQr4NFgwDjs4bCuQU1qZ1HHMlnt7Ay
	 PFIn9whAJCZKEw7HX2NUrOgTnjBCpOWdQdfZve7IsTXUsPX0N8EOEy8cND8OkbovvGtOW
	 YmZ4IkrQvUvJnqgfDg9QA6lBogF9oVvp+zuOuKyD0DWGELd28rI30deBTF+Oo/tcBLFZy
	 Cl8+bSSUIzstIgizbr8nV25DNUZQ8B7MqaoW8mzxYN2D13rkJxpw2mecm1ubDgiqRtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gWqTW+E3;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 565C2606A31A
	for <printk@lists.linux.dev>; Tue, 22 Dec 2026 15:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 565C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gWqTW+E3
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso460730f8f.1
        for <printk@lists.linux.dev>; Tue, 22 Dec 2026 07:12:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797952364; x=1798557164; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oUjPUL9jUMOpnfB6tPa8ILlaEVFvE+cFA/U/yGOU/P8=;
        b=gWqTW+E3uwtAzmkaoGdI7XtGOW6GkSUiD6IVQGcW1VlqAyTURUHSDQdmZGAySR3f1o
         A7y8kpsaSP2seZyP/0bofYBtXcFYS7Df1H6m/+0CgX2EM2ZXnECrV82m4A4Tj+D0uS3r
         ejtuc5/f2dE17PSHCOFYLUnCCL0QUBivhDKAbbFjbtbyvOrj+lkluQoD8XTiLJ5LymrO
         jOJoTnoO5wbZQ183jBfqxr1jjNNjWE0dsJSM+RprTdFLjr4Fb3XMtGpvlsjZZq17AZXa
         bNVzYmsrHqiqBf3F3wYwgzljMFEI7YVgRWIc0FAXYOGDqOPPBdRRYfa60nGl4A+fxG++
         rYZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952364; x=1798557164;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oUjPUL9jUMOpnfB6tPa8ILlaEVFvE+cFA/U/yGOU/P8=;
        b=T0SYLtWGpd/frFHE30ti4Cp1tHdGotHFWdsFsRkCkuiRuDWBKuUVLhJblxEdvSQg+W
         4JhScjRWMsxUmyumqMsht6V/FxUNffVBsB10iE2EXYLejbTE8n5dvxhrwacE6MvXxGEq
         GEql+0dfXR4IFeeONXheX0nlBXBzCNq57lQVstRdU6UfcFY3ApfbVZgi2s5FWqcbdW6S
         Kd7nlhsJIdAJEY2s6KP1XpKFKsyTNElVhIJMcMJspdH5K8KT2N+8ne6LSI596/O/6t+l
         wHEHKqkkPpftHQCyJa+X1nTSTwJTI4mcvlfvRA40zmAcIXgquQZ1rOhD5O1V8y/6JAxF
         DrwA==
X-Forwarded-Encrypted: i=1; AL+hErFM+dztSXf/N7Um56HYjyl2cwTKllwPrYhxHmHTBbiLwXZvQ/FLioSNpN1hRMIO2t4XxAP3dXc=@lists.linux.dev
X-Gm-Message-State: AB4q+uHmQTwUxjKAtm2XvdaWj3u4Oa0RHOpnEHBkkamROHKc5zqf0rck
	AO2G375qj5hglZ7RoZ2l8YSjTyhgqhGxZiQt+yTbhnbxbpB/n1Gq7Cox0oQ6V55amzs=
X-Gm-Gg: AZFdTZdFko3U5XuKJaBuXPGX9MJ8y5GVFPTjIjsYiFPnnfvibSccjDOTvAeafyljL7q
	dQ9tousFrR+p7f108vHaAspvbwBNbqQvg2+vWcfPG3uDPJ8fsjF/WzfiMfu6A7ot4iAoosVxbGi
	9ZMItLetn1zAlESSfIl8fTwtYFobSeuvs5Rf1OLgfJTWtyrlnhVBlT4y3rR9yWp+c19hrXsmp6r
	6/TW/YQuGF1htsy9R2NTE+F/ONC516/wv1ZUtogBUHFv/BIbKM12xuAFfK+ArY62SY09RL0xb8o
	zAV9HJeoyTyjkWOJyo9iLKqVqVVBrQjaqGyEotatNbfsawHpNjRyku4AWSu0ceZMzucWXzi5PgI
	z0UnvFrFI6601YC6DwN790IKmXBBM1JS8BC9T9GA7bhUSh9KbmstVwiln0S3ZzTvtccDEithH6N
	/aoDeenKbqkPWXWREjbOzVjrbYWY/c2atkh0ZX+2etHZoONl98hhC8cVERlg5uIa+N1Qt0iP8+l
	4bRLuWiK1w6YgBu4JETznfG4qYvyYBTBKSBkzVC5sCM7dv83d3rcs8vC60kCw4U2t/YN8J3iFSB
	2JZosk+DIhiAyl/xHvHtF8r6qvtZYoYesAHU/bWaXF7x3mUscv2S3rF8s7bdqke7/rfNgKAbrQ=
	=
X-Received: by 2002:a05:6000:178a:b0:4f1:3630:f725 with SMTP id ffacd0b85a97d-4f13630f810mr3667688f8f.47.1797952363713;
        Tue, 22 Dec 2026 07:12:43 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9af26cfsm6588286f8f.14.2026.12.22.07.12.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:12:43 -0800 (PST)
Date: Tue, 22 Dec 2026 16:12:41 +0100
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
Subject: Re: [PATCH v9 10/18] printk: Don't filter sysrq output below the
 global loglevel
Message-ID: <ayqTaZGb7-2PDnak@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <2a96c255bb6d8f7faf326e03f4c258dc829bde45.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253289@kernel.org>
 <axtvtO-0BtVRlwSM@chrisdown.name>
 <ayFl_q1Qxtd0Kpni@pathway.suse.cz>
 <aylCxmcIEoGDbpRw@chrisdown.name>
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
In-Reply-To: <aylCxmcIEoGDbpRw@chrisdown.name>

On Mon 2026-12-21 15:16:22, Chris Down wrote:
> Hi Petr,
> 
> Petr Mladek writes:
> >Feel free to ignore this for now. It is an existing problem and we
> >could handle it separately.
> 
> Ok, I'll leave that out of v10 and send it separately.
> 
> >It would be nice to do have one function which will give the answer
> >whether the message will be emitted or not so that we could all it
> >in both printk_get_next_message() and printk_delay().
> >
> >suppress_message_printing() is a good candidate
> 
> Sounds good, and passing the console for patch 4 gets us most of the way
> there.
> 
> >By other words, I do not resist on this. Feel free to ignore
> >r.info->flags in printk_delay() in this patchset. printk_delay()
> >is rarely used. We could fix it later.
> 
> With the above it's only a few lines for printk_delay() to pass
> LOG_IGNORE_PER_CON while a sysrq handler runs, so I'll keep that much if
> that sounds ok with you.

Yup, it sounds ok to me :-)

Best Regards,
Petr
