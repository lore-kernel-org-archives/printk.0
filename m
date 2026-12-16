Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438892;
	b=ri/Spj9pnCx9blhZcSxh3UJzrIWGW6mgMy2O2uuDgk6QDjZrdL5aDE5jbl5ZYBRSFuDr
	 rZE8GbMw6BJPmHsZVkIE6KXdhpxRNYY0bZIbrpvKOy6tLX9h49XG8rJiXJZlJPzvZdec7
	 R0VEoIfOIM3hnLaW2Iq80htYP9tFuy/trWFvnyP22v4CMH+/kW+yJzQ1Hkrsvvawydt66
	 9hPhJN6uN1aZ0uXFEDXRyvVuk581nowEpyWo2N3RLp4fb4LZEPrzHhE7IH/WRq1j9GW6w
	 Ruwll4AvlScljpXO47ZU/OQOrThsjb0dNeUlvC6+MLjNyiMJYWY0iE+IzAe8yf2G5+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fcdiOA7AKtJXUDQapDYm4px7xk12lDMQAUclnM75New=;
	b=CZZX4yFsloeoERmNOdelRN+UL4Gtay5/Gv4KqHTNZ1LtpArdncQQQDUhRy/AEoH+7TTN
	 x30oX2giWT0GuF+FoW5KdflNTQgG3KKLctUSFzHOtY/LMVN5V/kpoL1tt1l5yf28+pd95
	 SjX6ktMJDbmI62YFEIpOAl1qgdTCr7Ti62J3jwAqYxwo8tV8NMb5No0BTH6MQd3tJYHFC
	 e4VGuUFew3QcVr5YkQ+OxliOwH4XNhaZSiXSrp1mOqx1HR/LhI3jmidIkUp5hRm/eqnPb
	 KOlz4UT/xRerciH1iTysqxR9hcACQKD/OyXEGl9TaiyNKJAEMG+RubHElNfFDgOulWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwtgBm95;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8BD3606A320
	for <printk@lists.linux.dev>; Wed, 16 Dec 2026 16:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8BD3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mwtgBm95
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso18119995e9.0
        for <printk@lists.linux.dev>; Wed, 16 Dec 2026 08:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797438890; x=1798043690; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fcdiOA7AKtJXUDQapDYm4px7xk12lDMQAUclnM75New=;
        b=mwtgBm9514q72kmY6aP0RvcB8mvaOSEiNlg5OW5MYUlw/gJKv4bJ8EibqG1i5h5o1s
         eKnHwHsU9loLdMQFrydMjw97gS7/r5YPPdhhLzdZbGeoO19hXK3OWHK2ACQuhTL+f/Fw
         1m3KWMZgvzWiKy9GutVz3ZkzC6Qpcf7ABlKv8vsO7XrUdkdLaSYYakpSIK81ZmZVGwf+
         udml6PWfqdC/fgm/nsg2Ha+5jvNIHshDLJ5FZa7VXYmETCYjWE/2J3zuce4BhlejuDts
         U6lzzn4n83DU3SYxgZvH4Sb4rrXJ2nykgQQhmkhGoA/hBi793rv2t4FZD9jlD3RYXlK2
         e5/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438890; x=1798043690;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fcdiOA7AKtJXUDQapDYm4px7xk12lDMQAUclnM75New=;
        b=pWpx2Oum2Ix76na/Kfcxb7YXMcx1eEhPsJOIPOw51ZjrZqZXU5Jy/0FrpEZrTcM4i9
         HuXFdOD1i+cEzxOXvaKRDHhYtcT6FoEYFH/eR3m/zEtQ8QhzGBmi9cnJfSJv3OeixZpA
         1RAJ+zSFk3BeEOIyYSQYEUwkYTytV8h7HMCluhRCadFSxY33D7ucQT7SR11Bp1n1lR/q
         bCK6kCAZ5OYYp2lyQjjmbBVCnhUcgnea0QjM9/bLKP185A2b9BGCl381Nc/7gVhTCxNF
         w1I0cBGmP8pLefYutTZp51pG57VD8hZvP8u8GsXlYeLIXnnQZ9O+1XWvIi+7ohX4vjaj
         94zw==
X-Forwarded-Encrypted: i=1; AL+hErGkVkuNZZJSXU+koc/KwX6V+ZN2odnl1kKslel4aD3WKtFAdLVsnaju7CvU8TS1/Z1cP1AVz48=@lists.linux.dev
X-Gm-Message-State: AB4q+uFz+cY30Ea/u/o8BrIN3on9jwnQZJCs1n/+7bNuGvNC/hfUF4Ao
	Ag0Qi+fSIa0yF7wf9r7/VXAnkcaSTaadAPbHIJZobt/6Kg8XP+peXLsE
