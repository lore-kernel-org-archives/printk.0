Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797810896;
	b=GZBtYJmCTiThq9V6QqraLamWQZtSzyXnGtdCrGcWttT/JRBO0pl5A6WXsVhIFarCfZM3
	 sLvUHY04MicNh8LvudoW66A7sDJUgktt+6UTPBIGYgVPTKsIFr9B8npAsIgQ45DT+4esb
	 Fcooq4DihF7VrGGi7ttNk6hkkpZGqkSDr+xUvgDbtG8FNXuNjOPoq62+btl0apFTh29KV
	 7Fjg3cZJnJgZ7PwHqW39hIz6D8ugsOTY5SC/AIb3o4ZyXPox0ViOnaiCPus7E5wHikh2Z
	 st6HU1HUzwIxtzSW3yVXJ2R6WqYcWNrXk2r/OB5ozRqBeonoAGZxh093lRiJT/NtQOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797810896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=AbrzBgC1VuHDWDi/CvQ2Z21+TOel+k79y6IKyRDNp/w=;
	b=Wk+e8UZgpa38npSMGqiiso3TVdt5rGje1EYxqjs2AcRkQo0tR7a3YUxYg0TJXMpPBvNk
	 U3HRXuYqgGtBJBp4saZ0IoUK/dDXBjVVTfINWEO9dSXDA8FCzmfDomvnT7dnizM19UMhF
	 HuaDtT1BwDpELxOJFtCoEQdb4yAAG9Ju52G0oI7bWcuBu0loERhi4u+Uo+Npq1QcIW5so
	 xvAlrIY/f+mWkq+FyNewY0l84oQrOjD98kEVPc5D4Rj+60cClBLwqNIcG/OiXoE0aWR3A
	 DrucQ5AyvwMcm4hrcNyWweUPowI+dmzmCdyLzaqWZanfvCe0kdNy9bkrZZrJbigCLJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ozQS7zy8;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24421606A32F
	for <printk@lists.linux.dev>; Sun, 20 Dec 2026 23:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24421606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ozQS7zy8
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso908079f8f.1
        for <printk@lists.linux.dev>; Sun, 20 Dec 2026 15:54:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797810889; x=1798415689; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AbrzBgC1VuHDWDi/CvQ2Z21+TOel+k79y6IKyRDNp/w=;
        b=ozQS7zy88OrtYuUMYl2h2kME/+a1QlSQOgMZKSDhKgjikM6nWNkEqIlulPv3pZXT5s
         zTAjay5jMu3MCYC0aB7f54eVG29/SFCc0SreoLG7Qy7bCt7CoC5h346rlDv365awaHC4
         4DNW7qV99yrlApabVwdssbpJx8ZWln6YhrWCk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797810889; x=1798415689;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AbrzBgC1VuHDWDi/CvQ2Z21+TOel+k79y6IKyRDNp/w=;
        b=Xf0ACHHlubSPBqMGkTCzINLZzDg+TDbph9npo1Dlsfq+3eehOtd3tMcF0K126Y1T/p
         9jWug+4Qw70u2Q0h9WjDQiqihSJ69IhtldEBul3CJENQJa7sYl4cL5YBsSHg0fxtA6IK
         KuMCkA3knBggixfs7zjF2rAO0rsb3Iru/ql/mkuVaJJL+hL+MfBBomwEu/4d8yEhcwWN
         lEaPGDvxZDlvrzGtH0LrPBvTwYMZMfIiwHSml0u6/DrjJJoEJuF+XV/D6UruoPZ5uBV+
         RgF9oBAgAQDKq1Tx7p483cU7pvreu+h4vp02WsQkqf64UpnLJhSSFmo17Tu09QZuiaeW
         FV8g==
X-Forwarded-Encrypted: i=1; AL+hErEwLsPJxSmEmnZy9YLLYCVY3xf5CS2InVlSZvaEDH8DpTPu4+I/xq8GWmx6Wm5cDI2E4LaIomI=@lists.linux.dev
X-Gm-Message-State: AB4q+uHe/lYOc6tyv9gRouG1NvzeoVxkflT0IiOKScTg/rKVYgHdV4PE
	PgRURLLCnmozFvIE/jCvmouu8oFQLWIDgmSsEtcsBmUkqDTJFZEOu1g/MvgGvmtqA0g=
