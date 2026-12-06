Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796537798;
	b=VzLdgxeDw9qF1OAP3VTMCwhWQEVqTCTQGkKvDIl86cl6yuej6j/CFozJszNPP8GrvJQE
	 P7R2LhyVZObydp4OJVoQR6Mxz7prfCheORwBMEoijR1+du9tpaaM9dZ8nsHAyGtJE1/gW
	 LQzIpSz0cVzqUJs3kY2R/iTu8w5k2lelOax7PPhtTc6tI9fYRwFmqJ3K3SciURMXsHiPG
	 1CGbtcXXBDOmkb4Zq4Z1YduzvcbFMaD1EcideMyHccpAaSP+e3SwoyovXRaRM/WPcxILW
	 +iv7KGH/lCzrkcaz3t3fQMPtCd7btNviEDwxb+6YTQV4i7hL4jF8kAsWqsTg6WmHuEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796537798;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=634MI9wL5ojbTUKrcOW643B6FJOe7laJw8B2f106rUc=;
	b=yrHZaT3NkzmsK54wBWIDhqmG4Rhzj39l4eQRI4b2FXrKSzOrEywuF/Q+yl2lLF2Bfc1w
	 /M+by4NYs34AUP8E3VeZkxhYdcwJAKaDXKOWv2BMdyoyub1dP2Z6A2cEWm8xcJv+cS4ne
	 ZsnJ5pyYq+lwobgKaHwrpmvMiDeWdQEnaIznwkPIrI+yesA7zjwub7GIoDXuC1oH215X2
	 Dvk4YyzVpQd4J5k4aGWkxCRda0HUPeRpdBDUSuwft9k9ajcK43RRAQkPkImKuf0Ow1OYf
	 434seoQKb4pi9g8Kd7xv5QzKxWz7Wf5yY8toQw5/KurfvI8YF6/AITvRWTgLP4Mo1yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOvvGceG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B04606A31F
	for <printk@lists.linux.dev>; Sun,  6 Dec 2026 06:16:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOvvGceG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60D361F00A07;
	Sun,  6 Dec 2026 06:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796537797;
	bh=634MI9wL5ojbTUKrcOW643B6FJOe7laJw8B2f106rUc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DOvvGceGfiqvoDB2iGio7s4WbTUIJc+SaGY2LhQFPQpBzhaC9TEdoVx1zwUCcJH2S
	 6ch+MW82vhEo2cF4BtpoTYE+a5rZ9aX7Lm/EErbsnY6+8G2tFBY1PZKIUmKgInH0co
	 5tFUIg1Gxk3CR5DpAGRSWw7R/DQXnN2LXashCF0yPIfSlB4jCOtwK8nNCtYdH6fVyG
	 w8AO5DH3qhk5oLqEUn21FYHcyXpV1LNI12rNfVOZKyYKxKlBGogoR53SJBVgGKyaa6
	 9lsB39pYhlxiwk6/o2m5OSUbQhpGlJLnMYnzsnD5ggk5uiXIcOlKH9pJsA8YazaX7p
	 ftNXVGkgMVn2Q==
Message-ID: <sashiko-outbox-252213@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] lib: add KUnit tests for num_to_str()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Preetam Sundar Das" <daspreetam4@gmail.com>, pmladek@suse.com
Cc: rostedt@goodmis.org, andriy.shevchenko@linux.intel.com, linux@rasmusvillemoes.dk, senozhatsky@chromium.org, printk@lists.linux.dev
In-Reply-To: <20261206061218.114152-1-daspreetam4@gmail.com>
References: <20261206061218.114152-1-daspreetam4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 06:16:36 +0000
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] lib: missing num_to_str() export breaks modular printf_kunit
  builds
--

commit 8f2a0b4a67d8a13f9798af8957d6af1b7884b5f9
Author: Preetam Sundar Das <daspreetam4@gmail.com>

lib: add KUnit tests for num_to_str()

This commit adds a KUnit test case to lib/tests/printf_kunit.c covering
num_to_str() decimal conversion, width padding, and buffer-size checks.

> diff --git a/lib/tests/printf_kunit.c b/lib/tests/printf_kunit.c
> index 11281addf7afd..065ffb96847f0 100644
> --- a/lib/tests/printf_kunit.c
> +++ b/lib/tests/printf_kunit.c
> @@ -828,6 +828,43 @@ errptr(struct kunit *kunittest)
>  #endif
>  }
> =20
> +static void test_num_to_str(struct kunit *kunittest)
> +{
> +	char buf[32];
> +	int ret;
> +
> +	memset(buf, 0xa5, sizeof(buf));
> +	ret =3D num_to_str(buf, sizeof(buf), 0, 0);

[Severity: Medium]
Does calling num_to_str() here break modular builds when
CONFIG_PRINTF_KUNIT_TEST=3Dm?

num_to_str() in lib/vsprintf.c is not exported, while PRINTF_KUNIT_TEST
is tristate, so modpost fails with an undefined symbol error for
printf_kunit.ko.

Since printf_kunit.c already imports the EXPORTED_FOR_KUNIT_TESTING
namespace, adding EXPORT_SYMBOL_IF_KUNIT(num_to_str) in lib/vsprintf.c
would fix the build.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206061218.1141=
52-1-daspreetam4@gmail.com?part=3D1
