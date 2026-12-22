Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954055;
	b=X/nCi2LOUujunZUAdSfb7EOUiklCZ1fcMc1q+tRdFoEBTcvGdK1KixPcW/dt6DUqngT1
	 pbPQ0kz932RgVqy19N83G5NzP7PiVZCVbEDQ+62eM+4KyS4xBReavhux1h1jbPy9Ff6mA
	 iLtcD4McrGtwihREW0iND//i9xRnEx5UxUf7HTNJYXK+tBCD6yu+8EKwBxz7OV7zEF2Ao
	 lzy6VAklnLm9uOuNgpiiw2HL/Cm8nKIQcAcWy7bG2RM2134ZgI3/KRIQuw8xf4JIqt987
	 LnB9VZlSX3HRZWFL3VZH5G48ra2+ci8q8Nr9sZK9v2lvxQ5a4XNi1On977u6Z1JvSUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Xqxtrn6xo5UMTRTVumedkC2FZ5lPwkxSOsmwF/kcUh4=;
	b=xhr8840xX4KnJ+4yhH7yyPMmL8eOQYhZD6jS5cm8VQ2kpNGBJbg06ultcwQ49TlXbBCZ
	 1lLI/6YzE17wRvlctwTByvotnkuU+YpIalCHCnWigXiKgjrdcG7Qy8YjgRO9a+45A6+GI
	 ZuzeBaT/x1JhnGRCLXk+UQ0H8qCi+ywuWUf/ucMpF/ddEw1ZSDHWbk1k954B79ASVC9Th
	 vNYU3eSt1nXSkiQbDL8Pbc3cCxetx+WL220ziS5RjwDnk87swEpFbGLtVJSZAgsOjDfeY
	 RzIJFRKhDMcIEZiaPF1KaG8H/NbjxwDcg0T1pDdO/Exo/+GO4sTBdsPUzUEbLTe2rJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=W4LIeZ01;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E40FF606A333
	for <printk@lists.linux.dev>; Tue, 22 Dec 2026 15:40:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E40FF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=W4LIeZ01
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so6942045e9.3
        for <printk@lists.linux.dev>; Tue, 22 Dec 2026 07:40:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797954053; x=1798558853; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xqxtrn6xo5UMTRTVumedkC2FZ5lPwkxSOsmwF/kcUh4=;
        b=W4LIeZ01xksZOtbY8F6na6b8MhmJYgXf7WllKqfa0NL+rmeRnuptlOquQOdMH+Wp0d
         7uXAOqdSm6Kr1MfOtWB5WR2ET8a1e0djODx1wgIHaWNRS1+1+YP9R60gEvrUmkWDsGCg
         QzcrBpdYGci0Yt65SJrCmbJs0wIYWYDUEEJq/rVZ66na7XV1dFOfhK+IsYytOCtM9H5h
         AjNIoQ1Ugq/0mWz9m4l9Ltg7GaTBkLWxnfg+z02jk7f6U2R6SPFchMNh95HDmgun5eoi
         k1MteqHwe/TWPLQ11jyjNvhdYS1Nw7tOiLBjgU/kYZvY/kee1AnwCU49WqrzABWIzG6/
         F5ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954053; x=1798558853;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xqxtrn6xo5UMTRTVumedkC2FZ5lPwkxSOsmwF/kcUh4=;
        b=yOK7Gru5W4lBsYhipTLRJ5V6pJP2MZMmpyJtAlf9tU7IDjgPUJkuusMJgjRuUds23H
         oFTlda4zaalDZ58/mxi4QaFfAPD5/7MVNbf8LgdaMK/hzB+MO5vThvZSV6PUIhFPi709
         HgLPQq9LXYfsD+uj0audfuMJmTbyga4z/hM21oRAxovECe58NQp9oQTriU7iMQIQBDTi
         wjdLmvoI7iRi6AHyku/OunIy2agM5qnOpGdT9WOv1x1KQMitb231YNOvQ9Gz22Jplzab
         XgmLXnkYSnGABJ6hTUSaU5WCelM//0iMFN5IVm8TKTSTCSElDy7aSu6RKcgWSkhoVv2a
         eWRQ==
X-Forwarded-Encrypted: i=1; AL+hErFBwe7EAdhIghIUSbW2wByjmIWRkiO1sByotivaGuzjy11itkfYkac5x1WtpFye0l/FCuwElm0=@lists.linux.dev
X-Gm-Message-State: AB4q+uFfoEnsBFk/jJrr+bxqI3LffP4vvIFDgEgoLNW6SuQR3g9XdOX0
	pPyIEqCGzEfTK5esFoTKJA/tZzQ4MqzsG8ab21tQgfbgXkeR2GBOteXji4zgsUPMnGM=
