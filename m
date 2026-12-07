Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617510;
	b=Na6G0h1VLS8VY5W3dxBciN/HNXUYI8icIeHN+6CGRv1upbKLnyWqPoI4Yow+Hjx41OLK
	 dGViftLaM7+QOvoIwmYozKm/b2aSX7IMeswPzpitwlte5DCoOsgSuKM2J7oFGff8MrBAF
	 aEDvwUFhh/2C+HNOA4GmfylCfTQ40u8wvo9dzT/H4GDNrS7JZ3cV8+6m9DCdxaKLkoqBH
	 xJc/ppeZNuOKDxYMzDN+cDaG0W1DsEVR8iI7jaUWr4PIy+n3G+w0xVlhIKn/gzIXlUTin
	 WY7xbQHTWc0kosfNAqmJQaFNPNA1fgyDCry2sHlM9etEv2eT+/ef0WPF0sPjQw60Ytg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=7h3kRPeZ/MMJe9ZBWQIl8hdpRvBeiAR5QPymKnry5r8=;
	b=lLyRMt9Y/WaSjujciwZgQ0xmJ3E/x0+l8wWJh+4gGPFano3kWk7jnrYEe/Pch8gS0ZN9
	 p/Ut8M9NpiwUtxpfkVZrnw0Wnyte6hgaZYDCwDDGCFwn3A/CEZsN3TulotVKJy1jApGDi
	 xN2eaS5HktBTGIEHEQEzy3VQ+1q9FG9PrfHFWnDtGj+/bPb3fJSVi/mYQ2Tc+xTT+QvuE
	 QIUjv3KNSNc1RxHatFy/2ZQfE9+MmkMOTp8tomdRFJ4NufkzZZplw07jNBfkOUFn87Ejc
	 C8ZLtSPhsBm/Ucd6HjFazkYUa2T+YtBaCZ+tDlZIoo77rzDpER266LsXQDEX3BC36JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=K2KKsjLm;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E75606A326
	for <printk@lists.linux.dev>; Mon,  7 Dec 2026 04:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E75606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=K2KKsjLm
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b335eeb340so19865627b3.0
        for <printk@lists.linux.dev>; Sun, 06 Dec 2026 20:25:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617509; x=1797222309; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7h3kRPeZ/MMJe9ZBWQIl8hdpRvBeiAR5QPymKnry5r8=;
        b=K2KKsjLma1Y34c2tlw3tO3nh8+NdFxbX/C1Om3sDb0o3GIOr6BtxwQJRYQqVUN8kOc
         wxS0NDe3CS1qGpZSueKlTZjglzbkcMedO1OjRDv8+SRiIxYtw31HhSAOuxpa0tOXO+gJ
         UwGTDHXdag5tmaiq24ISFuxhjXaY5DWrOJ7xw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617509; x=1797222309;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7h3kRPeZ/MMJe9ZBWQIl8hdpRvBeiAR5QPymKnry5r8=;
        b=sINFcw0MLTsffb4YGve3+SJEPPwhJ3tvCNYHe1Scr8PfrlilRffj8cQB6SglXkaynv
         fnB9crvP1h8Txvx0oXucfjPw0hccuBv50Kx6TDYrXL5dwaqskTaabUECblInSyvobFls
         MpQ+Idi0ThPmR7PqglscoowlPty/H1SEuxQkikzutBBxZUKNVBKToU/OsKfwDeZlip4U
         u63PhRzc83+vRkPx2Q2dOOAaDfHllpEWVuVRcbtjfFlIeSA2WSshwAKwfD6Pi8sBoQdE
         /BJZ73gi9JjgDleNXf0jAEx51riTStuED0y4CrwaljC27fFXDzUjWugFc6cL0/E3gfze
         xPDQ==
X-Forwarded-Encrypted: i=1; AL+hErEfrdzwneYOpVZU/npThebTFamU461ss9Zt9WoBeLAaaZTexInZA3LetSssp28o57QibSFSlvM=@lists.linux.dev
X-Gm-Message-State: AB4q+uGFr1LIxW6vXtNjeE3Mbxqx2mQZM+kSa5OQfAK4NBnS+Ss8Bnhm
	BFSS5BN68HUhAFUJgRrO8Z1Nu+8cI1+rPr8tisUv/lvB0zWc47HAPMkuuPHAKeWSj/0=
