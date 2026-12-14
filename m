Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240209;
	b=TYpcHVLu45Np/gruK/pLtAhwiJEkMxvpEYZ6/FpMwdajQMpc09RXeAPMUOI0CJY/Ly/p
	 FKFnJamHVp8zTbvTJ7JVsqn75s6Imt+cNaW2spUu4ExfUmPvxQ8GJk8MiwgBGhjV8IXyd
	 v592ZUTRTwFt3d7/7Ku+OSlNzY72GqtdLPlbKLXLLM9BqPbepU9R29nDMnnOHGB1HYpn2
	 r7dIppzMRcm5bSYKvj7J36+aqjvmpSWHHXsvrIQaDyhmLycmTN64Ll8Do4rOhhTA5Jw19
	 g5ll+yBxWJY8dXWn8Eunl/c5fq15plG2brMrte0eNVinwNT326342v26pYM4j8hLfYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=b3OWmVZQ+QI7XJ7f7X2wglhW7ONgjsZgfVVdaQ3Mfs8=;
	b=vMzNtIimMq5eqNwLhLF29hCkcS8IZcr4P8dmO/4q+HOyPAWQ3A0fYnVv19Vg7NVuqe33
	 n7OQD9K+0nKvp6v0xnjl306dYwm1wj3XJXVzED6NE5ajsT6ciuLXE0iNotOJRsQs7dn1g
	 heEzUQHeSyu4sMxBuoPoUNMPziZFXgdAp7z6ih/Sh9yuVUOFjA5Q9AUSPxBD73vHS1siy
	 7Q8ufFef4ECvoYTwv0Yf5c/ipbUiykhTnu/bYhESx2t0ut6610WyvRBSHuLQxgk4rRS6l
	 hqDq3WuzbzAq8DEAorIl+za0pc82KiozAhNsSkV38qJHzQRgZ0qWAevEDFthdZ6DQBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=chwRm0re;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C697D606A329
	for <printk@lists.linux.dev>; Mon, 14 Dec 2026 09:23:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C697D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=chwRm0re
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso33274145e9.0
        for <printk@lists.linux.dev>; Mon, 14 Dec 2026 01:23:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797240207; x=1797845007; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b3OWmVZQ+QI7XJ7f7X2wglhW7ONgjsZgfVVdaQ3Mfs8=;
        b=chwRm0reqKtVVoQ2yAQqzEI3brhHzT1rbILzUI7uq8gLw9tjUfkknSV+CvZrdiC1K4
         IM/XcUWF2RZWeHs08jpWz5FiW4EOxGR9TXNIN9jvJomlcD9T1EOPEW/9hBBCVuI/oowd
         f7t1VG50lIjlt7VJKpa44rWZBizVfRQhyimgv3w6/oBWGw5N5cIF3P/yG3Fi4XzGPGLI
         4gVu1sUvwQ2DmWPxRWnqFt/7EWBcD6AorQb7FyJMF4TsGIMzCMxxqj269AyQ/xF4wHBa
         Q/zJ63xTVnKgc4Y+jSI9Ezr6/kCy64I2ePg5RrNsHD3O88+8/70vC4QxjNBxNDPni/If
         963Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240207; x=1797845007;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b3OWmVZQ+QI7XJ7f7X2wglhW7ONgjsZgfVVdaQ3Mfs8=;
        b=2qnG6CtXTCz3qqT+NJFmQtBtJ7VQEg6WEn34kUfTf13GdIqe74LES+TzhawTjCK7nW
         YzrxH6VFk9PmXGpd3NvxVtbh5CTahWtkoUQQv+ZgnUmlET14kZwd0Kt4OZL9T+up7TS9
         Xk/2OTFPeqbSYuB9wp4x7OuTMpRy1OGYGj7ejOT7R++vXcq8TyecWPSWZmXkZ7yvsBsc
         5Jrqd+MYCfrhwI+9Uz33dfYY12ivjYToAgBXBRddWdo4qTeGvUTVOHuK8HRBUiN+jTd/
         vq3uFegA3EdUm84d52rNxu1GtdcefS9SQ2fvcKIKns92+ODHCZUtClOMwykHsnRkbT+6
         M8gA==