X-Gm-Gg: AZFdTZe/HhfYOhhMolGw3TLeEsmYhEJpsJB1BCJnPWI9sULnu+TQi1gW8PhyV+KS8Sg
	52t4S3pq+QesRXqEJX1V5oeuqPnup3p3rRVYxacH0iH3u4ocrMxex2UwBzd5MaEbPIECYOEV9Za
	AjqPquWXQVdNUM9EX87U/GU+/bcINFxs2+uHnrFE79beCMBJNxJAGwbOzNU/4Zd0eBVXBagd8yl
	OIAXc47zy0QoEETXXzJybtTzTFbMIEqO81hvg8Yp0EYedAdbncgM9XHveaOcr0bQjUAWUdTeqfb
	CILonHPR7yDS7IIC47ry6BEeNuNfAKRUBzpyjB3ZRW8pPSAMCInZvnn190mMDhPsRp3FDD33g87
	IKnGJFOxwumD6vPIFYIsnADYzfyAjKd2hVOx0oJ4OD2+XUbB3FdQpObUxL02TcQ/mneoMJRZxX8
	xmgU+qXrUZ/KhaGlytkJiRCMosnKLQO4DVp11GRtxZc8dW9M6O2J1D5xR9ULCzPRE1Du9NuQPnx
	W/todzfJJ4UkvrDTnk6pHL8Z1TLqaqmHzXeo+cx34KlJAkvyNMcfkgh3O7XOAxzxOu0F+yZi0z7
	1nrV5XzRNJ2EH0xB6jD1JLqrRiMl/cRMijound2shumuExrAZFkd
X-Received: by 2002:a05:600c:474c:b0:4bd:9564:39cc with SMTP id 5b1f17b1804b1-4bdcf8b197emr43782195e9.20.1797954053077;
        Tue, 22 Dec 2026 07:40:53 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm19900262f8f.12.2026.12.22.07.40.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:40:52 -0800 (PST)
Date: Tue, 22 Dec 2026 16:40:50 +0100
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
Subject: Re: [PATCH v9 06/18] printk: Introduce per-console loglevel support
Message-ID: <ayqaAnZWoWJX9yaT@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <1ca260445f025f239da5e2991d44bbf5a7aa670b.1796617059.git.chris@chrisdown.name>
 <sashiko-outbox-253281@kernel.org>
 <axtvr25gWQdwHibM@chrisdown.name>
 <ax_-0yFytjSOwPhQ@pathway.suse.cz>
 <aylCv8hWcAWACSqL@chrisdown.name>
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
In-Reply-To: <aylCv8hWcAWACSqL@chrisdown.name>

On Mon 2026-12-21 15:16:15, Chris Down wrote:
> Hi Petr,
> 
> Petr Mladek writes:
> >I personally prefer the 2nd solution. I would call the flag
> >"LOG_IGNORE_CON". I think that we could set it automatically:
> 
> Ok, I'll do that in v10 instead, as its own patch before this one.
> 
> As an aside I think it's needed without this series as well. With LOGGING
> set on printk/for-next, everything kdb prints shows up a second time on
> ttyS0, since an nbcon console only gets to the record once console_loglevel
> has been put back.
> 
> >+	/* kdb writes the messages to a console directly. */
> >+	if (kdb_printf_cpu >= 0)
> >+		flags |= LOG_IGNORE_CON;
> 
> I'll use kdb_printf_on_this_cpu() here, so that a record stored by another
> CPU in the meantime isn't kept off the consoles as well.
> 
> The flag also needs to win over LOG_FORCE_CON, because the sysrq header
> line which kdb's sr command stores ends up with both. So I'll move the
> LOG_FORCE_CON check into suppress_message_printing() next to it.

Makes sense.

> One other thing thing to be aware of I think is netconsole. Today it prints
> the stored copy once console_loglevel has been put back, so with the flag
> it gets none of kdb's output. I think that's what setting console_loglevel
> there was meant to do anyway

I agree.

> , but please tell me if you'd rather it kept the copy.

No. I think that kdb's output is primary for an interactive debugging.
IMHO, it does not make much sense to replay it on consoles later.

> (Also in terms of future work vkdb_printf() then doesn't need to touch
> console_loglevel for this any more, but I'd leave that for a separate patch
> series, lord knows this one has been through enough!)

I agree. Let's leave this for a separate patch series.

Best Regards,
Petr