X-Gm-Gg: AZFdTZf/XPRyenm+09EWYbIfvPGwc94uZmlSCnAepR3ZVKf/xAOUTMdzYxedTbAHiwl
	3MmSXsrl2Tlobn2sGoU+aA4MtKwIj6i16i6om1hQJXwDmrzXVXbhmOlxjO/tIRYdI3ceGs5EihM
	22ym1yRFWlz3XFgDh4RBKuy9MKv3nX9zCaMtl2AmX5MPx2uKBY1VNQYhHnPO6KzaatWheL+yw7x
	I1CzqF3fNUiyDV+XRpjk48pfV9BtWjzhc0Lb97P5LsRhQuk4fpm3fh3sPoa6eyuM/eFoSgLjUA3
	kr+eMtOfPlT0gLIdTq8mNlHTOiu0vo+FgbzdKTWm2/YQM7d988HzOnvxqF0UQ1D1v2L9bl77wPO
	GtWz9Ea8bT9mBmBPYZHYNXj1zVBpS0IEWJx6G1g157v0BMBm26viZOV7jBJW+is+7PdpETLbPeh
	sDpylMtChOnlbN/D4DdD5hc6j+r7vU2vVmt9/E8gX/sr4k5crM6IzUbFatue1UlggP3VSSq2XX+
	uUyccOf5MnAmJsZCXE1AqX2r6s3Ohaxm0nKAmNLWM69QyTFXLgMWPwsG9fYPsL/Rm6/n9wylP7t
	tHaGFQN0Sbw+Ep6L4LxKguRTHxJOHpFTYLIqnaxoSQsBOi/T7EA3hxC/3bBdWpLJkir19s4JWJq
	bFoEsEpNNZBksdKO4Vje+ei+Dq7dH8RiA0i9X4qpeWEj8ghKCmG7kRgNweiEyuXY1zgQL0u1YFq
	3J2eInRNuWAWAacdPphrHkZTunzDx0qPCXZ+apqg7tptliHMe27CVsv/OWDLFcN9TzPwxCa6ZPs
	z17ouZr1opEDBg7TGvSkj0=
X-Received: by 2002:a05:690c:6d08:b0:8b1:3707:86a7 with SMTP id 00721157ae682-8b660d7e35emr37138117b3.83.1796617509011;
        Sun, 06 Dec 2026 20:25:09 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b658c45ff8sm40807947b3.0.2026.12.06.20.25.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:07 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:04 -0800
Message-ID: <835855888d2a418433150ff3776cc70567f4b241.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 03/18] printk: Prioritise user-specified configuration over
 platform defaults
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

Platform code routinely calls add_preferred_console() before we ever
look at the kernel command line. Xen and powernv do that for hvc0, for
example, and some MIPS machines do it for ttyS0 with a fixed baud rate.
After that first registration we short-circuit on every duplicate
name/index match, so a subsequent console= parameter for the same
console never refreshes the options that the platform supplied.

Historically that just meant you couldn't tweak baud/flow control for a
platform-provided serial console unless you picked a different device
name, but the per-console loglevel plumbing in this series relies on
those later console= entries being able to update the stored option
string. Without that, console=hvc0,115200 simply never takes effect on
machines where the platform has already added hvc0.

Teach __add_preferred_console() to update the existing slot when the
same console is mentioned again on the command line: we keep the
original slot, but replace its option string so that the command line
can override what firmware seeded. Braille options given for a console
which was already added are still ignored, as they were before.

This also changes which entry wins when the command line itself gives
the same console more than once, as can happen when a bootloader appends
its own console=. The first entry's options used to be kept. Now the
last entry which has options replaces them, so console=ttyS0,9600
console=ttyS0,115200 gives 115200 where it used to give 9600.

Only the command line gets to do this. If the device tree or a platform
default adds the same console again after the command line was parsed,
the stored options stay as they were, so that a later default can't undo
what the user asked for on the command line.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/printk/printk.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 05f8ffe11975..06f20858ffab 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -2593,6 +2593,19 @@ static int __add_preferred_console(const char *name, const short idx,
 		    (devname && strcmp(c->devname, devname) == 0)) {
 			if (!brl_options)
 				preferred_console = i;
+
+			/*
+			 * Only the command line is allowed to override the
+			 * options of a console which was already added, so
+			 * that a default added later can't undo what the
+			 * user asked for.
+			 */
+			if (!user_specified)
+				return 0;
+
+			if (options)
+				c->options = options;
+
 			set_user_specified(c, user_specified);
 			return 0;
 		}
-- 
2.56.1