X-Gm-Gg: AZFdTZceG2uV9QDYOF+2/1nn+ITW2Gq35LX7yXzd4RPeNgLsbMfFmBrU5yUBezVw9+q
	KmHHv0NQzVVin/ieQE7sqXVDhGF/tCaOnSUieVVUTzAy91tBEzpXoTb2cLIpygg1ONbLWqHLfkd
	AgPZo5izigctBRicRNNw5lwZOBUwOciW4d3LC7J1nOXGrA8V27FvduFR7c4OECaN3ZwiW+vwXKq
	dp7TLOvFZeq0DOIWYXm08mInLvs0E0wKEYTtPU2UiByqKnh9TdD43xfZbclvqEXA0hG/HqYBfGg
	X4dmyz7iKhNudx2QVcidD2fWSlu1MkVCCIU9dxD5/RccISRTdm2+WRo3vc+Fe0bkeJC1Grz7eTG
	qUHKfrFYx+jK46mjBDyQlLMxF3TPqG1rwesgyfSGclC0T73gPuhnIANNofzCLIQF75qw00xTBsI
	2vuktxP70KTyAYGsof8co343QlJ5Jg8Fh9NNRTR719MNva9LsDM03MM8/PssR5qYmCSxY5Yn5Fu
	6ZQCI/fHQH5oLR+4lAp+r09bjxucHdzTNsomEstGX8Wd2kK+hnAbEvsqwIY+LBz1/fb1/bbQwT/
	ffrXqoplGX3jeN1S0A8aBML6pAiWWBUszB2Ncef3pIF83V8+9McMvNrydh/J9Imn2sUxJVkQCw0
	gQ3kZOSkdV1zBImC4ZTneQuEOCHcF6oOrkG0+KWMhhXuTtt90X/NDvOYs6r79bytqjQ2j2C8x4Z
	KSuuslV+9e/2zIrhHSV1WaNv2bOJelopD7pS33roe10ajEkuLHRn4ZPrRN2mQMMHTijVbdyCGMM
	jTmqXMBjhZWvZBKXjDrj7StpDyZGJbpoQ==
X-Received: by 2002:a05:6000:4516:b0:4a6:d298:8328 with SMTP id ffacd0b85a97d-4eee4b01dc4mr6451901f8f.54.1797810889535;
        Sun, 20 Dec 2026 15:54:49 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm11361037f8f.59.2026.12.20.15.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:54:46 -0800 (PST)
Date: Sun, 20 Dec 2026 15:54:41 -0800
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: pmladek@suse.com, john.ogness@linutronix.de, rostedt@goodmis.org,
	senozhatsky@chromium.org, printk@lists.linux.dev, leitao@debian.org,
	andriy.shevchenko@intel.com, gregkh@linuxfoundation.org,
	kernel-team@meta.com
Subject: Re: [PATCH v3] proc: consoles: Stop repeating the last console when
 the list changes between reads
Message-ID: <ayhqwZIqZUp9rL2q@chrisdown.name>
References: <d4e2883c66228a2b4e0320d4b9c82501a4b730af.1797798034.git.chris@chrisdown.name>
 <sashiko-outbox-280666@kernel.org>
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
In-Reply-To: <sashiko-outbox-280666@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

sashiko-bot@kernel.org writes:
>Can a single out-of-order console defeat the iter->in_order fast path and
>degrade /proc/consoles traversal to O(N^2) under console_list_lock()?

This is a totally abstruse and made up scenario in my opinion.

Yes, c_next() walks the whole list for each console until the reader gets
past the one that's out of place, but that needs:

1. a console to go from behind the head to the head and back again, and
2. thousands of consoles behind it has any effect at all (even with 4000
   consoles in my tests it's ~100ms)

In my opinion it is not worth further complicating the code more for such
things, but Petr/John please let me know if you'd like this improved.

>Separately, when *pos is 0, c_next() always falls back to a full c_find() scan
>even when console_list is already in descending list_id order.

That's one walk per pass, to find out whether the list is in order. The
old c_start() walked to *pos on every read anyway.