X-Forwarded-Encrypted: i=1; AL+hErGjnPBZCbbjXc+2TliZtGNazEKkkT3Icf9aEOu2YEcDsQYtEN2Q79AGjN+Z54ira/pDkVpqsQk=@lists.linux.dev
X-Gm-Message-State: APuU4Z9E7v+fGkI4FVHdDk8/iynOs58TFcKjznAam/SwtxWf24dnTZCa
	I09d/TAhPG4CFnbQXvz4/BPIAu7jeaVAW//XaNGbYqsqDR3vYeHw644aBIMgwIrTmDo=
X-Gm-Gg: AZFdTZfASIsEDS3qjrQ+4mt7s/hBjO9Giv6Lu+N26aBxQxnDCbcMA+fQwqpYGeajnFA
	jzwW3t+J4D25tXDnx/xmH4NnxRFupG/FQNT1g5mqUnGQU205eSuuudOmL6mX/blpPQt0vw+i9Tf
	1/czPHSqUaW1F1okFZfNsalDLnr284gIiWU/BJMw5mh4E2Ffw37ycFPpolUJDOeKaFsIVKN3tVO
	jV3bvEOVBLxHfXAMRLZaxulfiAsrzDrl5b5yIki+YY58RtCPClsfrhLq1Zp26L6aPZh+XauKcMJ
	DUMZ6D4gTJwORcExcYJMHp7UpwZft3Hew/Z4+iXGC9Yap/0cct7TqeIw9xkhD0citaNxtSLwcQc
	CzC7hjnHVqDcTAu1/4aV4MuDr2Y9x6pmcXmoyweN1OXgG4qKw235j+L8ZKm2zHqPvfKGmYv3Rwn
	1odtChH/QCMKjLqvZczokoEJFUj4mELtfP1jqbxItbSZrf0N/H+BfWmMyQTqg+gg8ovOE1JdjLT
	G598OP2nhIzqY1+MJ/0iFIv37uovCMuxTsQv7s5k9pzNBtiIVRGWoXSs+8VVV/WXNC4sPMtQtYk
	/gj0oV2nvk+grDjV+6xd
X-Received: by 2002:a05:600c:3b9c:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bc368b2c7cmr119433245e9.32.1797240207239;
        Mon, 14 Dec 2026 01:23:27 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm8640285f8f.59.2026.12.14.01.23.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:23:26 -0800 (PST)
Date: Mon, 14 Dec 2026 10:23:24 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	John Ogness <john.ogness@linutronix.de>, printk@lists.linux.dev,
	kernel-team@meta.com, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v2 0/2] docs: filesystems: proc: Document the nbcon flag
 in /proc/consoles
Message-ID: <ax-1jNwX3AfIjHtz@pathway>
References: <cover.1797013080.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1797013080.git.chris@chrisdown.name>

On Fri 2026-12-11 13:34:14, Chris Down wrote:
> Document the N flag in /proc/consoles, and while there, fix the example
> output and the description of p, as John asked.
> 
> v2:
> 
> - Take the example from a boot without an early console, so ttyS0 keeps
>   its p flag (John, Petr)
> - Add a patch rewording the description of p (John, Randy)
> 
> v1: https://lore.kernel.org/r/5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name
> 
> Chris Down (2):
>   docs: filesystems: proc: Document the nbcon flag in /proc/consoles
>   docs: filesystems: proc: Clarify the p flag in /proc/consoles
> 
>  Documentation/filesystems/proc.rst | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)

JFYI, the patchset has been committed into printk/linux.git,
branch for-7.5-trivial.

Best Regards,
Petr
