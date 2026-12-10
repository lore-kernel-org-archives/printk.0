Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925100;
	b=y/P0OojQoPD/EhRA5dP1RmHf5xMdhF6C4mUFiyeX6GfuDQWblpvjy+wXPk5Q6NP2xYzb
	 4LGRb3mF1bCEGvKq4TBhiUBAesNxIW/DtXGf3CKY/Qg30+ZP71ZZsE9f10DPlOynu00Fx
	 S7ofCacs9LnaOlj7RJRf/6RxZ0pU56c9tVM9fDgMQTSuCNbwrPE66u8RaApv3k3nf7XIz
	 ftX5o7EtOiMZD+PZdZoyFMqAS62zQaqQmyN/egtHHuc96fhSha8EFDKtmcuTlccU4OvLV
	 ylIHi8RTehMLGZySN8HgnQdO1uJRIHsbwlHD4o64l9+AUD8brBoYWhwOohSvUy6cMaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D/J2KZY5RA9u65OZseML6eCIc1WkkJVGzmUYbIxXSVE=;
	b=FgoiLD+bZMk+VNbs3w4QB72LqixOE2y2TCfx2EwZ3gNHfG1fHPFHEhQTIdhKckASu7rB
	 bseLoaEgdtZ7QKMUFZ+fA4mAZX0X1dWhEYSQRZ6JQ9w+DepLijeQWl9E06oBEjAP5eQA+
	 m5xrHiobj1QZPBLHdwnmbZot+4PQ+lqE+BOQ2Dvm0pegmjRR7mt8rdUf/Q+6a5CWwUHc2
	 dxLiLtNe9mgo1h9Eak/ZBWNbQhwgZQfDKw1mVNEoh9gGCVOOGX//F9MDYcnXswz6mZCbl
	 NmCcU5GBjuXqZ4gxhO6x6iZxTRyrYz+znfqbDVUYkdNGidoLzfxbfxidhe/4P+bFe/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmUMPq7e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841A0606A329
	for <printk@lists.linux.dev>; Thu, 10 Dec 2026 17:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 841A0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmUMPq7e
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4f079076acfso33fac.1
        for <printk@lists.linux.dev>; Thu, 10 Dec 2026 09:51:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925099; cv=none;
        d=google.com; s=arc-20260327;
        b=q48gLZ2DaLDQU5gOrKZZo8st1SWRtiniqPMizGpMvcynm6ikk7wJpLsasndjEsryDq
         HifE+YrR+CT3b1mAwnQI9pKrGqpK/rryQA/K9gy0q/7k9IpKG+F9ys4hjl95CtO/TYUe
         MuaF11Xu1Kko13t0M7QLp30cWTZSNuCRwlf/qkm+nFaY3cCLatdj9AS9QanXDREq1vRU
         GJF9glJXmJUvxITFW2XbgVbm0ILO/8+lR3kmfmcOl+RHTM7568cisabIEmTFsmQWs3a1
         ae93+1AdvckZoL6l2ooez267BpB4JIzhgFM0TwBsT89IktEII8JT0UZh1Y384JcJdKnt
         dDRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D/J2KZY5RA9u65OZseML6eCIc1WkkJVGzmUYbIxXSVE=;
        fh=Q/G5M9rulDb4r7+lbRVg72jqJ7BT5+GliVHh8q55mcw=;
        b=W/i4SuWcCD7QU9/iQGilKUdshNCaxwB/Jnl/mY9N9K/ZsS1+l46Y64W7rOSS8zO8QX
         oZMh2uWkQtLwQSRTb5ta80YBJNdJ5gUeSGCBEvLM7jr50zqN7sGLd49xIDIu5R8YkKFP
         o04E9T6gRInWbectKhEfxjQqrXsX+JnZzj8GFMAn5H0HI/r1MW1/1eTJkrlu1CP1yOsD
         9041CbbWZYwbAkJ23TPUAVEAerW2nB6DFLUYaTqmpdL0R4m4kK8KS+Qsnqa1tSxdV9Dz
         tfWQ14MyQ+FyZ8s/WYLO0xwkX64TFoubGUFv/CUnLpAoJA0DTOhYSUoD6xIJO3dHTjOM
         MdNA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796925099; x=1797529899; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D/J2KZY5RA9u65OZseML6eCIc1WkkJVGzmUYbIxXSVE=;
        b=WmUMPq7eafnr3+oUETkpQUJqe2EuezjVN6oB5W/EzNxgMGHJYRgCpActGIPId/MoPV
         o52+WNBF11xEyOTpE0DM0qLiKPmPTDTISc4IhZ4r+RVRppV4YWtOboiFo3eJxcOUyP8i
         laDkyPDFmGFV0ywi1noT0BIRGzYJUGzOWeOJ7rcAF5+Vah83XJ1kBl4DNWBouwh+BN0G
         5xFI02FmfrWDOdtyyMjynZ8MTLZNaSiaH8heYrosUeOj+Eab5iftlaJQRfMWkvoLE/sa
         vDkTeGiIpZHzWwMoMilZ+Np9f2AwDyG2fGCT9JRlhEFooB2sJ/BAdzk2qA8OgmNxE/wP
         HDSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925099; x=1797529899;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D/J2KZY5RA9u65OZseML6eCIc1WkkJVGzmUYbIxXSVE=;
        b=twiu5QQ+Fg42+5cbFbq+grRwZJKBGVhSeFTwKhYo9j66p/TyCqOhA2yYK+hiA0kpCr
         ygcty5i/yfPylz8ExMPqUU3w4SnUE37p1iWkPOr8qqQemj5C/WgHdg+sYwfD22TVt+pP
         LXlz2H711fe2XHTXwKMN9GtV3IxBr9Izw5iZO4iP1JcEIUdsHK/8AvqDiVphXp5gOZeC
         m707/1gea7wP7nEDgut7qrD2XCkkX3ZPa3qxcZW4eeYtLFLlNg+NUvW9xeeAE6obyQAj
         KdGgQyB001A/8yeWbvwgTYsRcFwWdh8fbyUH7bROqBKn4KMEvudzwBSbIM5iQcw/PzVT
         O7ew==