X-Gm-Gg: AZFdTZf+HZXSBWjKbmcMkdbpviFWS7bIJcHzl24aSpXSdxRB4pLC9weaOxQ9KtHW9dZ
	du1x0SiPrOZoulddnOQ0zbAf6em5WA9k9kb550t7bF7vXXdfXDZQFm3GsodtNhy9tOxtyGU/nKS
	79CX5qfQYU6iW5SauZgvz5YpV0JsISSqjWSVamxxq3GwXdMs25Y1SWl6ZF8vOigfKqiLdruxxeO
	ZUBJ3JPlzQ2Ee9PebiNyRdxEqSkxOPn+sCUGeuGnpaS1dobtL4C5whXd0SUMfLNd/FyVfyCifMv
	JbUP6HT0bf7N2ZPADtxokITOL3xsEtmKztmj8hviTyBQ/DcfJ+PWPf3Z75eHJbSqtJA0Sf3StWL
	N15l6kLz05YBTrKQsxs7UahsSb9XGVrJJ+qJo1HiwzdplYzJkKfcL7kR3NaxAvC5cSH5vGLYzsO
	BxzQXcAIuNDhP0r7xM/HWj/XW2YQZZyqKjO5tnFRzMS/wGESfLWMAGy/DVBSR1WAsq405qTtk8D
	/AB5zXxmOQ0Dz5geov27NRfQr5DWWod98D3EmnmoF2myutR2xm2KXMb7rXgv2oBQ34H3DL1a5Ts
	9GMXcjXvrT7CGFpdLIBVqz2HlaBQ7J6tHVcLpkDtZEMKgtMFGKOgJIx2fxHoPS7dHak5MZdO201
	dLXNXVUwYJLo=
X-Received: by 2002:a05:600c:414c:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bd92d3722amr49363015e9.26.1797438889896;
        Wed, 16 Dec 2026 08:34:49 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd999a7eb4sm2227765e9.1.2026.12.16.08.34.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:34:49 -0800 (PST)
Date: Wed, 16 Dec 2026 16:34:48 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Petr Mladek <pmladek@suse.com>
Cc: Chris Down <chris@chrisdown.name>, sashiko-reviews@lists.linux.dev, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>, Sergey Senozhatsky
 <senozhatsky@chromium.org>, Steven Rostedt <rostedt@goodmis.org>, John
 Ogness <john.ogness@linutronix.de>, Geert Uytterhoeven
 <geert@linux-m68k.org>, Tony Lindgren <tony.lindgren@linux.intel.com>,
 kernel-team@fb.com, Joel Granados <joel.granados@kernel.org>,
 printk@lists.linux.dev, Breno Leitao <leitao@debian.org>, Xuanqiang Luo
 <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 17/18] printk: Deprecate the kernel.printk sysctl
 interface
Message-ID: <20261216163448.523dacd7@pumpkin>
In-Reply-To: <ayKNH7ysjjCKWmzb@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
	<7ab03b2dd9ea37d81c47502b64bbd59c4b6a9eba.1796617059.git.chris@chrisdown.name>
	<sashiko-outbox-253307@kernel.org>
	<axtvvtUrDj1iA3eX@chrisdown.name>
	<ayKNH7ysjjCKWmzb@pathway.suse.cz>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2026 14:07:43 +0100
Petr Mladek <pmladek@suse.com> wrote:

> On Thu 2026-12-10 22:36:30, Chris Down wrote:
> > sashiko-bot@kernel.org writes: =20
> > >Should this warning be guarded with SYSCTL_USER_TO_KERN(dir) so it only
> > >fires on writes? =20
> >=20
> > v8 only warned on writes. v9 warns on reads as well because Joel asked =
for
> > that [0] given that the sysctl is meant to go away entirely. It does me=
an
> > that the first sysctl -a after boot prints the warning, though, and
> > 90f3c123247e ("panic: only warn about deprecated panic_print on write
> > access") went the other way for panic_print a few weeks after that
> > discussion, for the reason given in the report.
> >=20
> > Joel, Petr, would you rather keep the warning on reads, or do the same =
as
> > panic_print? I think following panic_print is the safer choice, but it =
was
> > your request, so I'd like to hear what you think first. =20
>=20
> I prefer to keep it even for reads. It will help people to learn about
> the new interface.
>=20
> We could always change it later when people complains.

You need to give people a chance to update any startup scripts.
Especially if they need to be able to run old and new kernels
with the same userspace.

Even a message might be a problem since the level might be being set
very low very early in order to avoid too much data being sent to a
serial console.

=46rom a point of 'not breaking userspace' can you even remove it?

David

>=20
> Best Regards,
> Petr
>=20