X-Forwarded-Encrypted: i=1; AL+hErFCeIO7Wb86l/KLXpE9CMbwmsOtSymIxbuk/SgYy5bpjpi2V1VbZP349ZIzfG2gxOY6nOcx3kY=@lists.linux.dev
X-Gm-Message-State: APuU4Z8dOGcaEyM031eUVIRFzFG46Dd21zj7+PGa7E5KOr+OT63se0sn
	MWgNmjIt63IU/hq2F52FoRriWEBpOaXJQ62/QLCVfZm3zndwVTgBeTVBvOIfAaJxTG6XC+EHy+T
	/RSOKnUeSfucXRbRu0LRAEq7cnikP3TE=
X-Gm-Gg: AZFdTZc0tmiPm0PcqdPhnKqG6WtXq7fa+rU/0vtlCnYzd3yqDWsPkX32IvrIk4q3o5e
	WM0xWoVT9n5RwNRomsHBiMEq2qEYLctGwotRIMKjr2HH2QohcSGcsdqmlAt6I0wpZFcy3CvQF6Q
	RJkdRz6Iso9p6j27874rgj3BeUal3R/nCnKhIJnMO2IGGqBmRXUwmU7gWcJdP4hyF86iT47Judd
	0PsW6i3CmlzliwaNApBxcPSBBVePxFkxYTLh2ZpzIIk2bC1Xkrfaeqt5LhrRcZ7fg6RXiT1bTJ9
	mkb2/n/lM/mZOWy1+8m1TkDXtsaX0UP5U8IBh3WNU5gthtgHMZ0mPl9WexC5WCO6WxoUQAT3g8g
	gCwi4jSmfR5BGOhgrpj/dowK1Ufwgwy7iGNdBOrG7mfOiY8Iaq5LZ
X-Received: by 2002:a05:6808:13d2:b0:4ea:fd9:6979 with SMTP id
 5614622812f47-57fc60f2f5cmr19315b6e.3.1796925099154; Thu, 10 Dec 2026
 09:51:39 -0800 (PST)
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1796594604.git.chris@chrisdown.name>
In-Reply-To: <cover.1796594604.git.chris@chrisdown.name>
From: Gustavo Luiz Duarte <gustavold@gmail.com>
Date: Thu, 10 Dec 2026 17:51:27 +0000
X-Gm-Features: Aa3M54qN45U8M4rYnEvqatgOsQp0trh8-484oJ2DYsDJBrhQk0dnT_xMbxMJICA
Message-ID: <CAGSyskUR+=gPYDjQUj8bUM68_D6Wzd4p9x7yoVCo1R323LEJpw@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] netconsole: give the console of each target a
 unique name
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, pmladek@suse.com, 
	john.ogness@linutronix.de, printk@lists.linux.dev, kernel-team@meta.com, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 5:17=E2=80=AFPM Chris Down <chris@chrisdown.name> wr=
ote:
>
> 0d97bae9abbe ("netconsole: register one console per target") calls the
> console of a target netcons_<target name>, but only 15 characters of
> that fit and a target made through configfs always has index 0, so
> targets whose names start with the same seven characters all register
> a console with the same name and index. At the moment that only means
> that /proc/consoles can't tell them apart, but with the per-console
> loglevel series [0] applied on top, the second such target fails to get
> its directory in /sys/class/console, and the replay trigger planned for
> netconsole [1] would go by the same names.
>
> Patch 1 gives a new target the lowest index which no other target with
> the same console name has. Two such targets then become, say,
> netcons_target_0 and netcons_target_1, and a target with a short name
> like foo is still netcons_foo0.

This looks like a lot of machinery just to name the console of a target,
and I wonder if we need the target name in the console name at all.

There is already a mismatch between the two: a console name is capped
at 15 characters while a target name is not, so the console name can
only ever carry a truncated hint of the target.

What if console names were a fixed prefix plus an ID instead? A single
IDA shared by all netconsole targets, configfs and cmdline alike, would
give us netcons_0, netcons_1, and so on. They would be unique by
construction, with no need to walk the target lists or take extra locks
when a target is created.

The target name would then stay a configfs concept and not leak into
the console and printk side. If users need to map a target to its
console, we could expose the ID, or the full console name, as a
read-only attribute in the target directory.

Gustavo
